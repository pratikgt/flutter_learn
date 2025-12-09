import 'package:flutter/material.dart';

class ArthematicScreen extends StatefulWidget {
  const ArthematicScreen({super.key});

  @override
  State<ArthematicScreen> createState() => _ArthematicScreenState();
}

class _ArthematicScreenState extends State<ArthematicScreen> {
  //controller
  final TextEditingController firstController = TextEditingController();

  final TextEditingController secondController = TextEditingController();
  //global key

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  int result = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Arithmetic Screen"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Form(
          key: _formKey,
          child: Column(
            // multi child
            children: [
              TextFormField(
                  //validation

                  controller: firstController,
                  keyboardType: TextInputType.number,
                  // onChanged: (value) {
                  //   first = int.tryParse(value) ?? 0;
                  // },
                  decoration: InputDecoration(
                    labelText: "Enter first no",
                    hintText: "e.g 2",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter first number';
                    }
                    if (int.tryParse(value) == null) {
                      return 'Please enter a valid number';
                    }
                    return null;
                  }),
              SizedBox(height: 8),
              TextFormField(
                controller: secondController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter second no",
                  hintText: "e.g 4",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter second number';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),
              // Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      result = (int.tryParse(firstController.text) ?? 0) +
                          (int.tryParse(secondController.text) ?? 0);
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  child: Text(
                    "Sum",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
              SizedBox(height: 8),
              Text("Result is : 0", style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }
}
