import 'dart:math';
import 'package:flutter/material.dart';

class Practica5DrawerJuego extends StatefulWidget {
  @override
  _Practica5DrawerJuegoState createState() => _Practica5DrawerJuegoState();
}

class _Practica5DrawerJuegoState extends State<Practica5DrawerJuego> {
  String? jugador;
  String? computadora;
  String resultado = '';

  // Map de emojis
  final Map<String, String> emojis = {
    'Piedra': '✊',
    'Papel': '🖐️',
    'Tijera': '✌️',
  };

  void jugar(String eleccionJugador) {
    final opciones = ['Piedra', 'Papel', 'Tijera'];
    final eleccionComputadora = opciones[Random().nextInt(3)];

    String res;
    if (eleccionJugador == eleccionComputadora) {
      res = 'Empate';
    } else if ((eleccionJugador == 'Piedra' &&
            eleccionComputadora == 'Tijera') ||
        (eleccionJugador == 'Papel' && eleccionComputadora == 'Piedra') ||
        (eleccionJugador == 'Tijera' && eleccionComputadora == 'Papel')) {
      res = '¡Ganaste!';
    } else {
      res = 'Perdiste';
    }

    setState(() {
      jugador = eleccionJugador;
      computadora = eleccionComputadora;
      resultado = res;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Piedra, Papel o Tijera')),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                'Elige tu opción',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),

              // Botones con emojis
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: emojis.keys.map((opcion) {
                  return ElevatedButton(
                    onPressed: () => jugar(opcion),
                    child: Column(
                      children: [
                        Text(emojis[opcion]!, style: TextStyle(fontSize: 50)),
                        SizedBox(height: 5),
                        Text(
                          opcion,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),

              SizedBox(height: 40),

              // Mostrar elecciones y resultado
              if (jugador != null && computadora != null)
                Column(
                  children: [
                    Text(
                      'Tus elecciones',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Text('Tú'),
                            SizedBox(height: 5),
                            Text(
                              emojis[jugador]!,
                              style: TextStyle(fontSize: 50),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text('Computadora'),
                            SizedBox(height: 5),
                            Text(
                              emojis[computadora]!,
                              style: TextStyle(fontSize: 50),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Text(
                      resultado,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
