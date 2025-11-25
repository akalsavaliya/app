import 'package:flutter/material.dart';
class ListTile1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var arrnames=['akal','savaliya','kalubhai','jay','swaminarayan','hari','ghanshayam'];
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Akaal List'),
        ),

            body: ListView.separated(itemBuilder: (context, index) {
              return ListTile(
                leading:Text('${index+1}'),
                title: Text(arrnames[index]),
                subtitle: Text('number'),
                trailing: Icon(Icons.favorite_border),
              );

            },
              itemCount: arrnames.length,
              separatorBuilder: (context, index){
                return Divider(height: 20,thickness: 1,);
              },
            )

      ),
    );
  }
}
