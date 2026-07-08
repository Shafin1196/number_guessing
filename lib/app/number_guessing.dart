import 'package:flutter/material.dart';
import 'package:number_guessing/feature/presentation/splash_screen.dart';

class NumberGuessing extends StatelessWidget {
  const NumberGuessing({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Number Guessing Game',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.dark 
      ),
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      home: SplashScreen(),
    );
  }
}