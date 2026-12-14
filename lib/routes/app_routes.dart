import 'package:recipe_app/screens/meal_detail.dart';
import 'package:recipe_app/screens/meals_screen.dart';
import 'package:recipe_app/screens/favorites_screen.dart';
import 'package:material_ui/material_ui.dart';

class AppRoutes {
  //Rutas de las pantallas
  static String meals = '/meals';
  static String mealDetail = '/meal-detail';
  static String favorites = '/favorites';

  //Configuracion de las rutas
  static final Map<String, WidgetBuilder> routes = {
    meals: (context) => MealsScreen(),
    mealDetail: (context) => MealDetailScreen(),
    favorites: (context) => FavoritesScreen(),
  };
}