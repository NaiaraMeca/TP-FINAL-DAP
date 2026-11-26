import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tp3/providers/providers.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final elementosAsync = ref.watch(elementosStreamProvider);
    final user = ref.watch(authStateProvider).when(
          data: (u) => u,
          loading: () => null,
          error: (_, __) => null,
        );

    return Scaffold(
      appBar: AppBar(
        title: Text('Hola, ${user?.nombre ?? ''}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ref.read(authProvider.notifier).logout();
            },
          ),
        ],
      ),
      body: elementosAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error al cargar: $err')),
        data: (elementos) {
          if (elementos.isEmpty) {
            return const Center(child: Text('No hay elementos cargados'));
          }
          return ListView.builder(
            itemCount: elementos.length,
            itemBuilder: (context, index) {
              final el = elementos[index];
              return ListTile(
                leading: Image.network(
                  el.imagen,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.videogame_asset, size: 40),
                ),
                title: Text(el.titulo),
                subtitle: Text('Creador: ${el.creador} | Año: ${el.anio}'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () => context.push('/detalle', extra: el),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/formulario'),
        child: const Icon(Icons.add),
      ),
    );
  }
}