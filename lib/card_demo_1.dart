import 'package:flutter/material.dart';



class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CardDemo1(),
    );
  }
}

class CardDemo1 extends StatefulWidget {
  @override
  _CardDemo1State createState() => _CardDemo1State();
}

class _CardDemo1State extends State<CardDemo1> {
  bool isFavorite = false; // State variable for heart toggle

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Card Demo")),
      body: Padding(
        padding: EdgeInsets.only(left: 10, right: 10, top: 10),
        child: SingleChildScrollView(
          child: Card(
            elevation: 10,
            child: Column(
              mainAxisSize: MainAxisSize.min, // Column takes only needed space
              children: [
                ListTile(
                  title: Text("Akaal Store"),
                  subtitle: Text("the product by akal 47"),
                  trailing: IconButton(
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.red : Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        isFavorite = !isFavorite; // Toggle favorite
                      });
                    },
                  ),
                ),
                Image.network(
                  'https://plus.unsplash.com/premium_photo-1664392147011-2a720f214e01?q=80&w=878&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  height: 228,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    "Images from Unsplash are typically free to use, even commercially, without the need for attribution. However, it's always advisable to check the specific licensing terms on the Unsplash website to ensure compliance with their guidelines.",
                    textAlign: TextAlign.center,
                  ),
                ),
                OverflowBar(
                  alignment: MainAxisAlignment.end,
                  children: [
                    MaterialButton(
                      onPressed: () {},
                      child: Text(
                        "Add to Cart",
                        style: TextStyle(color: Colors.orange),
                      ),
                      color: Colors.white60,
                    ),
                    SizedBox(width: 10),
                    MaterialButton(
                      onPressed: () {},
                      child: Text(
                        "Buy Now",
                        style: TextStyle(color: Colors.orange),
                      ),
                      color: Colors.white60,
                    ),
                    SizedBox(width: 10),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}