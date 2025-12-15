import 'package:psitech_peru/data/colleague.dart';

// Contrato para el repositorio de Colegas usando Hive
abstract class ColleagueRepository {
  Future<List<Colleague>> getAllColleagues();
  Future<void> addColleague(Colleague colleague);
  Future<void> updateColleague(dynamic key, Colleague colleague);
  Future<void> deleteColleague(dynamic key);
}
