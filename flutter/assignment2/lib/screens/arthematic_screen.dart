import 'package:flutter/material.dart';

class ArthematicScreen extends StatelessWidget {
  const ArthematicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Arithematic Screen"),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(8),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {},
            child: Text("Area of circle", style: TextStyle(fontSize: 20)),
          ),
        ),
      ),
    );
  }
}
