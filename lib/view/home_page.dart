import 'package:e_learning_app/view/corse_list.dart';
import 'package:e_learning_app/view/menu_screen.dart';
import 'package:flutter/material.dart';
import 'package:e_learning_app/view/corse_vedio.dart';
import 'package:e_learning_app/view/widgets/corse_card.dart';
import 'package:e_learning_app/view/widgets/header_widgets.dart';
import 'package:e_learning_app/view/widgets/promo_widgets.dart';
import 'package:e_learning_app/view/widgets/search_widgets.dart';
import 'package:e_learning_app/view/widgets/title_widgets.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenContentState();
}

class _HomeScreenContentState extends State<HomeScreen> {
  final supabase = Supabase.instance.client;
  List<FileObject> allFiles = [];
  bool isLoading = true;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _fetchFiles();
  }

  Future<void> _fetchFiles() async {
    if (!mounted) return;
    setState(() => isLoading = true);

    try {
      final List<FileObject> response = await supabase.storage
          .from("data")
          .list();
      final folders = response.where((item) {
        final isFolder = item.id == null || item.name.endsWith('/');
        return isFolder && !item.name.startsWith('.');
      }).toList();

      if (mounted) {
        setState(() {
          allFiles = folders;
          isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Fetch Error: $e"),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);

    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const CourseListScreen()),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const MenuScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Detect if the app is currently in Dark Mode
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      // Adaptive background color using the Theme defined in main.dart
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: RefreshIndicator(
        onRefresh: _fetchFiles,
        color: Colors.blueAccent,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: _buildHomeContent(isDark),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.import_contacts),
            label: 'Courses',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Menu',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: isDark ? Colors.grey[600] : Colors.grey,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  Widget _buildHomeContent(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 50),
        const HeaderWidget(),
        const SizedBox(height: 25),
        const SearchBarWidget(),
        const SizedBox(height: 30),
        const PromoBanner(),
        const SizedBox(height: 35),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const TitleWidgets(title: 'Available Courses'),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CourseListScreen(),
                  ),
                );
              },
              child: const Text(
                "See All",
                style: TextStyle(
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        isLoading
            ? _buildLoadingState()
            : allFiles.isEmpty
            ? _buildEmptyState(isDark)
            : _buildCourseList(isDark),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildCourseList(bool isDark) {
    return SizedBox(
      height: 280,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: allFiles.length,
        itemBuilder: (context, index) {
          final folder = allFiles[index];
          final displayName = folder.name.replaceAll('/', '');

          return Container(
            width: 200,
            margin: const EdgeInsets.only(right: 20),
            decoration: BoxDecoration(
              // Change card color: dark surface for dark mode, white for light
              color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? Colors.black45
                      : Colors.black.withOpacity(0.05),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        CourseVideosScreen(folderName: folder.name),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(20),
              child: CourseCard(
                category: 'Course',
                title: displayName,
                price: 'Free',
                imageUrl: 'lib/assets/app_logo.png',
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            Icon(
              Icons.folder_open_outlined,
              size: 60,
              color: isDark ? Colors.grey[700] : Colors.grey[300],
            ),
            const SizedBox(height: 15),
            Text(
              "No courses found in bucket 'data'",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isDark ? Colors.grey[400] : Colors.grey[600],
                fontSize: 16,
              ),
            ),
            TextButton(onPressed: _fetchFiles, child: const Text("Try Again")),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 60),
        child: CircularProgressIndicator(
          strokeWidth: 3,
          color: Colors.blueAccent,
        ),
      ),
    );
  }
}
