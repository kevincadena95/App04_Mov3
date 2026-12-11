import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MiApp4());
}

class MiApp4 extends StatelessWidget {
  const MiApp4({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Cuerpo(),
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("App 04"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.keyboard_rounded)),
        ],
      ),
      body: Column(
        children: [
          Text("Ingrese los Datos Indicados"),
          inputNombre(),
          inputEdad(),
          ElevatedButton(
            onPressed: () => calcularBono(context),
            child: Text("Ingresar"),
          ),
        ],
      ),
    );
  }
}

TextEditingController _nombre = TextEditingController();
TextEditingController _edad = TextEditingController();

Widget inputNombre() {
  return (TextField(
    controller: _nombre,
    style: TextStyle(
      fontSize: 20,
      color: const Color.fromARGB(255, 28, 15, 212),
    ),
    decoration: InputDecoration(
      border: OutlineInputBorder(),
      label: Text("Nombre"),
    ),
  ));
}

Widget inputEdad() {
  return (TextField(
    controller: _edad,
    style: TextStyle(
      fontSize: 20,
      color: const Color.fromARGB(255, 28, 15, 212),
    ),
    decoration: InputDecoration(
      border: OutlineInputBorder(),
      label: Text("Edad"),
    ),
  ));
}

void calcularBono(BuildContext context) {
  int edad = int.parse(_edad.text);
  double valorBoleto = 78;
  String mensaje;

  if (edad > 65) {
    valorBoleto = valorBoleto - (valorBoleto * 0.45);

    mensaje = "Se aplico un descuento del 45% al precio del boleto, el precio total es de: $valorBoleto";
  } else if (edad < 18) {
    valorBoleto = valorBoleto - (valorBoleto * 0.50);

    mensaje = "Se aplico un descuento del 50% al precio del boleto, el precio total es de: $valorBoleto";
  } else {
    mensaje = "El precio del boleto es de: $valorBoleto";
  }

  showDialog(context: context, builder: (context) {
    return AlertDialog(
      title: Text("Total:"),
      content: Text(mensaje),
    );
  });
}
