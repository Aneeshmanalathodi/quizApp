import 'package:flutter/material.dart';

class HeartsWidget extends StatelessWidget {
  final int lives;

  const HeartsWidget({super.key, required this.lives});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        3,
        (index) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Icon(
            Icons.favorite,
            size: 22,
            color: index < lives ? Colors.red : Colors.grey,
          ),
        ),
      ),
    );
  }
}