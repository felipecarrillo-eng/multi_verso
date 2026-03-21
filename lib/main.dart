import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/main_screen.dart';
import 'controllers/character_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CharacterController(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Rick & Morty App',
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: Colors.black,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.black,
            foregroundColor: Colors.greenAccent,
          ),
          colorScheme: const ColorScheme.dark(
            primary: Colors.greenAccent,
          ),
        ),
        home: const MainScreen(),
      ),
    );
  }
}