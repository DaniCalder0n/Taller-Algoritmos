import 'package:flutter/material.dart';
import 'package:taller_algoritmos/styles/app_colors.dart';
import 'package:taller_algoritmos/styles/app_text_styles.dart';

class NeonButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color buttonColor;
  final List<BoxShadow> shadows;
  final Color borderColor;

  const NeonButton({
    required this.text,
    required this.onPressed,
    // Nuevos parámetros requeridos para personalización de color
    required this.buttonColor,
    required this.shadows,
    required this.borderColor,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        // Usa las sombras personalizadas
        boxShadow: shadows,
      ),
      child: MaterialButton(
        onPressed: onPressed,
        // Usa el color de fondo personalizado
        color: buttonColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          // Usa el color de borde personalizado
          side: BorderSide(color: borderColor, width: 2),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        child: Text(
          text,
          style: AppTextStyles.neonBody.copyWith(color: AppColors.primaryText),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
