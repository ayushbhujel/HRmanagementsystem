import 'package:flutter/material.dart';
import 'package:hrsmanage/Data/Notes.dart';
import 'package:hrsmanage/Data/statehandler.dart';
import 'package:hrsmanage/Listmappage.dart';
import 'package:hrsmanage/firstpage.dart';
import 'package:hrsmanage/listmapHandler.dart';
import 'package:hrsmanage/splashscreen.dart';
import 'package:provider/provider.dart';

import 'change.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
       primaryColor: Colors.red,
      ),
      home: ChangeNotifierProvider(
      create : (context ) => Listmaphandler(),
      child : Listmappage(),

      )
    );
  }
}

class MyHomePage extends StatefulWidget  {

  const MyHomePage({super.key, title});
  @override
  State<MyHomePage> createState() => MyHomePageState();
}

class MyHomePageState extends State<MyHomePage> with SingleTickerProviderStateMixin {

late AnimationController loginanimationcon;
late Animation<Offset> loginanimation;
var no1 = TextEditingController();
var no2 = TextEditingController();
bool _password = true ;



@override
void initState() {
  super.initState();
loginanimationcon = AnimationController(vsync: this , duration: Duration(seconds: 1));
loginanimation = Tween<Offset>
  (begin: Offset(0.0,1.0),
    end: Offset(0.0,0.0) ).animate(
    CurvedAnimation(parent:loginanimationcon ,
        curve: Curves.easeOut)
);
 loginanimationcon.forward();
}
@override
  void dispose() {
    loginanimationcon.dispose();
    no1.dispose();
    no2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(


      appBar: AppBar(
        title: Text(''),
      ),
      body: Stack(
        children:[
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
            color: Colors.red.shade400
            ),
          ),

          Center(
            child:
                  SingleChildScrollView(
                    child: SlideTransition(
                      position: loginanimation,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width:360,
                          height: 400,

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(30),
                                topRight: Radius.circular(30),
                                bottomLeft: Radius.circular(10),
                                bottomRight: Radius.circular(10)
                            ),
                            color: Colors.white70
                          ),

                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: Text("Login Page",style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),),
                              ),

                              SizedBox(
                              height: 20,
                              ),

                              Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: TextField(
                                  keyboardType: TextInputType.text,
                                  controller: no1,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                                    prefixIcon: Icon(Icons.email),
                                    labelText: 'username',
                                    labelStyle: TextStyle(fontSize: 20) ,
                                  ),
                                ),
                              ),

                              SizedBox(
                                height: 20,
                              ),

                              Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: TextField(
                                  controller: no2,
                                  obscureText: _password,
                                  decoration: InputDecoration(
                                    label: Text('Password'),
                                    labelStyle: TextStyle(fontSize: 20),
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                                    prefixIcon: Icon(Icons.password) ,
                                    prefixIconColor: Colors.black,
                                    suffixIcon: IconButton(
                                         icon: Icon(
                                           _password ? Icons.visibility : Icons.visibility_off,
                                         ),
                                      onPressed: (){
                                        setState(() {
                                           _password=!_password;
                                        });
                                      } ,
                                    ),
                                  ),


                                ),
                              ),

                              SizedBox(
                                height: 20,
                              ),

                              ElevatedButton(onPressed: (){

                            login();

                              },
                                  style:
                                  ElevatedButton.styleFrom(
                                    minimumSize: Size(200,60),
                                    backgroundColor: Colors.blue,
                                  )
                                  ,
                                  child: Text('Log in',style: TextStyle(color: Colors.white,fontSize: 20),))
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
        ),
  ]
      )
          );



  }
void login(){
  var name = no1.text.trim();
  var pass = no2.text.trim();
  if( name.isEmpty || pass.isEmpty){
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Error'),
        content: Text('Invalid username or password'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
    return ;
  }
  Navigator.push(context, MaterialPageRoute(builder: (context) => firstpage() ));
}
}
