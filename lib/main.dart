import 'package:recipe_app/providers/meal_provider.dart';
import 'package:recipe_app/routes/app_routes.dart';
import 'package:recipe_app/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipe_app/providers/favorites_provider.dart';
import 'package:recipe_app/providers/theme_provider.dart';


void main() async {
  runApp(
    MultiProvider(
      providers: [
        //Provider para cargar las recetas
        ChangeNotifierProvider(
          create: (_) => MealProvider()..loadMeals(),
        ),

        //Provider para cargar las recetas favoritas
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider()..loadFavorites(),
        ),

        //Provider para cargar el tema guardado
        ChangeNotifierProvider(
          create: (_) => ThemeProvider()..loadTheme(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    //Obtener el provider del tema
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(

      title: 'RecipeApp',
      debugShowCheckedModeBanner: false,

      darkTheme: AppTheme.darkTheme,
      theme: AppTheme.lightTheme,

      //Aplicar el tema seleccionado
      themeMode: themeProvider.themeMode,

      //Desactivar la animacion del cambio de tema
      themeAnimationDuration: Duration.zero,
      
      initialRoute: AppRoutes.meals,
      routes: AppRoutes.routes,
    );
  }
}
