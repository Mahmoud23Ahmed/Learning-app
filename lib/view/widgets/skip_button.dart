import 'package:flutter/material.dart';

class SkipButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;

  const SkipButton({super.key, required this.onTap, this.text = 'Skip'});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xff0961F5),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
