import 'package:flutter/material.dart';

class SessionsScreen extends StatelessWidget {
  const SessionsScreen({super.key});

  static const Color primaryTeal = Color.fromRGBO(3, 158, 162, 1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header card with illustration
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    color: const Color(0xFFF6D454), // warm yellow background like mock
                    width: double.infinity,
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Stack(
                        children: [
                          // Placeholder yellow area, put asset centered if available
                          Positioned.fill(
                            child: Container(color: const Color(0xFFF6D454)),
                          ),
                          Center(
                            child: Image.asset(
                              'assets/ChillMan.png',
                              fit: BoxFit.contain,
                              width: 260,
                              height: 140,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                const Text(
                  'Peter Mach',
                  style: TextStyle(color: Colors.black54, fontSize: 12),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Mind Deep Relax',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Join the Community as we prepare over 33 days to relax and feel joy with the mind and happinies session across the World.',
                  style: TextStyle(color: Colors.black54, fontSize: 14, height: 1.45),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.play_arrow, size: 20),
                    label: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14.0),
                      child: Text('Play Next Session', style: TextStyle(fontSize: 16)),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryTeal,
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(),
                      elevation: 0,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // List of sessions
                _sessionItem(
                  color: const Color(0xFF4EA1FF),
                  title: 'Sweet Memories',
                  subtitle: 'December 29 Pre-Launch',
                ),

                const Divider(height: 24, thickness: 1),

                _sessionItem(
                  color: const Color(0xFF00B39F),
                  title: 'A Day Dream',
                  subtitle: 'December 29 Pre-Launch',
                ),

                const Divider(height: 24, thickness: 1),

                _sessionItem(
                  color: const Color(0xFFFFA94D),
                  title: 'Mind Explore',
                  subtitle: 'December 29 Pre-Launch',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sessionItem({required Color color, required String title, required String subtitle}) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
          child: const Icon(Icons.play_arrow, color: Colors.white),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 12)),
            ],
          ),
        ),
        const SizedBox(width: 8),
        const Icon(Icons.more_horiz, color: Colors.black26),
      ],
    );
  }
}
