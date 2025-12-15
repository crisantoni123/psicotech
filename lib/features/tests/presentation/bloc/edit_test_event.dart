part of 'edit_test_bloc.dart';

@immutable
abstract class EditTestEvent extends Equatable {
  const EditTestEvent();

  @override
  List<Object> get props => [];
}

// Evento corregido para llevar los datos necesarios para una actualización en Drift
class UpdateTest extends EditTestEvent {
  final int testId;
  final String testName;
  final String score;
  final String? diagnosis;
  final DateTime testDate;

  const UpdateTest({
    required this.testId,
    required this.testName,
    required this.score,
    this.diagnosis,
    required this.testDate, // Se necesita para mantener la fecha original
  });

  @override
  List<Object> get props => [testId, testName, score, testDate];
}
