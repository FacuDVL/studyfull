// Importa las herramientas básicas de Flutter.
import 'package:flutter/material.dart';
// Importa la pantalla de Materias.
import 'materias.dart';
// Importa el modelo de datos para los eventos.
import 'event_model.dart';
// Importa la pantalla para ver los eventos de un día.
import 'eventos_dia_screen.dart';
// Importa la pantalla para agregar nuevos eventos.
import 'agregar_evento_screen.dart';

// Mi widget principal para la pantalla del Calendario. Usa 'StatefulWidget'
// porque la fecha actual y la seleccionada pueden cambiar.
class CalendarioScreen extends StatefulWidget {
  // Constructor para CalendarioScreen.
  const CalendarioScreen({super.key});

  // Crea el estado para este widget.
  @override
  State<CalendarioScreen> createState() => _CalendarioScreenState();
}

// Esta clase maneja el estado de mi Calendario.
class _CalendarioScreenState extends State<CalendarioScreen> {
  // La fecha que se muestra actualmente en el calendario (mes y año).
  DateTime _currentDate = DateTime.now();
  // La fecha específica que el usuario ha seleccionado.
  DateTime? _selectedDate;

  // Lista de eventos de ejemplo (¡aquí puedes cargar tus eventos reales!).
  final List<Evento> _eventos = [
    Evento(
      titulo: 'Parcial de Naturales',
      descripcion: 'Estudiar capítulos 3 y 4',
      tipo: 'Parcial',
      fecha: DateTime(DateTime.now().year, DateTime.now().month, 3), // Ejemplo: día 3 del mes actual
      materia: 'NATURA',
    ),
    Evento(
      titulo: 'Entrega de investigación',
      descripcion: 'Entregar informe final',
      tipo: 'Entrega IB',
      fecha: DateTime(DateTime.now().year, DateTime.now().month, 3), // Ejemplo: día 3 del mes actual
      materia: 'NATURA',
    ),
  ];

