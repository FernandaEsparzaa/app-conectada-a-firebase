
import 'package:flutter/material.dart';

import '../services/firebase_service.dart'; 

class EditUsuarioPage extends StatefulWidget {
  const EditUsuarioPage({super.key});

  @override
  State<EditUsuarioPage> createState() => _EditUsuarioPageState();
}

class _EditUsuarioPageState extends State<EditUsuarioPage> {
  final FirebaseService _firebaseService = FirebaseService(); 
  final TextEditingController nombreCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController nocuentaCtrl = TextEditingController();
  late String uid;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (args != null) {
      uid = args['uid'] as String;
      nombreCtrl.text = args['nombre'] as String;
      emailCtrl.text = args['email'] as String;
      nocuentaCtrl.text = args['nocuenta'] as String;
    }
  }

  Future<void> _editarUsuario() async {
    try {
      // ➡️ Usar el servicio centralizado para la operación
      await _firebaseService.editUsuario(
        uid,
        nombreCtrl.text,
        emailCtrl.text,
        nocuentaCtrl.text,
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al editar usuario: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🎨 Tono rosa más claro
      backgroundColor: const Color(0xFFFCE4EC),
      appBar: AppBar(
        title: const Text('Editar Usuario'),
        backgroundColor: Colors.pink.shade300,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nombreCtrl,
              decoration: InputDecoration(labelText: 'Nombre', labelStyle: TextStyle(color: Colors.pink.shade700)),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: emailCtrl,
              decoration: InputDecoration(labelText: 'Email', labelStyle: TextStyle(color: Colors.pink.shade700)),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: nocuentaCtrl,
              decoration: InputDecoration(labelText: 'No. Cuenta', labelStyle: TextStyle(color: Colors.pink.shade700)),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _editarUsuario,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink.shade700,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 45),
              ),
              child: const Text('Actualizar'),
            ),
          ],
        ),
      ),
    );
  }
}
