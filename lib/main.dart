// main.dart
import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/add_usuario_pages.dart'; // Corregí la ruta si están en el mismo nivel que 'pages'
import 'pages/edit_usuario_pages.dart'; // Corregí la ruta
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

// La importación de 'firebase_service.dart' y 'firebase_options.dart' NO es necesaria si solo se usa en main.dart
// import '../services/firebase_service.dart'; // No se necesita aquí

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Asegúrate de que 'firebase_options.dart' y 'DefaultFirebaseOptions' estén bien configurados.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestión de Usuarios',
      debugShowCheckedModeBanner: false,
      theme: ThemeData( // 💖 Agrega un tema para los colores globales
        primaryColor: Colors.pink.shade700,
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.pink,
        ).copyWith(
          secondary: Colors.pinkAccent,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const Home(),
        '/add': (context) => const AddUsuarioPage(),
        '/edit': (context) => const EditUsuarioPage(),
      },
    );
  }
}