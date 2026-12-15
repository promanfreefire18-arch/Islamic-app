
import 'package:flutter/material.dart';

void main() {
  runApp(const MusfiqIslamicApp());
}

class MusfiqIslamicApp extends StatelessWidget {
  const MusfiqIslamicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Musfiq Islamic App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF43866A),
        ),
        scaffoldBackgroundColor: const Color(0xFFF1F8F3),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<String> titles = [
    'Home',
    'Quran',
    'Prayer',
    'Calendar',
    'Dua',
  ];

  final List<IconData> icons = [
    Icons.home_rounded,
    Icons.menu_book_rounded,
    Icons.mosque_rounded,
    Icons.calendar_month_rounded,
    Icons.favorite_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Musfiq Islamic App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFF1F8F3),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.mosque_rounded,
                size: 75,
                color: Color(0xFF43866A),
              ),
              const SizedBox(height: 20),
              Text(
                titles[selectedIndex],
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF285D47),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Welcome to Musfiq Islamic App',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 24),
              Text(
                selectedIndex == 0
                    ? 'Your Islamic companion.'
                    : '${titles[selectedIndex]} section is coming soon.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: List.generate(
          titles.length,
          (index) => NavigationDestination(
            icon: Icon(icons[index]),
            label: titles[index],
          ),
        ),
      ),
    );
  }
}
