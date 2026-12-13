import 'package:shared_preferences/shared_preferences.dart';
import 'package:recipe_app/models/meals_response.dart';

class FavoritesService {

  //Clave para guardar las recetas favoritas
  final String _key = 'favorites';

  //Metodo para guardar las recetas favoritas
  Future<void> saveFavorites(List<Meal> favorites) async {
    final prefs = await SharedPreferences.getInstance();

    final List<String> recipes = favorites
        .map((meal) => meal.toJson())
        .toList();

    await prefs.setStringList(_key, recipes);
  }

  //Metodo para obtener las recetas guardadas
  Future<List<Meal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final List<String> recipes =
        prefs.getStringList(_key) ?? [];

    return recipes
        .map((recipe) => Meal.fromJson(recipe))
        .toList();
  }
}
