import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tp3/entities/elemento.dart';
import 'package:tp3/providers/providers.dart';

class FormularioPage extends ConsumerStatefulWidget {
  final Elemento? elementoAEditar;

  const FormularioPage({super.key, this.elementoAEditar});

  @override
  ConsumerState<FormularioPage> createState() => _FormularioPageState();
}

class _FormularioPageState extends ConsumerState<FormularioPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController titCtrl, descCtrl, imgCtrl, creaCtrl, anioCtrl;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    titCtrl = TextEditingController(text: widget.elementoAEditar?.titulo ?? '');
    descCtrl = TextEditingController(text: widget.elementoAEditar?.descripcion ?? '');
    imgCtrl = TextEditingController(text: widget.elementoAEditar?.imagen ?? '');
    creaCtrl = TextEditingController(text: widget.elementoAEditar?.creador ?? '');
    anioCtrl = TextEditingController(text: widget.elementoAEditar?.anio.toString() ?? '');
  }

  @override
  void dispose() {
    titCtrl.dispose();
    descCtrl.dispose();
    imgCtrl.dispose();
    creaCtrl.dispose();
    anioCtrl.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _guardando = true);
    final nuevoEl = Elemento(
      id: widget.elementoAEditar?.id ?? '',
      titulo: titCtrl.text.trim(),
      descripcion: descCtrl.text.trim(),
      imagen: imgCtrl.text.trim(),
      creador: creaCtrl.text.trim(),
      anio: int.parse(anioCtrl.text.trim()),
    );

    try {
      if (widget.elementoAEditar == null) {
        await ref.read(elementosProvider.notifier).agregar(nuevoEl);
      } else {
        await ref.read(elementosProvider.notifier).modificar(nuevoEl);
      }

      if (mounted) {
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al guardar: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _guardando = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.elementoAEditar == null ? 'Nuevo Juego' : 'Editar Juego'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: titCtrl,
              decoration: const InputDecoration(labelText: 'Título'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Requerido' : null,
            ),
            TextFormField(
              controller: descCtrl,
              decoration: const InputDecoration(labelText: 'Descripción'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Requerido' : null,
            ),
            TextFormField(
              controller: imgCtrl,
              decoration: const InputDecoration(labelText: 'URL Imagen'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Requerido' : null,
            ),
            TextFormField(
              controller: creaCtrl,
              decoration: const InputDecoration(labelText: 'Creador'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Requerido' : null,
            ),
            TextFormField(
              controller: anioCtrl,
              decoration: const InputDecoration(labelText: 'Año'),
              keyboardType: TextInputType.number,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Requerido';
                if (int.tryParse(v.trim()) == null) return 'Ingrese un año válido';
                return null;
              },
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _guardando ? null : _guardar,
              child: _guardando
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }
}