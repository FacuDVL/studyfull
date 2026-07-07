// Importa las herramientas básicas de Flutter.
import 'package:flutter/material.dart';
// Importa el nuevo modelo de Materia que acabamos de crear.
import 'materia_model.dart';

// Esta es mi pantalla para gestionar Materias. Ahora es un 'StatefulWidget'
// porque vamos a poder añadir y eliminar materias, y eso implica cambios de estado.
class MateriasScreen extends StatefulWidget {
  // Constructor para MateriasScreen.
  const MateriasScreen({super.key});

  // Crea el objeto de estado asociado a este widget.
  @override
  State<MateriasScreen> createState() => _MateriasScreenState();
}

// Esta clase maneja el estado interno de la pantalla MateriasScreen.
class _MateriasScreenState extends State<MateriasScreen> {
  // Esta lista guarda todos los objetos 'Materia'. Cada Materia tiene un nombre y una descripción.
  // Empieza con algunas materias de ejemplo.
  final List<Materia> _materias = [
    Materia(nombre: 'Matemáticas', descripcion: 'Álgebra y cálculo diferencial'),
    Materia(nombre: 'Programación', descripcion: 'Desarrollo de apps móviles con Flutter'),
    Materia(nombre: 'Historia', descripcion: 'Historia universal y argentina contemporánea'),
    Materia(nombre: 'Inglés', descripcion: 'Gramática avanzada y conversación fluida'),
  ];

  // Controladores para los campos de texto dentro del diálogo para agregar una nueva materia.
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _descripcionController = TextEditingController();

