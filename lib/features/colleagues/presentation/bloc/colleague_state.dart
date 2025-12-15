part of 'colleague_bloc.dart';

@immutable
abstract class ColleagueState extends Equatable {
  const ColleagueState();

  @override
  List<Object> get props => [];
}

class ColleagueInitial extends ColleagueState {}

class ColleagueLoading extends ColleagueState {}

class ColleagueLoaded extends ColleagueState {
  final List<Colleague> colleagues;
  const ColleagueLoaded(this.colleagues);

  @override
  List<Object> get props => [colleagues];
}

// Estado para operaciones exitosas (Create, Update, Delete)
class ColleagueSuccess extends ColleagueState {}

class ColleagueError extends ColleagueState {
  final String message;
  const ColleagueError(this.message);

  @override
  List<Object> get props => [message];
}
