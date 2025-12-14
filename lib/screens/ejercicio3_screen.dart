import 'package:flutter/material.dart';
import 'package:taller_algoritmos/widgets/exercise_scaffold.dart';
import 'package:taller_algoritmos/widgets/neon_button.dart';
import 'package:taller_algoritmos/widgets/neon_text_field.dart';
import 'package:taller_algoritmos/styles/app_colors.dart';

class Ejercicio3Screen extends StatefulWidget {
  const Ejercicio3Screen({super.key});
  @override
  State<Ejercicio3Screen> createState() => _Ejercicio3ScreenState();
}

class _Ejercicio3ScreenState extends State<Ejercicio3Screen> {
  final TextEditingController _aController = TextEditingController();
  final TextEditingController _bController = TextEditingController();
  final TextEditingController _cController = TextEditingController();
  String _result = 'Introduce las medidas para obtener el área total.';

  void _calculateTotalArea() {
    final double? a = double.tryParse(_aController.text);
    final double? b = double.tryParse(_bController.text);
    final double? c = double.tryParse(_cController.text);

    if (a == null || b == null || c == null) {
      setState(() {
        _result = 'Error: Asegúrate de introducir 3 números válidos.';
      });
      return;
    }

    if (c > a) {
      setState(() {
        _result =
            'Error: La Altura C (Rectángulo) no puede ser mayor que la Altura total A.';
      });
      return;
    }

    final double ar = b * c;
    final double at = (b * (a - c)) / 2.0;
    final double totalArea = ar + at;

    setState(() {
      _result =
          'Área del Rectángulo (AR): ${ar.toStringAsFixed(2)}\nÁrea del Triángulo (AT): ${at.toStringAsFixed(2)}\n\nEl Área Total es: ${totalArea.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> buttonStyle = AppColors.buttonStyles[0];

    return ExerciseScaffold(
      title: 'Ejercicio 3: Área del Terreno',
      description:
          'Calcula el área de un terreno compuesto (rectángulo y triángulo). Fórmulas: AR = B*C, AT = (B*(A-C))/2, Área Total = AR + AT.',
      inputFields: <Widget>[
        NeonTextField(controller: _aController, label: 'Altura total (A)'),
        NeonTextField(controller: _bController, label: 'Base (B)'),
        NeonTextField(
          controller: _cController,
          label: 'Altura del rectángulo (C)',
        ),
      ],
      calculateButton: NeonButton(
        text: 'Calcular Área Total',
        onPressed: _calculateTotalArea,
        buttonColor: buttonStyle['color'] as Color,
        shadows: buttonStyle['shadows'] as List<BoxShadow>,
        borderColor: buttonStyle['border'] as Color,
      ),
      result: _result,
    );
  }
}
