import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // 🔹 Obtener todos los usuarios (Usado por home_page para la lista estática)
  Future<List<Map<String, dynamic>>> getUsuarios() async {
    List<Map<String, dynamic>> usuarios = [];
    QuerySnapshot queryUsuarios = await _db.collection('usuarios').get();

    for (var documento in queryUsuarios.docs) {
      final data = documento.data() as Map<String, dynamic>;
      final usuario = {
        // Asegúrate de que los campos coincidan con la DB (nocuenta, email, nombre)
        "uid": documento.id, 
        "nombre": data['nombre'] ?? '',
        "email": data['email'] ?? '',
        "nocuenta": data['nocuenta'] ?? '',
      };
      usuarios.add(usuario);
    }
    return usuarios;
  }

  // 🔹 Obtener Stream (Necesario para que home_page se actualice en tiempo real)
  Stream<QuerySnapshot> getUsuariosStream() {
    return _db.collection('usuarios').snapshots();
  }

  // 🔹 Agregar usuario
  Future<void> addUsuario(String nombre, String email, String nocuenta) async {
    await _db.collection('usuarios').add({
      "nombre": nombre,
      "email": email,
      "nocuenta": nocuenta,
    });
  }

  // 🔹 Editar usuario
  Future<void> editUsuario(String uid, String nombre, String email, String nocuenta) async {
    await _db.collection('usuarios').doc(uid).update({
      "nombre": nombre,
      "email": email,
      "nocuenta": nocuenta,
    });
  }

  // 🔹 Eliminar usuario
  Future<void> deleteUsuario(String uid) async {
    await _db.collection('usuarios').doc(uid).delete();
  }
}