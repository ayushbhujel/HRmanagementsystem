import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hrsmanage/listmapHandler.dart';
import 'package:provider/provider.dart';

class Listmappage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('The List page handle'),
      ),
      body: Consumer<Listmaphandler>(builder: (ctx,provider,__){

          var alldata = provider.getdata();
          return alldata.isNotEmpty ? ListView.builder(
              itemCount: alldata.length,
              itemBuilder: (_ , index){
            return ListTile(
              leading: Text('$index'),
            title: Text('${alldata[index]['name']}'),
              subtitle: Text('${alldata[index]['Conatact']}') ,

          );

        }) : Center(child: Text(" Empty Data ") );

      }) ,
      
      floatingActionButton: FloatingActionButton(onPressed: (){
        context.read<Listmaphandler>().adddata({
          "name" : "Aayush",
          "Conatact" : "9851001970"

        });

        
      }, child: Icon(Icons.add),),
      
    );
  }
  
  
  
}