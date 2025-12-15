import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/di/injection_container.dart';
import '../bloc/event_bloc.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<EventBloc>()..add(LoadEvents()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Eventos y Actividades')),
        body: BlocConsumer<EventBloc, EventState>(
          listener: (context, state) {
            if (state is EventError) { // <-- ESTADO CORREGIDO
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: Colors.red),
              );
            } else if (state is EventSuccess) {
              // Opcional: mostrar un SnackBar para otras operaciones exitosas
            }
          },
          builder: (context, state) {
            if (state is EventLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is EventLoaded) {
              return _buildEventList(context, state.events);
            }
            return const Center(child: Text('Cargando eventos...'));
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.go('/events/add'),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget _buildEventList(BuildContext context, List<Event> events) {
    if (events.isEmpty) {
      return const Center(child: Text('No hay eventos registrados.'));
    }
    return ListView.builder(
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        return ListTile(
          leading: const Icon(Icons.calendar_month_outlined),
          title: Text(event.title),
          subtitle: Text('${DateFormat.yMMMd('es').format(event.date)} - ${event.location ?? 'Sin ubicación'}'),
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: () {
              context.read<EventBloc>().add(DeleteEvent(event.id));
            },
          ),
          onTap: () => context.go('/events/${event.id}/edit', extra: event),
        );
      },
    );
  }
}
