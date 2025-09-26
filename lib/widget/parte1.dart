import 'package:examen2p1/widget/parte2.dart';
import 'package:flutter/material.dart';

class parte1 extends StatefulWidget{
  @override
  State<StatefulWidget> createState(){
    return Disenio();
  }
}
class Disenio extends State<parte1>{
  final TextEditingController n1 = TextEditingController();
  final TextEditingController n2 = TextEditingController();
  final TextEditingController n3 = TextEditingController();
  final TextEditingController n4 = TextEditingController();
  String res = 'Sin acción';
  
  void accion(){
    
    
    final int num1 = int.tryParse(n1.text)?? 0;
    final int num2 = int.tryParse(n2.text)?? 0;
    final int num3 = int.tryParse(n3.text)?? 0;
    final int num4 = int.tryParse(n4.text)?? 0;
    
    final int suma = num1+num2+num3+num4;
    

    
    
    
    setState((){
      Navigator.push(// enviar a otra pagina con psosibilidad de retornar
                     // Navigator.pushReplacement(//enviar a otra pagina sin posibilidades de retornar)
                     context,
                     MaterialPageRoute(
                      builder:(context) => parte2(
                        promedio: suma,
                        
                      )
                      )
      );
    });
  }

 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
        backgroundColor: Colors.blueAccent,
      ),
      
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,//CENTRAR TEXTO
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
            Expanded(
             flex: 2,
              
              child: Container(
              width: double.infinity,
              color: Colors.red,
              padding: EdgeInsets.all(5),
              child: Text('Examen',
                textAlign: TextAlign.center,
                style: TextStyle(
                fontSize: 30,
                color: Colors.white,
                ),
              
              ),
                       ),
            
                
              ),
            
            Expanded(
              flex: 1,
              
              child: Container(
                
                color: const Color.fromARGB(255, 0, 156, 29),
                
                padding: EdgeInsets.only(left: 5, right: 5,top: 15, bottom: 25),
                width: double.infinity,
                child: ElevatedButton(
                 onPressed: accion,
                  child: Text('Aceptar')
                ),
              ),
                
            ),
           Expanded(
              flex: 5, 
              child: Container(
                width: double.infinity,
                color: const Color.fromARGB(255, 72, 211, 197),
                child: Container(
                  padding: EdgeInsets.all(25),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextField(
                        controller: n1,
                         keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          labelText: 'numero1',
                        ),
                      ),
                      SizedBox(height: 15,
                      ),
                      TextField(
                        controller: n2,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'numero2',
                        ),
                      ),
                      SizedBox(height: 15,
                      ),
                      TextField(
                        controller: n3,
                         keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          labelText: 'numero1',
                        ),
                      ),
                      SizedBox(height: 15,
                      ),
                      TextField(
                        controller: n4,
                         keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          labelText: 'numero1',
                        ),
                      ),
                      SizedBox(height: 15,
                      ),
                      Text ('$res'),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  

  }
}