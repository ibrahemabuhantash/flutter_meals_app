# Meals App

تطبيق Flutter تعليمي منظم إلى ملفات مستقلة، ويشمل:

- عرض تصنيفات الوجبات في GridView
- عرض الوجبات حسب التصنيف
- شاشة تفاصيل للمكونات والخطوات
- إضافة وإزالة الوجبات من المفضلة
- تبويبات للتصنيفات والمفضلة
- قائمة جانبية Drawer
- فلاتر للغلوتين واللاكتوز والنباتي وVegan
- إعادة بيانات الفلاتر باستخدام Navigator.pop
- اعتراض الرجوع باستخدام PopScope

## التشغيل

```bash
flutter pub get
flutter run
```

## البنية

```text
lib/
├── main.dart
├── app.dart
├── data/dummy_data.dart
├── models/category.dart
├── models/filter.dart
├── models/meal.dart
├── screens/categories_screen.dart
├── screens/filters_screen.dart
├── screens/meal_details_screen.dart
├── screens/meals_screen.dart
├── screens/tabs_screen.dart
└── widgets/category_grid_item.dart
    main_drawer.dart
    meal_item.dart
    meal_item_trait.dart
    section_title.dart
```
