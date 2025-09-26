import 'package:flutter/material.dart';

class Practica1HolaMundo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Práctica 1 - Hola Mundo')),
      body: Center(
        child: Text(
          'Hola Mundo',
          style: TextStyle(
            fontSize: 24,
            color: Colors.purple, // Texto en morado
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
