import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class LeerScreen extends StatelessWidget {
  const LeerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Leer")),
      body: lista(),
      );
  }
}

//Leer lista desde FIREBASE
Future<List> leerLista() async {
  DatabaseReference starCountRef = FirebaseDatabase.instance.ref(
    'peliculas/',
  );
  final snapshot=await starCountRef.get();
  final data =snapshot.value;

  List peliculas = [];

  if(data != null){
    Map mapData=data as Map;
    mapData.forEach((clave,valor){
      peliculas.add(
        {
            'titulo':clave,
            'protagonista':valor['protagonista'],
            'anio':valor['anio'],
            'genero':valor['genero'],
      }
      );
    });
  }
  return peliculas;
}

//VER LISTA
Widget lista() {  
  return FutureBuilder(
    future: leerLista(),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        final data = snapshot.data!;

        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final item = data[index];

            return ListTile(title: Text(item['titulo']), subtitle: Text(item['protagonista']));
          },
        );
      } else {
        return Text("NO HAY DATA");
      }
    },
  );
}
