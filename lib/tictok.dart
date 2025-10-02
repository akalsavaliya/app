import 'package:flutter/material.dart';

class StackDemo2 extends StatelessWidget {
  const StackDemo2({super.key});

  // ✅ function to create one box
  Widget buildBox(double top, double left) {
    return Positioned(
      top: top,
      left: left,
      child: Container(
        height: 100,
        width: 100,
        color: Colors.tealAccent[400] ,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Center(
        child: Container(
          height: 400,
          width: 450,
          color: Colors.black,
          child: Stack(
            children: [
              // 1st row
              buildBox(25, 25),
              buildBox(25, 175),
              buildBox(25, 325),

              // 2nd row
              buildBox(150, 25),
              buildBox(150, 175),
              buildBox(150, 325),

              // 3rd row
              buildBox(275, 25),
              buildBox(275, 175),
              buildBox(275, 325),
            ],
          ),
        ),
      ),
    );
  }
}
