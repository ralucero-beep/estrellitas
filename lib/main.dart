import 'package:flutter/material.dart';

void main() => runApp(const MainApp());

// ---------------------------------------------------------------------
// Clase Docente
// ---------------------------------------------------------------------
class Docente {
  final String nombres;
  final String apellidos;
  final String nivelEstudios;
  final String carrera;

  const Docente({
    required this.nombres,
    required this.apellidos,
    required this.nivelEstudios,
    required this.carrera,
  });
}

// ---------------------------------------------------------------------
// App principal
// ---------------------------------------------------------------------
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Docente> listaDocentes = [
      Docente(
        nombres: 'Israel',
        apellidos: 'Zurita',
        nivelEstudios: 'Ing.',
        carrera: 'DAW',
      ),
      Docente(
        nombres: 'Angel',
        apellidos: 'Novillo',
        nivelEstudios: 'Msg.',
        carrera: 'DAW',
      ),
      Docente(
        nombres: 'Cecilia',
        apellidos: 'Naula',
        nivelEstudios: 'Msg.',
        carrera: 'DAW',
      ),
      Docente(
        nombres: 'Cristian',
        apellidos: 'Durán',
        nivelEstudios: 'Ing.',
        carrera: 'DAW',
      ),
    ];

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Directorio IST La Troncal'),
          backgroundColor: const Color.fromARGB(255, 22, 90, 227),
          foregroundColor: const Color.fromARGB(255, 236, 198, 46),
        ),
        body: ListView.separated(
          padding: const EdgeInsets.all(18),
          itemCount: listaDocentes.length,
          separatorBuilder: (context, index) => const Divider(),
          itemBuilder: (context, index) {
            return DocenteTile(docente: listaDocentes[index]);
          },
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------
// Tarjeta de docente (StatefulWidget): cada instancia guarda su propio
// estado de favorito, independiente de las demás.
// ---------------------------------------------------------------------
class DocenteTile extends StatefulWidget {
  final Docente docente;
  const DocenteTile({super.key, required this.docente});

  @override
  State<DocenteTile> createState() => _DocenteTileState();
}

class _DocenteTileState extends State<DocenteTile> {
  bool _esFavorito = false;

  void _alternarFavorito() {
    setState(() {
      _esFavorito = !_esFavorito;
    });
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.docente;
    return ListTile(
      leading: const Icon(Icons.person, color: Colors.blue),
      title: Text('${d.nivelEstudios} ${d.nombres} ${d.apellidos}'),
      subtitle: Text(d.carrera),
      trailing: IconButton(
        icon: Icon(
          _esFavorito ? Icons.star : Icons.star_border,
          color: _esFavorito ? Colors.amber : Colors.grey,
          size: 26,
        ),
        onPressed: _alternarFavorito,
      ),
    );
  }
}
