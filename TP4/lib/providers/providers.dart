import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tp3/entities/elemento.dart';
import 'package:tp3/entities/user.dart';

// --- AUTENTICACIÓN ---

final authStateProvider = StreamProvider<User?>((ref) {
  return fb.FirebaseAuth.instance.userChanges().map((fbUser) {
    if (fbUser == null) return null;
    final nombre = fbUser.displayName;
    return User(
      uid: fbUser.uid,
      nombre: (nombre != null && nombre.isNotEmpty) ? nombre : 'Usuario',
      email: fbUser.email ?? '',
    );
  });
});

class AuthNotifier extends Notifier<void> {
  @override
  void build() {}

  Future<String?> registrar({
    required String nombre,
    required String email,
    required String password,
  }) async {
    try {
      final cred = await fb.FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await cred.user?.updateDisplayName(nombre);
      await cred.user?.reload();
      return null;
    } on fb.FirebaseAuthException catch (e) {
      return _mensajeAuth(e.code);
    } catch (_) {
      return 'Ocurrió un error al registrar el usuario';
    }
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      await fb.FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null;
    } on fb.FirebaseAuthException catch (e) {
      return _mensajeAuth(e.code);
    } catch (_) {
      return 'Ocurrió un error al iniciar sesión';
    }
  }

  Future<void> logout() async {
    await fb.FirebaseAuth.instance.signOut();
  }

  String _mensajeAuth(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'El email ya está registrado';
      case 'invalid-email':
        return 'El formato del email no es válido';
      case 'weak-password':
        return 'La contraseña es muy débil (mínimo 6 caracteres)';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email o contraseña incorrectos';
      default:
        return 'Error de autenticación ($code)';
    }
  }
}

final authProvider = NotifierProvider<AuthNotifier, void>(AuthNotifier.new);

// --- ELEMENTOS (CLOUD FIRESTORE) ---

final elementosStreamProvider = StreamProvider<List<Elemento>>((ref) {
  final authUser = ref.watch(authStateProvider).when(
        data: (user) => user,
        loading: () => null,
        error: (_, __) => null,
      );
  if (authUser == null) return Stream.value(<Elemento>[]);

  return FirebaseFirestore.instance
      .collection('elementos')
      .snapshots()
      .map((snapshot) {
    return snapshot.docs
        .map((doc) => Elemento.fromMap(doc.id, doc.data()))
        .toList();
  });
});

class ElementosNotifier extends Notifier<void> {
  @override
  void build() {}

  Future<void> agregar(Elemento e) async {
    await FirebaseFirestore.instance.collection('elementos').add(e.toMap());
  }

  Future<void> modificar(Elemento editado) async {
    await FirebaseFirestore.instance
        .collection('elementos')
        .doc(editado.id)
        .update(editado.toMap());
  }

  Future<void> eliminar(String id) async {
    await FirebaseFirestore.instance
        .collection('elementos')
        .doc(id)
        .delete();
  }
}

final elementosProvider =
    NotifierProvider<ElementosNotifier, void>(ElementosNotifier.new);