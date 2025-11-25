import 'package:fintrack_app/providers/gestor_gastos.dart';
import 'package:fintrack_app/view_all.dart';
import 'package:flutter/material.dart';
import 'home_page.dart';
import 'package:provider/provider.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => GestorGastos()..cargarGastos(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        primaryColor: Colors.white,
        secondaryHeaderColor: Color(0xFF0E4C92),
        scaffoldBackgroundColor: Colors.white,
        textTheme: TextTheme(
          bodySmall: TextStyle(fontSize: 12, color: Colors.white),
          bodyMedium: TextStyle(fontSize: 14, color: Colors.white),
          bodyLarge: TextStyle(fontSize: 16, color: Colors.white),
          headlineSmall: TextStyle(fontSize: 24, color: Colors.white),
          headlineMedium: TextStyle(fontSize: 28, color: Colors.white),
          headlineLarge: TextStyle(fontSize: 32, color: Colors.white),
        ),
      ),
      home: HomePage(),
      initialRoute: 'homepage',
      routes: {
        'homepage': (context) => HomePage(),
        'viewall': (context) => ViewAll(),
      },
    );
  }
}