  // --- Funcionalidad de Agregar Materia ---
  // Esta función se llama cuando se presiona el botón flotante '+'.
  void _addMateria() {
    // Antes de mostrar el diálogo, limpio los campos de texto
    // para que no aparezcan con texto de una adición anterior.
    _nombreController.clear();
    _descripcionController.clear();

    // Muestra un cuadro de diálogo (pop-up) al usuario.
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Agregar Nueva Materia'), // Título del diálogo.
          content: SingleChildScrollView( // Permite que el contenido del diálogo tenga scroll si es muy largo.
            child: Column(
              mainAxisSize: MainAxisSize.min, // La columna ocupará solo el espacio necesario.
              children: [
                TextField(
                  controller: _nombreController, // Campo para el nombre de la materia.
                  decoration: const InputDecoration(hintText: 'Nombre de la materia'),
                ),
                const SizedBox(height: 10), // Espacio entre los campos.
                TextField(
                  controller: _descripcionController, // Campo para la descripción (opcional).
                  decoration: const InputDecoration(hintText: 'Descripción (opcional)'),
                  maxLines: 3, // Permite múltiples líneas para la descripción.
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Cierra el diálogo sin hacer nada.
              },
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                final String nombre = _nombreController.text.trim(); // Obtiene el nombre y elimina espacios extra.
                final String descripcion = _descripcionController.text.trim(); // Obtiene la descripción.

                // Valida que el nombre no esté vacío.
                if (nombre.isNotEmpty) {
                  // Actualiza el estado de la pantalla para añadir la nueva materia a la lista.
                  setState(() {
                    _materias.add(
                      // Crea un nuevo objeto Materia.
                      // Si la descripción está vacía, se guarda como null.
                      Materia(nombre: nombre, descripcion: descripcion.isNotEmpty ? descripcion : null),
                    );
                  });
                  Navigator.pop(context); // Cierra el diálogo después de agregar.
                }
              },
              child: const Text('Agregar'),
            ),
          ],
        );
      },
    );
  }

  // --- Funcionalidad de Eliminar Materia ---
  // Esta función se llama cuando se presiona el icono de basura en una tarjeta de materia.
  void _deleteMateria(int index) {
    // Actualiza el estado para eliminar la materia de la lista en la posición 'index'.
    setState(() {
      _materias.removeAt(index);
    });
    // Muestra un mensaje temporal en la parte inferior de la pantalla.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Materia eliminada')),
    );
  }

  // --- Construcción de la Interfaz de Usuario ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF80BFFF), // Fondo azul claro para la pantalla.
      appBar: AppBar(
        title: const Text('Materias'), // Título de la barra superior.
        centerTitle: true, // Centra el título.
        backgroundColor: const Color(0xFF1565C0), // Color azul oscuro para la barra.
      ),
      body: _materias.isEmpty // Si la lista de materias está vacía...
          ? const Center( // Muestra un mensaje en el centro.
              child: Text(
                'No hay materias añadidas.',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            )
          : ListView.builder( // Si hay materias, construye una lista dinámica.
              padding: const EdgeInsets.all(16.0), // Relleno alrededor de la lista.
              itemCount: _materias.length, // El número de elementos en la lista.
              itemBuilder: (context, index) {
                final materia = _materias[index]; // Obtiene el objeto Materia para la posición actual.
                // Llama a una función auxiliar para construir la tarjeta de cada materia.
                return _buildMateriaCard(materia, index, context);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addMateria, // Llama a la función para agregar materia.
        backgroundColor: const Color(0xFF1565C0), // Color de fondo del botón flotante.
        child: const Icon(Icons.add, color: Colors.white), // Icono de suma.
      ),
    );
  }

  // --- Construcción de la Tarjeta de Materia Individual ---
  // Esta función crea el widget visual para cada materia en la lista.
  Widget _buildMateriaCard(Materia materia, int index, BuildContext context) {
    return Card(
      elevation: 4, // Sombra para la tarjeta.
      color: Colors.white, // Fondo blanco para la tarjeta.
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // Bordes redondeados.
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0), // Relleno interno de la tarjeta.
        child: Column( // Usa una columna para apilar el nombre y la descripción (si existe).
          crossAxisAlignment: CrossAxisAlignment.start, // Alinea el contenido a la izquierda.
          children: [
            Row( // Fila para el nombre de la materia y los botones de acción.
              mainAxisAlignment: MainAxisAlignment.spaceBetween, // Espacio entre el nombre y los botones.
              children: [
                Text(
                  materia.nombre, // Muestra el nombre de la materia.
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Row( // Contenedor para los iconos de acción.
                  children: [
                    // --- Botón de Detalles (ícono de información) ---
                    // Solo muestra este botón si la materia tiene una descripción NO vacía.
                    if (materia.descripcion != null && materia.descripcion!.isNotEmpty)
                      IconButton(
                        icon: const Icon(Icons.info_outline, color: Colors.blue), // Ícono de información.
                        onPressed: () {
                          // Muestra la descripción completa en un diálogo al presionar.
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: Text(materia.nombre), // Título del diálogo es el nombre de la materia.
                                content: Text(materia.descripcion!), // Contenido es la descripción.
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context), // Botón para cerrar el diálogo.
                                    child: const Text('Cerrar'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      ),
                    // --- Botón de Navegación (flecha hacia adelante) ---
                    IconButton(
                      icon: const Icon(Icons.arrow_forward, color: Colors.black54),
                      onPressed: () {
                        // Acción para navegar a una pantalla de detalles de la materia (pendiente de implementar).
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Navegar a detalles de ${materia.nombre}')),
                        );
                      },
                    ),
                    // --- Botón de Eliminar (ícono de basura) ---
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red), // Ícono de eliminar en rojo.
                      onPressed: () => _deleteMateria(index), // Llama a la función para eliminar la materia.
                    ),
                  ],
                ),
              ],
            ),
            // Opcional: Descomenta si quieres que la descripción se muestre SIEMPRE en la tarjeta,
            // debajo del nombre, en lugar de solo en el diálogo al presionar el ícono de información.
            // if (materia.descripcion != null && materia.descripcion!.isNotEmpty)
            //   Padding(
            //     padding: const EdgeInsets.only(top: 8.0),
            //     child: Text(
            //       materia.descripcion!,
            //       style: const TextStyle(fontSize: 14, color: Colors.black54),
            //     ),
            //   ),
          ],
        ),
      ),
    );
  }
}