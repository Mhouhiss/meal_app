import 'package:flutter/material.dart';
import 'package:top_meals/models/category.dart';
import 'package:top_meals/models/meals.dart';

const availableCategories = [
  Category(
    id: 'a1',
    title: 'Rice Dishes',
    icon: Icons.restaurant_menu_outlined,
    color: Colors.amber,
  ),
  Category(
    id: 'a2',
    title: 'Swallow',
    icon: Icons.rice_bowl_outlined,
    color: Colors.brown,
  ),
  Category(
    id: 'a3',
    title: 'Soup',
    icon: Icons.soup_kitchen_outlined,
    color: Colors.red,
  ),
  Category(
    id: 'a4',
    title: 'Proteins',
    icon: Icons.set_meal_outlined,
    color: Colors.orange,
  ),
  Category(
    id: 'a5',
    title: 'Pasta',
    icon: Icons.ramen_dining_outlined,
    color: Colors.yellow,
  ),
  Category(
    id: 'a6',
    title: 'Fast Foods',
    icon: Icons.fastfood_outlined,
    color: Colors.lightGreen,
  ),
  Category(
    id: 'a7',
    title: 'Snacks',
    icon: Icons.local_pizza_outlined,
    color: Colors.pink,
  ),
  Category(
    id: 'a8',
    title: 'Drinks',
    icon: Icons.emoji_food_beverage_outlined,
    color: Colors.cyan,
  ),
];

