import 'package:flutter/material.dart';
class input_widget1 extends StatelessWidget {
  var emailText=TextEditingController();
  var pwdText=TextEditingController();


  @override
  Widget build(BuildContext context) {
   return MaterialApp(
     home: Scaffold(
       appBar: AppBar(
         title: Text('Hello'),
       ),
       body: Center(child: Container(
               width: 300,
               child: Column(
                 mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: emailText,
                  decoration: InputDecoration(
                    hintText: "Enter Your Email..",
                    focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(
                        color: Colors.black87,
                      width: 2,
                    )
                ),
                    enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(
                      color: Colors.blueGrey,
                      width: 2,
                    )

                ),
                    disabledBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(15),
                   borderSide: BorderSide(
                     color: Colors.blueGrey,
                     width: 2,
                   )

               ),

                    suffixIcon: IconButton(
                        icon: Icon(Icons.remove_red_eye),
                      onPressed: (){},
                    ),
                    prefixIcon: Icon(Icons.email),
             ),
           ),
                Container(height: 11),
                TextField(
                  controller: pwdText,
                  obscureText: true,
                  decoration: InputDecoration(
                  hintText: "Enter Password Here..",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(

                          )
                      )
                  ),
                ),
                ElevatedButton(onPressed: (){
                  String uEmail=emailText.text.toString();
                  String uPass=pwdText.text;

                    print("Email: $uEmail, Password:$uPass");

                },
                    child: Text('login'))
         ],
       ),
       )),
     ),
   );
  }
}
