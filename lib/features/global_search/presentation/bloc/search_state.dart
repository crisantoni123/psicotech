part of 'search_bloc.dart';

@immutable
abstract class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object> get props => [];
}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchLoaded extends SearchState {
  final List<Patient> patients;
  final List<TestResult> tests;

  const SearchLoaded({required this.patients, required this.tests});

  bool get isEmpty => patients.isEmpty && tests.isEmpty;

  @override
  List<Object> get props => [patients, tests];
}

class SearchError extends SearchState {
  final String message;
  const SearchError(this.message);

  @override
  List<Object> get props => [message];
}
