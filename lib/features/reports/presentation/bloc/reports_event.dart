part of 'reports_bloc.dart';

@immutable
abstract class ReportsEvent {}

class LoadReportsData extends ReportsEvent {}

class GeneratePdfReport extends ReportsEvent {}
