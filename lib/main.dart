import 'package:flutter/material.dart';
import 'package:myapp/calculadora_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget { //tela n muda o estado (full muda)
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: CalculadoraScreen(),
    );
  }
}


