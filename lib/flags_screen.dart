import 'dart:math';
import 'package:flutter/material.dart';
import 'gradient_container.dart';
import 'flag_image.dart';

class FlagsScreen extends StatefulWidget {
  const FlagsScreen({super.key});

  @override
  State<FlagsScreen> createState() => _FlagsScreenState();
}

class _FlagsScreenState extends State<FlagsScreen> {
  final Random _random = Random();
  int _currentIndex = 0;

  final List<String> _flags = [
    'assets/images/flag_1.jpg',
    'assets/images/flag_2.jpg',
    'assets/images/flag_3.jpg',
  ];

  void _nextFlag() {
    setState(() {
      if (_flags.length <= 1) return;
      int newIndex = _random.nextInt(_flags.length);
      while (newIndex == _currentIndex) {
        newIndex = _random.nextInt(_flags.length);
      }
      _currentIndex = newIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GradientContainer(
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Угадай флаг',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                FlagImage(imagePath: _flags[_currentIndex]),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: _nextFlag,
                  child: const Text('Следующий'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}