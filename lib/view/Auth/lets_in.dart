import 'package:e_learning_app/view/widgets/main_action_button.dart';
import 'package:e_learning_app/view/widgets/social_button.dart';
import 'package:flutter/material.dart';

class LetsYouInScreen extends StatelessWidget {
  const LetsYouInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              const Text(
                "Let's you in",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1F2261),
                ),
              ),
              const SizedBox(height: 32),

              SocialButton(
                icon: 'lib/assets/Google_logo.png',
                label: 'Continue with Google',
                onPressed: () {},
              ),
              const SizedBox(height: 16),

              const SizedBox(height: 32),
              const Text(
                "( Or )",
                style: TextStyle(color: Color(0xFF1F2261), fontSize: 16),
              ),
              const SizedBox(height: 32),

              MainActionButton(
                label: "Sign In with Your Account",
                onPressed: () {
                  Navigator.pushNamed(context, '/signIn');
                },
              ),
              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an Account? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/signUp');
                    },
                    child: const Text(
                      "SIGN UP",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
