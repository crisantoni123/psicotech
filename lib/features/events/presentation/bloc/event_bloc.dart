import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:equatable/equatable.dart';
import 'package:drift/drift.dart';

import 'package:psitech_peru/data/local/app_database.dart';
import '../../domain/repositories/event_repository.dart';

part 'event_event.dart';
part 'event_state.dart';

@injectable
class EventBloc extends Bloc<EventEvent, EventState> {
  final EventRepository _eventRepository;

  EventBloc(this._eventRepository) : super(EventInitial()) {
    on<LoadEvents>((event, emit) async {
      emit(EventLoading());
      try {
        final events = await _eventRepository.getAllEvents();
        emit(EventLoaded(events));
      } catch (e) {
        emit(EventError("Error al cargar los eventos: ${e.toString()}"));
      }
    });

    on<AddEvent>((event, emit) async {
      try {
        final companion = EventsCompanion(
          title: Value(event.title),
          description: Value(event.description),
          date: Value(event.date),
          location: Value(event.location),
        );
        await _eventRepository.addEvent(companion);
        emit(EventSuccess());
        add(LoadEvents());
      } catch (e) {
        emit(EventError("Error al añadir el evento: ${e.toString()}"));
      }
    });

    on<UpdateEvent>((event, emit) async {
       try {
        final companion = EventsCompanion(
          id: Value(event.id),
          title: Value(event.title),
          description: Value(event.description),
          date: Value(event.date),
          location: Value(event.location),
        );
        await _eventRepository.updateEvent(companion);
        emit(EventSuccess());
        add(LoadEvents());
      } catch (e) {
        emit(EventError("Error al actualizar el evento: ${e.toString()}"));
      }
    });

    on<DeleteEvent>((event, emit) async {
       try {
        await _eventRepository.deleteEvent(event.id);
        emit(EventSuccess());
        add(LoadEvents());
      } catch (e) {
        emit(EventError("Error al eliminar el evento: ${e.toString()}"));
      }
    });
  }
}
