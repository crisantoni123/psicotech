part of 'event_bloc.dart';

@immutable
abstract class EventState extends Equatable {
  const EventState();

  @override
  List<Object> get props => [];
}

class EventInitial extends EventState {}

class EventLoading extends EventState {}

class EventLoaded extends EventState {
  final List<Event> events;
  const EventLoaded(this.events);

  @override
  List<Object> get props => [events];
}

// Estado para operaciones CUD exitosas (opcional, pero buena práctica)
class EventSuccess extends EventState {}

// Estado de error que faltaba
class EventError extends EventState {
  final String message;
  const EventError(this.message);

  @override
  List<Object> get props => [message];
}
