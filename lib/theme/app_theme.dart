
import 'package:material_ui/material_ui.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorSchemeSeed: Colors.deepOrange,

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.deepOrange,
      foregroundColor: Colors.white,
    ),

    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.amber,
      ),
    ),

    listTileTheme: ListTileThemeData(
      tileColor: Colors.orange.shade50,
      iconColor: Colors.deepOrange,
      contentPadding: EdgeInsets.all(12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(30),
      ),
      titleTextStyle: TextStyle(
        fontSize: 18,
        color: Colors.black87,
      ),
      subtitleTextStyle: TextStyle(
        fontSize: 14,
        color: Colors.blueGrey,
      ),
    ),

    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 5,
      shadowColor: Colors.black26,
      margin: EdgeInsets.all(10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(20),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorSchemeSeed: Colors.deepOrange,
  );
}
