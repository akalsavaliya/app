import 'package:flutter/material.dart';
class list_view_1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var arrnames=['akal','savaliya','kalubhai','jay','swaminarayan','hari','ghanshayam'];
    return MaterialApp(
    home: Center(
        child: ListView.separated(itemBuilder: (context, index) {
          return Text(arrnames[index],style: TextStyle(fontSize: 21,fontWeight: FontWeight.w500,decoration:  TextDecoration.none,color: Colors.black),);
        },
        itemCount: arrnames.length,
          separatorBuilder: (context, index){
              return Divider(height: 44,);
          },
        )
      ),
    );
  }
}
