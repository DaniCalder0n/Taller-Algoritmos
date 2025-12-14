import 'package:flutter/material.dart';
import 'package:taller_algoritmos/screens/presentation_screen.dart';
import 'package:taller_algoritmos/screens/ejercicio1_screen.dart';
import 'package:taller_algoritmos/screens/ejercicio2_screen.dart';
import 'package:taller_algoritmos/screens/ejercicio3_screen.dart';
import 'package:taller_algoritmos/screens/ejercicio4_screen.dart';
import 'package:taller_algoritmos/screens/ejercicio5_screen.dart';
import 'package:taller_algoritmos/screens/ejercicio6_screen.dart';
import 'package:taller_algoritmos/screens/ejercicio7_screen.dart';
import 'package:taller_algoritmos/styles/app_colors.dart'; // Para el color del ícono

void main() {
  runApp(const AlgoritmosApp());
}

class AlgoritmosApp extends StatelessWidget {
  const AlgoritmosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Algoritmos Neón',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          iconTheme: IconThemeData(color: AppColors.neonBlue),
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: <String, Widget Function(BuildContext)>{
        '/': (BuildContext context) => const PresentationScreen(),
        '/ejercicio1': (BuildContext context) => const Ejercicio1Screen(),
        '/ejercicio2': (BuildContext context) => const Ejercicio2Screen(),
        '/ejercicio3': (BuildContext context) => const Ejercicio3Screen(),
        '/ejercicio4': (BuildContext context) => const Ejercicio4Screen(),
        '/ejercicio5': (BuildContext context) => const Ejercicio5Screen(),
        '/ejercicio6': (BuildContext context) => const Ejercicio6Screen(),
        '/ejercicio7': (BuildContext context) => const Ejercicio7Screen(),
      },
    );
  }
}
