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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.elementoAEditar == null ? 'Nuevo Juego' : 'Editar Juego')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(controller: titCtrl, decoration: const InputDecoration(labelText: 'Título'), validator: (v) => v!.isEmpty ? 'Requerido' : null),
            TextFormField(controller: descCtrl, decoration: const InputDecoration(labelText: 'Descripción'), validator: (v) => v!.isEmpty ? 'Requerido' : null),
            TextFormField(controller: imgCtrl, decoration: const InputDecoration(labelText: 'URL Imagen'), validator: (v) => v!.isEmpty ? 'Requerido' : null),
            TextFormField(controller: creaCtrl, decoration: const InputDecoration(labelText: 'Creador'), validator: (v) => v!.isEmpty ? 'Requerido' : null),
            TextFormField(controller: anioCtrl, decoration: const InputDecoration(labelText: 'Año'), keyboardType: TextInputType.number, validator: (v) => v!.isEmpty ? 'Requerido' : null),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  final nuevoEl = Elemento(
                    id: widget.elementoAEditar?.id ?? DateTime.now().toString(),
                    titulo: titCtrl.text,
                    descripcion: descCtrl.text,
                    imagen: imgCtrl.text,
                    creador: creaCtrl.text,
                    anio: int.parse(anioCtrl.text),
                  );

                  if (widget.elementoAEditar == null) {
                    ref.read(elementosProvider.notifier).agregar(nuevoEl);
                  } else {
                    ref.read(elementosProvider.notifier).modificar(nuevoEl);
                  }
                  context.pop();
                }
              },
              child: const Text('Guardar'),
            )
          ],
        ),
      ),
    );
  }
}