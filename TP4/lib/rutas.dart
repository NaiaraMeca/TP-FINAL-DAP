import 'package:go_router/go_router.dart';
import 'package:tp3/pantalla/home.dart';
import 'package:tp3/pantalla/login.dart';
import 'package:tp3/pantalla/detalle.dart';
import 'package:tp3/pantalla/registro.dart';
import 'package:tp3/pantalla/Form.dart';
import 'package:tp3/entities/elemento.dart';

final rutaGen = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login', 
      builder: (context, state) => const LoginPage()
    ),
    GoRoute(
      path: '/registro', 
      builder: (context, state) => const RegistroPage()
    ),
    GoRoute(
      path: '/home', 
      builder: (context, state) => const HomePage()
    ),
    GoRoute(
      path: '/detalle',
      builder: (context, state) => DetallePage(
        elementoSeleccionado: state.extra as Elemento,
      ),
    ),
    GoRoute(
      path: '/formulario',
      builder: (context, state) => FormularioPage(
        elementoAEditar: state.extra as Elemento?,
      ),
    )
  ],
);