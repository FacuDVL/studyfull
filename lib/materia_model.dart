// materia_model.dart
class Materia {
  final String nombre;
  final String? descripcion; // El signo '?' indica que la descripción es opcional

  Materia({
    required this.nombre,
    this.descripcion, // No es 'required' porque es opcional
  });
}