import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;
    final emailPrefix = user?.email?.split('@')[0] ?? "USER";
    final displayName = emailPrefix
        .replaceAll(RegExp(r'[0-9]'), ' ')
        .trim()
        .replaceAll(RegExp(r'\s+'), ' ')
        .toUpperCase();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 10,
      children: [
        const CircleAvatar(
          backgroundColor: Color(0xFF007BFF),
          child: Icon(Icons.person, color: Colors.white),
        ),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              Text(
                "Hi, $displayName",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1D4E),
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const Text(
                "What would you like to learn today?",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
