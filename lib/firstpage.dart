import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class firstpage extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      bottomNavigationBar: 
      BottomNavigationBar(items:[
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home', backgroundColor: Colors.red,),
        BottomNavigationBarItem(icon: Icon(Icons.task), label: 'Task', backgroundColor: Colors.red),
        BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History', backgroundColor: Colors.blue.shade200)
      ],
      backgroundColor: Colors.blue,

      ),
      body:
      Container(
        
      )
      ,
    );

  }


}