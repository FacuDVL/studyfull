// Define una clase para representar un evento.
class Evento {
  // El título del evento (ej. "Examen Final").
  final String titulo;
  // Una descripción más detallada del evento.
  final String descripcion;
  // El tipo de evento (ej. "Parcial", "Entrega", "Clase").
  final String tipo;
  // La fecha y hora en que ocurrirá el evento.
  final DateTime fecha;
  // La materia a la que pertenece el evento.
  final String materia;

  // Constructor para crear una nueva instancia de Evento.
  // Todos los campos son 'required' (obligatorios).
  Evento({
    required this.titulo,
    required this.descripcion,
    required this.tipo,
    required this.fecha,
    required this.materia,
  });
}