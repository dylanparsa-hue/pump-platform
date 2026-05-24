import 'package:flutter/material.dart';
import '../data/models.dart';
import '../data/mock_data.dart';

class AppConfig extends ChangeNotifier {
  String gymName;
  String appName;
  String coinName;
  Color primaryColor;
  Color accentColor;

  AppConfig({
    this.gymName = 'Pump Fitness',
    this.appName = 'Pump Fitness',
    this.coinName = 'Pump Coins',
    Color? primaryColor,
    Color? accentColor,
  })  : primaryColor = primaryColor ?? const Color(0xFF0066FF),
        accentColor = accentColor ?? const Color(0xFFD9FF00);

  void update({String? gymName, String? appName, String? coinName, Color? primaryColor, Color? accentColor}) {
    if (gymName != null) this.gymName = gymName;
    if (appName != null) this.appName = appName;
    if (coinName != null) this.coinName = coinName;
    if (primaryColor != null) this.primaryColor = primaryColor;
    if (accentColor != null) this.accentColor = accentColor;
    notifyListeners();
  }
}

class UserStats extends ChangeNotifier {
  int coins;
  int streak;
  String goal;
  int completedWorkouts;
  List<FoodItem> foodItems;
  double waterIntakeML;
  String? activeScreenId;
  String activeTab;
  Reward? selectedReward;
  Product? selectedProduct;
  Trainer selectedTrainer;
  Recipe? activeRecipe;
  String? scannerType;
  String? toastMessage;
  bool showBottomSheet;

  UserStats()
      : coins = 1450,
        streak = 5,
        goal = 'Build Lean Muscle (Intermediate, Target: 75kg)',
        completedWorkouts = 2,
        foodItems = List.from(initialFoodItems),
        waterIntakeML = 1250,
        activeScreenId = 'home',
        activeTab = 'home',
        selectedProduct = initialProducts[0],
        selectedReward = initialRewards[0],
        selectedTrainer = initialTrainers[0],
        activeRecipe = initialRecipes[0],
        showBottomSheet = false;

  void addCoins(int amount) {
    coins += amount;
    notifyListeners();
  }

  void spendCoins(int amount) {
    coins -= amount;
    notifyListeners();
  }

  void incrementStreak() {
    streak++;
    notifyListeners();
  }

  void addWater(double ml) {
    waterIntakeML = (waterIntakeML + ml).clamp(0, 4000);
    notifyListeners();
  }

  void navigateTo(String screen, {String? tab}) {
    activeScreenId = screen;
    if (tab != null) activeTab = tab;
    notifyListeners();
  }

  void setTab(String tab) {
    activeTab = tab;
    notifyListeners();
  }

  void addFoodItem(FoodItem item) {
    foodItems = [item, ...foodItems];
    notifyListeners();
  }

  void showToast(String message) {
    toastMessage = message;
    notifyListeners();
    Future.delayed(const Duration(milliseconds: 4500), () {
      toastMessage = null;
      notifyListeners();
    });
  }

  void openBottomSheet() {
    showBottomSheet = true;
    notifyListeners();
  }

  void closeBottomSheet() {
    showBottomSheet = false;
    notifyListeners();
  }

  void reset() {
    coins = 1450;
    streak = 5;
    goal = 'Build Lean Muscle (Intermediate, Target: 75kg)';
    completedWorkouts = 2;
    foodItems = List.from(initialFoodItems);
    waterIntakeML = 1250;
    activeScreenId = 'home';
    activeTab = 'home';
    showBottomSheet = false;
    notifyListeners();
  }
}
