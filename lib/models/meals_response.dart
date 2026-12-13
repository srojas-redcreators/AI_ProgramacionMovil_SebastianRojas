
import 'dart:convert';

class MealsResponse {
    List<Meal>? meals;

    MealsResponse({
        this.meals,
    });

    MealsResponse copyWith({
        List<Meal>? meals,
    }) => 
        MealsResponse(
            meals: meals ?? this.meals,
        );

    factory MealsResponse.fromJson(String str) => MealsResponse.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory MealsResponse.fromMap(Map<String, dynamic> json) => MealsResponse(
        meals: json["meals"] == null ? [] : List<Meal>.from(json["meals"]!.map((x) => Meal.fromMap(x))),
    );

    Map<String, dynamic> toMap() => {
        "meals": meals == null ? [] : List<dynamic>.from(meals!.map((x) => x.toMap())),
    };
}

class Meal {
    String? strMeal;
    String? strMealThumb;
    String? idMeal;
    String? strArea;
    String? strCountry;

    Meal({
        this.strMeal,
        this.strMealThumb,
        this.idMeal,
        this.strArea,
        this.strCountry,
    });

    Meal copyWith({
        String? strMeal,
        String? strMealThumb,
        String? idMeal,
        String? strArea,
        String? strCountry,
    }) => 
        Meal(
            strMeal: strMeal ?? this.strMeal,
            strMealThumb: strMealThumb ?? this.strMealThumb,
            idMeal: idMeal ?? this.idMeal,
            strArea: strArea ?? this.strArea,
            strCountry: strCountry ?? this.strCountry,
        );

    factory Meal.fromJson(String str) => Meal.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory Meal.fromMap(Map<String, dynamic> json) => Meal(
        strMeal: json["strMeal"],
        strMealThumb: json["strMealThumb"],
        idMeal: json["idMeal"],
        strArea: json["strArea"],
        strCountry: json["strCountry"],
    );

    Map<String, dynamic> toMap() => {
        "strMeal": strMeal,
        "strMealThumb": strMealThumb,
        "idMeal": idMeal,
        "strArea": strArea,
        "strCountry": strCountry,
    };
}
