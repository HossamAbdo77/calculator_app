import 'package:flutter/material.dart';

void main() {
  runApp(const BasicCalculator());
}

class BasicCalculator extends StatefulWidget {
  const BasicCalculator({super.key});

  @override
  State<BasicCalculator> createState() => _BasicCalculatorState();
}

class _BasicCalculatorState extends State<BasicCalculator> {
  String input = "";
  String result = "";
  String expression = "";

  String? num1;
  String? num2;
  String? operator;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFF5F5F7),
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 40),

              // Display
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        expression,
                        style: const TextStyle(
                          fontSize: 24,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        input.isEmpty ? result : input,
                        style: const TextStyle(
                          fontSize: 50,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Buttons
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(35),
                    topRight: Radius.circular(35),
                  ),
                ),
                child: Column(
                  children: [
                    _buildRow(["7", "8", "9", "/"]),
                    _buildRow(["4", "5", "6", "×"]),
                    _buildRow(["1", "2", "3", "-"]),
                    _buildRow(["C", "0", "=", "+"]),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(List<String> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: items.map((text) => _button(text)).toList(),
      ),
    );
  }

  Widget _button(String text) {
    bool isNum = "0123456789".contains(text);
    bool isClear = text == "C";
    bool isEqual = text == "=";

    Color bgColor = Colors.grey.shade300;
    if (isClear) bgColor = Colors.redAccent;
    if (isEqual) bgColor = Color(0xFF2dd3c5);
    if (isNum) bgColor = Colors.grey.shade100;

    return GestureDetector(
      onTap: () => _onClick(text),
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: bgColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(2, 4), // موضع الظل
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w500,
              color: (isClear || isEqual) ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  void _onClick(String value) {
    setState(() {
      if (value == "C") {
        input = "";
        result = "";
        expression = "";
        num1 = null;
        num2 = null;
        operator = null;
        return;
      }

      if ("+-×/".contains(value)) {
        if (result.isNotEmpty && input.isEmpty) {
          num1 = result;
        } else {
          num1 = input;
        }

        operator = value;
        expression = "$num1 $operator";
        input = "";
        return;
      }

      if (value == "=") {
        num2 = input;
        expression = "$num1 $operator $num2 =";
        _calculate();
        return;
      }

      input += value;

      if (operator != null && num1 != null) {
        expression = "$num1 $operator $input";
      }
    });
  }

  void _calculate() {
    if (num1 == null || num2 == null || operator == null) return;

    double n1 = double.parse(num1!);
    double n2 = double.parse(num2!);
    double res = 0;

    switch (operator) {
      case "+":
        res = n1 + n2;
        break;
      case "-":
        res = n1 - n2;
        break;
      case "×":
        res = n1 * n2;
        break;
      case "/":
        res = n1 / n2;
        break;
    }

    result = res.toString();

    num1 = result;
    input = "";
    num2 = null;
    operator = null;
  }
}
