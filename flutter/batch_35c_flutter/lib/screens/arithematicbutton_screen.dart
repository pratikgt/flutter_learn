import 'package:flutter/material.dart';

// stless : not changing

class ArithematicbuttonScreen extends StatefulWidget {
  const ArithematicbuttonScreen({super.key});

  @override
  State<ArithematicbuttonScreen> createState() =>
      _ArithematicButtonScreenState();
}

class _ArithematicButtonScreenState extends State<ArithematicbuttonScreen> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  String? group = "add";

  // global key
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  int result = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Arithmetic Button Screen",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.redAccent,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              // First text field
              TextFormField(
                // validation
                keyboardType: TextInputType.number,
                controller: firstController,
                decoration: InputDecoration(
                  // validator
                  labelText: "Enter first number",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  prefixIcon: const Icon(
                    Icons.looks_one_rounded,
                    color: Colors.redAccent,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter first number";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Second text field
              TextFormField(
                // validation
                keyboardType: TextInputType.number,

                controller: secondController,
                decoration: InputDecoration(
                  labelText: "Enter second number",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  prefixIcon: const Icon(
                    Icons.looks_two_rounded,
                    color: Colors.redAccent,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter second number";
                  }
                  return null;
                },
              ),
              Column(
                children: [
                  ListTile(
                    title: const Text('Addition'),
                    leading: Radio(
                      value: 'add',
                      groupValue: group,
                      onChanged: (String? value) {
                        setState(() {
                          group = value;
                        });
                      },
                    ),
                  ),
                  ListTile(
                    title: const Text('Subtraction'),
                    leading: Radio(
                      value: 'sub',
                      groupValue: group,
                      onChanged: (String? value) {
                        setState(() {
                          group = value;
                        });
                      },
                    ),
                  ),
                  ListTile(
                    title: const Text('Multiplication'),
                    leading: Radio(
                      value: 'mul',
                      groupValue: group,
                      onChanged: (String? value) {
                        setState(() {
                          group = value;
                        });
                      },
                    ),
                  ),
                  ListTile(
                    title: const Text('Division'),
                    leading: Radio(
                      value: 'div',
                      groupValue: group,
                      onChanged: (String? value) {
                        setState(() {
                          group = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (_formkey.currentState!.validate()) {
                        int firstNumber = int.parse(firstController.text);
                        int secondNumber = int.parse(secondController.text);
                        result = firstNumber + secondNumber;
                      }
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.redAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                  ),
                  child: const Text(
                    "Calculate",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 8),
              Text("Result is :$result", style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }
}
