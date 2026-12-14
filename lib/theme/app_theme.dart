import 'package:material_ui/material_ui.dart';

class AppTheme {

  //Tema claro de la aplicacion
  static ThemeData lightTheme = _buildTheme(Brightness.light);

  //Tema oscuro de la aplicacion
  static ThemeData darkTheme = _buildTheme(Brightness.dark);

  //Metodo para configurar ambos temas
  static ThemeData _buildTheme(Brightness brightness) {

    final isDark = brightness == Brightness.dark;

    final baseTheme = ThemeData(
      brightness: brightness,
      colorSchemeSeed: Colors.deepOrange,
    );

    return baseTheme.copyWith(

      //Estilo de la barra superior
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),

      //Estilo de los textos
      textTheme: baseTheme.textTheme.copyWith(
        titleLarge: baseTheme.textTheme.titleLarge!.copyWith(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.amber,
        ),
      ),

      //Estilo de los elementos de la lista
      listTileTheme: ListTileThemeData(
        tileColor: isDark
            ? Colors.grey.shade900
            : Colors.orange.shade50,

        iconColor: Colors.deepOrange,

        contentPadding: const EdgeInsets.all(12),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(30),
        ),

        titleTextStyle: baseTheme.textTheme.bodyLarge!.copyWith(
          fontSize: 18,
          color: isDark ? Colors.white : Colors.black87,
        ),

        subtitleTextStyle: baseTheme.textTheme.bodyMedium!.copyWith(
          fontSize: 14,
          color: isDark ? Colors.white70 : Colors.blueGrey,
        ),
      ),

      //Estilo de las tarjetas
      cardTheme: CardThemeData(
        color: isDark ? Colors.grey.shade900 : Colors.white,
        elevation: 5,
        shadowColor: Colors.black26,
        margin: const EdgeInsets.all(10),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
      ),
    );
  }
}