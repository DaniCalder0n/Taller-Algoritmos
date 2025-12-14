import 'package:flutter/material.dart';
import 'package:taller_algoritmos/widgets/exercise_scaffold.dart';
import 'package:taller_algoritmos/widgets/neon_button.dart';
import 'package:taller_algoritmos/widgets/neon_text_field.dart';
import 'package:taller_algoritmos/styles/app_colors.dart'; // Importado para AppColors.buttonStyles

class Ejercicio6Screen extends StatefulWidget {
  const Ejercicio6Screen({super.key});
  @override
  State<Ejercicio6Screen> createState() => _Ejercicio6ScreenState();
}

class _Ejercicio6ScreenState extends State<Ejercicio6Screen> {
  final TextEditingController _priceController = TextEditingController();
  String _result = 'Introduce el precio del traje para calcular el descuento.';

  void _calculateDiscount() {
    final double? price = double.tryParse(_priceController.text);

    if (price == null || price < 0) {
      setState(() {
        _result = 'Error: Introduce un precio válido.';
      });
      return;
    }

    double discountRate;

    if (price > 2500.00) {
      discountRate = 0.15;
    } else {
      discountRate = 0.08;
    }

    final double discountAmount = price * discountRate;
    final double finalPrice = price - discountAmount;

    setState(() {
      _result =
          'Precio Original: \$${price.toStringAsFixed(2)}\nDescuento Aplicado: ${(discountRate * 100).toStringAsFixed(0)}%\nDescuento Obtenido: \$${discountAmount.toStringAsFixed(2)}\n\nPrecio Final a Pagar: \$${finalPrice.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    // FIX: Se selecciona el estilo Morado (Index 1) y se pasa al botón
    final Map<String, dynamic> buttonStyle = AppColors.buttonStyles[1];

    return ExerciseScaffold(
      title: 'Ejercicio 6: Descuento en Trajes (Propuesto 3)',
      description:
          'Calcula el descuento y el precio final de un traje. Descuento del 15% si el precio > \$2500, y 8% para los demás.',
      inputFields: <Widget>[
        NeonTextField(
          controller: _priceController,
          label: 'Precio del Traje (\$)',
          keyboardType: TextInputType.number,
        ),
      ],
      calculateButton: NeonButton(
        text: 'Calcular Descuento y Precio Final',
        onPressed: _calculateDiscount,
        buttonColor: buttonStyle['color'] as Color,
        shadows: buttonStyle['shadows'] as List<BoxShadow>,
        borderColor: buttonStyle['border'] as Color,
      ),
      result: _result,
    );
  }
}
