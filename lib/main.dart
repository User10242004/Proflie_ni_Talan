import 'package:flutter/material.dart';
import 'sections/profile_section.dart';
import 'sections/skills_section.dart';
import 'sections/project_section.dart';

void main() => runApp(const MyPortfolioApp());

class MyPortfolioApp extends StatefulWidget {
  const MyPortfolioApp({super.key});

  @override
  State<MyPortfolioApp> createState() => _MyPortfolioAppState();
}

class _MyPortfolioAppState extends State<MyPortfolioApp> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Portfolio',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 212, 46, 0),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 255, 255),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 212, 148, 0),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color.fromARGB(255, 29, 30, 32),
        useMaterial3: true,
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: PortfolioPage(
        isDarkMode: _isDarkMode,
        onThemeChanged: (value) {
          setState(() {
            _isDarkMode = value;
          });
        },
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PortfolioPage extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const PortfolioPage({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    double contentWidth = screenWidth > 1000 ? 900 : screenWidth * 1;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: contentWidth),
                child: const SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProfileSection(),
                      SizedBox(height: 5),
                      SkillsSection(),
                      SizedBox(height: 20),
                      ProjectsSection(),
                    ],
                  ),
                ),
              ),
            ),

            // 🌙 Dark mode button moved to TOP-CENTER
            Positioned(
              top: 16,
              left: 0,
              right: 0,
              child: Center(
                child: SimpleDarkModeButton(
                  isDarkMode: isDarkMode,
                  onChanged: onThemeChanged,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SimpleDarkModeButton extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onChanged;

  const SimpleDarkModeButton({
    super.key,
    required this.isDarkMode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: isDarkMode
            ? Colors.tealAccent.shade400
            : const Color.fromARGB(255, 119, 118, 113),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 8,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: IconButton(
        icon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) =>
              ScaleTransition(scale: animation, child: child),
          child: Icon(
            key: ValueKey(isDarkMode),
            isDarkMode ? Icons.dark_mode : Icons.light_mode,
            color: Colors.white,
            size: 26,
          ),
        ),
        onPressed: () => onChanged(!isDarkMode),
      ),
    );
  }
}
