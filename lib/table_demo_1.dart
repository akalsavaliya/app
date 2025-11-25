import 'package:flutter/material.dart';
class TableDemo1 extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('table'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Table(
            border: TableBorder.all(),

          children: [
            TableRow(
              children: [
                Mytext("name"),
                Mytext("50"),
              ]
            ),
            TableRow(
                children: [
                  Mytext("name"),
                  Mytext("50"),
                ]
            ),
            TableRow(
                children: [
                  Mytext("name"),
                  Mytext("50"),
                ]
            ),
          ],
        ),
      ),
      ),
    );

  }
  Widget Mytext(String label)
  {
    return Padding(padding: EdgeInsets.all(8.0),
      child: Text(label,style: TextStyle(
        fontWeight: FontWeight.bold
      ),),
    );
  }
}
