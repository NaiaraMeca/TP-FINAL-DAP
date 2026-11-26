import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:tp3/entities/elemento.dart';
import 'package:tp3/pantalla/Form.dart';
import 'package:tp3/pantalla/detalle.dart';
import 'package:tp3/pantalla/home.dart';
import 'package:tp3/pantalla/login.dart';
import 'package:tp3/pantalla/registro.dart';
import 'package:tp3/providers/providers.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = ValueNotifier<int>(0);

  ref.listen(authStateProvider, (_, __) {
    refreshNotifier.value++;
  });

  ref.onDispose(refreshNotifier.dispose);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final authAsync = ref.read(authStateProvider);
      final ubicacion = state.matchedLocation;

      if (authAsync.isLoading) {
        return ubicacion == '/splash' ? null : '/splash';
      }

      final estaLogueado = authAsync.when(
        data: (user) => user != null,
        loading: () => false,
        error: (_, __) => false,
      );

      final enAuth = ubicacion == '/login' || ubicacion == '/registro';

      if (!estaLogueado) {
        return enAuth ? null : '/login';
      }

      if (estaLogueado && (enAuth || ubicacion == '/splash')) {
        return '/home';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/registro',
        builder: (context, state) => const RegistroPage(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/detalle',
        builder: (context, state) {
          final el = state.extra;
          if (el is! Elemento) return const HomePage();
          return DetallePage(elementoSeleccionado: el);
        },
      ),
      GoRoute(
        path: '/formulario',
        builder: (context, state) => FormularioPage(
          elementoAEditar: state.extra as Elemento?,
        ),
      ),
    ],
  );
});