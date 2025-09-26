import 'package:flutter/material.dart';
import '../proyecto/notas_rapidas.dart';
import '../proyecto/calculadora_imc.dart';
import '../proyecto/galeria_local.dart';
import '../proyecto/juego_par_impar.dart';
import '../widgets/app_drawer.dart';

class ProyectoIndex extends StatelessWidget {
  final List<Map<String, dynamic>> proyectos = [
    {'titulo': 'Notas Rápidas', 'ruta': NotasRapidas()},
    {'titulo': 'Calculadora IMC', 'ruta': CalculadoraIMC()},
    {'titulo': 'Galería Local', 'ruta': GaleriaLocal()},
    {'titulo': 'Juego Par o Impar', 'ruta': JuegoParImpar()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Proyectos'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      drawer: AppDrawer(),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade100, Colors.orange.shade300],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: proyectos.length,
          itemBuilder: (context, index) {
            final proyecto = proyectos[index];
            return Card(
              color: Colors.orange.shade50.withOpacity(0.9),
              elevation: 5,
              margin: EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.orange.shade300,
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                title: Text(
                  proyecto['titulo'],
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange, // Color caramelo
                  ),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.deepOrange,
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => proyecto['ruta']),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
