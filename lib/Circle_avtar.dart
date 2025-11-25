import 'package:flutter/material.dart';

class circle_avtar extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("AK"),
        ),
        body: Center(
          child: CircleAvatar(
            child: Container(
              width: 35,
              height: 35,
              child: Column(
                 children: [
                   Container(
                       width: 30,
                        height: 30,
                   child: Image.asset('assets/img.png')),

                   FittedBox(
                     fit: BoxFit.scaleDown,
                     child: Text(
                       "akaal",
                       style: TextStyle(fontSize: 20),
                     ),
                   )


                   ],
              ),
            ),

            backgroundColor: Colors.green,
            maxRadius: 35,
          ),
        ),
      ),
    );
  }
}
