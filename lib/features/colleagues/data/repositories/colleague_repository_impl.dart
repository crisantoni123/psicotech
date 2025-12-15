import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:psitech_peru/data/colleague.dart';
import 'package:psitech_peru/features/colleagues/domain/repositories/colleague_repository.dart';

@Injectable(as: ColleagueRepository)
class ColleagueRepositoryImpl implements ColleagueRepository {
  late final Box<Colleague> _colleaguesBox;

  ColleagueRepositoryImpl() {
     _colleaguesBox = Hive.box<Colleague>('colleaguesBox');
  }

  @override
  Future<List<Colleague>> getAllColleagues() async {
    return _colleaguesBox.values.toList();
  }

  @override
  Future<void> addColleague(Colleague colleague) async {
    await _colleaguesBox.add(colleague);
  }

  @override
  Future<void> updateColleague(dynamic key, Colleague colleague) async {
    await _colleaguesBox.put(key, colleague);
  }

  @override
  Future<void> deleteColleague(dynamic key) async {
    await _colleaguesBox.delete(key);
  }
}
