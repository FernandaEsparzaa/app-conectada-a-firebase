
import 'package:flutter/material.dart';

import '../services/firebase_service.dart'; 

class AddUsuarioPage extends StatefulWidget {
  const AddUsuarioPage({super.key});

  @override
  State<AddUsuarioPage> createState() => _AddUsuarioPageState();
}

class _AddUsuarioPageState extends State<AddUsuarioPage> {
  final FirebaseService _firebaseService = FirebaseService(); 
  final TextEditingController nombreCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController nocuentaCtrl = TextEditingController();

  Future<void> _agregarUsuario() async {
    if (nombreCtrl.text.isEmpty ||
        emailCtrl.text.isEmpty ||
        nocuentaCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, llena todos los campos')),
      );
      return;
    }

    try {
   
      await _firebaseService.addUsuario(
        nombreCtrl.text,
        emailCtrl.text,
        nocuentaCtrl.text,
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al agregar usuario: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: const Color(0xFFFCE4EC), // Rosa muy claro (Similar al F8ECF8)
      appBar: AppBar(
        title: const Text('Agregar Usuario'),
        backgroundColor: Colors.pink.shade300, // Tono rosa medio
        foregroundColor: Colors.white, // Color del icono y título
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
              onPressed: _agregarUsuario,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink.shade700, // Tono rosa oscuro
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 45),
              ),
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }
}
