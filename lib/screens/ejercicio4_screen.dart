import 'package:flutter/material.dart';
import 'dart:math';
import 'package:taller_algoritmos/widgets/exercise_scaffold.dart';
import 'package:taller_algoritmos/widgets/neon_button.dart';
import 'package:taller_algoritmos/widgets/neon_text_field.dart';
import 'package:taller_algoritmos/styles/app_colors.dart';

class Ejercicio4Screen extends StatefulWidget {
  const Ejercicio4Screen({super.key});
  @override
  State<Ejercicio4Screen> createState() => _Ejercicio4ScreenState();
}

class _Ejercicio4ScreenState extends State<Ejercicio4Screen> {
  final TextEditingController _hController = TextEditingController();
  final TextEditingController _rController = TextEditingController();
  String _result =
      'Introduce la hipotenusa (H) y el radio (R) para obtener el área.';

  void _calculateArea() {
    final double? h = double.tryParse(_hController.text);
    final double? r = double.tryParse(_rController.text);

    if (h == null || r == null) {
      setState(() {
        _result = 'Error: Asegúrate de introducir 2 números válidos.';
      });
      return;
    }

    if (r >= h) {
      setState(() {
        _result =
            'Error: El cateto (R) no puede ser mayor o igual a la hipotenusa (H).';
      });
      return;
    }

    final double htSquared = pow(h, 2).toDouble() - pow(r, 2).toDouble();
    final double ht = sqrt(htSquared);

    final double atTotal = r * ht;

    final double asemi = (pi * pow(r, 2).toDouble()) / 2.0;

    final double totalArea = atTotal + asemi;

    setState(() {
      _result =
          'Altura del Triángulo (h_t): ${ht.toStringAsFixed(2)}\nÁrea Triangular Total: ${atTotal.toStringAsFixed(2)}\nÁrea de la Semicircunferencia: ${asemi.toStringAsFixed(2)}\n\nEl Área Total es: ${totalArea.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> buttonStyle = AppColors.buttonStyles[1];

    return ExerciseScaffold(
      title: 'Ejercicio 4: Área Compuesta (Propuesto 1)',
      description:
          'Calcula el área de una figura compuesta por dos triángulos rectángulos y una semicircunferencia. Requiere calcular la altura (h_t) con Pitágoras: h_t = sqrt(H^2 - R^2).',
      inputFields: <Widget>[
        NeonTextField(
          controller: _hController,
          label: 'Hipotenusa del triángulo (H)',
        ),
        NeonTextField(controller: _rController, label: 'Cateto/Radio (R)'),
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
