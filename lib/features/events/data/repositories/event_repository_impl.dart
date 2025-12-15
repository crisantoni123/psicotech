import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:psitech_peru/data/event.dart';
import 'package:psitech_peru/features/events/domain/repositories/event_repository.dart';

@Injectable(as: EventRepository)
class EventRepositoryImpl implements EventRepository {
  late final Box<Event> _eventsBox;

  EventRepositoryImpl() {
    _eventsBox = Hive.box<Event>('eventsBox');
  }

  @override
  Future<List<Event>> getAllEvents() async {
    return _eventsBox.values.toList();
  }

  @override
  Future<void> addEvent(Event event) async {
    await _eventsBox.add(event);
  }

  @override
  Future<void> updateEvent(dynamic key, Event event) async {
    await _eventsBox.put(key, event);
  }

  @override
  Future<void> deleteEvent(dynamic key) async {
    await _eventsBox.delete(key);
  }
}
