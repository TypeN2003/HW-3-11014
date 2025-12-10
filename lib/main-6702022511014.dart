import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "HW3-11014-witthawat", home: MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int num = 0;
  String num1 = "";
  String num2 = "";
  String Operator = "";
  String showVal = "0";
  double result = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculattor"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              showVal,
              style: TextStyle(
                fontSize: 40,
                color: Color.fromARGB(244, 214, 20, 20),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (Operator.isEmpty) {
                        num1 += "7";
                        showVal = num1;
                      } else {
                        num2 += "7";
                        showVal = num2;
                      }
                    });
                  },
                  child: Text("7", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (Operator.isEmpty) {
                        num1 += "8";
                        showVal = num1;
                      } else {
                        num2 += "8";
                        showVal = num2;
                      }
                    });
                  },
                  child: Text("8", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (Operator.isEmpty) {
                        num1 += "9";
                        showVal = num1;
                      } else {
                        num2 += "9";
                        showVal = num2;
                      }
                    });
                  },
                  child: Text("9", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    Operator = "+";
                  },
                  child: Text("+", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (Operator.isEmpty) {
                        num1 += "4";
                        showVal = num1;
                      } else {
                        num2 += "4";
                        showVal = num2;
                      }
                    });
                  },
                  child: Text("4", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (Operator.isEmpty) {
                        num1 += "5";
                        showVal = num1;
                      } else {
                        num2 += "5";
                        showVal = num2;
                      }
                    });
                  },
                  child: Text("5", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (Operator.isEmpty) {
                        num1 += "6";
                        showVal = num1;
                      } else {
                        num2 += "6";
                        showVal = num2;
                      }
                    });
                  },
                  child: Text("6", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    Operator = "-";
                  },
                  child: Text("-", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (Operator.isEmpty) {
                        num1 += "1";
                        showVal = num1;
                      } else {
                        num2 += "1";
                        showVal = num2;
                      }
                    });
                  },
                  child: Text("1", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (Operator.isEmpty) {
                        num1 += "2";
                        showVal = num1;
                      } else {
                        num2 += "2";
                        showVal = num2;
                      }
                    });
                  },
                  child: Text("2", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (Operator.isEmpty) {
                        num1 += "3";
                        showVal = num1;
                      } else {
                        num2 += "3";
                        showVal = num2;
                      }
                    });
                  },
                  child: Text("3", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    Operator = "*";
                  },
                  child: Text("*", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (Operator.isEmpty) {
                        num1 += "0";
                        showVal = num1;
                      } else {
                        num2 += "0";
                        showVal = num2;
                      }
                    });
                  },
                  child: Text("0", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      num1 = "";
                      num2 = "";
                      Operator = "";
                      showVal = "0";
                    });
                  },
                  backgroundColor: const Color.fromARGB(255, 73, 3, 185),
                  child: Text(
                    "C",
                    style: TextStyle(
                      fontSize: 20,
                      color: Color.fromARGB(244, 255, 255, 255),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (num1 == "" || num2 == "") return;
                      if (Operator == "+") {
                        result = double.parse(num1) + double.parse(num2);
                      } else if (Operator == "-") {
                        result = double.parse(num1) - double.parse(num2);
                      } else if (Operator == "/") {
                        result = double.parse(num1) / double.parse(num2);
                      } else if (Operator == "*") {
                        result = double.parse(num1) * double.parse(num2);
                      } else if (Operator == "%") {
                        result =
                            (double.parse(num1) * double.parse(num2) / 100);
                      } else if (Operator == "^") {
                        double base = double.parse(num1);
                        int exp = int.parse(num2);
                        double power = 1;
                        for (int i = 0; i < exp; i++) {
                          power *= base;
                        }
                        result = power;
                      }
                      showVal = result.toString();
                      num1 = result.toString();
                      num2 = "";
                      Operator = "";
                    });
                  },
                  child: Text("=", style: TextStyle(fontSize: 20)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    Operator = "/";
                  },
                  child: Text("/", style: TextStyle(fontSize: 20)),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (Operator.isEmpty) {
                        if (num1.isNotEmpty) {
                          num1 = num1.substring(0, num1.length - 1);
                          showVal = num1.isEmpty ? "0" : num1;
                        }
                      } else {
                        if (num2.isNotEmpty) {
                          num2 = num2.substring(0, num2.length - 1);
                          showVal = num2.isEmpty ? "0" : num2;
                        }
                      }
                    });
                  },
                  backgroundColor: const Color.fromARGB(255, 54, 137, 244),
                  child: Text(
                    "DEL",
                    style: TextStyle(
                      fontSize: 20,
                      color: Color.fromARGB(244, 255, 255, 255),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    Operator = "%";
                  },
                  backgroundColor: const Color.fromARGB(255, 225, 16, 16),
                  child: Text(
                    "%",
                    style: TextStyle(
                      fontSize: 20,
                      color: Color.fromARGB(244, 255, 255, 255),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    Operator = "^";
                  },
                  backgroundColor: const Color.fromARGB(255, 225, 16, 16),
                  child: Text(
                    "^",
                    style: TextStyle(
                      fontSize: 20,
                      color: Color.fromARGB(244, 255, 255, 255),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    Operator = "√";
                    setState(() {
                      if (num1.isEmpty) return;

                      double x = double.parse(num1);
                      double sqrt = 0;
                      for (int i = 1; i * i <= x; i++) {
                        sqrt = i.toDouble();
                      }
                      result = sqrt;
                      showVal = result.toString();
                      num1 = result.toString();
                      num2 = "";
                      Operator = "";
                    });
                  },
                  backgroundColor: const Color.fromARGB(255, 225, 16, 16),
                  child: Text(
                    "√",
                    style: TextStyle(
                      fontSize: 20,
                      color: Color.fromARGB(244, 255, 255, 255),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
