import 'package:flutter/material.dart';
import '../practicas/practica1_hola_mundo.dart';
import '../practicas/practica2_boton10.dart';
import '../practicas/practica3_navegacion.dart';
import '../practicas/practica4_formulario.dart';
import '../practicas/practica5_drawer_juego.dart';
import '../widgets/app_drawer.dart';

class PracticasIndex extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Índice de Prácticas'),
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.black,
      ),
      drawer: AppDrawer(),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          practicaCard(context, 'Práctica 1: Hola Mundo', Practica1HolaMundo()),
          practicaCard(context, 'Práctica 2: Botón 10', Practica2Boton10()),
          practicaCard(
            context,
            'Práctica 3: Navegación',
            Practica3Navegacion(),
          ),
          practicaCard(
            context,
            'Práctica 4: Formulario',
            Practica4Formulario(),
          ),
          practicaCard(
            context,
            'Práctica 5: Piedra, Papel o Tijera',
            Practica5DrawerJuego(),
          ),
        ],
      ),
    );
  }

  Widget practicaCard(BuildContext context, String title, Widget page) {
    return Card(
      color: Colors.white.withOpacity(0.9),
      elevation: 5,
      margin: EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.orange, // Letras en naranja
          ),
        ),
        trailing: Icon(Icons.arrow_forward, color: Colors.orange),
        onTap: () =>
            Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      ),
    );
  }
}
