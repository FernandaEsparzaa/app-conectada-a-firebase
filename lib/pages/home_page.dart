// home_page.dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firebase_service.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final FirebaseService _firebaseService = FirebaseService(); // Instancia del servicio

  // Función para mostrar el diálogo de confirmación de eliminación
  void _confirmarEliminar(BuildContext context, String uid) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Confirmar Eliminación"),
          content: const Text("¿Estás seguro de que deseas eliminar este usuario?"),
          actions: <Widget>[
            TextButton(
              child: Text("Cancelar", style: TextStyle(color: Colors.pink.shade700)),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink.shade700,
                foregroundColor: Colors.white,
              ),
              child: const Text("Eliminar"),
              onPressed: () async {
                await _firebaseService.deleteUsuario(uid);
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Usuario eliminado correctamente')),
                );
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🎨 Tono rosa más claro
      backgroundColor: const Color(0xFFFCE4EC), 
      appBar: AppBar(
        title: const Text('Lista de Usuarios'),
        backgroundColor: Colors.pink.shade300, // Tono rosa medio
        foregroundColor: Colors.white,
      ),
      // ➡️ Usar el Stream del servicio
      body: StreamBuilder(
        stream: _firebaseService.getUsuariosStream(),
        builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: Colors.pink.shade700));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No hay usuarios registrados.'));
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              // ⚠️ Usar DocumentSnapshot en lugar de var
              DocumentSnapshot usuario = docs[index];
              Map<String, dynamic> data = usuario.data() as Map<String, dynamic>;
              
              // 🔑 Extraer todos los datos para pasarlos a la página de edición
              String uid = usuario.id;
              String nombre = data['nombre'] ?? 'Sin nombre';
              String email = data['email'] ?? 'Sin email';
              String nocuenta = data['nocuenta'] ?? 'Sin cuenta';

              return Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.pink.shade100,
                    child: Text(
                      nombre.isNotEmpty ? nombre[0].toUpperCase() : '?',
                      style: TextStyle(color: Colors.pink.shade700, fontWeight: FontWeight.bold),
                    ),
                  ),
                  title: Text(nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('Email: $email\nNo. Cuenta: $nocuenta'),
                  isThreeLine: true,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ✏️ Botón para Editar
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.pink.shade500),
                        onPressed: () {
                          // Navegar a la página de edición y pasar los datos
                          Navigator.pushNamed(
                            context,
                            '/edit',
                            arguments: {
                              'uid': uid,
                              'nombre': nombre,
                              'email': email,
                              'nocuenta': nocuenta,
                            },
                          );
                        },
                      ),
                      // 🗑️ Botón para Eliminar
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _confirmarEliminar(context, uid),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),

      // ➕ Botón flotante para agregar usuario
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink.shade700, // Tono rosa oscuro
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.pushNamed(context, '/add');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}