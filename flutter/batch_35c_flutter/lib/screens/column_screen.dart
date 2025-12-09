import 'package:flutter/material.dart';

class ColumnScreen extends StatelessWidget {
  const ColumnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Column"), centerTitle: true),
      // Main Body
      body: Container(
        width: double.infinity,
        color: Colors.yellow,
        child: Column(
          // // mainAxisAlignment: MainAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          // //mainAxisALignment: MainAxisAlignment.end,
          // //mainAxisALignment: MainAxisAlignment.spaceAround,
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          // //mainAxisALignment: MainAxisAlignment.spaceEvenly,
          // children: const [
          //   Icon(Icons.star, size: 50),
          //   Icon(Icons.star, size: 50),
          //   Column(mainAxisAlignment: MainAxisAlignment.end, children: [
          //     Icon(Icons.star, size: 50),
          //   ]),
          // ],

          // crossAxisAlignment: CrossAxisAlignment.start,
          // crossAxisAlignment: CrossAxisAlignment.center,
          //crossAxisAlignment: CrossAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            TextButton(onPressed: () {}, child: const Text("Button 1")),
            ElevatedButton(onPressed: () {}, child: const Text("Button 2")),
            OutlinedButton(onPressed: () {}, child: const Text("Button 3")),
          ],
        ),
      ),
    );
  }
}
