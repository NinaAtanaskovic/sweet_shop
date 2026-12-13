import 'package:flutter/material.dart';
import 'package:sweet_shop/consts/app_colors.dart';
import 'package:sweet_shop/widgets/subtitle_text.dart';
import 'package:sweet_shop/widgets/title_text.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sweet Shop")),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cake_rounded, size: 64, color: AppColors.accent),
            SizedBox(height: 12),
            TitlesTextWidget(label: "Dobrodošli u Sweet Shop"),
            SizedBox(height: 4),
            SubtitleTextWidget(
              label: "Najslađe torte, kolači, krofne i pite",
              color: AppColors.mutedText,
            ),
          ],
        ),
      ),
    );
  }
}