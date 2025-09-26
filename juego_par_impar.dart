import 'dart:math';
import 'package:flutter/material.dart';

class JuegoParImpar extends StatefulWidget {
  @override
  _JuegoParImparState createState() => _JuegoParImparState();
}

class _JuegoParImparState extends State<JuegoParImpar> {
  String? eleccionParImpar; // "Par" o "Impar"
  int? numeroUsuario;
  int numeroCPU = 0;
  int marcadorUsuario = 0;
  int marcadorCPU = 0;

  void jugar(int numero) {
    if (eleccionParImpar == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Primero selecciona Par o Impar 🎲',
            style: TextStyle(color: Colors.indigo),
          ),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    numeroUsuario = numero;
    numeroCPU = Random().nextInt(6); // 0 a 5
    int suma = numeroUsuario! + numeroCPU;

    String resultadoRonda;
    String emojiRonda;
    bool esPar = suma % 2 == 0;

    if ((esPar && eleccionParImpar == "Par") ||
        (!esPar && eleccionParImpar == "Impar")) {
      resultadoRonda = "¡Ganaste la ronda!";
      emojiRonda = "😎";
      marcadorUsuario++;
    } else {
      resultadoRonda = "Perdiste la ronda";
      emojiRonda = "😢";
      marcadorCPU++;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Tú: $numeroUsuario + CPU: $numeroCPU = $suma → $resultadoRonda $emojiRonda',
          style: TextStyle(color: Colors.indigo),
        ),
        duration: Duration(seconds: 2),
      ),
    );

    setState(() {});
  }

  void reiniciar() {
    setState(() {
      eleccionParImpar = null;
      numeroUsuario = null;
      numeroCPU = 0;
      marcadorUsuario = 0;
      marcadorCPU = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Juego Par o Impar',
          style: TextStyle(color: Colors.indigo),
        ),
        iconTheme: IconThemeData(color: Colors.indigo),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Elige Par o Impar: 🎲',
              style: TextStyle(fontSize: 20, color: Colors.indigo),
            ),
            SizedBox(height: 10),

            // SegmentedButton para Par o Impar
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChoiceChip(
                  label: Text('Par', style: TextStyle(color: Colors.indigo)),
                  selected: eleccionParImpar == 'Par',
                  onSelected: (_) => setState(() => eleccionParImpar = 'Par'),
                ),
                SizedBox(width: 10),
                ChoiceChip(
                  label: Text('Impar', style: TextStyle(color: Colors.indigo)),
                  selected: eleccionParImpar == 'Impar',
                  onSelected: (_) => setState(() => eleccionParImpar = 'Impar'),
                ),
              ],
            ),
            SizedBox(height: 20),

            Text(
              'Elige un número (0-5): 🎯',
              style: TextStyle(fontSize: 20, color: Colors.indigo),
            ),
            SizedBox(height: 10),

            // Botones 0-5
            Wrap(
              spacing: 10,
              children: List.generate(6, (index) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo[100],
                  ),
                  onPressed: () => jugar(index),
                  child: Text('$index', style: TextStyle(color: Colors.indigo)),
                );
              }),
            ),

            SizedBox(height: 30),
            Text(
              'Marcador 📊',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Usuario: $marcadorUsuario  |  CPU: $marcadorCPU',
              style: TextStyle(fontSize: 20, color: Colors.indigo),
            ),

            SizedBox(height: 20),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.indigo),
              ),
              onPressed: reiniciar,
              child: Text(
                'Reiniciar Juego',
                style: TextStyle(color: Colors.indigo),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
