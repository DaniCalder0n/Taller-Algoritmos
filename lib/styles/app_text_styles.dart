import 'package:flutter/material.dart';
import 'app_colors.dart';

// Definición de estilos de texto con efecto Neón
class AppTextStyles {
  // Se usa 'static get' para evitar errores de valor constante.
  static TextStyle get _baseNeon => TextStyle(
    color: AppColors.primaryText,
    shadows: const <Shadow>[
      Shadow(color: AppColors.neonBlue, blurRadius: 10.0),
      Shadow(color: AppColors.neonPurple, blurRadius: 20.0),
    ],
    fontFamily: 'RobotoMono',
  );

  static TextStyle get neonTitle =>
      _baseNeon.copyWith(fontSize: 48, fontWeight: FontWeight.bold);

  static TextStyle get neonSubtitle =>
      _baseNeon.copyWith(fontSize: 24, fontWeight: FontWeight.w600);

  static TextStyle get neonBody => _baseNeon.copyWith(fontSize: 18);

  static TextStyle get neonInput =>
      _baseNeon.copyWith(fontSize: 20, color: AppColors.neonPurple);
}
