
import 'package:flutter/foundation.dart';
import 'package:recipe_app/models/meals_response.dart';
import 'package:recipe_app/services/favorites_service.dart';

class FavoritesProvider extends ChangeNotifier {

  //Servicio de almacenamiento local
  final FavoritesService _service = FavoritesService();

  //Lista de recetas favoritas
  List<Meal> favorites = [];

  //Metodo para cargar las recetas guardadas
  Future<void> loadFavorites() async {
    favorites = await _service.getFavorites();
    notifyListeners();
  }

  //Metodo para verificar si una receta es favorita
  bool isFavorite(String id) {
    return favorites.any((meal) => meal.idMeal == id);
  }

  //Metodo para agregar o eliminar una receta
  Future<void> toggleFavorite(Meal meal) async {
    if (meal.idMeal == null) {
      return;
    }

    if (isFavorite(meal.idMeal!)) {
      favorites.removeWhere(
        (item) => item.idMeal == meal.idMeal,
      );
    } else {
      favorites.add(meal);
    }

    //Guardar los cambios realizados
    await _service.saveFavorites(favorites);

    //Actualizar el estado de la aplicacion
    notifyListeners();
  }
}
