import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tp3/providers/providers.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Bienvenido", style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            SizedBox(width: 300, child: TextField(controller: emailCtrl, decoration: const InputDecoration(hintText: 'Email'))),
            const SizedBox(height: 20),
            SizedBox(width: 300, child: TextField(controller: passCtrl, obscureText: true, decoration: const InputDecoration(hintText: 'Contraseña'))),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                final exito = ref.read(authProvider.notifier).login(emailCtrl.text.trim(), passCtrl.text);
                if (exito) {
                  context.go('/home');
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Credenciales incorrectas')));
                }
              },
              child: const Text("Iniciar Sesión"),
            ),
            TextButton(
              onPressed: () => context.push('/registro'),
              child: const Text("Crear cuenta nueva"),
            )
          ],
        ),
      ),
    );
  }
}