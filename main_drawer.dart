import 'package:flutter/material.dart';

enum DrawerScreen { meals, filters }

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key, required this.onSelectScreen});
  final void Function(DrawerScreen screen) onSelectScreen;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primaryContainer,
                  Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.7),
                ],
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.fastfood, size: 48, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 16),
                Text('تطبيق الوجبات', style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.restaurant),
            title: const Text('الوجبات'),
            onTap: () => onSelectScreen(DrawerScreen.meals),
          ),
          ListTile(
            leading: const Icon(Icons.tune),
            title: const Text('الفلاتر'),
            onTap: () => onSelectScreen(DrawerScreen.filters),
          ),
        ],
      ),
    );
  }
}
