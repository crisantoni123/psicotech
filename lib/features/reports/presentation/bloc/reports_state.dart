part of 'reports_bloc.dart';

@immutable
abstract class ReportsState extends Equatable {
  const ReportsState();

  @override
  List<Object> get props => [];
}

class ReportsInitial extends ReportsState {}

class ReportsLoading extends ReportsState {}

class ReportsLoaded extends ReportsState {
  final int activePatients;
  final int recentSessions;
  final Map<String, int> sessionTrends;
  final List<Patient> recentPatients;

  const ReportsLoaded({
    required this.activePatients,
    required this.recentSessions,
    required this.sessionTrends,
    required this.recentPatients,
  });

  @override
  List<Object> get props => [activePatients, recentSessions, sessionTrends, recentPatients];
}

class ReportsPdfGenerated extends ReportsState {
  final Uint8List pdfData;
  const ReportsPdfGenerated(this.pdfData);

   @override
  List<Object> get props => [pdfData];
}

class ReportsError extends ReportsState {
  final String message;
  const ReportsError(this.message);

  @override
  List<Object> get props => [message];
}
