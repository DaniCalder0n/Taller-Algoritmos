import 'package:flutter/material.dart';

// Definición de colores para el tema Neón Azul/Morado
class AppColors {
  // Fondo oscuro
  static const Color background = Colors.black;

  // Colores primarios para el neón
  static const Color neonBlue = Color(0xFF00BFFF); // Azul brillante
  static const Color neonPurple = Color(0xFFDA70D6); // Morado brillante

  // Color para el texto
  static const Color primaryText = Colors.white;

  // Sombra principal para el Scaffold, etc. (Usada en NeonDrawer)
  static final List<BoxShadow> generalNeonShadow = <BoxShadow>[
    BoxShadow(
      color: neonBlue.withAlpha(204), // 80% opacity
      blurRadius: 10.0,
      spreadRadius: 2.0,
    ),
    BoxShadow(
      color: neonPurple.withAlpha(127), // 50% opacity
      blurRadius: 20.0,
      spreadRadius: 4.0,
    ),
  ];

  // --- Estilos Específicos para Botones ---

  // Estilo Azul Neón
  static final Color blueButtonColor = neonBlue.withAlpha(51); // 20% background
  static final List<BoxShadow> blueNeonShadow = <BoxShadow>[
    BoxShadow(
      color: neonBlue.withAlpha(180),
      blurRadius: 10.0,
      spreadRadius: 1.0,
    ),
  ];

  // Estilo Morado Neón
  static final Color purpleButtonColor = neonPurple.withAlpha(
    51,
  ); // 20% background
  static final List<BoxShadow> purpleNeonShadow = <BoxShadow>[
    BoxShadow(
      color: neonPurple.withAlpha(180),
      blurRadius: 10.0,
      spreadRadius: 1.0,
    ),
  ];

  // Lista de estilos para iteración (Azul = Index 0, Morado = Index 1)
  static final List<Map<String, dynamic>> buttonStyles = [
    {'color': blueButtonColor, 'shadows': blueNeonShadow, 'border': neonBlue},
    {
      'color': purpleButtonColor,
      'shadows': purpleNeonShadow,
      'border': neonPurple,
    },
  ];
}
