import 'package:flutter/material.dart';
class ListViewDemo1 extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("List of Contary"),),
      body: ListView(
        padding: EdgeInsets.all(10),
        children: [
          displayView("India",1),
          displayView("Russia",2),
          displayView("China",3),
          displayView("Brazil",4),
          displayView("Canada",5),
          displayView("Australia", 6),
          displayView("Germany", 7),


        ],
      ),
      ),
    );
  }
  Widget displayView(String country,int index)
  {
    return Container(

        padding:  EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(),
        ),

        child: ListTile(title: Text(country),
        subtitle: Text('This Country is my Love...'),
          leading: CircleAvatar(backgroundImage: NetworkImage("https://picsum.photos/64?random=$index"),),
          trailing: Icon(Icons.star),
        ),

    );
  }
}
