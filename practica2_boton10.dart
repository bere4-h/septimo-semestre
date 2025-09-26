import 'package:flutter/material.dart';

class Practica2Boton10 extends StatefulWidget {
  @override
  _Practica2Boton10State createState() => _Practica2Boton10State();
}

class _Practica2Boton10State extends State<Practica2Boton10> {
  List<String> mensajes = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Práctica 2 - Botón Hola Mundo')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: mensajes.length,
              itemBuilder: (context, index) {
                return Center(
                  child: ShaderMask(
                    shaderCallback: (bounds) =>
                        LinearGradient(
                          colors: [
                            Colors.red,
                            Colors.orange,
                            Colors.yellow,
                            Colors.green,
                            Colors.blue,
                            Colors.indigo,
                            Colors.purple,
                          ],
                        ).createShader(
                          Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                        ),
                    child: Text(
                      mensajes[index],
                      style: TextStyle(
                        fontSize: 28,
                        color: Colors
                            .white, // Necesario para que el degradado se vea
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              setState(() {
                mensajes.add("Hola Mundo");
              });
            },
            child: Text('Presiona aquí'),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
