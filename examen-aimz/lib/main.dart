import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar( 
          leading: Icon(Icons.home),
          title: Text("Ejercicio flutter") ,
          actions:[
            IconButton(
              onPressed: () => true, icon: const Icon(Icons.add_alert)
              ),
              IconButton(
              onPressed: () => true, icon: const Icon(Icons.add_call)
              ),
               IconButton(
              onPressed: () => true, icon: const Icon(Icons.add_a_photo)
              )
              
          ],
        ),
// cuerpo 
        body: Column(
          children: [
            ContactCard("Juan","  20215222", "  Tegucigalpa", " juan@gmail.com" , "18") ,
            ContactCard("Pedro"," 2854226", " San Pedro", " pedro@gmail.com" ,"20 "),
             ContactCard("Marco"," 21534619", " Siguatepeque", " Marco@gmail.com" ,"19"),
            ]
        ),
      ),

    );
  }
}
class ContactCard extends StatelessWidget{
  const ContactCard (this.nombre, this.telefono, this.direccion, this.email, this.edad, {super.key});


final String nombre;
final String telefono;
final String direccion;
final String email;
final String edad;

  @override
Widget build( BuildContext context){
  return Center(
    child: Card(
      child: InkWell(
        child: SizedBox(
          width: 300,
          height: 100,
          child: Text("Este es ${nombre}, telefono: ${telefono}, direccion: ${direccion}, email: ${email } edad: ${edad}"),
        ),
      ),
    ),
  );
}
}