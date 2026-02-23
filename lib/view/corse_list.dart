import 'package:e_learning_app/view/home_page.dart';
import 'package:e_learning_app/view/menu_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CourseListScreen extends StatefulWidget {
  const CourseListScreen({super.key});

  @override
  State<CourseListScreen> createState() => _CourseListScreenState();
}

class _CourseListScreenState extends State<CourseListScreen> {
  final SupabaseClient supabase = Supabase.instance.client;

  List<FileObject> allFiles = [];
  List<FileObject> filteredFiles = [];
  bool isLoading = true;
  final TextEditingController _searchController = TextEditingController();

  int _selectedIndex = 1;

  @override
  void initState() {
    super.initState();
    _fetchAllFiles();
  }

  Future<void> _fetchAllFiles() async {
    if (!mounted) return;
    setState(() => isLoading = true);
    try {
      final List<FileObject> responseFile = await supabase.storage
          .from("data")
          .list();

      setState(() {
        allFiles = responseFile;
        filteredFiles = responseFile;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error fetching files: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _filterSearch(String query) {
    setState(() {
      filteredFiles = allFiles
          .where(
            (file) => file.name.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;

    setState(() => _selectedIndex = index);

    Widget nextScreen;
    switch (index) {
      case 0:
        nextScreen = const HomeScreen();
        break;
      case 2:
        nextScreen = const MenuScreen();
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
    // Check if current theme is dark
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      // 1. Dynamic background color
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          "Courses",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        // 2. AppBar uses theme colors automatically if not hardcoded
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: isDark ? Colors.white : Colors.black,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: _filterSearch,
              decoration: InputDecoration(
                hintText: "Search for courses...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                // 3. Dynamic Search Bar Color
                fillColor: isDark ? Colors.grey[900] : Colors.grey[100],
              ),
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
                    onRefresh: _fetchAllFiles,
                    child: filteredFiles.isEmpty
                        ? const Center(child: Text("No courses found"))
                        : ListView.builder(
                            itemCount: filteredFiles.length,
                            itemBuilder: (context, index) {
                              return CourseCardLocal(
                                file: filteredFiles[index],
                                isDark: isDark, // Pass theme state to card
                              );
                            },
                          ),
                  ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Courses'),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}

class CourseCardLocal extends StatelessWidget {
  final FileObject file;
  final bool isDark; // Accept theme state

  const CourseCardLocal({super.key, required this.file, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Card(
      // 4. Card color adjusts automatically in Material3,
      // but we can specify for better contrast
      color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: isDark ? 0 : 2, // Less shadow in dark mode for a cleaner look
      child: ListTile(
        leading: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.blueAccent.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.play_circle_fill, color: Colors.blue),
        ),
        title: Text(
          file.name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          "Uploaded: ${file.createdAt?.substring(0, 10) ?? 'Recent'}",
          style: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[700]),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: isDark ? Colors.grey[500] : Colors.grey[800],
        ),
        onTap: () {
          // Navigation logic
        },
      ),
    );
  }
}
