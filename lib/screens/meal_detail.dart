
import 'package:recipe_app/models/meals_response.dart';
import 'package:material_ui/material_ui.dart';

class MealDetailScreen extends StatelessWidget {
  const MealDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {

    //Recibimos el parametro
    // "! Yo se que siempre va a llegar un valor
    // "? Accede solamente si el valor no es nulo
    final meal = ModalRoute.of(context)?.settings.arguments as Meal?;

    return Scaffold(
      appBar: AppBar(title: Text("Detalle de Comidas")),
      body: Center(
        child: Text(meal?.strMeal ?? "No llegaron datos"),
      ),
    );
  }
}
