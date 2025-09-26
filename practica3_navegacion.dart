import 'package:flutter/material.dart';

class Practica3Navegacion extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Práctica 3 - Navegación')),
      body: Center(
        child: ElevatedButton(
          child: Text('Ir a segunda pantalla'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => SegundaPantalla()),
            );
          },
        ),
      ),
    );
  }
}

class SegundaPantalla extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Segunda Pantalla')),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return Center(
            child: Text(
              'Hola Mundo ${index + 1}',
              style: TextStyle(
                fontSize: 22,
                color: Colors.brown, // Letras color café
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.arrow_back),
        onPressed: () {
          Navigator.pop(context);
        },
      ),
    );
  }
}
