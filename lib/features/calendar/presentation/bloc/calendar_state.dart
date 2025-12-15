part of 'calendar_bloc.dart';

@immutable
abstract class CalendarState extends Equatable {
  const CalendarState();

  @override
  List<Object> get props => [];
}

class CalendarInitial extends CalendarState {}

class CalendarLoading extends CalendarState {}

class CalendarLoaded extends CalendarState {
  final DateTime focusedDay;
  final DateTime selectedDay;
  final Map<DateTime, List<AppointmentWithPatient>> events; // <-- TIPO CORREGIDO

  const CalendarLoaded({
    required this.focusedDay,
    required this.selectedDay,
    required this.events,
  });

  List<AppointmentWithPatient> get selectedAppointments => events[selectedDay] ?? [];

  @override
  List<Object> get props => [focusedDay, selectedDay, events];
}

class CalendarError extends CalendarState {
  final String message;
  const CalendarError(this.message);

  @override
  List<Object> get props => [message];
}
