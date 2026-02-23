import 'package:flutter/material.dart';

class PageIndicator extends StatelessWidget {
  final int currentIndex;
  final int itemCount;
  final Color activeColor;
  final Color inactiveColor;

  const PageIndicator({
    super.key,
    required this.currentIndex,
    this.itemCount = 3,
    this.activeColor = const Color(0xff0961F5),
    this.inactiveColor = Colors.grey,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: List.generate(
        itemCount,
        (index) => Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircleAvatar(
            radius: index == currentIndex ? 8 : 4,
            backgroundColor: index == currentIndex
                ? activeColor
                : inactiveColor,
          ),
        ),
      ),
    );
  }
}
