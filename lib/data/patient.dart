import 'package:hive/hive.dart';

part 'patient.g.dart';

@HiveType(typeId: 0)
class Patient extends HiveObject {
  @HiveField(0)
  String firstName;
  @HiveField(1)
  String lastName;
  @HiveField(2)
  String dni;
  @HiveField(3)
  DateTime? birthDate;
  @HiveField(4)
  String? notes;
  @HiveField(5)
  List<dynamic> testKeys;
  @HiveField(6)
  bool isActive;

  Patient({
    required this.firstName,
    required this.lastName,
    required this.dni,
    this.birthDate,
    this.notes,
    this.testKeys = const [],
    this.isActive = true,
  });

  // Para backup en JSON
  Map<String, dynamic> toJson() => {
    'firstName': firstName,
    'lastName': lastName,
    'dni': dni,
    'birthDate': birthDate?.toIso8601String(),
    'notes': notes,
    'testKeys': testKeys,
    'isActive': isActive,
  };

  factory Patient.fromJson(Map<String, dynamic> json) => Patient(
    firstName: json['firstName'],
    lastName: json['lastName'],
    dni: json['dni'],
    birthDate: json['birthDate'] != null ? DateTime.parse(json['birthDate']) : null,
    notes: json['notes'],
    testKeys: List<dynamic>.from(json['testKeys']),
    isActive: json['isActive'],
  );
}
