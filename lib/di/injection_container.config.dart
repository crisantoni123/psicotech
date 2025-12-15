// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:injectable/injectable.dart' as _i526;

import '../core/services/google_drive_service.dart' as _i972;
import '../core/services/pdf_service.dart' as _i269;
import '../data/repositories/appointment_repository_impl.dart' as _i888;
import '../data/repositories/patient_repository_impl.dart' as _i624;
import '../data/repositories/test_repository_impl.dart' as _i841;
import '../data/repositories/user_repository_impl.dart' as _i223;
import '../domain/repositories/appointment_repository.dart' as _i304;
import '../domain/repositories/patient_repository.dart' as _i1051;
import '../domain/repositories/test_repository.dart' as _i587;
import '../domain/repositories/user_repository.dart' as _i544;
import '../features/auth/data/repositories/auth_repository_impl.dart' as _i570;
import '../features/auth/domain/repositories/auth_repository.dart' as _i869;
import '../features/auth/presentation/bloc/auth_bloc.dart' as _i59;
import '../features/calendar/presentation/bloc/add_new_appointment_bloc.dart'
    as _i314;
import '../features/calendar/presentation/bloc/calendar_bloc.dart' as _i628;
import '../features/colleagues/data/repositories/colleague_repository_impl.dart'
    as _i1001;
import '../features/colleagues/domain/repositories/colleague_repository.dart'
    as _i538;
import '../features/colleagues/presentation/bloc/colleague_bloc.dart' as _i159;
import '../features/events/data/repositories/event_repository_impl.dart'
    as _i593;
import '../features/events/domain/repositories/event_repository.dart' as _i563;
import '../features/events/presentation/bloc/event_bloc.dart' as _i841;
import '../features/global_search/presentation/bloc/search_bloc.dart' as _i425;
import '../features/home/presentation/bloc/dashboard_bloc.dart' as _i285;
import '../features/patients/presentation/bloc/add_new_patient_bloc.dart'
    as _i378;
import '../features/patients/presentation/bloc/edit_patient_bloc.dart' as _i783;
import '../features/patients/presentation/bloc/patient_detail_bloc.dart'
    as _i981;
import '../features/patients/presentation/bloc/patient_list_bloc.dart'
    as _i1001;
import '../features/reports/presentation/bloc/reports_bloc.dart' as _i1023;
import '../features/settings/presentation/bloc/profile_bloc.dart' as _i31;
import '../features/settings/presentation/bloc/settings_bloc.dart' as _i419;
import '../features/tests/presentation/bloc/add_new_test_bloc.dart' as _i804;
import '../features/tests/presentation/bloc/edit_test_bloc.dart' as _i320;
import '../features/tests/presentation/bloc/test_detail_bloc.dart' as _i435;
import '../services/google_drive_service.dart' as _i784;
import 'injection_container.dart' as _i809;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(
    getIt,
    environment,
    environmentFilter,
  );
  final appModule = _$AppModule();
  gh.lazySingleton<_i116.GoogleSignIn>(() => appModule.googleSignIn);
  gh.lazySingleton<_i269.PdfService>(() => _i269.PdfService());
  gh.factory<_i304.AppointmentRepository>(
      () => _i888.AppointmentRepositoryImpl());
  gh.factory<_i538.ColleagueRepository>(() => _i1001.ColleagueRepositoryImpl());
  gh.factory<_i159.ColleagueBloc>(
      () => _i159.ColleagueBloc(gh<_i538.ColleagueRepository>()));
  gh.factory<_i1051.PatientRepository>(() => _i624.PatientRepositoryImpl());
  gh.factory<_i628.CalendarBloc>(
      () => _i628.CalendarBloc(gh<_i304.AppointmentRepository>()));
  gh.lazySingleton<_i972.GoogleDriveService>(
      () => _i972.GoogleDriveService(gh<_i116.GoogleSignIn>()));
  gh.lazySingleton<_i784.GoogleDriveService>(
      () => _i784.GoogleDriveService(gh<_i116.GoogleSignIn>()));
  gh.factory<_i563.EventRepository>(() => _i593.EventRepositoryImpl());
  gh.factory<_i544.UserRepository>(
      () => _i223.UserRepositoryImpl(gh<InvalidType>()));
  gh.factory<_i314.AddNewAppointmentBloc>(() => _i314.AddNewAppointmentBloc(
        gh<_i304.AppointmentRepository>(),
        gh<_i1051.PatientRepository>(),
      ));
  gh.factory<_i31.ProfileBloc>(
      () => _i31.ProfileBloc(gh<_i544.UserRepository>()));
  gh.singleton<_i587.TestRepository>(
      () => _i841.TestRepositoryImpl(gh<InvalidType>()));
  gh.factory<_i841.EventBloc>(
      () => _i841.EventBloc(gh<_i563.EventRepository>()));
  gh.factory<_i783.EditPatientBloc>(
      () => _i783.EditPatientBloc(gh<_i1051.PatientRepository>()));
  gh.factory<_i1001.PatientListBloc>(
      () => _i1001.PatientListBloc(gh<_i1051.PatientRepository>()));
  gh.factory<_i378.AddNewPatientBloc>(
      () => _i378.AddNewPatientBloc(gh<_i1051.PatientRepository>()));
  gh.factory<_i425.SearchBloc>(() => _i425.SearchBloc(
        gh<_i1051.PatientRepository>(),
        gh<_i587.TestRepository>(),
      ));
  gh.factory<_i1023.ReportsBloc>(() => _i1023.ReportsBloc(
        gh<_i1051.PatientRepository>(),
        gh<_i304.AppointmentRepository>(),
        gh<_i269.PdfService>(),
      ));
  gh.factory<_i285.DashboardBloc>(() => _i285.DashboardBloc(
        gh<_i1051.PatientRepository>(),
        gh<_i304.AppointmentRepository>(),
        gh<_i544.UserRepository>(),
      ));
  gh.factory<_i981.PatientDetailBloc>(() => _i981.PatientDetailBloc(
        gh<_i1051.PatientRepository>(),
        gh<_i269.PdfService>(),
      ));
  gh.singleton<_i869.AuthRepository>(() => _i570.AuthRepositoryImpl(
        gh<_i116.GoogleSignIn>(),
        gh<_i544.UserRepository>(),
      ));
  gh.factory<_i804.AddNewTestBloc>(
      () => _i804.AddNewTestBloc(gh<_i587.TestRepository>()));
  gh.factory<_i435.TestDetailBloc>(
      () => _i435.TestDetailBloc(gh<_i587.TestRepository>()));
  gh.factory<_i320.EditTestBloc>(
      () => _i320.EditTestBloc(gh<_i587.TestRepository>()));
  gh.factory<_i419.SettingsBloc>(() => _i419.SettingsBloc(
        gh<_i972.GoogleDriveService>(),
        gh<_i869.AuthRepository>(),
      ));
  gh.lazySingleton<_i59.AuthBloc>(
      () => _i59.AuthBloc(gh<_i869.AuthRepository>()));
  return getIt;
}

class _$AppModule extends _i809.AppModule {}
