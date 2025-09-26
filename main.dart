import 'package:flutter/material.dart';
import 'widgets/app_drawer.dart';
import 'views/practicas_index.dart';
import 'views/proyecto_index.dart';
import 'views/ajustes_screen.dart';

void main() {
  runApp(AppWeb());
}

class AppWeb extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'APP-WEB',
      debugShowCheckedModeBanner: false,
      home: HubScreen(),
    );
  }
}

class HubScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hub - APP-WEB'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.black,
      ),
      drawer: AppDrawer(),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.pinkAccent, Colors.purple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Bienvenido',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40),

                // "Nube" de opciones usando Wrap y Chips
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: [
                    ActionChip(
                      label: Text('Prácticas', style: TextStyle(fontSize: 18)),
                      backgroundColor: Colors.red,
                      labelStyle: TextStyle(color: Colors.black),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => PracticasIndex()),
                        );
                      },
                    ),
                    ActionChip(
                      label: Text('Proyectos', style: TextStyle(fontSize: 18)),
                      backgroundColor: Colors.red,
                      labelStyle: TextStyle(color: Colors.black),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => ProyectoIndex()),
                        );
                      },
                    ),
                    ActionChip(
                      label: Text('Ajustes', style: TextStyle(fontSize: 18)),
                      backgroundColor: Colors.red,
                      labelStyle: TextStyle(color: Colors.black),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => AjustesScreen()),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
