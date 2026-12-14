import 'package:recipe_app/models/meals_response.dart';
import 'package:recipe_app/services/meal_service.dart';
import 'package:material_ui/material_ui.dart';

class MealProvider extends ChangeNotifier {
  
  final MealService _service = MealService();
  //Botones de categorias
 final List<String> categories=['Seafood', 'Chicken', 'Pasta', 'Dessert'];
  String _selectCategory = 'Seafood';
  List<Meal> _meals = [];
  bool _isLoading = false;
  String? _error;
  //Variable para almacenar el texto de busqueda
  String _searchQuery = '';

  //getter para obtener los datos

  //Getter para obtener las recetas filtradas
  List<Meal> get meals {
    if (_searchQuery.isEmpty) {
    return _meals;
    }

    return _meals.where((meal) {
    final nombre = meal.strMeal?.toLowerCase() ?? '';
    return nombre.contains(_searchQuery.toLowerCase());
    }).toList();
  }
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedCategory => _selectCategory; 

  //Metodo para buscar recetas por nombre
    void searchMeals(String query) {
  _searchQuery = query.trim();
  notifyListeners();
    }

  //Metodo que va a detectar la categoria

  Future<void> loadMeals([String? category]) async {
    _selectCategory = category ?? _selectCategory;
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _meals = await _service.getMealsByCategory(_selectCategory);
    } catch (e) {
      debugPrint('Error: $e');
      _error = 'No se pudieron cargar las comidas';
    }

    _isLoading = false;
    notifyListeners();
  }
}
