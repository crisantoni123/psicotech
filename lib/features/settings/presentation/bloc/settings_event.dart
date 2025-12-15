part of 'settings_bloc.dart';

@immutable
abstract class SettingsEvent {}

class CreateBackup extends SettingsEvent {}

class RestoreBackup extends SettingsEvent {}

class SignOut extends SettingsEvent {}
