import 'package:recipe_app/providers/meal_provider.dart';
import 'package:recipe_app/routes/app_routes.dart';
import 'package:recipe_app/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() async {
  runApp(
    ChangeNotifierProvider(
      create: (_) => MealProvider()..loadMeals(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RecipeApp',
      debugShowCheckedModeBanner: false,

      darkTheme: AppTheme.darkTheme,
      theme: AppTheme.lightTheme,

      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.meals,
      routes: AppRoutes.routes,
    );
  }
}
