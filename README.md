# RecipeApp

Aplicación de recetas desarrollada en Flutter utilizando la API de TheMealDB. Permite buscar recetas, consultar sus ingredientes y preparación, y guardar favoritos.

## Autor

- Nombre: Sebastian Rojas Barberan
- Universidad: ECOTEC
- Carrera: Sistemas Inteligentes
- Materia: Programación para Dispositivos Móviles
- Docente: Gregorio Cruz
- GitHub: srojas-redcreators

## Funcionalidades

- Listado de recetas por categorías.
- Búsqueda de recetas por nombre.
- Formulario de búsqueda con validaciones.
- Detalle de ingredientes y preparación.
- Agregar y eliminar recetas favoritas.
- Manejo de carga y errores de conexión.
- Cambio de tema claro y oscuro.
- Almacenamiento local de favoritos y preferencias.

## Capturas

- Repositorio

- Pantalla principal y categorías

- Detalle y favoritos

- Búsqueda y validaciones

- Carga y errores

- Temas de la aplicación

- Persistencia local

Las capturas de la aplicación se encuentran en [docs/capturas](docs/capturas).


## Tecnologías y paquetes

Para el desarrollo utilicé Flutter, Dart, Visual Studio Code, Git y GitHub.

Paquetes utilizados:

- http: consumo de la API.
- material_ui: diseño de la interfaz.
- provider: manejo de estados.
- shared_preferences: almacenamiento local.
- cupertino_icons: iconos.
- flutter_lints: buenas prácticas de código.

API utilizada: https://www.themealdb.com/

## Estructura del proyecto

- models: modelos de datos.
- providers: manejo de estados.
- routes: navegación entre pantallas.
- screens: pantallas de la aplicación.
- services: conexión con la API y almacenamiento local.
- theme: configuración de temas.
- widgets: componentes reutilizables.
- main.dart: archivo principal.

## Instalación

Para ejecutar el proyecto, se deben utilizar los siguientes comandos:

```bash
git clone https://github.com/srojas-redcreators/AI_ProgramacionMovil_SebastianRojas.git
cd AI_ProgramacionMovil_SebastianRojas
flutter pub get
flutter run -d edge --web-port=8080
```

## Investigación

### Tema claro y oscuro persistente

Elegí implementar el cambio de tema para que el usuario pueda personalizar la apariencia de la aplicación.

Utilicé Provider para cambiar el tema y SharedPreferences para guardar la preferencia del usuario.

Durante la implementación tuve un problema al cambiar de tema debido a los diferentes estilos de texto. Lo solucioné utilizando un mismo método para configurar ambos temas.


Para implementar esta funcionalidad utilicé los siguientes paquetes:

```bash
flutter pub add provider
flutter pub add shared_preferences
```

En el archivo theme_provider.dart se encuentra el método encargado de cambiar y guardar el tema:

```dart
Future<void> toggleTheme() async {
  _isDarkMode = !_isDarkMode;
  notifyListeners();

  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('darkMode', _isDarkMode);
}
```

Este método cambia el tema, actualiza la pantalla y guarda la preferencia del usuario.

### Fuentes consultadas

- https://docs.flutter.dev/cookbook/design/themes
- https://pub.dev/packages/provider
- https://pub.dev/packages/shared_preferences


## Colaboración

Realicé el proyecto de manera individual.

## Uso de IA

Utilicé ChatGPT como apoyo para desarrollar funcionalidades, entender el código, corregir errores y preparar la documentación. Realicé las pruebas de funcionamiento durante el desarrollo.

## Link de Repositorio en GitHub
https://github.com/srojas-redcreators/AI_ProgramacionMovil_SebastianRojas


## Descarga de la aplicación

La aplicación fue compilada mediante GitHub Actions y probada en un dispositivo Android.

[Descargar RecipeApp APK](https://github.com/srojas-redcreators/AI_ProgramacionMovil_SebastianRojas/releases/tag/v1.0.0)
