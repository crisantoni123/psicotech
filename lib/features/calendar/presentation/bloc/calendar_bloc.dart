import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:equatable/equatable.dart';

import 'package:psitech_peru/data/models/appointment_with_patient.dart'; // <-- IMPORT CRÍTICO
import 'package:psitech_peru/domain/repositories/appointment_repository.dart';

part 'calendar_event.dart';
part 'calendar_state.dart';

@injectable
class CalendarBloc extends Bloc<CalendarEvent, CalendarState> {
  final AppointmentRepository _appointmentRepository;

  CalendarBloc(this._appointmentRepository) : super(CalendarInitial()) {
    on<LoadAppointmentsForMonth>((event, emit) async {
      emit(CalendarLoading());
      try {
        final appointments = await _appointmentRepository.getAppointmentsForMonth(event.month);
        final events = <DateTime, List<AppointmentWithPatient>>{};

        for (var ap in appointments) {
          final day = DateTime.utc(ap.appointment.appointmentDate.year, ap.appointment.appointmentDate.month, ap.appointment.appointmentDate.day);
          if (events[day] == null) {
            events[day] = [];
          }
          events[day]!.add(ap);
        }

        emit(CalendarLoaded(focusedDay: event.month, selectedDay: event.month, events: events));
      } catch (e) {
        emit(CalendarError("Error al cargar la agenda: ${e.toString()}"));
      }
    });

    on<DaySelected>((event, emit) {
      if (state is CalendarLoaded) {
        final loadedState = state as CalendarLoaded;
        emit(CalendarLoaded(
          focusedDay: event.selectedDay,
          selectedDay: event.selectedDay,
          events: loadedState.events,
        ));
      }
    });
  }
}
