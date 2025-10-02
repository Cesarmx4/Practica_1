import 'package:flutter/material.dart';
import 'package:flutter_application_1/widget/pagina2.dart';

class pagina1 extends StatefulWidget {
  @override
  State<StatefulWidget> createState(){
    return Disenio();
  }

  
}

class Disenio extends State<pagina1>{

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
      
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children:[
          Center(
            child:Text("Examen"),
          ),
          SizedBox(
            height: 20,
          ),
          SizedBox(
            width: double.infinity,
            child:ElevatedButton(
              onPressed: (){
                //Navigator.push( para que regrese a la pagina 1
                Navigator.pushReplacement( //para que no regrese a la pagina 1
                  context,
                  MaterialPageRoute(builder:(context) => Pagina2()),
                );
              },
              child:Text("Aceptar"),
            ),
          ),
        ],
      ),
    );
  }
  
}
