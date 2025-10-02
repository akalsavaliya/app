import 'package:flutter/material.dart';


class icon1 extends StatelessWidget {
  const icon1({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Icon1(),
    );
  }
}

class Icon1 extends StatefulWidget {
  const Icon1({super.key});

  @override
  _Icon1State createState() => _Icon1State();
}

class _Icon1State extends State<Icon1> {
  bool _isLiked = false; // Track like state

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Clean background
      body: Center(
        child: Container(
          height: 100,
          width: 200,
          color: Colors.transparent, // Background remove
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.delete, size: 20, color: Colors.black), // Delete icon
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(
                      _isLiked ? Icons.favorite : Icons.favorite_border,
                      color: Colors.red, // Instagram jemo red color
                      size: 20,
                    ),
                    onPressed: () {
                      setState(() {
                        _isLiked = !_isLiked; // Toggle heart
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}