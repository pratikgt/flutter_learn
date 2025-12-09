import 'package:flutter/material.dart';

class AreaOfCircleScreen extends StatefulWidget {
  const AreaOfCircleScreen({super.key});

  @override
  State<AreaOfCircleScreen> createState() => _AreaOfCircleScreenState();
}

class _AreaOfCircleScreenState extends State<AreaOfCircleScreen> {
  final TextEditingController radiusController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  double Area = 0.0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculate Area OF Circle"),
        backgroundColor: const Color.fromARGB(255, 232, 155, 127),
        foregroundColor: Colors.black,
      ),
      backgroundColor: const Color.fromARGB(255, 149, 211, 243),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                keyboardType: TextInputType.number,
                controller: radiusController,
                decoration: InputDecoration(
                    labelText: "Enter Radius",
                    labelStyle: TextStyle(color: Colors.black),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10.0)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.red,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.green,
                        width: 2.0,
                      ),
                    )),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please, Enter Radius";
                  }
                  return null;
                },
              ),
              SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      double radius = (double.parse(radiusController.text));
                      setState(() {
                        Area = ((22 / 7) * radius * radius);
                      });
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 227, 74, 74),
                    foregroundColor: Colors.black,
                  ),
                  child: (Text(
                    "Check",
                    style: TextStyle(fontSize: 18, color: Colors.black),
                  )),
                ),
              ),
              SizedBox(height: 15),
              Text("Area of Circle is : $Area", style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }
}
