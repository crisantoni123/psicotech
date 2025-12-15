part of 'event_bloc.dart';

@immutable
abstract class EventEvent extends Equatable {
  const EventEvent();

  @override
  List<Object> get props => [];
}

class LoadEvents extends EventEvent {}

class AddEvent extends EventEvent {
  final String title;
  final String? description;
  final DateTime date;
  final String? location;

  const AddEvent({
    required this.title,
    this.description,
    required this.date,
    this.location,
  });
}

class UpdateEvent extends EventEvent {
  final int id;
  final String title;
  final String? description;
  final DateTime date;
  final String? location;

  const UpdateEvent({
    required this.id,
    required this.title,
    this.description,
    required this.date,
    this.location,
  });
}

class DeleteEvent extends EventEvent {
  final int id;
  const DeleteEvent(this.id);
}
