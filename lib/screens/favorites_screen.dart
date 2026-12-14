import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipe_app/providers/favorites_provider.dart';
import 'package:recipe_app/routes/app_routes.dart';
import 'package:recipe_app/widgets/meal_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //Obtener las recetas favoritas
    final favoritesProvider = context.watch<FavoritesProvider>();
    final favorites = favoritesProvider.favorites;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recetas favoritas'),
      ),

      //Verificar si existen recetas guardadas
      body: favorites.isEmpty
          ? const Center(
              child: Text('No tienes recetas favoritas'),
            )
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final meal = favorites[index];

                //Navegar al detalle de la receta
                return GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.mealDetail,
                      arguments: meal,
                    );
                  },

                  //Mostrar la tarjeta de la receta
                  child: MealCard(meal: meal),
                );
              },
            ),
    );
  }
}