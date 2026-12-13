
import 'package:recipe_app/screens/meal_detail.dart';
import 'package:recipe_app/screens/meals_screen.dart';
import 'package:material_ui/material_ui.dart';

class AppRoutes {
  static String meals = '/meals';
  static String mealDetail = '/meal-detail';

  static final Map<String, WidgetBuilder> routes = {
    meals: (context) => MealsScreen(),
    mealDetail: (context) => MealDetailScreen()
  };
}
