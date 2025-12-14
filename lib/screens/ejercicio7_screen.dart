import 'package:flutter/material.dart';
import 'package:taller_algoritmos/widgets/exercise_scaffold.dart';
import 'package:taller_algoritmos/widgets/neon_button.dart';
import 'package:taller_algoritmos/widgets/neon_text_field.dart';
import 'package:taller_algoritmos/styles/app_colors.dart';

class Ejercicio7Screen extends StatefulWidget {
  const Ejercicio7Screen({super.key});
  @override
  State<Ejercicio7Screen> createState() => _Ejercicio7ScreenState();
}

class _Ejercicio7ScreenState extends State<Ejercicio7Screen> {
  final TextEditingController _peopleController = TextEditingController();
  String _result =
      'Introduce el número de personas para calcular el presupuesto.';

  void _calculateBudget() {
    final int? people = int.tryParse(_peopleController.text);

    if (people == null || people <= 0) {
      setState(() {
        _result = 'Error: Introduce un número de personas válido (> 0).';
      });
      return;
    }

    double costPerPerson;

    if (people > 300) {
      costPerPerson = 75.00;
    } else if (people > 200) {
      costPerPerson = 85.00;
    } else {
      costPerPerson = 95.00;
    }

    final double budget = people * costPerPerson;

    setState(() {
      _result =
          'Número de Personas: $people\nCosto por Platillo: \$${costPerPerson.toStringAsFixed(2)}\n\nPresupuesto Total Requerido: \$${budget.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> buttonStyle = AppColors.buttonStyles[0];

    return ExerciseScaffold(
      title: 'Ejercicio 7: Presupuesto de Banquete (Propuesto 4)',
      description:
          'Calcula el presupuesto total basado en el número de personas y tarifas variables (95, 85 o 75 pesos por platillo).',
      inputFields: <Widget>[
        NeonTextField(
          controller: _peopleController,
          label: 'Número de Personas',
          keyboardType: TextInputType.number,
        ),
      ],
      calculateButton: NeonButton(
        text: 'Calcular Presupuesto',
        onPressed: _calculateBudget,
        buttonColor: buttonStyle['color'] as Color,
        shadows: buttonStyle['shadows'] as List<BoxShadow>,
        borderColor: buttonStyle['border'] as Color,
      ),
      result: _result,
    );
  }
}
