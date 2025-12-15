import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:psitech_peru/data/local/app_database.dart'; // <-- IMPORT CRÍTICO
import 'package:psitech_peru/di/injection_container.dart';
import '../bloc/search_bloc.dart'; // <-- IMPORT CRÍTICO

class GlobalSearchScreen extends StatelessWidget {
  const GlobalSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SearchBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Búsqueda Global'),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Buscar pacientes, tests...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (query) {
                  context.read<SearchBloc>().add(SearchQueryChanged(query));
                },
              ),
            ),
            Expanded(
              child: BlocBuilder<SearchBloc, SearchState>(
                builder: (context, state) {
                  if (state is SearchInitial) {
                    return const Center(child: Text('Escribe para empezar a buscar.'));
                  }
                  if (state is SearchLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is SearchError) {
                    return Center(child: Text('Error: ${state.message}'));
                  }
                  if (state is SearchLoaded) {
                    if (state.isEmpty) {
                      return const Center(child: Text('No se encontraron resultados.'));
                    }
                    return _buildResultsList(context, state);
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultsList(BuildContext context, SearchLoaded state) {
    // Combinar las listas en una sola lista de tipo Object
    final combinedList = [ ...state.patients, ...state.tests];

    return ListView.builder(
      itemCount: combinedList.length,
      itemBuilder: (context, index) {
        final item = combinedList[index];
        if (item is Patient) {
          return ListTile(
            leading: const Icon(Icons.person),
            title: Text('${item.firstName} ${item.lastName}'),
            subtitle: const Text('Paciente'),
            onTap: () => context.go('/patients/${item.id}'),
          );
        } else if (item is TestResult) {
          return ListTile(
            leading: const Icon(Icons.description),
            title: Text(item.testName),
            subtitle: Text('Test - Puntaje: ${item.score}'),
            onTap: () => context.go('/tests/${item.id}'),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
