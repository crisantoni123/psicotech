import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:psitech_peru/di/injection_container.dart';
import 'package:psitech_peru/features/auth/presentation/bloc/auth_bloc.dart';

// Modelos de Hive
import 'package:psitech_peru/data/patient.dart';
import 'package:psitech_peru/data/appointment.dart';
import 'package:psitech_peru/data/test_result.dart';

// ... (otros imports de pantallas)

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // --- INICIALIZACIÓN DE HIVE ---
  await Hive.initFlutter();
  Hive.registerAdapter(PatientAdapter());
  Hive.registerAdapter(AppointmentAdapter());
  Hive.registerAdapter(TestResultAdapter());

  await Hive.openBox<Patient>('patients');
  await Hive.openBox<Appointment>('appointments');
  await Hive.openBox<TestResult>('tests');
  // --------------------------------

  await configureDependencies(); 
  runApp(const PsitechApp());
}

// ... (El resto del código de GoRouter y PsitechApp se mantiene igual
final _router = GoRouter(
  initialLocation: '/',
  // ... (rutas)
);

class PsitechApp extends StatelessWidget {
  const PsitechApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthBloc>()..add(CheckAuthStatus()),
      child: MaterialApp.router(
        title: 'PsiTech Perú',
        routerConfig: _router,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
          textTheme: GoogleFonts.robotoTextTheme(Theme.of(context).textTheme),
        ),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
