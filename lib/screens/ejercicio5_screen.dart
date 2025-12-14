import 'package:flutter/material.dart';
import 'package:taller_algoritmos/widgets/exercise_scaffold.dart';
import 'package:taller_algoritmos/widgets/neon_button.dart';
import 'package:taller_algoritmos/widgets/neon_text_field.dart';
import 'package:taller_algoritmos/styles/app_colors.dart';

class Ejercicio5Screen extends StatefulWidget {
  const Ejercicio5Screen({super.key});
  @override
  State<Ejercicio5Screen> createState() => _Ejercicio5ScreenState();
}

class _Ejercicio5ScreenState extends State<Ejercicio5Screen> {
  final TextEditingController _lController = TextEditingController();
  // ignore: constant_identifier_names
  static const double GALON_TO_LITER = 3.785;
  String _result = 'Introduce la producción en litros.';

  void _calculateConversion() {
    final double? litros = double.tryParse(_lController.text);

    if (litros == null || litros < 0) {
      setState(() {
        _result = 'Error: Introduce una cantidad válida de litros.';
      });
      return;
    }

    final double galones = litros / GALON_TO_LITER;

    setState(() {
      _result =
          // ignore: unnecessary_brace_in_string_interps
          'Producción en Litros: ${litros.toStringAsFixed(2)}\n1 Galón = ${GALON_TO_LITER} Litros\n\nCantidad en Galones: ${galones.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> buttonStyle = AppColors.buttonStyles[0];

    return ExerciseScaffold(
      title: 'Ejercicio 5: Litros a Galones (Propuesto 2)',
      description:
          'Convierte la producción de leche de Litros a Galones. Relación: 1 galón = 3.785 litros.',
      inputFields: <Widget>[
        NeonTextField(controller: _lController, label: 'Producción en Litros'),
      ],
      calculateButton: NeonButton(
        text: 'Convertir a Galones',
        onPressed: _calculateConversion,
        buttonColor: buttonStyle['color'] as Color,
        shadows: buttonStyle['shadows'] as List<BoxShadow>,
        borderColor: buttonStyle['border'] as Color,
      ),
      result: _result,
    );
  }
}
