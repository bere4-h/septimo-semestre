import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class Practica4Formulario extends StatefulWidget {
  @override
  _Practica4FormularioState createState() => _Practica4FormularioState();
}

class _Practica4FormularioState extends State<Practica4Formulario> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _ocultarPassword = true;
  bool _aceptoTerminos = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Registro', style: TextStyle(color: Colors.purple)),
        iconTheme: IconThemeData(color: Colors.purple),
      ),
      drawer: AppDrawer(),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: InputDecoration(
                  labelText: 'Nombre',
                  labelStyle: TextStyle(color: Colors.purple),
                ),
                style: TextStyle(color: Colors.purple),
                validator: (value) {
                  if (value == null || value.isEmpty)
                    return 'Ingresa tu nombre';
                  if (value.length < 3) return 'Nombre mínimo 3 caracteres';
                  return null;
                },
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  labelStyle: TextStyle(color: Colors.purple),
                ),
                style: TextStyle(color: Colors.purple),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Ingresa tu email';
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value))
                    return 'Email no válido';
                  return null;
                },
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: 'Contraseña',
                  labelStyle: TextStyle(color: Colors.purple),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _ocultarPassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: Colors.purple,
                    ),
                    onPressed: () {
                      setState(() {
                        _ocultarPassword = !_ocultarPassword;
                      });
                    },
                  ),
                ),
                style: TextStyle(color: Colors.purple),
                obscureText: _ocultarPassword,
                validator: (value) {
                  if (value == null || value.isEmpty)
                    return 'Ingresa tu contraseña';
                  if (value.length < 6) return 'Mínimo 6 caracteres';
                  return null;
                },
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _confirmPasswordController,
                decoration: InputDecoration(
                  labelText: 'Confirmar Contraseña',
                  labelStyle: TextStyle(color: Colors.purple),
                ),
                style: TextStyle(color: Colors.purple),
                obscureText: true,
                validator: (value) {
                  if (value != _passwordController.text)
                    return 'Las contraseñas no coinciden';
                  return null;
                },
              ),
              SizedBox(height: 10),
              CheckboxListTile(
                title: Text(
                  'Acepto términos y condiciones',
                  style: TextStyle(color: Colors.purple),
                ),
                value: _aceptoTerminos,
                onChanged: (value) {
                  setState(() {
                    _aceptoTerminos = value ?? false;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
                child: Text(
                  'Registrarse',
                  style: TextStyle(color: Colors.white),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate() && _aceptoTerminos) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('Registro exitoso')));
                  } else if (!_aceptoTerminos) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Debes aceptar los términos')),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
