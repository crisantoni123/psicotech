import 'package:psitech_peru/data/event.dart';

// Contrato para el repositorio de Eventos usando Hive
abstract class EventRepository {
  Future<List<Event>> getAllEvents();
  Future<void> addEvent(Event event);
  Future<void> updateEvent(dynamic key, Event event);
  Future<void> deleteEvent(dynamic key);
}
