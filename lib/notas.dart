// Importa las herramientas básicas de Flutter.
import 'package:flutter/material.dart';
// Importa Cloud Firestore. Esencial para interactuar con la base de datos.
import 'package:cloud_firestore/cloud_firestore.dart';

// Widget principal para la pantalla de Notas.
class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  // Controlador para el campo de texto de la nota.
  final TextEditingController _controller = TextEditingController();
  // Instancia de Cloud Firestore para guardar y leer datos.
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Función asíncrona para guardar la nota en Cloud Firestore.
  Future<void> _saveNoteToFirestore() async {
    //Con esto podemos controlar de que no este vacio el texto de notas(trim)
    final String noteText = _controller.text.trim();
    

    if (noteText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('La nota no puede estar vacía')),
      );
      return;
    }

    try {
      // Guarda la nota en la colección 'notas' con un ID automático.
      await _firestore.collection('notas').add({
        'texto': noteText,
        'fecha': FieldValue.serverTimestamp(), // Guarda la fecha del servidor
      });

      _controller.clear(); // Limpia el campo de texto
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('¡Nota guardada en la nube!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al guardar la nota: $e')),
      );
      print('Error al guardar la nota en Firestore: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF80BFFF),
      appBar: AppBar(
        title: const Text('Notas'),
        backgroundColor: const Color(0xFF1565C0),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              maxLines: 6,
              decoration: InputDecoration(
                hintText: 'Escribe tu nota...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: _saveNoteToFirestore,
              icon: const Icon(Icons.save),
              label: const Text('Guardar Nota'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1565C0),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // para mostrar las notas
            Expanded( 
              child: StreamBuilder<QuerySnapshot>( // Escucha cambios en tiempo real
                stream: _firestore.collection('notas').orderBy('fecha', descending: true).snapshots(), // Ordena por fecha
                builder: (context, snapshot) {
                  // Muestra un indicador de carga mientras se obtienen los datos
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  // Muestra un mensaje si hay un error
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }

                  // Muestra un mensaje si no hay notas
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text('No hay notas guardadas aún.'));
                  }

                  // Si hay datos, los muestra en una lista
                  return ListView.builder(
                    itemCount: snapshot.data!.docs.length,
                    itemBuilder: (context, index) {
                      DocumentSnapshot document = snapshot.data!.docs[index];
                      // Los datos del documento están en document.data()
                      // Es importante castear a Map<String, dynamic> para acceder a los campos.
                      Map<String, dynamic> data = document.data()! as Map<String, dynamic>;

                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8.0),
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data['texto'], // Muestra el texto de la nota
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                // Muestra la fecha de forma legible
                                data['fecha'] != null
                                    ? (data['fecha'] as Timestamp).toDate().toString().split('.')[0]
                                    : 'Sin fecha',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}