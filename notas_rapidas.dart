import 'package:flutter/material.dart';

class NotasRapidas extends StatefulWidget {
  @override
  _NotasRapidasState createState() => _NotasRapidasState();
}

class _NotasRapidasState extends State<NotasRapidas> {
  List<String> notas = [];

  void agregarNota() async {
    String? nuevaNota = await mostrarDialogoNota();
    if (nuevaNota != null && nuevaNota.trim().isNotEmpty) {
      setState(() {
        notas.add(nuevaNota.trim());
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Nota agregada')));
    }
  }

  Future<String?> mostrarDialogoNota() {
    TextEditingController controlador = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Nueva nota'),
        content: TextField(
          controller: controlador,
          decoration: InputDecoration(hintText: 'Escribe tu nota'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red, // Botón rojo
            ),
            onPressed: () => Navigator.pop(context, controlador.text),
            child: Text('Agregar'),
          ),
        ],
      ),
    );
  }

  void borrarNotas() {
    if (notas.isEmpty) return;
    setState(() {
      notas.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Todas las notas han sido borradas')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notas Rápidas'),
        actions: [
          IconButton(
            icon: Icon(Icons.delete_forever),
            onPressed: borrarNotas,
            tooltip: 'Borrar todas las notas',
          ),
        ],
      ),
      body: notas.isEmpty
          ? Center(
              child: Text(
                'No hay notas todavía',
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: notas.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  child: ListTile(title: Text(notas[index])),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: agregarNota,
        child: Icon(Icons.add),
        tooltip: 'Agregar nota',
        backgroundColor: Colors.red, // Botón rojo
      ),
    );
  }
}
