import 'package:flutter/material.dart';
import 'package:taller_algoritmos/styles/app_colors.dart';
import 'package:taller_algoritmos/styles/app_text_styles.dart';
import 'package:taller_algoritmos/widgets/neon_drawer.dart';

// Widget de estructura base para ejercicios.
class ExerciseScaffold extends StatelessWidget {
  final String title;
  final String description;
  final List<Widget> inputFields;
  final Widget calculateButton;
  final String result;

  const ExerciseScaffold({
    required this.title,
    required this.description,
    required this.inputFields,
    required this.calculateButton,
    required this.result,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title, style: AppTextStyles.neonSubtitle)),
      drawer: const NeonDrawer(),
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double contentWidth = constraints.maxWidth > 600
              ? 600
              : constraints.maxWidth * 0.9;

          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                width: contentWidth,
                padding: const EdgeInsets.all(25.0),
                decoration: BoxDecoration(
                  // Fondo con opacidad (5% opacity)
                  color: AppColors.neonPurple.withAlpha(13),
                  borderRadius: BorderRadius.circular(15),
                  border: const Border.fromBorderSide(
                    BorderSide(color: AppColors.neonPurple, width: 1),
                  ),
                  // Se usa la sombra general
                  boxShadow: AppColors.generalNeonShadow
                      .map(
                        (BoxShadow s) =>
                            s.copyWith(blurRadius: 5.0, spreadRadius: 1.0),
                      )
                      .toList(),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Text(
                      title,
                      style: AppTextStyles.neonTitle,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      description,
                      style: AppTextStyles.neonBody.copyWith(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 30),

                    ...inputFields,

                    const SizedBox(height: 30),

                    calculateButton,

                    const SizedBox(height: 40),

                    // Área de resultado
                    Text(
                      'Resultado:',
                      style: AppTextStyles.neonSubtitle.copyWith(
                        color: AppColors.neonBlue,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        // Fondo con opacidad (10% opacity)
                        color: AppColors.neonBlue.withAlpha(25),
                        borderRadius: BorderRadius.circular(8),
                        border: const Border.fromBorderSide(
                          BorderSide(color: AppColors.neonBlue, width: 1),
                        ),
                      ),
                      child: Text(
                        result,
                        style: AppTextStyles.neonInput.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