const availableMeals = [
  Meal(
    title: 'Jollof Rice',
    id: 'b1',
    categories: ['a1'],
    imageUrl:
        'https://kikifoodies.com/wp-content/uploads/2024/10/ET5B3715-2.jpg',
    description: 'Party-style smoky jollof rice with rich, spiced flavors.',
    ingredients: ['Rice', 'Tomatoes', 'Pepper', 'Onions', 'Spices'],
    duration: 45,
    affordability: Affordability.classic,
    price: '5,000',
    rating: 4.8,
    details:
        'A classic Nigerian jollof rice dish cooked in a rich blend of tomatoes, red peppers, onions, thyme, curry, bay leaves, and seasoning spices. The sauce is prepared first, then the rice is added and gently simmered until it absorbs the deep, smoky flavors.',
  ),
  Meal(
    id: 'b2',
    title: 'Fried Rice',
    categories: ['a1'],
    imageUrl:
        'https://kikifoodies.com/wp-content/uploads/2024/11/ET5B7665-7.jpg',
    description:
        'Spiced fried rice with carrots, green peas, sweet corn, and liver.',
    ingredients: ['Rice', 'Carrots', 'Green beans', 'Liver', 'Spices'],
    duration: 40,
    affordability: Affordability.premium,
    price: '7,000',
    rating: 4.6,
    details:
        'A flavorful fried rice prepared with seasoned rice stir-fried in vegetable oil with carrots, green peas, sweet corn, and diced liver. Enhanced with curry, thyme, and savory spices, it delivers a rich aroma and a well-balanced taste in every bite.',
  ),
  Meal(
    title: 'Ofada Rice',
    id: 'b3',
    categories: ['a1'],
    imageUrl:
        'https://i.pinimg.com/1200x/a0/cf/74/a0cf74a853dba210f16a6e085b2822cd.jpg',
    description:
        'Local Ofada rice served with spicy pepper stew made from green peppers, palm oil, assorted meats, and boiled eggs.',
    ingredients: [
      'Ofada rice',
      'Pepper sauce',
      'Meat',
      'Palm oil',
      'Pepper',
      'Onions',
    ],
    duration: 50,
    affordability: Affordability.classic,
    price: '4,000',
    rating: 4.5,
    details:
        'Local Ofada rice served with spicy native pepper stew made from blended green and red peppers, palm oil, onions, and assorted meats, slowly cooked to develop a rich traditional flavor and often served with boiled eggs for an authentic local delicacy.',
  ),
  Meal(
    title: 'Rice & Beans',
    id: 'b4',
    categories: ['a1'],
    imageUrl:
        'https://cheflolaskitchen.com/wp-content/uploads/2022/05/DSC_1077-nigerian-rice-and-beans-683x1024.jpg.webp',
    description: 'Hearty mix of rice and beans with spiced stew.',
    ingredients: ['Rice', 'Beans', 'Palm oil', 'Onions', 'Seasoning'],
    duration: 60,
    affordability: Affordability.regular,
    price: '3,000',
    rating: 4.2,
    details:
        'A delicious rice and beans meal prepared by cooking the rice and beans separately with mild seasoning, then serving them with a rich stew made from tomatoes, peppers, onions, and spices for a balanced and flavorful taste.',
  ),
  Meal(
    id: 'b5',
    title: 'Pounded Yam & Egusi',
    categories: ['a2'],
    imageUrl:
        'https://www.wakandahealthandfitness.com/wp-content/uploads/2020/08/pounded-yam-2.jpg',
    description:
        'Soft pounded yam served with rich egusi soup and assorted meats.',
    ingredients: [
      'Yam',
      'Egusi (ground melon)',
      'Palm oil',
      'Stockfish',
      'Spinach',
    ],
    duration: 60,
    affordability: Affordability.premium,
    price: '5,000',
    rating: 4.9,
    details:
        'Soft pounded yam served with rich egusi soup made from melon seeds, vegetables, palm oil, spices, and assorted meats, carefully cooked to achieve a thick, flavorful consistency and deliver a traditional Nigerian delicacy with a hearty, satisfying taste.',
  ),
  Meal(
    id: 'b6',
    title: 'Eba & Efo',
    categories: ['a2'],
    imageUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRS_T2b7XJKNAlEGPUbIXhmVH5NQyWRc3f2OQ&s',
    description: 'Soft eba with rich, tasty efo riro and assorted meats.',
    ingredients: [
      'Garri',
      'Spinach (Efo)',
      'Palm oil',
      'Assorted meat',
      'Pepper & onions',
    ],
    duration: 50,
    affordability: Affordability.regular,
    price: '3,000',
    rating: 4.4,
    details:
        'Smooth eba made from cassava flour and served with rich efo soup cooked with fresh leafy vegetables, palm oil, spices, and assorted meats, slowly prepared to bring out a deep, savory, and traditional Nigerian flavor.',
  ),
  Meal(
    id: 'b7',
    title: 'Spaghetti & Turkey',
    categories: ['a5'],
    imageUrl:
        'https://i.pinimg.com/1200x/7b/d8/53/7bd853e12db4b0b1a38a02d4588aa587.jpg',
    description: 'Spaghetti with spicy, peppered turkey and vegetables.',
    ingredients: ['Spaghetti', 'Turkey', 'Pepper', 'Onions'],
    duration: 35,
    affordability: Affordability.classic,
    price: '4,000',
    rating: 4.3,
    details:
        'Spaghetti cooked in a rich tomato and pepper sauce with onions, peppers, and mild spices, then served with well-seasoned, fried turkey pieces for a delicious, flavorful, and satisfying meal.',
  ),
  Meal(
    id: 'b8',
    title: 'Egusi Soup',
    categories: ['a3'],
    imageUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRlGo4VicjjruN1Cjdf1wCWdTMucMfbKFEU6A&s',
    description:
        'Hearty egusi soup with tender meats, perfect for a satisfying meal.',
    ingredients: [
      'Egusi (melon seeds)',
      'Palm oil',
      'Assorted meat',
      'Leafy vegetables',
      'Stockfish',
    ],
    duration: 50,
    affordability: Affordability.regular,
    price: '5,000',
    rating: 4.7,
    details:
        'Egusi soup prepared from ground melon seeds cooked with palm oil, vegetables, spices, and assorted meats and fish, slowly simmered to achieve a thick, rich, and traditional Nigerian flavor that pairs well with swallow meals.',
  ),
  Meal(
    id: 'b9',
    title: 'Efo Riro',
    categories: ['a3'],
    imageUrl:
        'https://i.pinimg.com/736x/9b/c0/f8/9bc0f80d0cf84e1c638b6929544c4939.jpg',
    description:
        'Flavorful Yoruba vegetable soup cooked with blended peppers and assorted meats.',
    ingredients: ['Spinach', 'Palm oil', 'Assorted meat', 'Pepper', 'Onions'],
    duration: 45,
    affordability: Affordability.regular,
    price: '4,000',
    rating: 4.6,
    details:
        'Rich vegetable soup cooked with leafy greens, palm oil, peppers, onions, and assorted meats or fish, slowly simmered to develop a thick, flavorful, and traditional Nigerian taste that pairs well with swallow meals.',
  ),
  Meal(
    id: 'b10',
    title: 'Ogbono Soup',
    categories: ['a3'],
    imageUrl:
        'https://i.pinimg.com/1200x/95/05/1f/95051f523714699885f2484a920b89b7.jpg',
    description:
        'Traditional draw soup made from ogbono seeds with a smooth texture and deep flavor.',
    ingredients: [
      'Ogbono',
      'Palm oil',
      'Assorted meat',
      'Leafy vegetables',
      'Seasoning',
    ],
    duration: 50,
    affordability: Affordability.regular,
    price: '3,000',
    rating: 4.4,
    details:
        'Rich ogbono soup cooked with ground wild mango seeds, palm oil, vegetables, and assorted meats or fish, slowly simmered to achieve a thick, smooth, and flavorful traditional Nigerian taste that pairs well with swallow meals.',
  ),
  Meal(
    id: 'b11',
    title: 'Grilled Chicken',
    categories: ['a4'],
    imageUrl:
        'https://i.pinimg.com/736x/3f/43/ff/3f43ff5efb6e7116de529bc801918274.jpg',
    description: 'Crispy fried turkey tossed in hot, flavorful pepper sauce.',
    ingredients: ['Chicken', 'Spices', 'Oil'],
    duration: 30,
    affordability: Affordability.classic,
    price: '5,000',
    rating: 4.5,
    details:
        'Well-seasoned chicken grilled slowly over heat to achieve a smoky aroma, crispy outer layer, and tender, juicy inside, delivering a rich and savory taste that is perfect as a standalone meal or with sides.',
  ),
  Meal(
    id: 'b12',
    title: 'Pizza',
    categories: ['a6'],
    imageUrl:
        'https://i.pinimg.com/736x/3e/c9/fe/3ec9fe32c6217014789b5f42e2343f47.jpg',
    description:
        'Hot, cheesy pizza loaded with fresh toppings and irresistible flavor.',
    ingredients: ['Flour', 'Cheese', 'Tomato sauce', 'Toppings'],
    duration: 30,
    affordability: Affordability.premium,
    price: '4,000',
    rating: 4.4,
    details:
        'Hot, cheesy pizza baked with a golden crust and generously topped with fresh ingredients, rich tomato sauce, and melted cheese, delivering a warm, savory, and irresistibly satisfying flavor in every bite.',
  ),
  Meal(
    id: 'b13',
    title: 'Shawarma',
    categories: ['a6'],
    imageUrl:
        'https://i.pinimg.com/1200x/e9/c1/2d/e9c12d34840da4794a960c0d75156399.jpg',
    description:
        'Tender, spiced meat wrapped with fresh veggies for a tasty bite.',
    ingredients: ['Wrap', 'Chicken', 'Veggies', 'Sauce'],
    duration: 20,
    affordability: Affordability.classic,
    price: '3,500',
    rating: 4.9,
    details:
        'A delicious street-style wrap made with well-seasoned, thinly sliced meat, fresh vegetables, and creamy sauce, wrapped in soft bread and lightly grilled to enhance its rich, savory, and satisfying flavor.',
  ),
  Meal(
    id: 'b14',
    title: 'Suya',
    categories: ['a4', 'a6'],
    imageUrl:
        'https://i.pinimg.com/1200x/ab/27/21/ab272142cadb1fc9e2ba7b55a5801df0.jpg',
    description:
        'Spicy grilled beef coated in yaji spice and served with fresh onions.',
    ingredients: ['Beef', 'Yaji spice', 'Onions'],
    duration: 25,
    affordability: Affordability.regular,
    price: '2,000',
    rating: 4.9,
    details:
        'Spicy Nigerian grilled meat prepared with a traditional peanut spice blend, slowly roasted over open heat to achieve a smoky aroma, slightly crispy exterior, and bold, savory street-style flavor.',
  ),
  Meal(
    id: 'b15',
    title: 'Meat Pie',
    categories: ['a7'],
    imageUrl:
        'https://i.pinimg.com/1200x/06/d8/0a/06d80acd4a311462c04e9f300337aa68.jpg',
    description:
        'Flaky pastry filled with seasoned minced meat, potatoes, and carrots.',
    ingredients: ['Flour', 'Minced meat', 'Carrots', 'Potatoes'],
    duration: 45,
    affordability: Affordability.regular,
    price: '500',
    rating: 4.2,
    details:
        'A baked pastry snack filled with well-seasoned minced meat, diced potatoes, onions, and spices, enclosed in a golden, flaky crust and baked until warm and tender for a savory, satisfying taste.',
  ),
  Meal(
    id: 'b16',
    title: 'Puff Puff',
    categories: ['a7'],
    imageUrl:
        'https://i.pinimg.com/736x/ff/ac/b6/ffacb64af7c22a7e2060e454a0d75e90.jpg',
    description:
        'Soft, fluffy deep-fried dough balls with a light sweet taste.',
    ingredients: ['Flour', 'Sugar', 'Yeast', 'Oil'],
    duration: 25,
    affordability: Affordability.regular,
    price: '200',
    rating: 4.6,
    details:
        'Soft, fluffy deep-fried dough balls with a light sweet taste, made from a yeast-based batter and fried until golden brown to achieve a warm, airy texture and a simple, satisfying snack.',
  ),
  Meal(
    id: 'b17',
    title: 'Zobo Drink',
    categories: ['a8'],
    imageUrl:
        'https://i.pinimg.com/736x/ea/17/fc/ea17fc4b95d0f3184e1c3c2c01c4970f.jpg',
    description:
        'Refreshing hibiscus drink infused with ginger and natural fruit flavors.',
    ingredients: ['Hibiscus leaves', 'Pineapple', 'Ginger', 'Sugar'],
    duration: 20,
    affordability: Affordability.regular,
    price: '1000',
    rating: 4.3,
    details:
        'Refreshing hibiscus drink infused with ginger and natural fruit flavors, brewed and chilled to create a tangy, slightly sweet, and naturally cooling beverage enjoyed for its smooth and herbal taste.',
  ),
  Meal(
    id: 'b18',
    title: 'Fruit Parfait',
    categories: ['a8'],
    imageUrl:
        'https://i.pinimg.com/1200x/c8/08/8c/c8088ce35f1c854d74e1f2693c8d47af.jpg',
    description:
        'Fresh & creamy yogurt, juicy fresh fruits, and crunchy granola',
    ingredients: ['Yogurt', 'Granola', 'Mixed fruits', 'Honey'],
    duration: 10,
    affordability: Affordability.classic,
    price: '2000',
    rating: 4.7,
    details:
        'Fresh and creamy yogurt layered with juicy, fresh fruits and crunchy granola, creating a light, sweet, and refreshing dessert with a smooth, delicious, and naturally satisfying taste.',
  ),
];
