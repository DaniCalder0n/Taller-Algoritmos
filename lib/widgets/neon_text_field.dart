import 'package:flutter/material.dart';
import 'package:taller_algoritmos/styles/app_colors.dart';
import 'package:taller_algoritmos/styles/app_text_styles.dart';

class NeonTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool isReadOnly;
  final TextInputType keyboardType;

  const NeonTextField({
    required this.controller,
    required this.label,
    this.isReadOnly = false,
    this.keyboardType = TextInputType.number,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        readOnly: isReadOnly,
        style: AppTextStyles.neonInput,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: AppTextStyles.neonBody.copyWith(
            color: AppColors.neonPurple,
          ),
          filled: true,
          // Fondo con opacidad (5% opacity)
          fillColor: AppColors.neonBlue.withAlpha(13),

          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: AppColors.neonBlue, width: 1.5),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: AppColors.neonPurple,
              width: 2.5,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: AppColors.neonPurple,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 15,
          ),
        ),
      ),
    );
  }
}
