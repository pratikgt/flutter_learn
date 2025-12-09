import 'package:flutter/material.dart';

class ReachtextScreen extends StatelessWidget {
  const ReachtextScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Rich Text Screen")),
      body: Column(
        children: [
          Container(
            width: 300,
            color: Colors.blueGrey,
            child: Text(
              "Hello World.",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ),
          Container(
            width: 300,
            color: Colors.green,
            child: Text(
              "My name is pratik gautam.",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
          Container(
            width: 300,
            color: Colors.green,
            child: RichText(
              text: const TextSpan(
                text: 'hello',
                style: TextStyle(color: Colors.black, fontSize: 30),
                children: <TextSpan>[
                  TextSpan(
                    text: 'Bold',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.amberAccent,
                      fontSize: 40,
                    ),
                  ),
                  TextSpan(text: 'World!'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
