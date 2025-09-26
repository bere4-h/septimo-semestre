import 'package:flutter/material.dart';

class AjustesScreen extends StatefulWidget {
  @override
  _AjustesScreenState createState() => _AjustesScreenState();
}

class _AjustesScreenState extends State<AjustesScreen> {
  bool isDarkTheme = false; // Estado del tema para esta pantalla

  @override
  Widget build(BuildContext context) {
    // Colores según tema
    Color fondo = isDarkTheme ? Colors.black87 : Colors.white;
    Color appBarColor = isDarkTheme ? Colors.deepPurple : Colors.red;
    Color textoColor = isDarkTheme ? Colors.orangeAccent : Colors.black;
    Color subtituloColor = isDarkTheme ? Colors.white70 : Colors.black54;
    Color iconColor = isDarkTheme ? Colors.orangeAccent : Colors.red;

    return Scaffold(
      backgroundColor: fondo,
      appBar: AppBar(
        title: Text('Ajustes'),
        backgroundColor: appBarColor,
        foregroundColor: textoColor,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Botón de cambio de tema
          ListTile(
            leading: Icon(
              isDarkTheme ? Icons.dark_mode : Icons.light_mode,
              color: iconColor,
            ),
            title: Text(
              'Tema: ${isDarkTheme ? "Oscuro" : "Claro"}',
              style: TextStyle(color: textoColor),
            ),
            onTap: () {
              setState(() {
                isDarkTheme = !isDarkTheme;
              });
            },
          ),
          Divider(color: subtituloColor),
          ListTile(
            leading: Icon(Icons.info_outline, color: iconColor),
            title: Text('Acerca de', style: TextStyle(color: textoColor)),
            subtitle: Text(
              'Versión 1.0 - Autor: Tu Nombre',
              style: TextStyle(color: subtituloColor),
            ),
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  backgroundColor: isDarkTheme
                      ? Colors.grey[900]
                      : Colors.white,
                  title: Text('Acerca de', style: TextStyle(color: iconColor)),
                  content: Text(
                    'App-Web\nVersión 1.0\nAutor: Tu Nombre',
                    style: TextStyle(color: textoColor),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('Cerrar', style: TextStyle(color: iconColor)),
                    ),
                  ],
                ),
              );
            },
          ),
          Divider(color: subtituloColor),
          ListTile(
            leading: Icon(Icons.feedback_outlined, color: iconColor),
            title: Text(
              'Enviar comentarios',
              style: TextStyle(color: textoColor),
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Función en desarrollo'),
                  backgroundColor: appBarColor,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
