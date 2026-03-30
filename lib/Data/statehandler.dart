

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hrsmanage/change.dart';
import 'package:provider/provider.dart';

class statehandle extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    print("Build is called!!");

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("This is Counter")),
      ),

      body: Center(


          child: Consumer<counterprovider>(
            builder : (ctx,_,_) {
              print("consumer is called!!");
              return Text("The Output is ${Provider.of<counterprovider>(
                  ctx, listen: true).getvalue()} : ",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              );
            }
              )
              ),

      floatingActionButton: FloatingActionButton(onPressed: (){
         Provider.of<counterprovider>(context , listen : false).increment();
      },
        child: Icon(Icons.add),
      backgroundColor: Colors.blue,

      ),

    );
  }

}