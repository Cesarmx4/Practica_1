import 'package:flutter/material.dart';

class Pagina2 extends StatefulWidget{

  final String usu;
  final String pass;

  const Pagina2({super.key,
    required this.usu,
    required this.pass,
  });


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
        child: Text("Hola ${widget.usu} tu password es ${widget.pass}"),
      ),
    );
  }
}