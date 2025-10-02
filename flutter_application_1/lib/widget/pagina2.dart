
import 'package:flutter/material.dart';

class Pagina2 extends StatefulWidget{
  const Pagina2({super.key});

  @override
  State<StatefulWidget> createState(){
    return Otra();
  }
}

class Otra extends State<Pagina2>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pagina 2"),
        backgroundColor: Colors.blue,
      ),
      
      body: Center(
        child: Text("Contenido de la Pagina 2"),
      ),
    );
  }
}