import 'package:flutter/material.dart';

class MyRowDemo1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Padding(padding: EdgeInsets.all(8.0),
            child: SingleChildScrollView(// 👈 only horizontal scroll
              child: Column(
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Container(
                          margin: EdgeInsets.only(bottom: 11),
                          height: 200,
                          width: 200,
                          color: Colors.red,
                        ),
                        Container(
                          margin: EdgeInsets.only(bottom: 11),
                          height: 200,
                          width: 200,
                          color: Colors.green,
                        ),
                        Container(
                          margin: EdgeInsets.only(bottom: 11),
                          height: 200,
                          width: 200,
                          color: Colors.yellow,
                        ),
                        Container(
                          margin: EdgeInsets.only(bottom: 11),
                          height: 200,
                          width: 200,
                          color: Colors.white10,
                        ),
                        Container(
                          margin: EdgeInsets.only(bottom: 11),
                          height: 200,

                          color: Colors.red,
                        ),
                      ],
                    ),
                  ),

                  Container(
                    margin: EdgeInsets.only(bottom: 11),
                    height: 200,

                    color: Colors.red,
                  ),

                  Container(
                    margin: EdgeInsets.only(bottom: 11),
                    height: 200,

                    color: Colors.red,
                  ),
                  SizedBox(width: 10),
                  Container(
                    margin: EdgeInsets.only(bottom: 11),
                    height: 200,

                    color: Colors.red,
                  ),

                  Container(
                    margin: EdgeInsets.only(bottom: 11),
                    height: 200,

                    color: Colors.red,
                  ),

                  Container(
                    margin: EdgeInsets.only(bottom: 11),
                    height: 200,

                    color: Colors.red,
                  ),


                ],

            ),
          ),
        ),
      ),
    );
  }
}
