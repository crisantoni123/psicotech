part of 'add_new_test_bloc.dart';

@immutable
abstract class AddNewTestEvent extends Equatable {
  const AddNewTestEvent();

  @override
  List<Object> get props => [];
}

class SaveNewTestResult extends AddNewTestEvent {
  final int patientId;
  final String testName;
  final String score;
  final String? diagnosis;
  final DateTime testDate;

  const SaveNewTestResult({
    required this.patientId,
    required this.testName,
    required this.score,
    this.diagnosis,
    required this.testDate,
  });

  @override
  List<Object> get props => [patientId, testName, score, testDate];
}
