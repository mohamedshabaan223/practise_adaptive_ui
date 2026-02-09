import 'package:flutter/material.dart';
import 'package:task_adaptive_ui/screens/mobile_screen.dart';
import 'package:task_adaptive_ui/screens/web_screen.dart';

class Practise extends StatelessWidget {
  const Practise({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LayoutBuilder(builder: (context , constraints){
        if (constraints.maxWidth < 600) {
          return MobileScreen();
        }else {
          return WebScreen();
        }
      }),
    );
  }
}