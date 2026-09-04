import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tp3/providers/providers.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final elementos = ref.watch(elementosProvider);
    final user = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text("Hola, ${user?.nombre ?? ''}"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              ref.read(authProvider.notifier).logout();
              context.go('/login');
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: elementos.length,
        itemBuilder: (context, index) {
          final el = elementos[index];
          return ListTile(
            leading: Image.network(el.imagen, width: 60, height: 60, fit: BoxFit.cover),
            title: Text(el.titulo),
            subtitle: Text('Lanzamiento: ${el.anio}'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => context.push('/detalle', extra: el),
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