import 'package:recipe_app/routes/app_routes.dart';
import 'package:recipe_app/providers/meal_provider.dart';
import 'package:recipe_app/widgets/category_buttons.dart';
import 'package:recipe_app/widgets/meal_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipe_app/providers/theme_provider.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MealProvider>();

    //Obtener el provider del tema
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
  title: Text('Recetas'),
  actions: [
    //Boton para cambiar el tema de la aplicacion
    IconButton(
      icon: Icon(
        themeProvider.isDarkMode
        ? Icons.light_mode
        : Icons.dark_mode,
      ),
      tooltip: 'Cambiar tema',
      onPressed: () {
      themeProvider.toggleTheme();
      },
    ),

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
          //Formulario para buscar recetas
          Padding(
            padding: const EdgeInsets.all(12),
            child: Form(
              child: TextFormField(
                autovalidateMode: AutovalidateMode.onUserInteraction,

                decoration: InputDecoration(
                  hintText: 'Buscar receta...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                //Validar el texto ingresado
                validator: (value) {
                  final search = value?.trim() ?? '';

                  //Permitir limpiar el buscador
                  if (search.isEmpty) {
                    return null;
                  }

                  //Validar cantidad minima de caracteres
                  if (search.length < 2) {
                    return 'Ingresa al menos 2 caracteres';
                  }

                  //Validar que contenga alguna letra
                  if (!RegExp(r'[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ]').hasMatch(search)) {
                    return 'Ingresa un nombre de receta valido';
                  }

                  return null;
                },

                //Buscar recetas cuando el texto sea valido
                onChanged: (value) {
                  final search = value.trim();

                  if (search.isEmpty) {
                    provider.searchMeals('');
                  } else if (
                    search.length >= 2 &&
                    RegExp(r'[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ]').hasMatch(search)
                  ) {
                    provider.searchMeals(search);
                  }
                },
              ),
            ),
          ),

          //Botones de categorias
          CategoryButtons(),

          //Listado de recetas
          Expanded(child: _buildContent(provider)),
        ],
      ),
    );
  }
}

Widget _buildContent(MealProvider provider) {
  if (provider.isLoading) {
    return Center(child: CircularProgressIndicator());
  }

  //Mostrar mensaje cuando ocurre un error
  if (provider.error != null) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
          children: [
          //Icono de error de conexion
          Icon(
            Icons.wifi_off,
            size: 60,
            color: Colors.grey,
          ),

          SizedBox(height: 15),

          //Mensaje de error
          Text(provider.error!),

          SizedBox(height: 15),

          //Boton para volver a cargar las recetas
          ElevatedButton.icon(
            onPressed: () {
              provider.loadMeals();
            },
            icon: Icon(Icons.refresh),
            label: Text('Reintentar'),
          ),
        ],
      ),
    );
  }

  //Verificar si existen recetas disponibles
  if (provider.meals.isEmpty) {
    return Center(
      child: Text('No se encontraron recetas'),
      );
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
