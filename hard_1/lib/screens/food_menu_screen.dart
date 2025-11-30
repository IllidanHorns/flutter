// lib/screens/food_menu_screen.dart
import 'package:flutter/material.dart';

class FoodMenuScreen extends StatelessWidget {
  const FoodMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1), // Бледно-голубой фон
      appBar: AppBar(
        title: const Text('Popular Menu'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.pink[50],
            shape: BoxShape.circle,
          ),
          child: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back, color: Colors.pink),
          ),
        ),
      ),
      body: Column(
        children: [
          // Поисковая строка + фильтр
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        // Поле ввода
                        const Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Search food...',
                              border: InputBorder.none,
                              isDense: true,
                            ),
                          ),
                        ),
                        // Иконка лупы — справа
                        Image.asset(
                          'assets/icon_search_gray.png',
                          width: 20,
                          height: 20,
                          color: Colors.grey[500],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.pink[50],
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Image.asset(
                    'assets/icon_filter.png',
                    width: 24,
                    height: 24,
                  ),
                ),
              ],
            ),
          ),

          // Список блюд
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: ListView.separated(
                itemCount: 5,
                separatorBuilder: (_, __) => const Divider(height: 16, color: Colors.transparent),
                itemBuilder: (context, index) {
                  final items = [
                    {
                      'image': 'assets/food_1.png',
                      'title': 'Original Salad',
                      'restaurant': 'Lovy Food',
                      'price': '\$8',
                    },
                    {
                      'image': 'assets/food_2.png',
                      'title': 'Fresh Salad',
                      'restaurant': 'Cloudy Resto',
                      'price': '\$10',
                    },
                    {
                      'image': 'assets/food_3.png',
                      'title': 'Yummie Ice Cream',
                      'restaurant': 'Circo Resto',
                      'price': '\$6',
                    },
                    {
                      'image': 'assets/food_4.png',
                      'title': 'Vegan Special',
                      'restaurant': 'Haty Food',
                      'price': '\$11',
                    },
                    {
                      'image': 'assets/food_5.png',
                      'title': 'Mixed Pasta',
                      'restaurant': 'Recto Food',
                      'price': '\$13',
                    },
                  ];

                  final item = items[index];

                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: AssetImage(item['image'] as String),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['title'] as String,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item['restaurant'] as String,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),

                        Text(
                          item['price'] as String,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.pink,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Home — активная кнопка
            Container(
              decoration: BoxDecoration(
                color: Colors.pink[50],
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Image.asset(
                    'assets/icon_home.png',
                    width: 20,
                    height: 20,
                    color: Colors.pink,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Home',
                    style: TextStyle(
                      color: Colors.pink,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Корзина — неактивная
            IconButton(
              onPressed: () => print('Cart'),
              icon: Image.asset(
                'assets/icon_cart.png',
                width: 24,
                height: 24,
                color: Colors.pink,
              ),
            ),

            // Чат — неактивная
            IconButton(
              onPressed: () => print('Chat'),
              icon: Image.asset(
                'assets/icon_chat.png',
                width: 24,
                height: 24,
                color: Colors.pink,
              ),
            ),

            // Профиль — неактивная
            IconButton(
              onPressed: () => print('Profile'),
              icon: Image.asset(
                'assets/icon_profile.png',
                width: 24,
                height: 24,
                color: Colors.pink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}