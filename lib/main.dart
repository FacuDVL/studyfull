// Importa las herramientas básicas de Flutter para la interfaz.
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
// ¡Importa este archivo! Contiene las opciones de Firebase para cada plataforma.
import 'firebase_options.dart'; // Asegúrate de que esta ruta sea correcta

// Trae la pantalla de login desde otro archivo.
import 'login_screen.dart';

// Función principal, lo primero que se ejecuta.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Asegura que Flutter esté inicializado

  // Inicializa Firebase usando las opciones específicas de la plataforma actual.
  // Ahora tu aplicación sabe cómo conectarse a Firebase en Android, iOS y Web.
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, 
    //aca le decimos que use la configuracion de la plataforma que esta corriendo
  );

  runApp(const MyApp());
}

// Mi widget principal, que no cambia de estado.
class MyApp extends StatelessWidget {
  // Constructor para mi MyApp.
  const MyApp({super.key});

  // Aquí defino cómo se ve mi aplicación.
  @override
  Widget build(BuildContext context) {
    // Es una app Material Design.
    return MaterialApp(//el MaterialApp se usa solo en el main, es lo visual
      // Título de la app para el sistema.
      title: 'Flutter Demo',
      // Define el tema de colores.
      theme: ThemeData(
        // Genera colores a partir de un morado intenso.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // La primera pantalla que se muestra es mi LoginScreen.
      // Asegúrate de que LoginScreen esté correctamente definida y no cause otros errores.
      home: LoginScreen(),
    );
  }
}
