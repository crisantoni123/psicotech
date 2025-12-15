part of 'add_new_test_bloc.dart';

@immutable
abstract class AddNewTestState extends Equatable {
  const AddNewTestState();

  @override
  List<Object> get props => [];
}

class AddNewTestInitial extends AddNewTestState {}

class AddNewTestLoading extends AddNewTestState {}

class AddNewTestSuccess extends AddNewTestState {}

class AddNewTestError extends AddNewTestState {
  final String message;
  const AddNewTestError(this.message);

  @override
  List<Object> get props => [message];
}
