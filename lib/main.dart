import 'package:flutter/material.dart';

void main() {
  runApp(const SimpleCalculatorApp());
}

class SimpleCalculatorApp extends StatelessWidget {
  const SimpleCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String input = '';
  String result = '';

  //BUTTON UI BUILDER
  Widget buildButton(String text, {Color? color}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: SizedBox(
          height: 70,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: color ?? Colors.grey,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 2,
            ),
            onPressed: () {
              setState(() {
                if (text == 'C') {
                  input = '';
                  result = '';
                } else if (text == '=') {
                  try {
                    result = _calculateResult(input);
                  } catch (e) {
                    result = 'Error';
                  }
                } else {
                  input += text;
                }
              });
            },
            child: Text(
              text,
              style: TextStyle(fontSize: 26, color: Colors.black),
            ),
          ),
        ),
      ),
    );
  }

  //CALCULATION LOGIC
  String _calculateResult(String expression) {
    try {
      expression = expression.replaceAll(' ', ' ');

      if (expression.isEmpty) return '';

      String operator = '';
      int operatorIndex = -1;

      for (var op in ['+', '-', '*', '/']) {
        int index = expression.indexOf(op);
        if (index > 0) {
          operator = op;
          operatorIndex = index;
          break;
        }
      }

      if (operatorIndex == -1) return expression;

      String firstPart = expression.substring(0, operatorIndex);
      String secondPart = expression.substring(operatorIndex + 1);

      if (firstPart.isEmpty || secondPart.isEmpty) {
        return expression;
      }

      double num1 = double.parse(firstPart);
      double num2 = double.parse(secondPart);
      double total = 0;

      if (operator == '+') total = num1 + num2;
      if (operator == '-') total = num1 - num2;
      if (operator == '*') total = num1 * num2;
      if (operator == '/') {
        if (num2 == 0) return 'Error';
        total = num1 / num2;
      }

      if (total == total.roundToDouble()) {
        return total.toInt().toString();
      }

      return total.toString();
    } catch (e) {
      return 'Error';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: Text(
          'Simple Calculator',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          //INPUT DISPLAY UI
          Container(
            width: double.infinity,
            color: Colors.black,
            padding: EdgeInsets.all(20),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                input,
                style: TextStyle(fontSize: 32, color: Colors.white70),
              ),
            ),
          ),

          //RESULT DISPLAY UI
          Container(
            width: double.infinity,
            color: Colors.black,
            padding: EdgeInsets.all(20),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                result,
                style: TextStyle(
                  fontSize: 42,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          SizedBox(height: 10),

          //BUTTON ROWS
          Row(
            children: [
              buildButton('7'),
              buildButton('8'),
              buildButton('9'),
              buildButton('/', color: Colors.amber),
            ],
          ),
          Row(
            children: [
              buildButton('4'),
              buildButton('5'),
              buildButton('6'),
              buildButton('*', color: Colors.amber),
            ],
          ),
          Row(
            children: [
              buildButton('1'),
              buildButton('2'),
              buildButton('3'),
              buildButton('-', color: Colors.amber),
            ],
          ),
          Row(
            children: [
              buildButton('0'),
              buildButton('C', color: Colors.redAccent),
              buildButton('=', color: Colors.greenAccent),
              buildButton('+', color: Colors.amber),
            ],
          ),

          SizedBox(height: 20),
        ],
      ),
    );
  }
}
