part of 'test_detail_bloc.dart';

@immutable
abstract class TestDetailState {}

class TestDetailInitial extends TestDetailState {}

class TestDetailLoading extends TestDetailState {}

class TestDetailLoaded extends TestDetailState {
  final TestResult testResult;
  TestDetailLoaded(this.testResult);
}

class TestDetailDeletionSuccess extends TestDetailState {}

class TestDetailError extends TestDetailState {
  final String message;
  TestDetailError(this.message);
}
