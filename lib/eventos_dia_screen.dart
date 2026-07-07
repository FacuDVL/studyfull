// Importa las herramientas básicas de Flutter.
import 'package:flutter/material.dart';
// Importa el modelo de datos para los eventos.
import 'event_model.dart';

// Mi widget para mostrar eventos de un día específico, no tiene estado.
class EventosDiaScreen extends StatelessWidget {
  // La fecha de la que quiero mostrar los eventos.
  final DateTime fecha;
  // La lista de eventos para esa fecha.
  final List<Evento> eventos;

  // Constructor que requiere la fecha y la lista de eventos.
  const EventosDiaScreen({
    super.key,
    required this.fecha,
    required this.eventos,
  });

  // Aquí defino cómo se ve mi pantalla.
  @override
  Widget build(BuildContext context) {
    // Uso un 'Scaffold' para la estructura básica.
    return Scaffold(
      // La barra superior de la app.
      appBar: AppBar(
        // Título de la barra, muestra el día y el nombre del mes.
        title: Text(
          '${fecha.day} ${_getMonthName(fecha.month)}',
          // Estilo del texto del título.
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      // El contenido principal de la pantalla, con un relleno.
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        // Organizo los elementos en una columna vertical.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Alinea el contenido a la izquierda.
          children: [
            // Título "Eventos".
            const Text(
              'Eventos',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            // Espacio vertical.
            const SizedBox(height: 16),
            // Condición: si no hay eventos, muestro un mensaje.
            if (eventos.isEmpty)
              const Center(child: Text('No hay eventos para este día'))
            // Si hay eventos, muestro una lista.
            else
              Expanded( // Permite que la lista ocupe el espacio restante.
                // Constructor para construir una lista de elementos.
                child: ListView.builder(
                  itemCount: eventos.length, // Número total de eventos.
                  // Cómo construir cada elemento de la lista.
                  itemBuilder: (context, index) {
                    final evento = eventos[index]; // Obtengo el evento actual.
                    return Card( // Cada evento en una tarjeta.
                      margin: const EdgeInsets.only(bottom: 12), // Margen inferior.
                      child: Padding(
                        padding: const EdgeInsets.all(12.0), // Relleno interno de la tarjeta.
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start, // Alinea el texto a la izquierda.
                          children: [
                            // Muestra el tipo de evento (ej. "Examen").
                            Text(
                              evento.tipo,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                            // Espacio vertical.
                            const SizedBox(height: 4),
                            // Muestra la materia del evento.
                            Text(
                              evento.materia,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
      // Botón flotante para agregar nuevos eventos.
      floatingActionButton: FloatingActionButton(
        // Acción al presionar: de momento no hace nada.
        onPressed: () {
          // Navegar a pantalla para agregar nuevo evento
        },
        child: const Icon(Icons.add), // Icono de suma.
      ),
    );
  }

  // Función privada para obtener el nombre del mes a partir de su número.
  String _getMonthName(int month) {
    // Lista de nombres de meses en mayúsculas.
    const months = [
      'ENERO', 'FEBRERO', 'MARZO', 'ABRIL', 'MAYO', 'JUNIO',
      'JULIO', 'AGOSTO', 'SEPTIEMBRE', 'OCTUBRE', 'NOVIEMBRE', 'DICIEMBRE'
    ];
    // Devuelve el nombre del mes (resta 1 porque las listas son base 0).
    return months[month - 1];
  }
}