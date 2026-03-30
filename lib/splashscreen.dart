import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hrsmanage/main.dart';
import 'package:lottie/lottie.dart';

class splashscreen extends StatefulWidget{

  @override
  State<splashscreen> createState() => splashscreenState();
}

class splashscreenState extends State<splashscreen> with SingleTickerProviderStateMixin {
late Animation animation;
late AnimationController animationController;

  @override
  void initState() {
    //Tween animation
 animationController = AnimationController(vsync: this, duration: Duration(seconds: 3));
 animation = Tween(begin: 100.0, end: 105.0).animate(CurvedAnimation(parent: animationController, curve: Curves.bounceIn));
    super.initState();
    animationController.addListener( () {
      setState(() {
      });
    }
    );
    animationController.forward();
    //fading
    Timer(Duration(milliseconds: 20), (){
      setState(() {
        myopac = 1.0;
      });
    });
    //Routing
    Timer(const Duration(seconds: 3), () {
  Navigator.pushReplacement(context, MaterialPageRoute( builder :(context) => MyHomePage(),)
  );

    }
    );
  }
  @override
  void dispose() {
    animationController.dispose();
    super.dispose();

  }
  var myopac = 0.2;

  @override
  Widget build(BuildContext context) {
   return Scaffold(
   body: AnimatedOpacity(
     opacity: myopac,
     duration: Duration(seconds: 2),
     curve: Curves.easeInOutBack,
     child: Container(
       width: double.infinity,
       height: double.infinity,
       decoration: BoxDecoration(
         color: Colors.red
       ),
       child:

       Center(child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
              AnimatedBuilder(
              animation: animation,
                builder: (context, child) => Container(
                  width: animation.value,
                  height: animation.value,
                  child: CircleAvatar(
                    backgroundImage: AssetImage('Assets/images/logo.png'),
                  ),
                ),
              ),
           Text('Human',
             style: TextStyle(
                 fontSize: 35,
                 color: Colors.white,
                 fontWeight: FontWeight.bold),),
           Text('Resource Management',
             style: TextStyle(fontSize: 20,
                 color: Colors.white,
                 fontWeight: FontWeight.bold),),

         ],
       )),

     ),
   ),

   );

  }
}