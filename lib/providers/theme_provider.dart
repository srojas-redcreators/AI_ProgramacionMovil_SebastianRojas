import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {

  //Variable para controlar el tema de la aplicacion
  bool _isDarkMode = false;

  //Getter para obtener el tema actual
  bool get isDarkMode => _isDarkMode;

  //Obtener el modo de tema
  ThemeMode get themeMode =>
      _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  //Metodo para cargar el tema guardado
  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();

    _isDarkMode = prefs.getBool('darkMode') ?? false;

    notifyListeners();
  }

  //Metodo para cambiar y guardar el tema
  Future<void> toggleTheme() async {
    _isDarkMode = !_isDarkMode;

    notifyListeners();

    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('darkMode', _isDarkMode);
  }
}