import 'package:flutter/material.dart';

class FlutterLayoutScreen extends StatelessWidget {
  const FlutterLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Flutter Layout With Icons"), centerTitle: true),

      // Main Body
      body: Center(
        child: Container(
          width: 320,
          height: 100,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade600, width: 1.5),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.call, size: 26, color: Colors.black87),
                  SizedBox(height: 6),
                  Text(
                    "CALL",
                    style: TextStyle(
                      fontSize: 13,
                      letterSpacing: 0.6,
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // 2nd Column — ROUTE
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.near_me, size: 26, color: Colors.green),
                  SizedBox(height: 6),
                  Text(
                    "ROUTE",
                    style: TextStyle(
                      fontSize: 13,
                      letterSpacing: 0.6,
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // 3rd Column — SHARE
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.share, size: 26, color: Colors.teal),
                  SizedBox(height: 6),
                  Text(
                    "SHARE",
                    style: TextStyle(
                      fontSize: 13,
                      letterSpacing: 0.6,
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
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
