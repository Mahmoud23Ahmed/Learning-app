import 'package:e_learning_app/view/widgets/next_button.dart';
import 'package:e_learning_app/view/widgets/on_board_text.dart';
import 'package:e_learning_app/view/widgets/page_indicator.dart';
import 'package:e_learning_app/view/widgets/skip_button.dart';
import 'package:flutter/material.dart';

class IntroScreen1 extends StatelessWidget {
  const IntroScreen1({super.key});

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
            SizedBox(height: 400),
            OnboardingHeader(
              title: 'Online Learning',
              description:
                  'We Provide Classes Online Classes and Pre Recorded Lectures.!',
            ),
            Spacer(),
            PageIndicator(currentIndex: 0),
            SizedBox(height: 30),
            NextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/intro2');
              },
            ),
          ],
        ),
      ),
    );
  }
}
