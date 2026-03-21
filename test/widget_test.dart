// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:multiverso_explorer/main.dart';
import 'package:multiverso_explorer/controllers/character_controller.dart';

void main() {
  testWidgets('Carga la app y muestra pantalla principal', (WidgetTester tester) async {
    // Build our app with Provider and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CharacterController(),
        child: const MyApp(),
      ),
    );

    // No se hace pumpAndSettle para evitar esperas de red en tests.
    await tester.pump();

    expect(find.text('Explorar'), findsOneWidget);
    expect(find.text('Favoritos'), findsOneWidget);
  });
}

