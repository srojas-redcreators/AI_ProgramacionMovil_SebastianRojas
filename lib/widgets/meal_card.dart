
import 'package:recipe_app/models/meals_response.dart';
import 'package:material_ui/material_ui.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  const MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    final nombre = meal.strMeal ?? 'Sin Nombre';
    final pais = meal.strCountry ?? '';
    final foto = meal.strMealThumb ?? '';

    return Card(
      child: ListTile(
        leading: Image.network(foto, width: 80),
        title: Text(nombre),
        subtitle: Text(pais),
      ),
    );
  }
}
