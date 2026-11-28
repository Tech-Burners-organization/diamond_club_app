import 'package:flutter/material.dart';

class PagerDots extends StatelessWidget {
  const PagerDots({super.key, required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 0; i < count; i++)
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: i == current ? Colors.black : const Color(0xFFD0D0D0),
            ),
          ),
      ],
    );
  }
}