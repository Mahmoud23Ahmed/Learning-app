import 'package:e_learning_app/main.dart'; // Import your themeNotifier
import 'package:e_learning_app/view/corse_list.dart';
import 'package:e_learning_app/view/home_page.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final SupabaseClient supabase = Supabase.instance.client;
  int _selectedIndex = 2;

  void _onItemTapped(int index) {
    if (_selectedIndex == index) return; // Don't reload if already on this tab

    setState(() {
      _selectedIndex = index;
    });

    Widget nextScreen;
    switch (index) {
      case 0:
        nextScreen = const HomeScreen();
        break;
      case 1:
        nextScreen = const CourseListScreen();
        break;
      default:
        return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => nextScreen),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isDarkMode = themeNotifier.value == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Menu",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // --- DARK MODE TOGGLE ---
            _buildMenuCard(
              child: SwitchListTile(
                secondary: Icon(
                  isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  color: isDarkMode ? Colors.amber : Colors.blue,
                ),
                title: const Text(
                  "Dark Mode",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                value: isDarkMode,
                onChanged: (bool value) {
                  themeNotifier.value = value
                      ? ThemeMode.dark
                      : ThemeMode.light;
                  setState(() {});
                },
              ),
            ),

            // --- MENU OPTIONS ---
            _buildMenuItem(Icons.person_outline, "My Profile", () {}),
            _buildMenuItem(Icons.notifications_none, "Notifications", () {}),
            _buildMenuItem(Icons.help_outline, "Help & Support", () {}),

            const Divider(indent: 20, endIndent: 20, height: 40),

            _buildMenuItem(Icons.logout, "Logout", () async {
              await supabase.auth.signOut();
              Navigator.pushNamed(context, '/signIn');
            }, textColor: Colors.red),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Courses'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        onTap: _onItemTapped,
      ),
    );
  }

  // Helper for consistent card styling
  Widget _buildMenuCard({required Widget child}) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 1,
      child: child,
    );
  }

  // Helper for standard list items
  Widget _buildMenuItem(
    IconData icon,
    String title,
    VoidCallback onTap, {
    Color? textColor,
  }) {
    return _buildMenuCard(
      child: ListTile(
        leading: Icon(icon, color: textColor ?? Colors.blue),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.w600, color: textColor),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
