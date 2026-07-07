// Importa las herramientas básicas de Flutter.
import 'package:flutter/material.dart';
// Necesito esto para manejar el temporizador.
import 'dart:async';

// Mi widget principal de Pomodoro, usa 'StatefulWidget' porque el tiempo cambia.
class PomodoroPage extends StatefulWidget {
  // Constructor para PomodoroPage.
  const PomodoroPage({super.key});

  // Crea el estado para este widget.
  @override
  _PomodoroPageState createState() => _PomodoroPageState();
}

// Esta clase maneja el estado de mi temporizador Pomodoro.
class _PomodoroPageState extends State<PomodoroPage> {
  // 0 = Pomodoro, 1 = Descanso. Por defecto, empieza en Pomodoro.
  int _selectedMode = 0;
  // Tiempo restante en segundos. Inicio con el tiempo de Pomodoro (1 hora).
  int _remainingSeconds = 60 * 60;
  // Objeto para el temporizador, puede ser nulo.
  Timer? _timer;
  // Indica si el temporizador está corriendo.
  bool _isRunning = false;
  // Duraciones para Pomodoro y Descanso en segundos (1 hora y 20 minutos).
  final List<int> _durations = [60 * 60, 20 * 60];

  // Se llama una vez cuando el widget se inserta en el árbol.
  @override
  void initState() {
    super.initState();
    // Reinicia el temporizador al iniciar la pantalla.
    _resetTimer();
  }

  // Inicia el temporizador.
  void _startTimer() {
    // Si ya está corriendo, no hago nada.
    if (_isRunning) return;
    // Marco que está corriendo para actualizar la UI.
    setState(() => _isRunning = true);
    // Configuro el temporizador para que se ejecute cada segundo.
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      // Si quedan segundos, los decremento.
      if (_remainingSeconds > 0) {
        setState(() => _remainingSeconds--);
      } else {
        // Si el tiempo llega a cero, termino la sesión.
        _completeSession();
      }
    });
  }

  // Pausa el temporizador.
  void _pauseTimer() {
    // Cancelo el temporizador si existe.
    _timer?.cancel();
    // Marco que no está corriendo.
    setState(() => _isRunning = false);
  }

  // Reinicia el temporizador a su duración inicial según el modo.
  void _resetTimer() {
    // Cancelo cualquier temporizador activo.
    _timer?.cancel();
    setState(() {
      // Establezco los segundos restantes según el modo seleccionado.
      _remainingSeconds = _durations[_selectedMode];
      // Marco que no está corriendo.
      _isRunning = false;
    });
  }

  // Completa la sesión (cuando el tiempo llega a cero).
  void _completeSession() {
    _timer?.cancel();
    setState(() => _isRunning = false);
  }

  // Formatea los segundos a un string "MM:SS".
  String _formatTime(int seconds) {
    // Calcula los minutos.
    int minutes = seconds ~/ 60;
    // Calcula los segundos restantes.
    int secs = seconds % 60;
    // Devuelve el formato "MM:SS" con ceros a la izquierda si es necesario.
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  // Se llama cuando el widget es eliminado del árbol.
  @override
  void dispose() {
    // Me aseguro de cancelar el temporizador para evitar fugas de memoria.
    _timer?.cancel();
    super.dispose();
  }

  // Aquí defino cómo se ve mi pantalla de Pomodoro.
  @override
  Widget build(BuildContext context) {
    // Uso un 'Scaffold' para la estructura básica.
    return Scaffold(
      // Fondo azul claro.
      backgroundColor: const Color(0xFF80BFFF),
      // La barra superior de la app.
      appBar: AppBar(
        // Título de la barra.
        title: const Text('Pomodoro'),
        // Centra el título.
        centerTitle: true,
        // Color de la barra, azul oscuro.
        backgroundColor: const Color(0xFF1565C0),
      ),
      // El contenido principal, centrado.
      body: Center(
        // Organizo los elementos en una columna vertical.
        child: Column(
          // Centra los elementos verticalmente.
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Fila para los botones de selección de modo.
            Row(
              // Centra los botones horizontalmente.
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Botón para modo Pomodoro.
                _buildModeButton(0, 'Pomodoro'),
                // Espacio entre botones.
                const SizedBox(width: 20),
                // Botón para modo Descanso.
                _buildModeButton(1, 'Descanso'),
              ],
            ),
            // Espacio vertical.
            const SizedBox(height: 40),

            // Muestro el tiempo restante formateado.
            Text(
              _formatTime(_remainingSeconds),
              // Estilo del texto del temporizador.
              style: const TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            // Espacio vertical.
            const SizedBox(height: 20),

            // Mensaje que cambia según el modo.
            Text(
              _selectedMode == 0 ? 'Tiempo para estudiar!' : 'Take a short break',
              // Estilo del mensaje.
              style: const TextStyle(
                fontSize: 24,
                color: Colors.white,
              ),
            ),
            // Espacio vertical.
            const SizedBox(height: 40),

            // Botón START / PAUSE
            ElevatedButton(
              onPressed: () {
                if (!_isRunning) {
                  _startTimer();
                } else {
                  _pauseTimer();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1565C0),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                foregroundColor: Colors.white,
              ),
              child: Text(
                _isRunning ? 'PAUSA' : 'EMPEZAR',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Botón Reiniciar
            // Ahora es un ElevatedButton para que tenga el mismo diseño.
            if (_isRunning || _remainingSeconds != _durations[_selectedMode])
              ElevatedButton( // Cambié de TextButton a ElevatedButton
                onPressed: _resetTimer, // Llama a la función de reinicio.
                style: ElevatedButton.styleFrom( // Aplico el estilo similar al otro botón
                  backgroundColor: const Color(0xFF1565C0), // Mismo azul oscuro
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  foregroundColor: Colors.white, // Texto blanco
                ),
                child: const Text(
                  'Reiniciar',
                  style: TextStyle(
                    fontSize: 20, // Aumento el tamaño de la fuente para que coincida.
                    fontWeight: FontWeight.bold, // Negrita para que coincida.
                    // Ya no necesito 'decoration: TextDecoration.underline' si es un ElevatedButton.
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Función privada para construir los botones de modo (Pomodoro/Descanso).
  Widget _buildModeButton(int mode, String text) {
    // Verdadero si este botón es el modo seleccionado actualmente.
    bool isSelected = _selectedMode == mode;
    return ElevatedButton(
      // Al presionar, si no está seleccionado, cambio el modo y reinicio el temporizador.
      onPressed: () {
        if (!isSelected) {
          setState(() {
            _selectedMode = mode;
            _resetTimer();
          });
        }
      },
      // Estilo del botón.
      style: ElevatedButton.styleFrom(
        // Color de fondo: azul oscuro si está seleccionado, blanco si no.
        backgroundColor: isSelected
            ? const Color(0xFF1565C0)
            : Colors.white,
        // Color del texto: blanco si seleccionado, negro si no.
        foregroundColor: isSelected ? Colors.white : Colors.black87,
        // Forma con bordes redondeados.
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        // Relleno interno.
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      // Texto del botón.
      child: Text(
        text,
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}