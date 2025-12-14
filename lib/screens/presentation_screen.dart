import 'package:flutter/material.dart';
import 'package:taller_algoritmos/styles/app_colors.dart';
import 'package:taller_algoritmos/styles/app_text_styles.dart';
import 'package:taller_algoritmos/widgets/neon_button.dart';
import 'package:taller_algoritmos/widgets/neon_drawer.dart';

class PresentationScreen extends StatelessWidget {
  const PresentationScreen({super.key});

  // Nombres de ejercicios más concisos para mejor lectura en botones
  final List<Map<String, String>> exercises = const [
    {'name': '1. Promedio Calificaciones', 'route': '/ejercicio1'},
    {'name': '2. Área del Rectángulo', 'route': '/ejercicio2'},
    {'name': '3. Área del Terreno', 'route': '/ejercicio3'},
    {'name': '4. Área Compuesta (Prop. 1)', 'route': '/ejercicio4'},
    {'name': '5. Litros a Galones (Prop. 2)', 'route': '/ejercicio5'},
    {'name': '6. Descuento en Trajes (Prop. 3)', 'route': '/ejercicio6'},
    {'name': '7. Presupuesto Banquete (Prop. 4)', 'route': '/ejercicio7'},
  ];

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      key: scaffoldKey,
      appBar: AppBar(
        title: Text('Menú Principal', style: AppTextStyles.neonSubtitle),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => scaffoldKey.currentState?.openDrawer(),
        ),
      ),
      drawer: const NeonDrawer(),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                'PROYECTO: ALGORITMOS EN DART',
                style: AppTextStyles.neonTitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              Text('Presentado por:', style: AppTextStyles.neonSubtitle),
              Text(
                'Daniela Calderón Castellanos',
                style: AppTextStyles.neonBody,
              ),
              Text('Ficha: 3065830', style: AppTextStyles.neonBody),
              const SizedBox(height: 60),

              Text('Menú de Ejercicios', style: AppTextStyles.neonSubtitle),
              const SizedBox(height: 30),

              // Lógica de GridView para pantallas anchas
              screenWidth > 600
                  ? GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 20,
                            mainAxisSpacing: 20,
                            childAspectRatio: 3.0,
                          ),
                      itemCount: exercises.length,
                      itemBuilder: (BuildContext context, int index) {
                        final Map<String, String> exercise = exercises[index];
                        // Aplica estilos de color alternados
                        final Map<String, dynamic> style =
                            AppColors.buttonStyles[index %
                                AppColors.buttonStyles.length];

                        return NeonButton(
                          text: exercise['name']!,
                          onPressed: () =>
                              Navigator.pushNamed(context, exercise['route']!),
                          buttonColor: style['color'] as Color,
                          shadows: style['shadows'] as List<BoxShadow>,
                          borderColor: style['border'] as Color,
                        );
                      },
                    )
                  // Lógica de Wrap para pantallas pequeñas
                  : Wrap(
                      spacing: 15.0,
                      runSpacing: 15.0,
                      alignment: WrapAlignment.center,
                      children: exercises.asMap().entries.map((
                        MapEntry<int, Map<String, String>> entry,
                      ) {
                        final int index = entry.key;
                        final Map<String, String> exercise = entry.value;
                        // Aplica estilos de color alternados
                        final Map<String, dynamic> style =
                            AppColors.buttonStyles[index %
                                AppColors.buttonStyles.length];

                        return NeonButton(
                          text: exercise['name']!,
                          onPressed: () =>
                              Navigator.pushNamed(context, exercise['route']!),
                          buttonColor: style['color'] as Color,
                          shadows: style['shadows'] as List<BoxShadow>,
                          borderColor: style['border'] as Color,
                        );
                      }).toList(),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
