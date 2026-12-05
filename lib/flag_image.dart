import 'package:flutter/material.dart';

class FlagImage extends StatelessWidget {
  final String imagePath; // <-- вот это поле

  const FlagImage({super.key, required this.imagePath}); // <-- и сюда в конструктор

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      imagePath, // <-- и вот здесь используется
      height: 200,
      width: 300,
      fit: BoxFit.contain,
    );
  }
}