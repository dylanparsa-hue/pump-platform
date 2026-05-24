class Exercise {
  final String id;
  final String name;
  final String muscleGroup;
  final String imageUrl;
  final int setsCount;
  final int repsCount;
  final double weight;
  final List<SetData> setsData;

  Exercise({
    required this.id,
    required this.name,
    required this.muscleGroup,
    required this.imageUrl,
    required this.setsCount,
    required this.repsCount,
    required this.weight,
    required this.setsData,
  });
}

class SetData {
  final int reps;
  final double weight;
  bool completed;
  SetData({required this.reps, required this.weight, this.completed = false});
}

class Workout {
  final String id;
  final String title;
  final String subtitle;
  final String weekDay;
  final int durationMinutes;
  final int exercisesCount;
  final int caloriesBurned;
  final String gymImage;
  final String trainerName;
  final String trainerAvatar;
  final List<Exercise> exercises;

  Workout({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.weekDay,
    required this.durationMinutes,
    required this.exercisesCount,
    required this.caloriesBurned,
    required this.gymImage,
    required this.trainerName,
    required this.trainerAvatar,
    required this.exercises,
  });
}

class FoodItem {
  final String id;
  final String name;
  final int calories;
  final double protein;
  final double carbs;
  final double fats;
  final String category;
  final String? time;

  FoodItem({
    required this.id,
    required this.name,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.category,
    this.time,
  });
}

class Recipe {
  final String id;
  final String title;
  final int calories;
  final double protein;
  final double carbs;
  final double fats;
  final String prepTime;
  final double rating;
  final String image;
  final String difficulty;
  final List<String> ingredients;
  final List<String> steps;

  Recipe({
    required this.id,
    required this.title,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.prepTime,
    required this.rating,
    required this.image,
    required this.difficulty,
    required this.ingredients,
    required this.steps,
  });
}

class Product {
  final String id;
  final String name;
  final String category;
  final double priceUSD;
  final int priceCoins;
  final double? oldPriceUSD;
  final String image;
  final String description;
  final double rating;
  final String? discountBadge;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.priceUSD,
    required this.priceCoins,
    this.oldPriceUSD,
    required this.image,
    required this.description,
    required this.rating,
    this.discountBadge,
  });
}

class Reward {
  final String id;
  final String title;
  final String description;
  final int coinCost;
  final int expiryDays;
  final String badge;
  final String category;

  Reward({
    required this.id,
    required this.title,
    required this.description,
    required this.coinCost,
    required this.expiryDays,
    required this.badge,
    required this.category,
  });
}

class Trainer {
  final String id;
  final String name;
  final String specialty;
  final int experienceYears;
  final double rating;
  final int reviewsCount;
  final String avatar;
  final String bio;
  final List<String> certificates;
  final String transformationPhoto;
  final List<String> availableTimes;
  final double pricePerSessionUSD;

  Trainer({
    required this.id,
    required this.name,
    required this.specialty,
    required this.experienceYears,
    required this.rating,
    required this.reviewsCount,
    required this.avatar,
    required this.bio,
    required this.certificates,
    required this.transformationPhoto,
    required this.availableTimes,
    required this.pricePerSessionUSD,
  });
}

class Challenge {
  final String id;
  final String title;
  final String description;
  final int coinReward;
  final double progressPercent;
  final String type;
  final String timeLeft;

  Challenge({
    required this.id,
    required this.title,
    required this.description,
    required this.coinReward,
    required this.progressPercent,
    required this.type,
    required this.timeLeft,
  });
}
