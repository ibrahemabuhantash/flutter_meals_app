import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/meal.dart';

const availableCategories = [
  Category(id: 'c1', title: 'إيطالية', color: Colors.purple),
  Category(id: 'c2', title: 'سريعة وسهلة', color: Colors.red),
  Category(id: 'c3', title: 'برغر', color: Colors.orange),
  Category(id: 'c4', title: 'ألمانية', color: Colors.amber),
  Category(id: 'c5', title: 'خفيفة وصحية', color: Colors.blue),
  Category(id: 'c6', title: 'شرقية', color: Colors.green),
  Category(id: 'c7', title: 'فطور', color: Colors.lightBlue),
  Category(id: 'c8', title: 'آسيوية', color: Colors.lightGreen),
];

const dummyMeals = [
  Meal(
    id: 'm1', categories: ['c1', 'c2'], title: 'معكرونة بصلصة الطماطم',
    imageUrl: 'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=1200',
    ingredients: ['معكرونة', 'طماطم', 'بصل', 'زيت زيتون', 'بهارات'],
    steps: ['قطّع الطماطم والبصل.', 'اسلق المعكرونة.', 'حضّر الصلصة.', 'اخلط المعكرونة مع الصلصة وقدّمها.'],
    duration: 20, complexity: Complexity.simple, affordability: Affordability.affordable,
    isGlutenFree: false, isLactoseFree: true, isVegan: true, isVegetarian: true,
  ),
  Meal(
    id: 'm2', categories: ['c2', 'c7'], title: 'توست مع البيض والأفوكادو',
    imageUrl: 'https://images.unsplash.com/photo-1525351484163-7529414344d8?w=1200',
    ingredients: ['خبز', 'بيض', 'أفوكادو', 'ملح', 'فلفل'],
    steps: ['حمّص الخبز.', 'اطه البيض.', 'اهرُس الأفوكادو.', 'رتّب المكونات وقدّمها.'],
    duration: 10, complexity: Complexity.simple, affordability: Affordability.affordable,
    isGlutenFree: false, isLactoseFree: true, isVegan: false, isVegetarian: true,
  ),
  Meal(
    id: 'm3', categories: ['c3'], title: 'برغر لحم كلاسيكي',
    imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=1200',
    ingredients: ['خبز برغر', 'لحم مفروم', 'خس', 'طماطم', 'جبنة'],
    steps: ['شكّل اللحم.', 'اشوِ قطعة اللحم.', 'حمّص الخبز.', 'اجمع المكونات.'],
    duration: 35, complexity: Complexity.challenging, affordability: Affordability.pricey,
    isGlutenFree: false, isLactoseFree: false, isVegan: false, isVegetarian: false,
  ),
  Meal(
    id: 'm4', categories: ['c5', 'c6'], title: 'سلطة حمص متوسطية',
    imageUrl: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=1200',
    ingredients: ['حمص', 'خيار', 'طماطم', 'بقدونس', 'ليمون', 'زيت زيتون'],
    steps: ['اغسل الخضار.', 'قطّع الخضار.', 'أضف الحمص والتتبيلة.', 'اخلط وقدّم.'],
    duration: 15, complexity: Complexity.simple, affordability: Affordability.affordable,
    isGlutenFree: true, isLactoseFree: true, isVegan: true, isVegetarian: true,
  ),
  Meal(
    id: 'm5', categories: ['c4'], title: 'شنيتزل ألماني',
    imageUrl: 'https://images.unsplash.com/photo-1599921841143-819065a55cc6?w=1200',
    ingredients: ['شرائح دجاج', 'بيض', 'بقسماط', 'طحين', 'ليمون'],
    steps: ['رقّق شرائح الدجاج.', 'غطّها بالطحين والبيض والبقسماط.', 'اقلِها حتى تصبح ذهبية.', 'قدّمها مع الليمون.'],
    duration: 45, complexity: Complexity.challenging, affordability: Affordability.pricey,
    isGlutenFree: false, isLactoseFree: true, isVegan: false, isVegetarian: false,
  ),
  Meal(
    id: 'm6', categories: ['c8', 'c2'], title: 'أرز مقلي بالخضار',
    imageUrl: 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=1200',
    ingredients: ['أرز', 'جزر', 'بازلاء', 'صلصة صويا', 'بصل أخضر'],
    steps: ['اطه الأرز واتركه يبرد.', 'شوّح الخضار.', 'أضف الأرز والصلصة.', 'حرّك جيدًا وقدّم.'],
    duration: 25, complexity: Complexity.simple, affordability: Affordability.affordable,
    isGlutenFree: false, isLactoseFree: true, isVegan: true, isVegetarian: true,
  ),
];
