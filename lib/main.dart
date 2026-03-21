import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/character_controller.dart';
import 'views/main_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CharacterController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const MainScreen(),
    );
  }
}