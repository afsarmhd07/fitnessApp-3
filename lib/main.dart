import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Import your separated pages
import 'screens/home_screen.dart';
import 'screens/workout_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/food_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';

void main() {
  runApp(FitApp());
}

class FitApp extends StatefulWidget {
  @override
  _FitAppState createState() => _FitAppState();
}

class _FitAppState extends State<FitApp> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    WorkoutPage(),
    ProfilePage(),
    FoodPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final Color accent = const Color(0xFFB8FF00);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        textTheme: GoogleFonts.poppinsTextTheme(
          ThemeData.dark().textTheme,
        ),
      ),
      home: LoginScreen(), // Start with LoginScreen
      routes: {
        '/home': (context) => Scaffold(
              body: SafeArea(
                child: _pages[_selectedIndex],
              ),
              bottomNavigationBar: BottomNavigationBar(
                backgroundColor: Colors.black,
                selectedItemColor: accent,
                unselectedItemColor: Colors.grey,
                currentIndex: _selectedIndex,
                onTap: (index) => setState(() => _selectedIndex = index),
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.home),
                    label: "Home",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.fitness_center),
                    label: "Workout",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.person),
                    label: "Profile",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.fastfood),
                    label: "Food",
                  ),
                ],
              ),
            ),
        '/login': (context) => LoginScreen(),
        '/signup': (context) => SignupScreen(),
      },
    );
  }
}
