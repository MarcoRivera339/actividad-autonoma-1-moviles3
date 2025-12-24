import 'package:flutter/material.dart';

class RegistroScreen extends StatelessWidget {
  const RegistroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registro"),),
      body: formulario(),
    );
  }
}

Widget formulario(){
TextEditingController correo = TextEditingController();
TextEditingController contrasenia = TextEditingController();


  return Column( children: [
    TextField(
      controller: correo,
      decoration: InputDecoration(
        label: Text("Ingresar correo")
      ),
    ),

    TextField(
      controller: contrasenia,
      decoration: InputDecoration(
        label: Text("Ingresar contrasenia")
      ),
    ),


    FilledButton(onPressed: ()=>(), child: Text("Registro"))
  ],);
}