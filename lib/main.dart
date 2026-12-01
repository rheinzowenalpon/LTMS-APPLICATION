import 'package:flutter/material.dart';
import 'package:ltms_application/homepage.dart';

class LtmsApplication extends StatelessWidget{
  const LtmsApplication({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: HomePage(),
        routes: {
          '/homepage': (context) => HomePage()
        }
    );
  }
}

void main() {
  runApp(LtmsApplication());
}