import 'package:recipe_app/models/meals_response.dart';
import 'package:recipe_app/providers/favorites_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class MealCard extends StatelessWidget {
  final Meal meal;

  const MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    //Obtener los datos de la receta
    final nombre = meal.strMeal ?? 'Sin Nombre';
    final pais = meal.strCountry ?? '';
    final foto = meal.strMealThumb ?? '';

    //Obtener el provider de favoritos
    final favoritesProvider = context.watch<FavoritesProvider>();

    //Verificar si la receta es favorita
    final isFavorite = favoritesProvider.isFavorite(
      meal.idMeal ?? '',
    );

    return Card(
      //Separacion entre tarjetas
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),

      //Bordes redondeados de la tarjeta
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),

      child: ListTile(
        contentPadding: const EdgeInsets.all(10),

        //Imagen de la receta con bordes redondeados
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            foto,
            width: 65,
            height: 65,
            fit: BoxFit.cover,

            //Mostrar icono si la imagen no carga
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.restaurant,
                size: 45,
              );
            },
          ),
        ),

        //Nombre de la receta
        title: Text(
          nombre,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        //Pais de origen
        subtitle: Text(pais),

        //Iconos de favorito y navegacion
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isFavorite)
              const Icon(
                Icons.favorite,
                color: Colors.red,
              ),

            const SizedBox(width: 8),

            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}