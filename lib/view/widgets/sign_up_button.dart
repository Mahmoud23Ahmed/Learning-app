import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignUpButton extends StatefulWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController nameController;
  final bool isAgreed;
  final FilePickerResult? profileImage;

  const SignUpButton({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.nameController,
    required this.isAgreed,
    this.profileImage,
  });

  @override
  State<SignUpButton> createState() => _SignUpButtonState();
}

class _SignUpButtonState extends State<SignUpButton> {
  bool _isLoading = false;
  final supabase = Supabase.instance.client;

  Future<void> handleSignUp() async {
    if (!widget.isAgreed) {
      _showSnackBar('Please agree to Terms & Conditions', Colors.orange);
      return;
    }

    setState(() => _isLoading = true);

    try {
      final email = widget.emailController.text.trim();

      // 🔹 1️⃣ تحقق من وجود الإيميل في جدول users
      final existing = await supabase
          .from('users')
          .select()
          .eq('email', email)
          .limit(1);

      if ((existing as List).isNotEmpty) {
        _showSnackBar('Email already exists.', Colors.red);
        Future.delayed(const Duration(seconds: 2), () {
          Navigator.pushReplacementNamed(context, '/signIn');
        });
        return;
      }

      // 🔹 2️⃣ Sign up
      final response = await supabase.auth.signUp(
        email: email,
        password: widget.passwordController.text.trim(),
      );

      final user = response.user;
      if (user == null) throw Exception("User creation failed");

      // 🔹 3️⃣ Upsert user
      await supabase.from('users').upsert({
        'id': user.id,
        'email': email,
        'name': widget.nameController.text.trim(),
      });

      // 🔹 4️⃣ Email confirmation check
      if (response.session == null) {
        _showSnackBar('Check your email to confirm account', Colors.green);
        Navigator.pushNamed(context, '/signUp');
        return;
      }

      _showSnackBar('Registration Successful 🎉', Colors.green);
      Navigator.pushReplacementNamed(context, '/signIn');
    } on AuthException catch (e) {
      _showSnackBar(e.message, Colors.red);
      print(e.message);
    } catch (e) {
      _showSnackBar('Error: $e', Colors.red);
      print(e);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [Color(0xFF007BFF), Color(0xFF0056D2)],
        ),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: _isLoading ? null : handleSignUp,
        child: _isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : const Text(
                'Sign Up',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }
}
