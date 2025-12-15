import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:psitech_peru/data/local/app_database.dart';
import 'package:psitech_peru/di/injection_container.dart';
import '../bloc/colleague_bloc.dart';

class ColleaguesScreen extends StatelessWidget {
  const ColleaguesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ColleagueBloc>()..add(LoadColleagues()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Colegas')),
        body: BlocConsumer<ColleagueBloc, ColleagueState>(
          listener: (context, state) {
            if (state is ColleagueError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message), backgroundColor: Colors.red),
              );
            } else if (state is ColleagueSuccess) {
              // Opcional: mostrar un SnackBar para otras operaciones exitosas
            }
          },
          builder: (context, state) {
            if (state is ColleagueLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ColleagueLoaded) {
              return _buildColleagueList(context, state.colleagues);
            }
            return const Center(child: Text('Cargando colegas...'));
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.go('/colleagues/add'),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget _buildColleagueList(BuildContext context, List<Colleague> colleagues) {
    if (colleagues.isEmpty) {
      return const Center(child: Text('No hay colegas registrados.'));
    }
    return ListView.builder(
      itemCount: colleagues.length,
      itemBuilder: (context, index) {
        final colleague = colleagues[index];
        return ListTile(
          title: Text(colleague.fullName),
          subtitle: Text(colleague.specialty ?? 'Sin especialidad'),
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: () {
              context.read<ColleagueBloc>().add(DeleteColleague(colleague.id));
            },
          ),
          onTap: () => context.go('/colleagues/${colleague.id}/edit', extra: colleague),
        );
      },
    );
  }
}
