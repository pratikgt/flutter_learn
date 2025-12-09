import 'package:flutter/material.dart';

class ContainerScreen extends StatelessWidget {
  const ContainerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Container Screen'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(0),

        // child: Center(
        //   child: Container(
        //     height: 200,
        //     width: 200,
        //     alignment: Alignment.center,
        //     decoration: BoxDecoration(
        //       shape: BoxShape.circle,
        //       color: Colors.blue,
        //       border: Border.all(
        //         color: Colors.black,
        //         width: 2,
        //       ),
        //     ),
        //     child: const Center(
        //       child: Text(
        //         'This is a Container',
        //         style: TextStyle(
        //           color: Colors.white,
        //         ),
        //       ),
        //     ),
        //   ),
        // ),
        child: Container(
          height: double.infinity,
          width: double.infinity,
          color: Colors.amber,
          alignment: Alignment.centerRight,
          child: Text(
            'Hello',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}
