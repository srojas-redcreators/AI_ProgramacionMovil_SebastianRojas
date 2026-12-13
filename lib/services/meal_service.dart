
import 'package:recipe_app/models/meals_response.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class MealService {
  //La url del API
  static const _baseUrl = "https://www.themealdb.com/api/json/v1/1";

  Future getMealsByCategory(String category) async {
    final url = Uri.parse('$_baseUrl/filter.php?c=$category');
    final response = await http.get(url);
    debugPrint('Estado:${response.statusCode}');

    if(response.statusCode != 200){
      throw Exception('Error${response.statusCode}');
    }

    final meals=MealsResponse.fromJson(response.body).meals ?? [];
    debugPrint('Comidas recibidas:${meals.length}');
    return meals;
  }


  Future<Meal> getMealById(String id) async {
    final url = Uri.parse('$_baseUrl/lookup.php?i=$id');
    final response = await http.get(url);
    debugPrint('Estado:${response.statusCode}');

    if (response.statusCode != 200) {
      throw Exception('Error${response.statusCode}');
    }

    final meals = MealsResponse.fromJson(response.body).meals ?? [];

    if (meals.isEmpty) {
      throw Exception('No se encontro la receta');
    }

    return meals.first;
  }

}
