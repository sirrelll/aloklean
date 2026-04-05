import 'package:flutter/material.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // LOGO BOX
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: const Color(0xFF2EC4B6),
            borderRadius: BorderRadius.circular(32),
            boxShadow: const [
              BoxShadow(
                color: Color(0x19000000),
                blurRadius: 15,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: const Center(
            child: Text(
              '✨', // ganti pakai logo nanti
              style: TextStyle(fontSize: 48),
            ),
          ),
        ),

        const SizedBox(height: 24),

        // TITLE
        const Text(
          'Aloklean',
          style: TextStyle(
            color: Color(0xFF2EC4B6),
            fontSize: 30,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.75,
          ),
        ),

        const SizedBox(height: 8),

        // SUBTITLE
        const Text(
          'BERSIH, CEPAT, TERPERCAYA',
          style: TextStyle(
            color: Color(0xFF6C7A77),
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}