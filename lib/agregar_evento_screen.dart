// Importa las herramientas básicas de Flutter.
import 'package:flutter/material.dart';
// Importa el modelo de datos para los eventos.
import 'event_model.dart';

// Mi widget para la pantalla de agregar un nuevo evento. Es 'StatefulWidget'
// porque necesito manejar el estado de los campos de texto del formulario.
class AgregarEventoScreen extends StatefulWidget {
  // La fecha para la que se agregará el evento.
  final DateTime fecha;

  // Constructor que requiere la fecha.
  const AgregarEventoScreen({super.key, required this.fecha});

  // Crea el estado para este widget.
  @override
  State<AgregarEventoScreen> createState() => _AgregarEventoScreenState();
}

// Esta clase maneja el estado de mi pantalla para agregar eventos.
class _AgregarEventoScreenState extends State<AgregarEventoScreen> {
  // Una clave global para mi formulario, me permite validar sus campos.
  final _formKey = GlobalKey<FormState>();
  // Controladores para los campos de texto del formulario.
  final _tipoController = TextEditingController();
  final _materiaController = TextEditingController();
  final _descripcionController = TextEditingController();

  // Aquí defino cómo se ve mi pantalla de agregar evento.
  @override
  Widget build(BuildContext context) {
    // Uso un 'Scaffold' para la estructura básica.
    return Scaffold(
      // La barra superior de la app.
      appBar: AppBar(
        // Título de la barra.
        title: const Text('Agregar Evento'),
      ),
      // El cuerpo de la pantalla, con un relleno.
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        // Envuelvo el contenido en un 'Form' para la validación.
        child: Form(
          key: _formKey, // Asigno mi clave global al formulario.
          // Organizo los elementos del formulario en una columna vertical.
          child: Column(
            children: [
              // Campo de texto para el Tipo de evento.
              TextFormField(
                controller: _tipoController, // Vinculo al controlador.
                decoration: const InputDecoration(labelText: 'Tipo (Parcial, Entrega, etc.)'), // Etiqueta.
                // Función de validación: si está vacío, muestra "Requerido".
                validator: (value) => value?.isEmpty ?? true ? 'Requerido' : null,
              ),
              // Campo de texto para la Materia.
              TextFormField(
                controller: _materiaController, // Vinculo al controlador.
                decoration: const InputDecoration(labelText: 'Materia'), // Etiqueta.
                // Función de validación: si está vacío, muestra "Requerido".
                validator: (value) => value?.isEmpty ?? true ? 'Requerido' : null,
              ),
              // Campo de texto para la Descripción.
              TextFormField(
                controller: _descripcionController, // Vinculo al controlador.
                decoration: const InputDecoration(labelText: 'Descripción'), // Etiqueta.
                maxLines: 3, // Permito hasta 3 líneas de texto.
              ),
              // Espacio vertical.
              const SizedBox(height: 20),
              // Botón para guardar el evento.
              ElevatedButton(
                onPressed: () {
                  // Si el formulario es válido (todos los campos requeridos están llenos).
                  if (_formKey.currentState?.validate() ?? false) {
                    // Creo un nuevo objeto Evento con los datos de los campos y la fecha pasada.
                    final nuevoEvento = Evento(
                      titulo: _tipoController.text, // Uso el tipo como título por simplicidad.
                      descripcion: _descripcionController.text,
                      tipo: _tipoController.text,
                      fecha: widget.fecha, // Uso la fecha que se pasó a esta pantalla.
                      materia: _materiaController.text,
                    );

                    // Debería guardar el evento en mi lista de eventos del calendario o en una BD.
                    // Vuelvo a la pantalla anterior, pasando el 'nuevoEvento' como resultado.
                    Navigator.pop(context, nuevoEvento);
                  }
                },
                child: const Text('Guardar Evento'), // Texto del botón.
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Se llama cuando el widget es eliminado del árbol.
  @override
  void dispose() {
    // ¡Muy importante! Libero los recursos de los controladores de texto para evitar fugas de memoria.
    _tipoController.dispose();
    _materiaController.dispose();
    _descripcionController.dispose();
    super.dispose();
  }
}