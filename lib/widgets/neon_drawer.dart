import 'package:flutter/material.dart';
import 'package:taller_algoritmos/styles/app_colors.dart';
import 'package:taller_algoritmos/styles/app_text_styles.dart';

// Definición de las rutas de ejercicios
final Map<int, String> _exerciseRoutes = const {
  0: 'Presentación',
  1: 'Ejercicio 1: Promedio de Calificaciones',
  2: 'Ejercicio 2: Área del Rectángulo',
  3: 'Ejercicio 3: Área del Terreno',
  4: 'Ejercicio 4: Área Compuesta (Prop. 1)',
  5: 'Ejercicio 5: Litros a Galones (Prop. 2)',
  6: 'Ejercicio 6: Descuento en Trajes (Prop. 3)',
  7: 'Ejercicio 7: Presupuesto de Banquete (Prop. 4)',
};

class NeonDrawer extends StatelessWidget {
  const NeonDrawer({Key? key}) : super(key: key);

  // Widget para construir los ítems del menú
  Widget _buildDrawerItem(BuildContext context, String title, int index) {
    final String routeName = index == 0 ? '/' : '/ejercicio$index';

    return ListTile(
      leading: Icon(
        Icons.code,
        color: AppColors.neonPurple,
        // FIX: Se usa generalNeonShadow
        shadows: AppColors.generalNeonShadow,
      ),
      title: Text(title, style: AppTextStyles.neonBody.copyWith(fontSize: 16)),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushReplacementNamed(context, routeName);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: AppColors.background,
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: const BoxDecoration(color: AppColors.background),
              child: Center(
                child: Text(
                  'Menú de Algoritmos',
                  style: AppTextStyles.neonSubtitle,
                ),
              ),
            ),
            ..._exerciseRoutes.entries.map((MapEntry<int, String> entry) {
              return _buildDrawerItem(context, entry.value, entry.key);
            }).toList(),
          ],
        ),
      ),
    );
  }
}
