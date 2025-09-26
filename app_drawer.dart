import 'package:flutter/material.dart';
import '../practicas/practica1_hola_mundo.dart';
import '../practicas/practica2_boton10.dart';
import '../practicas/practica3_navegacion.dart';
import '../practicas/practica4_formulario.dart';
import '../practicas/practica5_drawer_juego.dart';
import '../proyecto/notas_rapidas.dart';
import '../proyecto/calculadora_imc.dart';
import '../proyecto/galeria_local.dart';
import '../proyecto/juego_par_impar.dart';
import '../main.dart';

class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple, Colors.pinkAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Text(
              'ProjectX Menu',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home, color: Colors.blue[900]),
            title: Text(
              'Hub',
              style: TextStyle(
                color: Colors.blue[900],
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => HubScreen()),
              );
            },
          ),
          ExpansionTile(
            title: Text(
              'Prácticas',
              style: TextStyle(color: Colors.blueAccent),
            ),
            children: [
              ListTile(
                title: Text('Práctica 1: Hola Mundo'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Practica1HolaMundo()),
                ),
              ),
              ListTile(
                title: Text('Práctica 2: Botón 10'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Practica2Boton10()),
                ),
              ),
              ListTile(
                title: Text('Práctica 3: Navegación'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Practica3Navegacion()),
                ),
              ),
              ListTile(
                title: Text('Práctica 4: Formulario'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Practica4Formulario()),
                ),
              ),
              ListTile(
                title: Text('Práctica 5: Piedra, Papel o Tijera'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Practica5DrawerJuego()),
                ),
              ),
            ],
          ),
          ExpansionTile(
            title: Text(
              'Proyectos',
              style: TextStyle(color: Colors.blueAccent),
            ),
            children: [
              ListTile(
                title: Text('Notas Rápidas'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => NotasRapidas()),
                ),
              ),
              ListTile(
                title: Text('Calculadora IMC'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CalculadoraIMC()),
                ),
              ),
              ListTile(
                title: Text('Galería Local'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => GaleriaLocal()),
                ),
              ),
              ListTile(
                title: Text('Juego Par o Impar'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => JuegoParImpar()),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
