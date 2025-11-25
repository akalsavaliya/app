import 'package:flutter/material.dart';

class RowColumnDemo1  extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Center(
          child: Padding(padding: EdgeInsets.only(left: 50,right: 50),
          child: Container(
              decoration: BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(30)),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(blue: 2), // Shadow color with transparency
                      offset: const Offset(2,0), // Shadow displaced downward
                      blurRadius: 8.0, // Softens the shadow
                      spreadRadius: 2.0, // Extends shadow outward
                    ),
                  ],
                  border: Border.all(
                      style: BorderStyle.solid,
                      color: Colors.blue,
                      width: 2,
                  )

              ),
            height: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                showrow(),
                showrow(),
                showrow(),
                showrow(),

              ],
            ),
          ),

          ),
        ),
    );
  }
Widget showButton(){
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          width: 1,
          color: Colors.black,
          style: BorderStyle.solid
        )
      ),
  child: IconButton(onPressed: () {
  print("button clicked...");
  }, icon: Icon(Icons.minimize),
  ),
    );
}
 Widget showrow() {
    return Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        showButton(),
        showButton(),
        showButton(),
        showButton()
      ],
    );
 }
}
