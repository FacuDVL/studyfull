// Importa las herramientas básicas de Flutter para la interfaz.
import 'package:flutter/material.dart';
// Trae la pantalla del Pomodoro.
import 'pomodoro.dart';
// Trae la pantalla de Notas.
import 'notas.dart';
// Trae la pantalla de Materias.
import 'materias.dart';
// Trae la pantalla del Calendario.
import 'calendar.dart';

// Mi widget principal para la pantalla de inicio (menú), no tiene estado.
class HomeScreen extends StatelessWidget {
  // Constructor para HomeScreen.
  const HomeScreen({super.key});

  // Aquí defino cómo se ve mi pantalla.
  @override
  Widget build(BuildContext context) {
    // Uso un 'Scaffold' para la estructura básica (barra superior, cuerpo, etc.).
    return Scaffold(
      // Fondo de la pantalla en un azul claro.
      backgroundColor: const Color(0xFF80BFFF),
      // La barra superior de la app.
      appBar: AppBar(
        // **Título de la barra: "Book - Menú Principal"**
        title: const Text('MENU'),
        // Color de la barra, un azul oscuro.
        backgroundColor: const Color(0xFF1565C0),
      ),
      // El contenido principal de la pantalla, centrado.
      body: Center(
        // Permite que el contenido se desplace si es muy largo.
        child: SingleChildScrollView(
          // Organiza los elementos en una columna vertical.
          child: Column(
            // Centra los elementos verticalmente.
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Contenedor para el título "CATEGORIA".
              Container(
                // Espaciado interno.
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                // Margen inferior para separarlo de los botones.
                margin: const EdgeInsets.only(bottom: 30),
                // Decoración del contenedor (fondo blanco y bordes redondeados).
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                // El texto del título.
                child: const Text(
                  'CATEGORIA',
                  // Estilo del texto (tamaño, negrita, color).
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),

              // Botón Calendario
              ElevatedButton(
                // Lo que pasa al presionar el botón: navega a la pantalla de Calendario.
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CalendarioScreen()),
                  );
                },
                // Estilo del botón.
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  minimumSize: const Size(200, 50),
                  foregroundColor: Colors.white,
                ),
                // El texto que se muestra en el botón.
                child: const Text('Calendario'),
              ),

              // Espacio vertical entre botones.
              const SizedBox(height: 20),

              // Botón Pomodoro
              ElevatedButton(
                // Navega a la pantalla de Pomodoro.
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const PomodoroPage()),
                  );
                },
                // Mismo estilo que el anterior.
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  minimumSize: const Size(200, 50),
                  foregroundColor: Colors.white,
                ),
                // Texto del botón.
                child: const Text('Pomodoro'),
              ),

              // Espacio vertical.
              const SizedBox(height: 20),

              // Botón Notas
              ElevatedButton(
                // Navega a la pantalla de Notas.
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const NotesPage()),
                  );
                },
                // Mismo estilo.
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  minimumSize: const Size(200, 50),
                  foregroundColor: Colors.white,
                ),
                // Texto del botón.
                child: const Text('Notas'),
              ),

              // Espacio vertical.
              const SizedBox(height: 20),

              // Botón Materias
              ElevatedButton(
                // Navega a la pantalla de Materias.
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const MateriasScreen()),
                  );
                },
                // Mismo estilo.
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  minimumSize: const Size(200, 50),
                  foregroundColor: Colors.white,
                ),
                // Texto del botón.
                child: const Text('Materias'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}