  // Nombres de los días de la semana (abreviados).
  final List<String> _weekdays = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];
  // Nombres de los meses.
  final List<String> _months = [
    'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
    'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre',
  ];

  // Aquí defino cómo se ve mi pantalla del Calendario.
  @override
  Widget build(BuildContext context) {
    // Uso un 'Scaffold' para la estructura básica.
    return Scaffold(
      // Fondo azul claro para la pantalla.
      backgroundColor: const Color(0xFF80BFFF),
      // La barra superior de la app.
      appBar: AppBar(
        // Título de la barra.
        title: const Text('Calendario'),
        // Color de la barra, azul oscuro.
        backgroundColor: const Color(0xFF1565C0),
        // Acciones a la derecha de la barra.
        actions: [
          // Botón para volver al día de hoy.
          IconButton(
            icon: const Icon(Icons.today), // Icono de calendario.
            onPressed: () {
              // Al presionar, actualizo la fecha actual y la seleccionada a hoy.
              setState(() {
                _currentDate = DateTime.now();
                _selectedDate = DateTime.now();
              });
            },
          ),
        ],
      ),
      // El cuerpo de la pantalla, organizado en una columna.
      body: Column(
        children: [
          // Sección que muestra el mes y año actuales.
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              '${_months[_currentDate.month - 1]} ${_currentDate.year}', // Muestro el nombre del mes y el año.
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          // Fila para los nombres de los días de la semana (L, M, X...).
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround, // Espacio uniforme entre ellos.
            children: _weekdays // Recorro mi lista de días de la semana.
                .map((day) => Text( // Creo un Text widget para cada uno.
                      day,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ))
                .toList(), // Convierto el resultado en una lista de widgets.
          ),

          // Cuadrícula principal del calendario (los números de los días).
          Expanded(child: _buildCalendarGrid()), // Llama a una función para construir la cuadrícula.

          // Botón para ir a la pantalla de Materias.
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                // Navega a la pantalla de Materias.
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const MateriasScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(200, 50), // Tamaño del botón.
                backgroundColor: const Color(0xFF1565C0), // Azul oscuro.
                foregroundColor: Colors.white, // Texto blanco.
              ),
              child:
                  const Text('Materias', style: TextStyle(fontSize: 16)),
            ),
          ),
          // Espacio vertical.
          const SizedBox(height: 20),
        ],
      ),
      // Botón flotante para agregar un nuevo evento.
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF1565C0), // Azul oscuro.
        onPressed: () async {
          // Si no hay fecha seleccionada, usa la fecha actual.
          final selectedDate = _selectedDate ?? DateTime.now();
          // Navega a la pantalla para agregar un evento y espera el resultado.
          final nuevoEvento = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  AgregarEventoScreen(fecha: selectedDate), // Pasa la fecha seleccionada.
            ),
          );

          // Si se devolvió un nuevo evento, lo agrego a mi lista.
          if (nuevoEvento != null) {
            setState(() {
              _eventos.add(nuevoEvento);
            });
          }
        },
        child: const Icon(Icons.add, color: Colors.white), // Icono de suma.
      ),
    );
  }

  // Función privada para construir la cuadrícula de días del calendario.
  Widget _buildCalendarGrid() {
    // Obtengo el primer día del mes actual (ej. 1 de junio).
    final firstDayOfMonth = DateTime(_currentDate.year, _currentDate.month, 1);
    // Obtengo el número total de días en el mes actual.
    final daysInMonth =
        DateTime(_currentDate.year, _currentDate.month + 1, 0).day;
    // El día de la semana en que empieza el mes (1=Lunes, 7=Domingo).
    final startingWeekday = firstDayOfMonth.weekday;

    // Uso un GridView para mostrar los días en 7 columnas.
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7, // 7 columnas para los días de la semana.
      ),
      // El número total de celdas en la cuadrícula (incluyendo espacios vacíos al principio).
      itemCount: daysInMonth + startingWeekday - 1,
      // Cómo construir cada celda de la cuadrícula.
      itemBuilder: (context, index) {
        // Si el índice es menor que el día de la semana inicial, es un espacio vacío.
        if (index < startingWeekday - 1) {
          return const SizedBox.shrink(); // Widget vacío.
        }

        // Calculo el día del mes para esta celda.
        final day = index - startingWeekday + 2;
        // Creo un objeto DateTime para este día específico.
        final currentDay =
            DateTime(_currentDate.year, _currentDate.month, day);
        // Verifico si este día es el día seleccionado por el usuario.
        final isSelected = _selectedDate != null &&
            currentDay.year == _selectedDate!.year &&
            currentDay.month == _selectedDate!.month &&
            currentDay.day == _selectedDate!.day;
        // Verifico si este día es el día de hoy.
        final isToday = currentDay.year == DateTime.now().year &&
            currentDay.month == DateTime.now().month &&
            currentDay.day == DateTime.now().day;

        // Cada día es un botón o área táctil.
        return GestureDetector(
          onTap: () {
            // Cuando se toca un día, lo marco como seleccionado.
            setState(() => _selectedDate = currentDay);

            // Filtro los eventos para obtener solo los de este día.
            final eventosDelDia = _eventos
                .where((e) =>
                    e.fecha.year == currentDay.year &&
                    e.fecha.month == currentDay.month &&
                    e.fecha.day == currentDay.day)
                .toList();

            // Navego a la pantalla de Eventos del Día, pasándole la fecha y sus eventos.
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => EventosDiaScreen(
                  fecha: currentDay,
                  eventos: eventosDelDia,
                ),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.all(4), // Margen alrededor de cada día.
            // Decoración del contenedor del día.
            decoration: BoxDecoration(
              color: isSelected // Color de fondo si está seleccionado.
                  ? const Color(0xFF1565C0) // Azul oscuro.
                  : (isToday // Si es hoy pero no seleccionado, un azul claro opaco.
                      ? const Color(0xFF1565C0).withOpacity(0.2)
                      : null), // Si no, sin color de fondo (transparente).
              shape: BoxShape.circle, // Forma circular para los días.
            ),
            child: Center(
              // Muestro el número del día.
              child: Text(
                day.toString(),
                style: TextStyle(
                  color: isSelected // Color del texto si está seleccionado.
                      ? Colors.white
                      : (isToday ? const Color(0xFF1565C0) : Colors.black), // Color si es hoy o normal.
                  fontWeight: // Negrita si es hoy.
                      isToday ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}