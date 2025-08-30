import 'package:flutter/material.dart';
import 'package:myapp/components/gradient_container.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Color.fromARGB(255, 114, 141, 188),
        body:GradientContainer([
                Color.fromARGB(255, 114, 50, 224),
                Color.fromARGB(255, 173, 132, 243),
              ])
      ),
    ),
  );
}


