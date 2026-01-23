import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: CalculatorScreen(),
  ));
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // Variable to store the complete math expression (e.g., "3+4")
  String _output = ""; 
  
  // Variable to show on the screen
  String output = "0";
  bool shouldReset = false; 

 buttonPressed(String buttonText) {
    if (buttonText == "C") {
      // Clear everything
      _output = "";
      output = "0";
      shouldReset = false; // Reset the flag
    } 
    else if (buttonText == "=") {
      _output = calculateResult(_output);
      shouldReset = true; // IMPORTANT: We just finished a sum, so mark it!
    } 
    else if (buttonText == "+" ||
        buttonText == "-" ||
        buttonText == "*" ||
        buttonText == "/") {
      
      // If user presses an operator (like +) after =, we want to continue using the result
      // So we set shouldReset to false to keep the old number
      shouldReset = false; 

      if (_output.endsWith("+") ||
          _output.endsWith("-") ||
          _output.endsWith("*") ||
          _output.endsWith("/")) {
        _output = _output.substring(0, _output.length - 1) + buttonText;
      } else {
        _output = _output + buttonText;
      }
    } 
    else {
      // THIS IS THE FIX FOR NUMBERS:
      if (shouldReset == true) {
        // If we just finished a calculation (e.g. result was 6),
        // and user types 3, we ignore the 6 and start fresh with 3.
        _output = buttonText;
        shouldReset = false;
      } else {
        // Otherwise, keep adding numbers (e.g. 6 becomes 63)
        _output = _output + buttonText;
      }
    }

    setState(() {
      output = _output.isEmpty ? "0" : _output;
    });
  }
  // Helper function to calculate the string expression
  String calculateResult(String expression) {
    try {
      // 1. Find which operator is used
      String operator = "";
      if (expression.contains("+")) {
        operator = "+";
      } else if (expression.contains("-")) {
        operator = "-";
      } else if (expression.contains("*")) {
        operator = "*";
      } else if (expression.contains("/")) {
        operator = "/";
      } else {
        // No operator found, return original (e.g. just "7")
        return expression;
      }

      // 2. Split the string into two numbers based on the operator
      // e.g. "3+4" becomes ["3", "4"]
      List<String> numbers = expression.split(operator);
      
      // Safety check: ensure we have 2 parts
      if (numbers.length < 2) return expression;

      double num1 = double.parse(numbers[0]);
      double num2 = double.parse(numbers[1]);
      double result = 0.0;

      // 3. Perform Math
      switch (operator) {
        case "+":
          result = num1 + num2;
          break;
        case "-":
          result = num1 - num2;
          break;
        case "*":
          result = num1 * num2;
          break;
        case "/":
          result = num1 / num2;
          break;
      }

      // 4. Clean up result (remove .0 if it's a whole number)
      return result.toStringAsFixed(2).replaceAll(RegExp(r'\.00$|0$'), '').replaceAll(RegExp(r'\.$'), '');
      
    } catch (e) {
      return "Error";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text(
          'Calculator',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white),
        ),
        backgroundColor: Colors.grey[850],
      ),
      body: Column(
        children: [
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 12),
            child: Text(
              output,
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          const Expanded(child: Divider(color: Colors.white)),
          SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    buildButton("7", Colors.grey[500]!),
                    buildButton("8", Colors.grey[500]!),
                    buildButton("9", Colors.grey[500]!),
                    buildButton("/", Colors.deepOrange),
                  ],
                ),
                Row(
                  children: [
                    buildButton("4", Colors.grey[500]!),
                    buildButton("5", Colors.grey[500]!),
                    buildButton("6", Colors.grey[500]!),
                    buildButton("*", Colors.deepOrange),
                  ],
                ),
                Row(
                  children: [
                    buildButton("1", Colors.grey[500]!),
                    buildButton("2", Colors.grey[500]!),
                    buildButton("3", Colors.grey[500]!),
                    buildButton("-", Colors.deepOrange),
                  ],
                ),
                Row(
                  children: [
                    buildButton(".", Colors.grey[500]!),
                    buildButton("0", Colors.red),
                    buildButton("C", Colors.green),
                    buildButton("+", Colors.deepOrange),
                  ],
                ),
                Row(children: [buildButton("=", const Color.fromARGB(255, 210, 7, 169)!)]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildButton(String buttonText, Color buttonColor) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          onPressed: () {
            buttonPressed(buttonText);
          },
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