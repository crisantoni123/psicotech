import 'package:hive/hive.dart';

part 'appointment.g.dart';

@HiveType(typeId: 1)
class Appointment extends HiveObject {
  @HiveField(0)
  String patientDni;
  @HiveField(1)
  DateTime dateTime;
  @HiveField(2)
  String? notes;

  Appointment({
    required this.patientDni,
    required this.dateTime,
    this.notes,
  });

  Map<String, dynamic> toJson() => {
    'patientDni': patientDni,
    'dateTime': dateTime.toIso8601String(),
    'notes': notes,
  };

  factory Appointment.fromJson(Map<String, dynamic> json) => Appointment(
    patientDni: json['patientDni'],
    dateTime: DateTime.parse(json['dateTime']),
    notes: json['notes'],
  );
}
