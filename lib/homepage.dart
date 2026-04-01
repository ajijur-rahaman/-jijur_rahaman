import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String expression = "";
  String result = "0";
  void calculate() {
    try {
      String expString = expression;
      //Converting radian to degree
      expString = expString.replaceAll("sin(", "sin((3.1416/180)*");
      expString = expString.replaceAll("cos(", "cos((3.1416/180)*");
      expString = expString.replaceAll("tan(", "tan((3.1416/180)*");

      expString = expString.replaceAll("%", "/100");
      expString = expString.replaceAll("√", "sqrt");

      expString = expString.replaceAllMapped(
        RegExp(r'log\(([^)]+)\)'),
        (match) => "(ln(${match[1]})/ln(10))",
      );
      expString = expString.replaceAllMapped(
        RegExp(r'(\d+)²'),
        (match) => "(${match[1]}*${match[1]})",
      );
      expString = expString.replaceAllMapped(
        RegExp(r'(\d+)³'),
        (match) => "(${match[1]}*${match[1]}*${match[1]})",
      );

      Parser p = Parser();
      Expression exp = p.parse(expString);
      ContextModel cm = ContextModel();
      cm.bindVariableName('e', Number(2.718281828));

      double eval = exp.evaluate(EvaluationType.REAL, cm);
      setState(() {
        result = eval.toString();
      });
    } catch (e) {
      setState(() {
        result = "Error";
      });
    }
  }

  void buttonPressed(String text) {
    if (text == "=") {
      calculate();
    } else if (text == "C") {
      setState(() {
        expression = "";
        result = "0";
      });
    } else if (text == "⌫") {
      if (expression.isNotEmpty) {
        expression = expression.substring(0, expression.length - 1);
      }
    } else if (text == "π") {
      expression += "3.1415926535";
    } else if (text == "e") {
      expression += "2.718281828";
    } else {
      expression += text;
    }
    setState(() {});
  }

  Widget calculateButton(String text) {
    return Expanded(
      child: Material(
        elevation: 3,
        borderRadius: BorderRadius.circular(20),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
          onPressed: () {
            buttonPressed(text);
          },
          child: Text(
            text,
            style: TextStyle(fontSize: 20, color: Colors.white70),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black45,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Text(
          "Scientific Calculator",
          style: TextStyle(
            fontFamily: "FjallaOne",
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(15),
                ),

                height: 60,
                margin: EdgeInsets.all(10),
                alignment: Alignment.centerRight,
                padding: EdgeInsets.all(10),
                child: Text(expression, style: TextStyle(fontSize: 30)),
              ),
              SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  color: Colors.orangeAccent.shade100,
                  borderRadius: BorderRadius.circular(15),
                ),
                margin: EdgeInsets.all(10),
                height: 60,

                alignment: Alignment.centerRight,
                padding: EdgeInsets.only(right: 10),
                child: Text(result, style: TextStyle(fontSize: 40)),
              ),
              SizedBox(height: 100),
              Container(
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.all(10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        calculateButton("7"),
                        calculateButton("8"),
                        calculateButton("9"),
                        calculateButton("/"),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        calculateButton("4"),
                        calculateButton("5"),
                        calculateButton("6"),
                        calculateButton("*"),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        calculateButton("1"),
                        calculateButton("2"),
                        calculateButton("3"),
                        calculateButton("-"),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        calculateButton("0"),
                        calculateButton("."),
                        calculateButton("="),
                        calculateButton("+"),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        calculateButton("sin("),
                        calculateButton("cos("),
                        calculateButton("tan("),
                        calculateButton("C"),
                      ],
                    ),
                    SizedBox(height: 5),

                    Row(
                      children: [
                        calculateButton("π"),
                        calculateButton("√("),
                        calculateButton("²"),
                        calculateButton("⌫"),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        calculateButton(")"),
                        calculateButton("%"),
                        calculateButton("log("),
                        calculateButton("³"),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        
                        calculateButton("ln("),
                        calculateButton("e"),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
