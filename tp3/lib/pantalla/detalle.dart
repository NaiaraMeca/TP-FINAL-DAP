import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tp3/entities/elemento.dart';
import 'package:tp3/providers/providers.dart';

class DetallePage extends ConsumerWidget {
  final Elemento elementoSeleccionado;

  const DetallePage({super.key, required this.elementoSeleccionado});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listaActualizada = ref.watch(elementosProvider);
    final el = listaActualizada.firstWhere(
      (e) => e.id == elementoSeleccionado.id,
      orElse: () => elementoSeleccionado,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(el.titulo),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => context.push('/formulario', extra: el),
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              ref.read(elementosProvider.notifier).eliminar(el.id);
              context.pop();
            },
          )
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Image.network(el.imagen, width: double.infinity, height: 300, fit: BoxFit.cover),
            const SizedBox(height: 20),
            Text(el.titulo, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            Text('Creador: ${el.creador} | Año: ${el.anio}', style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(el.descripcion, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }
}