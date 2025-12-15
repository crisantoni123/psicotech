part of 'calendar_bloc.dart';

@immutable
abstract class CalendarEvent {}

class LoadAppointmentsForMonth extends CalendarEvent {
  final DateTime month;
  LoadAppointmentsForMonth(this.month);
}

class DaySelected extends CalendarEvent {
  final DateTime selectedDay;
  DaySelected(this.selectedDay);
}
