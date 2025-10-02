import 'package:flutter/material.dart';
import 'package:flutter_application_1/widget2/pagina2.dart';

class pagina1 extends StatefulWidget {
  @override
  State<StatefulWidget> createState(){
    return Disenio();
  }

  
}

class Disenio extends State<pagina1>{

  final TextEditingController usuario = TextEditingController();
  final TextEditingController password = TextEditingController();

  void Enviar(){
    final String u = usuario.text;
    final String p = password.text;

    setState(() {
      Navigator.push( //para que regrese a la pagina 1
        context,
        MaterialPageRoute(builder:(context) => Pagina2(
          usu : u,
          pass : p,
        )),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pagina 1",
        style: TextStyle(
          fontSize: 25,
          color: Colors.white,
        ),
        ),
        backgroundColor: Colors.blue,
      ),
      
      body: Padding(
        padding: EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children:[
            Center(
              child:Text("Login"),
            ),
            SizedBox( //espacio entre los textos
              height: 20,
            ),
            TextField(
              controller: usuario,
              decoration: InputDecoration(
                labelText: "Usuario",
              ),
            ),           
            TextField(
              controller: password,
              decoration: InputDecoration(
                labelText: "Password",
              ),
            ),
        
            SizedBox( //espacio entre los textos
              height: 20,
            ),
            
            SizedBox(
              width: double.infinity,
              child:ElevatedButton(
                onPressed: Enviar,
                child:Text("Aceptar"),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
}