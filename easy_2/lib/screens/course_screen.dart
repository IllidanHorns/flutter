// lib/screens/course_screen.dart
import 'package:flutter/material.dart';

class CourseScreen extends StatelessWidget {
  const CourseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Баннер
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: AssetImage('assets/Human.png'), // ← твоя иллюстрация
                  fit: BoxFit.cover,
                ),
              ),
              height: 200,
            ),
            const SizedBox(height: 24),

            // Автор
            Text(
              'Peter Mach',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),

            // Название курса
            Text(
              'Mind Deep Relax',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 16),

            // Описание
            Text(
              'Join the Community as we prepare over 33 days to relax and feel joy with the mind and happiness session across the World.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),

            // Кнопка Play Next Session — с твоей иконкой плеера
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => print('Play Next Session'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF009688), // бирюзовый
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 16,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Иконка плеера — твоя PNG-картинка
                    Image.asset(
                      'assets/playIcon.png', // ← замени на путь к твоей иконке
                      width: 20,
                      height: 20,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 8),
                    const Text('Play Next Session'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Список сессий
            Expanded(
              child: ListView.separated(
                itemCount: 3,
                separatorBuilder: (_, __) => Divider(color: Colors.grey[200]),
                itemBuilder: (context, index) {
                  final sessions = [
                    {
                      'title': 'Sweet Memories',
                      'date': 'December 29 Pre-Launch',
                      'iconColor': Colors.blue,
                    },
                    {
                      'title': 'A Day Dream',
                      'date': 'December 29 Pre-Launch',
                      'iconColor': const Color(0xFF00C853), // зелёный
                    },
                    {
                      'title': 'Mind Explore',
                      'date': 'December 29 Pre-Launch',
                      'iconColor': const Color(0xFFFF9800), // оранжевый
                    },
                  ];

                  final session = sessions[index];

                  return ListTile(
                    leading: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: session['iconColor'] as Color,
                        borderRadius: BorderRadius.circular(8), 
                      ),
                      child: Center(
                        child: Image.asset(
                          'assets/playIcon.png',
                          width: 20,
                          height: 20,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    title: Text(
                      session['title'] as String,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(session['date'] as String),
                    trailing: IconButton(
                      onPressed: () => print('More options for ${session['title']}'),
                      icon: Image.asset(
                        'assets/Dots.png', 
                        width: 24,
                        height: 24,
                        fit: BoxFit.contain,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}