import 'package:e_learning_app/view/Auth/lets_in.dart';
import 'package:e_learning_app/view/Auth/sign_in.dart';
import 'package:e_learning_app/view/Auth/sign_up.dart';
import 'package:e_learning_app/view/corse_list.dart';
import 'package:e_learning_app/view/home_page.dart';
import 'package:e_learning_app/view/into1.dart';
import 'package:e_learning_app/view/intro2.dart';
import 'package:e_learning_app/view/intro3.dart';
import 'package:e_learning_app/view/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://ocrcstgjpprzytrlafnr.supabase.co",

    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im9jcmNzdGdqcHByenl0cmxhZm5yIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzAzNzg0MzcsImV4cCI6MjA4NTk1NDQzN30.kz-3CUQuHmuDqbL4fS5yQrtUhYuj84xrG1LcQaB_7Q4",
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. Wrap MaterialApp in ValueListenableBuilder to listen for theme changes
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, currentMode, __) {
        return MaterialApp(
          title: 'E-Learning App',
          initialRoute: '/',
          debugShowCheckedModeBanner: false,

          // 3. Define the Light Theme
          theme: ThemeData(
            brightness: Brightness.light,
            primarySwatch: Colors.blue,
            scaffoldBackgroundColor: const Color(0xFFF8F9FE),
            useMaterial3: true,
          ),

          // 4. Define the Dark Theme
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            primarySwatch: Colors.blue,
            scaffoldBackgroundColor: const Color(0xFF121212),
            useMaterial3: true,
          ),
          themeMode: currentMode,
          routes: {
            '/': (context) => const SplashScreen(),
            '/home': (context) => const HomeScreen(),
            '/intro1': (context) => const IntroScreen1(),
            '/intro2': (context) => const IntroScreen2(),
            '/intro3': (context) => const IntroScreen3(),
            '/letsIn': (context) => const LetsYouInScreen(),
            '/signUp': (context) => const SignUpScreen(),
            '/signIn': (context) => const LoginPage(),
            '/courseList': (context) => const CourseListScreen(),
          },
        );
      },
    );
  }
}
