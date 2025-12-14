import 'package:flutter/material.dart';
import 'package:taller_algoritmos/widgets/exercise_scaffold.dart';
import 'package:taller_algoritmos/widgets/neon_button.dart';
import 'package:taller_algoritmos/widgets/neon_text_field.dart';
import 'package:taller_algoritmos/styles/app_colors.dart'; // Importa AppColors

class Ejercicio2Screen extends StatefulWidget {
  const Ejercicio2Screen({super.key});
  @override
  State<Ejercicio2Screen> createState() => _Ejercicio2ScreenState();
}

class _Ejercicio2ScreenState extends State<Ejercicio2Screen> {
  final TextEditingController _aController = TextEditingController();
  final TextEditingController _bController = TextEditingController();
  String _result = 'Introduce la base y la altura para obtener el área.';

  void _calculateArea() {
    final double? a = double.tryParse(_aController.text);
    final double? b = double.tryParse(_bController.text);

    if (a == null || b == null) {
      setState(() {
        _result = 'Error: Asegúrate de introducir valores válidos.';
      });
      return;
    }

    final double area = b * a;

    setState(() {
      _result =
          'Altura (A): ${a.toStringAsFixed(2)}\nBase (B): ${b.toStringAsFixed(2)}\n\nEl Área del rectángulo es: ${area.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> buttonStyle = AppColors.buttonStyles[1];

    return ExerciseScaffold(
      title: 'Ejercicio 2: Área del Rectángulo',
      description:
          'Calcula el área de un rectángulo conociendo su base (B) y altura (A). Fórmula: Área = B * A.',
      inputFields: <Widget>[
        NeonTextField(
          controller: _bController,
          label: 'Base del rectángulo (B)',
        ),
        NeonTextField(
          controller: _aController,
          label: 'Altura del rectángulo (A)',
        ),
      ],
      calculateButton: NeonButton(
        text: 'Calcular Área',
        onPressed: _calculateArea,
        buttonColor: buttonStyle['color'] as Color,
        shadows: buttonStyle['shadows'] as List<BoxShadow>,
        borderColor: buttonStyle['border'] as Color,
      ),
      result: _result,
    );
  }
}
