import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:equatable/equatable.dart';

import 'package:psitech_peru/data/local/app_database.dart';
import '../../domain/repositories/colleague_repository.dart';

part 'colleague_event.dart';
part 'colleague_state.dart';

@injectable
class ColleagueBloc extends Bloc<ColleagueEvent, ColleagueState> {
  final ColleagueRepository _colleagueRepository;

  ColleagueBloc(this._colleagueRepository) : super(ColleagueInitial()) {
    on<LoadColleagues>((event, emit) async {
      emit(ColleagueLoading());
      try {
        final colleagues = await _colleagueRepository.getAllColleagues();
        emit(ColleagueLoaded(colleagues));
      } catch (e) {
        emit(ColleagueError("Error al cargar los colegas: ${e.toString()}"));
      }
    });

    on<AddColleague>((event, emit) async {
      try {
        await _colleagueRepository.addColleague(event.colleague);
        emit(ColleagueSuccess());
        add(LoadColleagues()); // Recargar la lista
      } catch (e) {
        emit(ColleagueError("Error al añadir el colega: ${e.toString()}"));
      }
    });

    on<UpdateColleague>((event, emit) async {
       try {
        await _colleagueRepository.updateColleague(event.colleague);
        emit(ColleagueSuccess());
        add(LoadColleagues()); // Recargar la lista
      } catch (e) {
        emit(ColleagueError("Error al actualizar el colega: ${e.toString()}"));
      }
    });

    on<DeleteColleague>((event, emit) async {
       try {
        await _colleagueRepository.deleteColleague(event.id);
        emit(ColleagueSuccess());
        add(LoadColleagues()); // Recargar la lista
      } catch (e) {
        emit(ColleagueError("Error al eliminar el colega: ${e.toString()}"));
      }
    });
  }
}
