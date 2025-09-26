import 'package:flutter/material.dart';

class parte2 extends StatefulWidget{
  final int promedio;
  
  const parte2({
    super.key,
    required this.promedio,
    
    });

  @override
  State<StatefulWidget> createState(){
    return Otra();
  }
}

class Otra extends State<parte2>{
  @override
  Widget build(BuildContext context){

    return Scaffold(
      appBar: AppBar(
        title: Text('Pagina2',
        style: TextStyle(
          color: Colors.white,
        ),
        ),
        backgroundColor: Colors.blueGrey,
      ),
      body:Center(
        child:Column(
          children: [
            Text("promedio: ${widget.promedio/4}"),
            
          ],
        )
      )
    );
  }
}