part of 'patient_list_bloc.dart';

@immutable
abstract class PatientListEvent extends Equatable {
  const PatientListEvent();

  @override
  List<Object> get props => [];
}

class LoadPatientList extends PatientListEvent {
  final String query;
  final String statusFilter;
  final OrderingMode sortBy;

  const LoadPatientList({
    this.query = '',
    this.statusFilter = 'Todos',
    this.sortBy = OrderingMode.none,
  });
}
