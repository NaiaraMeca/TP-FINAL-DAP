import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tp3/entities/elemento.dart';
import 'package:tp3/entities/user.dart';

//AUTENTI

class AuthNotifier extends Notifier<User?> {
  final List<User> _usuariosRegistrados = [
    const User(nombre: 'Admin', email: 'admin@mail.com', password: '123')
  ];

  @override
  User? build() => null; // SIN USUARIO

  bool registrar(User nuevoUser) {
    if (_usuariosRegistrados.any((u) => u.email == nuevoUser.email)) return false;
    _usuariosRegistrados.add(nuevoUser);
    state = nuevoUser;
    return true;
  }

  bool login(String email, String password) {
    for (var u in _usuariosRegistrados) {
      if (u.email == email && u.password == password) {
        state = u;
        return true;
      }
    }
    return false;
  }

  void logout() {
    state = null;
  }
}

final authProvider = NotifierProvider<AuthNotifier, User?>(() {
  return AuthNotifier();
});

class ElementosNotifier extends Notifier<List<Elemento>> {
  @override
  List<Elemento> build() {
    // LISTA
    return [
      const Elemento( //JUEGO
        id: '1', 
        titulo: 'Adopt Me', 
        descripcion: 'Juego de rol y mascotas.', 
        imagen: 'https://static.wikia.nocookie.net/adoptme/images/8/8d/Evento_de_Halloween_%282020%29.png/revision/latest?cb=20250302142024&path-prefix=es', 
        creador: 'Uplift Games', 
        anio: 2017
      ),
    ];
  }

  // ALTA
  void agregar(Elemento e) {
    state = [...state, e];
  }
  
  // MODI
  void modificar(Elemento editado) {
    state = [
      for (final e in state) 
        if (e.id == editado.id) editado else e
    ];
  }
  
  // BAAAAAKAAAAAAAAAAAAAAAAAAAAAAA
  void eliminar(String id) {
    state = state.where((e) => e.id != id).toList();
  }
}

final elementosProvider = NotifierProvider<ElementosNotifier, List<Elemento>>(() {
  return ElementosNotifier();
});