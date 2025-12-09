import 'package:flutter/material.dart';

class ImageviewScreen extends StatelessWidget {
  const ImageviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Image View Screen",
        ),
        backgroundColor: Colors.purple,
      ),
      body: SafeArea(
          child: Center(
        child: Image.asset(
          'assets/images/img1.jpeg',
          height: 200,
          width: 200,
        ),
      )),
    );
  }
}
