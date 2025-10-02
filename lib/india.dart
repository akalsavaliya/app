import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class Colorking extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Container(
        height: 500,
        width: 300,
        color: Colors.white,
        child:Center(
          child: Container(
            height: 480,
            width: 300,
            decoration: BoxDecoration(
              color: Colors.orange,
              border: Border.all(color: Colors.black,width: 2),
            ),
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 320,
              width: 300,
              color: Colors.white,

              alignment: Alignment.bottomCenter,
              child: Container(
                height: 160,
                width: 300,
                color: Colors.green,

                alignment: Alignment.bottomCenter,
                child:Container(
                  child: Baseline(

                    baseline: -190,
                    baselineType: TextBaseline.alphabetic,
                    child:Image.asset(
                      "assets/img.png",
                      height: 100,
                      width: 100,
                    ),
                  ),



                ),
              ),
            ),
          ),
        ),

      ),


    );

  }
}


