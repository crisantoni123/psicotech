import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:psitech_peru/di/injection_container.dart';
import '../bloc/dashboard_bloc.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DashboardBloc>()..add(LoadDashboardData()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Inicio'),
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () => context.go('/search'),
            ),
            IconButton(
              icon: const Icon(Icons.notifications_none),
              onPressed: () => context.go('/notifications'),
            ),
          ],
        ),
        body: BlocBuilder<DashboardBloc, DashboardState>(
          builder: (context, state) {
            if (state is DashboardError) {
              return Center(child: Text('Error: ${state.message}'));
            }
            if (state is DashboardLoaded) {
              return _buildLoadedBody(context, state);
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }

  Widget _buildLoadedBody(BuildContext context, DashboardLoaded state) {
    final greeting = state.user?.fullName != null ? 'Bienvenido, ${state.user!.fullName}' : 'Bienvenido';

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Text(greeting, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 24),
        _buildStatCards(context, state),
        const SizedBox(height: 24),
        _buildQuickActions(context),
      ],
    );
  }

  Widget _buildStatCards(BuildContext context, DashboardLoaded state) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            title: 'Pacientes Activos',
            value: state.activePatients.toString(),
            icon: Icons.person_outline,
            color: Colors.blue,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _StatCard(
            title: 'Citas Hoy',
            value: state.todaysAppointments.toString(),
            icon: Icons.calendar_today_outlined,
            color: Colors.green,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Acciones Rápidas', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 2.5,
          children: [
            _ActionCard(title: 'Ver Pacientes', icon: Icons.people_alt_outlined, onTap: () => context.go('/patients')),
            _ActionCard(title: 'Ver Agenda', icon: Icons.calendar_month_outlined, onTap: () => context.go('/calendar')),
            _ActionCard(title: 'Nuevo Paciente', icon: Icons.person_add_alt_1_outlined, onTap: () => context.go('/patients/add')),
            _ActionCard(title: 'Nueva Cita', icon: Icons.event_available_outlined, onTap: () => context.go('/calendar/add')),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({required this.title, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 12),
            Text(value, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
            Text(title, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionCard({required this.title, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [Icon(icon, size: 28), const SizedBox(height: 8), Text(title)],
          ),
        ),
      ),
    );
  }
}
