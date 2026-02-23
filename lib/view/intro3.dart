import 'package:flutter/material.dart';
// Adjust these imports to match your actual file paths
import 'package:e_learning_app/view/widgets/get_start_button.dart';
import 'package:e_learning_app/view/widgets/on_board_text.dart';
import 'package:e_learning_app/view/widgets/page_indicator.dart';
import 'package:e_learning_app/view/widgets/skip_button.dart';

class IntroScreen3 extends StatelessWidget {
  const IntroScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        // Added SafeArea to prevent status bar overlap
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              // Prevents bottom overflow error
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Top Section
                      Align(
                        alignment: Alignment.topRight,
                        child: SkipButton(
                          onTap: () => Navigator.pushNamed(context, '/letsIn'),
                        ),
                      ),

                      // Middle Section (Illustration or Space)
                      // Instead of 450px, we use a flexible space or a ratio
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.1,
                      ),

                      OnboardingHeader(
                        title: 'Get Online Certificate',
                        description:
                            'Analyse your scores and Track your results',
                      ),

                      const SizedBox(height: 40),

                      // Bottom Section
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const PageIndicator(currentIndex: 2),
                          // Wrapped in a SizedBox to give the Expanded inside a boundary
                          const SizedBox(width: 200, child: GetStartedButton()),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
