import 'package:hive/hive.dart';

part 'test_result.g.dart';

@HiveType(typeId: 2)
class TestResult extends HiveObject {
  @HiveField(0)
  String testName;
  @HiveField(1)
  String score;
  @HiveField(2)
  String? diagnosis;
  @HiveField(3)
  DateTime testDate;

  TestResult({
    required this.testName,
    required this.score,
    this.diagnosis,
    required this.testDate,
  });

  Map<String, dynamic> toJson() => {
    'testName': testName,
    'score': score,
    'diagnosis': diagnosis,
    'testDate': testDate.toIso8601String(),
  };

  factory TestResult.fromJson(Map<String, dynamic> json) => TestResult(
    testName: json['testName'],
    score: json['score'],
    diagnosis: json['diagnosis'],
    testDate: DateTime.parse(json['testDate']),
  );
}
