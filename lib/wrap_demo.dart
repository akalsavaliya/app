import 'package:flutter/material.dart';
class wrapDemo1  extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Gallary'),),
        body: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.center,
              children: [
                 showImage("assets/img.png"),
                 showImage("assets/ak.jpg"),
                showImage("assets/img.png"),
                showImage("assets/ak.jpg"),
                showImage("assets/img.png"),
                showImage("assets/ak.jpg"),
                showImage("assets/img.png"),
                showImage("assets/ak.jpg"),   
                showImage("assets/img.png"),
                showImage("assets/ak.jpg"),
                showImage("assets/img.png"),
                showImage("assets/ak.jpg"),
                showImage("assets/img.png"),
                showImage("assets/ak.jpg"),
          
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget showImage(String img) {
    return Padding(padding: EdgeInsets.all(8.0),
      child: Image.asset(img,height: 200,width: 200,fit: BoxFit.cover,),

    );
  }
}
