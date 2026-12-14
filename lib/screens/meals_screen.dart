import 'package:recipe_app/routes/app_routes.dart';
import 'package:recipe_app/providers/meal_provider.dart';
import 'package:recipe_app/widgets/category_buttons.dart';
import 'package:recipe_app/widgets/meal_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MealProvider>();

    return Scaffold(
      appBar: AppBar(
  title: Text('Recetas'),
  actions: [
    //Boton para acceder a las recetas favoritas
    IconButton(
      icon: Icon(Icons.favorite),
      onPressed: () {
        //Navegar a la pantalla de favoritos
        Navigator.pushNamed(
          context,
          AppRoutes.favorites,
        );
      },
    ),
  ],
),
      body: Column(
        children: [
          CategoryButtons(),
          Expanded(child: _buildContent(provider))
        ],
      ),
    );
  }
}

Widget _buildContent(MealProvider provider) {
  if (provider.isLoading) {
    return Center(child: CircularProgressIndicator());
  }

  if (provider.error != null) {
    return Center(child: Text(provider.error!));
  }

  return ListView.builder(
    itemCount: provider.meals.length,
    itemBuilder: (context, index) => GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.mealDetail,
          arguments: provider.meals[index],
  );
},
      child: MealCard(meal: provider.meals[index]),
    ),
  );
}
