part of 'settings_bloc.dart';

@immutable
abstract class SettingsState {}

class SettingsInitial extends SettingsState {}

class SettingsLoading extends SettingsState {
  final String message;
  SettingsLoading(this.message);
}

class SettingsSuccess extends SettingsState {
  final String message;
  SettingsSuccess(this.message);
}

class SettingsFailure extends SettingsState {
  final String error;
  SettingsFailure(this.error);
}
