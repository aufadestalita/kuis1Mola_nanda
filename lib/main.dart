import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreenClone(),
    ));

class HomeScreenClone extends StatelessWidget {
  const HomeScreenClone({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Wallpaper
          Image.asset('assets/wp.jpeg', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.18)),

          SafeArea(
            child: Column(
              children: [
                // 2. Status Bar
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('13.55', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          Icon(Icons.wifi, color: Colors.white, size: 16),
                          SizedBox(width: 6),
                          Icon(Icons.signal_cellular_alt, color: Colors.white, size: 16),
                          SizedBox(width: 6),
                          Icon(Icons.battery_full, color: Colors.white, size: 18),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // 3. Widget Jam & Tanggal
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 28),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('13.55', style: TextStyle(color: Colors.white, fontSize: 56, fontWeight: FontWeight.w300, height: 1.0)),
                        SizedBox(height: 4),
                        Text('Rab, 07 Okt', style: TextStyle(color: Colors.white, fontSize: 16)),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // 4. Widget Search Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Container(
                    height: 50,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.92),
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Row(
                      children: [
                        const Text('G', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue)),
                        const Spacer(),
                        Icon(Icons.mic, color: Colors.grey[700]),
                        const SizedBox(width: 14),
                        Icon(Icons.center_focus_strong, color: Colors.grey[700]),
                      ],
                    ),
                  ),
                ),

                const Spacer(),

                // 5. Icon Aplikasi
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _AppIcon(label: 'WhatsApp', icon: Icons.chat_bubble, color: Color(0xFF25D366)),
                    _AppIcon(label: 'Musik', icon: Icons.music_note, color: Color(0xFFFF2D55)),
                    _AppIcon(label: 'YouTube', icon: Icons.play_arrow_rounded, color: Color(0xFFFF0000)),
                    _AppIcon(label: 'Shopee', icon: Icons.shopping_bag, color: Color(0xFFEE4D2D)),
                  ],
                ),

                const SizedBox(height: 16),

                // 6. Page Indicator (Cukup 1 baris titik statis)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    4,
                    (i) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: i == 0 ? 12 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: i == 0 ? Colors.white : Colors.white54,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 7. Favorite Bar (Dock Bawah)
                const Padding(
                  padding: EdgeInsets.only(bottom: 18),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _AppIcon(icon: Icons.camera, color: Color(0xFF374151)),
                      _AppIcon(icon: Icons.phone, color: Color(0xFF10B981)),
                      _AppIcon(icon: Icons.settings, color: Color(0xFF6B7280)),
                      _AppIcon(icon: Icons.public, color: Color(0xFF2563EB)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AppIcon extends StatelessWidget {
  final String? label;
  final IconData icon;
  final Color color;

  const _AppIcon({this.label, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
        if (label != null) ...[
          const SizedBox(height: 6),
          Text(label!, style: const TextStyle(color: Colors.white, fontSize: 12, shadows: [Shadow(color: Colors.black87, blurRadius: 4)])),
        ],
      ],
    );
  }
}