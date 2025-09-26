import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class CalculadoraIMC extends StatefulWidget {
  @override
  _CalculadoraIMCState createState() => _CalculadoraIMCState();
}

class _CalculadoraIMCState extends State<CalculadoraIMC> {
  final _pesoController = TextEditingController();
  final _alturaController = TextEditingController();
  double? imc;

  void calcularIMC() {
    double peso = double.tryParse(_pesoController.text) ?? 0;
    double altura = double.tryParse(_alturaController.text) ?? 0;
    if (peso > 0 && altura > 0) {
      setState(() {
        imc = peso / (altura * altura);
      });
    }
  }

  String getEmoji(double imc) {
    if (imc < 18.5) return '😟';
    if (imc < 25) return '🥳';
    if (imc < 30) return '⚠️';
    return '😱';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Calculadora IMC',
          style: TextStyle(color: Colors.deepPurple),
        ),
        iconTheme: IconThemeData(color: Colors.deepPurple),
      ),
      drawer: AppDrawer(),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _pesoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Peso (kg)',
                labelStyle: TextStyle(color: Colors.deepPurple),
              ),
              style: TextStyle(color: Colors.deepPurple),
            ),
            TextField(
              controller: _alturaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Altura (m)',
                labelStyle: TextStyle(color: Colors.deepPurple),
              ),
              style: TextStyle(color: Colors.deepPurple),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
              ),
              onPressed: calcularIMC,
              child: Text(
                'Calcular IMC',
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 20),
            if (imc != null)
              Text(
                'Tu IMC es: ${imc!.toStringAsFixed(2)} ${getEmoji(imc!)}',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
