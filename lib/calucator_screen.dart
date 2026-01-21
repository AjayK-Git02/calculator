import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  //variables for calculator
  String output = "0";
  String _output = "0";
  double num1 = 0.0;
  double num2 = 0.0;
  //MAKING VALUE FOR OPTRATOR
  String operand = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: Text(
          'Calculator',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white),
        ),
        backgroundColor: Colors.grey[850],
      ),
      body: Column(
        children: [
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
            child: Text(
              output,
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          const Expanded(child: Divider(color: Colors.white)),
          Column(
            children: [
              Row(
                children: [
                  buildButton("7",Colors.grey[500]!),
                  buildButton("8",Colors.grey[500]!),
                  buildButton("9", Colors.grey[500]!),
                  buildButton("/", Colors.deepOrange),

                ],
              ),
              Row(
                children: [
                  buildButton("4",Colors.grey[500]!),
                  buildButton("5",Colors.grey[500]!),
                  buildButton("6", Colors.grey[500]!),
                  buildButton("*", Colors.deepOrange),

                ],
              ),
              Row(
                children: [
                  buildButton("1",Colors.grey[500]!),
                  buildButton("2",Colors.grey[500]!),
                  buildButton("3", Colors.grey[500]!),
                  buildButton("-", Colors.deepOrange),

                ],
              ),
              Row(
                children: [
                  buildButton("0",Colors.grey[500]!),
                  buildButton("C",Colors.red),
                  buildButton("=", Colors.green),
                  buildButton("+", Colors.deepOrange),

                ],
              ),
              
            ],
          )
        ],
      ),
    );
  }

  Widget buildButton(String buttonText, Color buttonColor) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(24),
            backgroundColor: buttonColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: Text(
            buttonText,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
