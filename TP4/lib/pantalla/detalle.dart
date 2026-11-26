import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tp3/entities/elemento.dart';
import 'package:tp3/providers/providers.dart';

class DetallePage extends ConsumerWidget {
  final Elemento elementoSeleccionado;

  const DetallePage({super.key, required this.elementoSeleccionado});

  Future<void> _confirmarEliminacion(
    BuildContext context,
    WidgetRef ref,
    Elemento el,
  ) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar elemento'),
        content: Text('¿Seguro que querés eliminar "${el.titulo}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    try {
      await ref.read(elementosProvider.notifier).eliminar(el.id);
      if (context.mounted) context.pop();
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al eliminar: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listaActualizada = ref.watch(elementosStreamProvider).when(
          data: (lista) => lista,
          loading: () => <Elemento>[],
          error: (_, __) => <Elemento>[],
        );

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
            onPressed: () => _confirmarEliminacion(context, ref, el),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              el.imagen,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox(
                height: 300,
                child: Center(child: Icon(Icons.broken_image, size: 60)),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                el.titulo,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Creador: ${el.creador} | Año: ${el.anio}',
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(el.descripcion, textAlign: TextAlign.center),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}