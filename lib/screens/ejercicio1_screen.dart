import 'package:flutter/material.dart';
import 'package:taller_algoritmos/widgets/exercise_scaffold.dart';
import 'package:taller_algoritmos/widgets/neon_button.dart';
import 'package:taller_algoritmos/widgets/neon_text_field.dart';
import 'package:taller_algoritmos/styles/app_colors.dart'; // Importa AppColors

class Ejercicio1Screen extends StatefulWidget {
  const Ejercicio1Screen({super.key});
  @override
  State<Ejercicio1Screen> createState() => _Ejercicio1ScreenState();
}

class _Ejercicio1ScreenState extends State<Ejercicio1Screen> {
  final TextEditingController _c1Controller = TextEditingController();
  final TextEditingController _c2Controller = TextEditingController();
  final TextEditingController _c3Controller = TextEditingController();
  final TextEditingController _c4Controller = TextEditingController();

  String _result = 'Introduce las calificaciones y pulsa Calcular';

  void _calculateAverage() {
    final double? c1 = double.tryParse(_c1Controller.text);
    final double? c2 = double.tryParse(_c2Controller.text);
    final double? c3 = double.tryParse(_c3Controller.text);
    final double? c4 = double.tryParse(_c4Controller.text);

    if (c1 == null || c2 == null || c3 == null || c4 == null) {
      setState(() {
        _result = 'Error: Asegúrate de introducir 4 números válidos.';
      });
      return;
    }

    final double sum = c1 + c2 + c3 + c4;
    final double average = sum / 4.0;

    setState(() {
      _result =
          'La suma total (S) es: ${sum.toStringAsFixed(2)}\nEl promedio (P) es: ${average.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    // Estilo fijo para el botón de acción
    final Map<String, dynamic> buttonStyle = AppColors.buttonStyles[0];

    return ExerciseScaffold(
      title: 'Ejercicio 1: Promedio',
      description:
          'Calcula el promedio (P) de cuatro calificaciones (C1, C2, C3, C4) con igual ponderación.',
      inputFields: <Widget>[
        NeonTextField(controller: _c1Controller, label: 'Calificación 1 (C1)'),
        NeonTextField(controller: _c2Controller, label: 'Calificación 2 (C2)'),
        NeonTextField(controller: _c3Controller, label: 'Calificación 3 (C3)'),
        NeonTextField(controller: _c4Controller, label: 'Calificación 4 (C4)'),
      ],
      calculateButton: NeonButton(
        text: 'Calcular Promedio',
        onPressed: _calculateAverage,
        buttonColor: buttonStyle['color'] as Color,
        shadows: buttonStyle['shadows'] as List<BoxShadow>,
        borderColor: buttonStyle['border'] as Color,
      ),
      result: _result,
    );
  }
}
