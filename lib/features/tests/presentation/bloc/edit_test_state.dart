part of 'edit_test_bloc.dart';

@immutable
abstract class EditTestState extends Equatable {
  const EditTestState();

  @override
  List<Object> get props => [];
}

class EditTestInitial extends EditTestState {}

class EditTestLoading extends EditTestState {}

class EditTestSuccess extends EditTestState {}

class EditTestError extends EditTestState {
  final String message;
  const EditTestError(this.message);

  @override
  List<Object> get props => [message];
}
