import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'package:psitech_peru/data/models/appointment_with_patient.dart'; // <-- IMPORT CRÍTICO
import 'package:psitech_peru/di/injection_container.dart';
import 'package:psitech_peru/features/calendar/presentation/bloc/calendar_bloc.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CalendarBloc>()..add(LoadAppointmentsForMonth(DateTime.now())),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Agenda'),
          actions: [
            IconButton(
              icon: const Icon(Icons.today),
              onPressed: () {
                // Lógica para volver al día de hoy (a implementar si se desea)
              },
            )
          ],
        ),
        body: BlocBuilder<CalendarBloc, CalendarState>(
          builder: (context, state) {
            if (state is! CalendarLoaded) {
              return const Center(child: CircularProgressIndicator());
            }
            return Column(
              children: [
                TableCalendar<AppointmentWithPatient>(
                  locale: 'es_ES',
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  focusedDay: state.focusedDay,
                  selectedDayPredicate: (day) => isSameDay(state.selectedDay, day),
                  eventLoader: (day) => state.events[day] ?? [],
                  onDaySelected: (selectedDay, focusedDay) {
                    context.read<CalendarBloc>().add(DaySelected(selectedDay));
                  },
                  onPageChanged: (focusedDay) {
                    context.read<CalendarBloc>().add(LoadAppointmentsForMonth(focusedDay));
                  },
                  calendarStyle: const CalendarStyle(
                    todayDecoration: BoxDecoration(color: Colors.blueAccent, shape: BoxShape.circle),
                    selectedDecoration: BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
                  ),
                ),
                const SizedBox(height: 8.0),
                Expanded(
                  child: _buildAppointmentList(context, state.selectedAppointments),
                ),
              ],
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.go('/calendar/add'),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget _buildAppointmentList(BuildContext context, List<AppointmentWithPatient> appointments) {
    if (appointments.isEmpty) {
      return const Center(
        child: Text('No hay citas para este día.'),
      );
    }
    return ListView.builder(
      itemCount: appointments.length,
      itemBuilder: (context, index) {
        final appointmentWithPatient = appointments[index];
        final patient = appointmentWithPatient.patient;
        final appointment = appointmentWithPatient.appointment;

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            title: Text('Cita con ${patient.firstName} ${patient.lastName}'),
            subtitle: Text(appointment.notes ?? 'Sin notas'),
            trailing: Text(DateFormat.jm('es_ES').format(appointment.appointmentDate)),
          ),
        );
      },
    );
  }
}
