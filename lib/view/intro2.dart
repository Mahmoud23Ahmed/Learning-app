import 'package:e_learning_app/view/widgets/next_button.dart';
import 'package:e_learning_app/view/widgets/on_board_text.dart';
import 'package:e_learning_app/view/widgets/page_indicator.dart';
import 'package:e_learning_app/view/widgets/skip_button.dart';
import 'package:flutter/material.dart';

class IntroScreen2 extends StatelessWidget {
  const IntroScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 50),
            SkipButton(
              onTap: () {
                Navigator.pushNamed(context, '/letsIn');
              },
            ),
            SizedBox(height: 450),
            OnboardingHeader(
              title: 'Learn From AnyTime',
              description: 'Booked or Same the lectures for Future',
            ),
            Spacer(),
            PageIndicator(currentIndex: 1),
            SizedBox(height: 30),
            NextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/intro3');
              },
            ),
          ],
        ),
      ),
    );
  }
}
