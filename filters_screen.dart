import 'package:flutter/material.dart';
import '../models/filter.dart';
import '../widgets/main_drawer.dart';

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key, required this.currentFilters});
  final Map<Filter, bool> currentFilters;

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  late bool glutenFree;
  late bool lactoseFree;
  late bool vegetarian;
  late bool vegan;

  @override
  void initState() {
    super.initState();
    glutenFree = widget.currentFilters[Filter.glutenFree] ?? false;
    lactoseFree = widget.currentFilters[Filter.lactoseFree] ?? false;
    vegetarian = widget.currentFilters[Filter.vegetarian] ?? false;
    vegan = widget.currentFilters[Filter.vegan] ?? false;
  }

  Map<Filter, bool> get selectedFilters => {
        Filter.glutenFree: glutenFree,
        Filter.lactoseFree: lactoseFree,
        Filter.vegetarian: vegetarian,
        Filter.vegan: vegan,
      };

  void _closeWithFilters() => Navigator.of(context).pop(selectedFilters);

  void _selectDrawerScreen(DrawerScreen screen) {
    Navigator.of(context).pop();
    if (screen == DrawerScreen.meals) _closeWithFilters();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Map<Filter, bool>>(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _closeWithFilters();
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('الفلاتر'),
          actions: [
            IconButton(onPressed: _closeWithFilters, icon: const Icon(Icons.save)),
          ],
        ),
        drawer: MainDrawer(onSelectScreen: _selectDrawerScreen),
        body: Column(
          children: [
            SwitchListTile(
              title: const Text('خالية من الغلوتين'),
              subtitle: const Text('عرض الوجبات الخالية من الغلوتين فقط.'),
              value: glutenFree,
              onChanged: (value) => setState(() => glutenFree = value),
            ),
            SwitchListTile(
              title: const Text('خالية من اللاكتوز'),
              subtitle: const Text('عرض الوجبات الخالية من اللاكتوز فقط.'),
              value: lactoseFree,
              onChanged: (value) => setState(() => lactoseFree = value),
            ),
            SwitchListTile(
              title: const Text('نباتية'),
              subtitle: const Text('عرض الوجبات النباتية فقط.'),
              value: vegetarian,
              onChanged: (value) => setState(() => vegetarian = value),
            ),
            SwitchListTile(
              title: const Text('نباتية بالكامل'),
              subtitle: const Text('عرض وجبات Vegan فقط.'),
              value: vegan,
              onChanged: (value) => setState(() => vegan = value),
            ),
          ],
        ),
      ),
    );
  }
}
