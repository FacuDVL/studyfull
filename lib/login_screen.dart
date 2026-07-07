// Importa las herramientas básicas de Flutter.
import 'package:flutter/material.dart';
// Trae la pantalla principal 'HomeScreen' para navegar a ella.
import 'home.dart';

// Este es mi widget de la pantalla de login. Usa 'StatefulWidget'
// porque su contenido (como lo que escribo en los campos) puede cambiar.
class LoginScreen extends StatefulWidget {
  // Constructor para LoginScreen.
  const LoginScreen({super.key});//es un identificador, no es necesario

  // Crea el estado para este widget.
  @override
  _LoginScreenState createState() => _LoginScreenState();
  //es para ver el estado del widget y como se maneja
}

// Esta clase maneja el estado interno de mi LoginScreen.
class _LoginScreenState extends State<LoginScreen> {
  // Controlador para el campo de texto del usuario.
  final TextEditingController usuaController = TextEditingController();
  // Controlador para el campo de texto de la contraseña.
  final TextEditingController passwordController = TextEditingController();

  // Función que se ejecuta cuando intento iniciar sesión.
  void _login() {
    // Obtengo el texto de los campos de usuario y contraseña.
    String usuario = usuaController.text;
    String password = passwordController.text;

    // Verifico si el usuario es 'admin' y la contraseña es '1234'.
    if (usuario == 'admin' && password == '1234') {
      // Si son correctos, navego a la HomeScreen y reemplazo la pantalla actual.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } else {
      // Si no, muestro un mensaje de error.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Usuario o contraseña incorrectos')),
      );
    }
  }

  // Aquí defino cómo se ve mi pantalla de login.
  @override
  Widget build(BuildContext context) {
    // Uso un 'Scaffold' para la estructura de la pantalla.
    return Scaffold(
      // **Barra superior de la app.**
      appBar: AppBar(
        // **Título de la barra: "Book"**
        title: const Text('BOOK'),
        // **Color de la barra, azul oscuro (consistente con otras pantallas).**
        backgroundColor: const Color(0xFF1565C0),
      ),
      // **Fondo azul claro para la pantalla (consistente con otras pantallas).**
      backgroundColor: const Color(0xFF80BFFF),
      // Agrego un relleno alrededor de todo el contenido.
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        // Organizo los elementos en una columna vertical.
        child: Column(
          // Centra los elementos verticalmente.
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // El título "Ingresar".
            const Text(
              'Ingresar',
              // Estilo para el título.
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white, // Texto blanco.
              ),
            ),
            // Espacio vertical.
            const SizedBox(height: 40),

            // Mi campo para el usuario.
            TextField(
              // Vinculo este campo al controlador.
              controller: usuaController,
              // Diseño del campo.
              decoration: InputDecoration(
                hintText: 'Usuario', // Texto de pista: "Usuario" (sin cambios).
                filled: true, // Relleno de fondo.
                fillColor: Colors.white, // Color de relleno.
                border: OutlineInputBorder( // Borde redondeado.
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            // Espacio vertical.
            const SizedBox(height: 20),

            // Mi campo para la contraseña.
            TextField(
              // Vinculo este campo al controlador.
              controller: passwordController,
              obscureText: true, // Oculta el texto (puntos para contraseña).
              // Diseño del campo.
              decoration: InputDecoration(
                hintText: 'Contraseña', // Texto de pista.
                filled: true, // Relleno de fondo.
                fillColor: Colors.white, // Color de relleno.
                border: OutlineInputBorder( // Borde redondeado.
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            // Espacio vertical.
            const SizedBox(height: 30),

            // Mi botón de "Ingresar".
            ElevatedButton(
              onPressed: _login, // Llama a mi función _login al presionar.
              // Estilo del botón.
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1565C0), // Fondo azul oscuro (consistente).
                foregroundColor: Colors.white, // Texto blanco.
                minimumSize: const Size(double.infinity, 50), // Ocupa todo el ancho disponible.
                shape: RoundedRectangleBorder( // Borde redondeado.
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('Ingresar'), // Texto del botón.
            ),
          ],
        ),
      ),
    );
  }
}