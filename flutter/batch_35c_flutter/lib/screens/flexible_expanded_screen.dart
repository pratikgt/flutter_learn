import 'package:flutter/material.dart';
import 'package:batch_35c_flutter/common/snackbar.dart';

class FlexibleExpandedScreen extends StatelessWidget {
  const FlexibleExpandedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flexible Expanded Screen"),
        backgroundColor: Colors.orange,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: GestureDetector(
              onTap: () {
                showMySnackBar(
                  context: context,
                  message: 'I am container 1',
                  color: Colors.black,
                );
              },
              child: Container(
                alignment: Alignment.center,
                width: double.infinity,
                color: Colors.blue,
                child: const Text(
                  'This is container 1',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: GestureDetector(
              onDoubleTap: () {
                showMySnackBar(
                  context: context,
                  message: 'I am container 2',
                  color: Colors.red,
                );
              },
              child: Container(
                width: double.infinity,
                color: Colors.green,
                alignment: Alignment.center,
                child: const Text(
                  'This is container 2',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
