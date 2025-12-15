part of 'dashboard_bloc.dart';

@immutable
abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final User? user;
  final int activePatients;
  final int todaysAppointments;

  const DashboardLoaded({
    required this.user,
    required this.activePatients,
    required this.todaysAppointments,
  });

  @override
  List<Object?> get props => [user, activePatients, todaysAppointments];
}

class DashboardError extends DashboardState {
  final String message;
  const DashboardError(this.message);

   @override
  List<Object> get props => [message];
}
