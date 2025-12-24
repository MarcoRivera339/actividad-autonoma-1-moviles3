import 'package:app_crud/screens/GuardarScreen.dart';
import 'package:app_crud/screens/LeerScreen.dart';
import 'package:app_crud/screens/LoginScreen.dart';
import 'package:app_crud/screens/RegistroScreen.dart';
import 'package:flutter/material.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
runApp(MiAplicacion());
}

class MiAplicacion extends StatelessWidget {
  const MiAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //rutas
      routes: {
        "/login":(context)=>LoginScreen(),
        "/registro":(context)=>RegistroScreen(),
        "/guardar":(context)=>GuardarScreen(),
        "/leer":(context)=>LeerScreen(),
      },
      home: Cuerpo(),
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("FIREBASE"),),
      body: Column(
        children: [
          FilledButton(onPressed: ()=>Navigator.pushNamed(context, "/login"), child: Text("Login")),
          FilledButton(onPressed: ()=>Navigator.pushNamed(context, "/leer"), child: Text("Leer")),
        ],
      ),
    );
  }
}
