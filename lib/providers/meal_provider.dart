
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

  //getter para obtener los datos

  List<Meal> get meals => _meals;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedCategory => _selectCategory;   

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
