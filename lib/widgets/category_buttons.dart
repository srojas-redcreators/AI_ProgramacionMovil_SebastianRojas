
import 'package:recipe_app/providers/meal_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CategoryButtons extends StatelessWidget {
  const CategoryButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MealProvider>();

    return Padding(
      padding: EdgeInsetsGeometry.all(8),
      child: Wrap(
        spacing: 8,
        children: [
          for (final categorias in provider.categories)
            ElevatedButton(
              onPressed: () =>
                  context.read<MealProvider>().loadMeals(categorias),
              child: Text(categorias),
            )
        ],
      ),
    );
  }
}
