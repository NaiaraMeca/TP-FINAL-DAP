import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tp3/entities/user.dart';
import 'package:tp3/providers/providers.dart';

class RegistroPage extends ConsumerStatefulWidget {
  const RegistroPage({super.key});

  @override
  ConsumerState<RegistroPage> createState() => _RegistroPageState();
}

class _RegistroPageState extends ConsumerState<RegistroPage> {
  final nomCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confPassCtrl = TextEditingController();

  @override
  void dispose() {
    nomCtrl.dispose();
    emailCtrl.dispose();
    passCtrl.dispose();
    confPassCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(width: 300, child: TextField(controller: nomCtrl, decoration: const InputDecoration(hintText: 'Nombre'))),
            const SizedBox(height: 10),
            SizedBox(width: 300, child: TextField(controller: emailCtrl, decoration: const InputDecoration(hintText: 'Email'))),
            const SizedBox(height: 10),
            SizedBox(width: 300, child: TextField(controller: passCtrl, obscureText: true, decoration: const InputDecoration(hintText: 'Contraseña'))),
            const SizedBox(height: 10),
            SizedBox(width: 300, child: TextField(controller: confPassCtrl, obscureText: true, decoration: const InputDecoration(hintText: 'Confirmar Contraseña'))),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                if (nomCtrl.text.isEmpty || emailCtrl.text.trim().isEmpty) return;
                if (passCtrl.text != confPassCtrl.text) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Las contraseñas no coinciden')));
                  return;
                }
                final exito = ref.read(authProvider.notifier).registrar(
                  User(nombre: nomCtrl.text, email: emailCtrl.text.trim(), password: passCtrl.text)
                );
                if (exito) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registro exitoso')));
                  context.pop(); 
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('El email ya existe')));
                }
              },
              child: const Text("Registrarse"),
            ),
          ],
        ),
      ),
    );
  }
}