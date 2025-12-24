import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class GuardarScreen extends StatelessWidget {
  const GuardarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Guardar")),
      body: formulario(),
    );
  }
}

Widget formulario() {
  TextEditingController titulo = TextEditingController();
  TextEditingController protagonista = TextEditingController();
  TextEditingController anio = TextEditingController();
  TextEditingController genero = TextEditingController();

  return Column(
    children: [
      TextField(
        controller: titulo,
        decoration: InputDecoration(label: Text("Ingresar título")),
      ),

      TextField(
        controller: protagonista,
        decoration: InputDecoration(label: Text("Ingresar protagonista")),
      ),

      TextField(
        controller: anio,
        decoration: InputDecoration(label: Text("Ingresar anio")),
      ),

      TextField(
        controller: genero,
        decoration: InputDecoration(label: Text("Ingresar género")),
      ),

      FilledButton(onPressed: () => guardar(titulo, protagonista, anio, genero), child: Text("Guardar")),
    ],
  );
}

Future<void> guardar(titulo, protagonista, anio, genero) async {
  DatabaseReference ref = FirebaseDatabase.instance.ref("peliculas/${titulo.text}");

  await ref.set({
    "protagonista": protagonista.text,
    "anio": anio.text,
    "genero": genero.text,
  });
}
