part of 'colleague_bloc.dart';

@immutable
abstract class ColleagueEvent extends Equatable {
  const ColleagueEvent();

  @override
  List<Object> get props => [];
}

class LoadColleagues extends ColleagueEvent {}

class AddColleague extends ColleagueEvent {
  final ColleaguesCompanion colleague;
  const AddColleague(this.colleague);
}

class UpdateColleague extends ColleagueEvent {
  final ColleaguesCompanion colleague;
  const UpdateColleague(this.colleague);
}

class DeleteColleague extends ColleagueEvent {
  final int id;
  const DeleteColleague(this.id);
}
