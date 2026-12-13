
import 'package:recipe_app/models/meals_response.dart';
import 'package:recipe_app/services/meal_service.dart';
import 'package:material_ui/material_ui.dart';

class MealDetailScreen extends StatelessWidget {
  const MealDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //Recibir los datos de la receta seleccionada
    final meal = ModalRoute.of(context)?.settings.arguments as Meal?;

    //Verificar si llegaron los datos
    if (meal == null || meal.idMeal == null) {
      return Scaffold(
        appBar: AppBar(title: Text('Detalle de receta')),
        body: Center(child: Text('No llegaron datos')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text('Detalle de receta')),

      //Obtener la informacion completa de la receta
      body: FutureBuilder<Meal>(
        future: MealService().getMealById(meal.idMeal!),
        builder: (context, snapshot) {

          //Mostrar indicador de carga
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          //Verificar si existe un error
          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Text('No se pudo cargar la receta'),
            );
          }

          //Guardar los datos recibidos
          final recipe = snapshot.data!;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                //Mostrar la imagen de la receta
                Center(
                  child: Image.network(
                    recipe.strMealThumb ?? '',
                    height: 250,
                    fit: BoxFit.cover,
                  ),
                ),

                SizedBox(height: 16),

                //Mostrar el nombre de la receta
                Text(
                  recipe.strMeal ?? 'Sin nombre',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                //Mostrar el pais de origen
                Text(
                  'Pais: ${recipe.strCountry ?? recipe.strArea ?? 'Desconocido'}',
                ),

                SizedBox(height: 20),

                //Titulo de los ingredientes
                Text(
                  'Ingredientes',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                //Recorrer la lista de ingredientes
                for (final ingredient in recipe.ingredients ?? <String>[])
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Text('- $ingredient'),
                  ),

                SizedBox(height: 20),

                //Titulo de las instrucciones
                Text(
                  'Preparacion',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 8),

                //Mostrar las instrucciones de preparacion
                Text(
                  recipe.strInstructions ?? 'Sin instrucciones',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
