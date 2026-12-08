
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Calculator(),
    );
  }
}

class Calculator extends StatelessWidget {
  const Calculator({super.key});

  Widget button(
    String text, {
    Color color = const Color(0xFF505050),
    Color textColor = Colors.white,
    int flex = 1,
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: textColor,
            shape: const StadiumBorder(),
            padding: const EdgeInsets.symmetric(vertical: 22),
          ),
          child: Text(
            text,
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFFF9500);
    const grey = Color(0xFFD4D4D2);

    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.all(16),
                  child: const Text(
                    '0',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 70,
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  button('AC', color: grey, textColor: Colors.black),
                  button('+/-', color: grey, textColor: Colors.black),
                  button('%', color: grey, textColor: Colors.black),
                  button('÷', color: orange),
                ],
              ),
              Row(
                children: [
                  button('7'),
                  button('8'),
                  button('9'),
                  button('x', color: orange),
                ],
              ),
              Row(
                children: [
                  button('4'),
                  button('5'),
                  button('6'),
                  button('-', color: orange),
                ],
              ),
              Row(
                children: [
                  button('1'),
                  button('2'),
                  button('3'),
                  button('+', color: orange),
                ],
              ),
              Row(
                children: [
                  button('0', flex: 2),
                  button('.'),
                  button('=', color: orange),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
