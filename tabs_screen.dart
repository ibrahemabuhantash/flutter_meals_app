import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/filter.dart';
import '../models/meal.dart';
import '../widgets/main_drawer.dart';
import 'categories_screen.dart';
import 'filters_screen.dart';
import 'meals_screen.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int selectedPageIndex = 0;
  final List<Meal> favoriteMeals = [];
  Map<Filter, bool> selectedFilters = Map.of(defaultFilters);

  bool _isFavorite(Meal meal) => favoriteMeals.any((item) => item.id == meal.id);

  void _toggleMealFavoriteStatus(Meal meal) {
    setState(() {
      if (_isFavorite(meal)) {
        favoriteMeals.removeWhere((item) => item.id == meal.id);
      } else {
        favoriteMeals.add(meal);
      }
    });
  }

  List<Meal> get availableMeals => dummyMeals.where((meal) {
        if (selectedFilters[Filter.glutenFree]! && !meal.isGlutenFree) return false;
        if (selectedFilters[Filter.lactoseFree]! && !meal.isLactoseFree) return false;
        if (selectedFilters[Filter.vegetarian]! && !meal.isVegetarian) return false;
        if (selectedFilters[Filter.vegan]! && !meal.isVegan) return false;
        return true;
      }).toList();

  Future<void> _selectDrawerScreen(DrawerScreen screen) async {
    Navigator.of(context).pop();
    if (screen != DrawerScreen.filters) return;

    final result = await Navigator.of(context).push<Map<Filter, bool>>(
      MaterialPageRoute(
        builder: (context) => FiltersScreen(currentFilters: selectedFilters),
      ),
    );

    if (!mounted || result == null) return;
    setState(() => selectedFilters = result);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      (
        page: CategoriesScreen(
          availableMeals: availableMeals,
          onToggleFavorite: _toggleMealFavoriteStatus,
          isFavorite: _isFavorite,
        ),
        title: 'التصنيفات',
      ),
      (
        page: MealsScreen(
          meals: favoriteMeals,
          onToggleFavorite: _toggleMealFavoriteStatus,
          isFavorite: _isFavorite,
        ),
        title: 'المفضلة',
      ),
    ];
    final activePage = pages[selectedPageIndex];

    return Scaffold(
      appBar: AppBar(title: Text(activePage.title)),
      drawer: MainDrawer(onSelectScreen: _selectDrawerScreen),
      body: activePage.page,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedPageIndex,
        onDestinationSelected: (index) => setState(() => selectedPageIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.set_meal), label: 'التصنيفات'),
          NavigationDestination(icon: Icon(Icons.star), label: 'المفضلة'),
        ],
      ),
    );
  }
}
