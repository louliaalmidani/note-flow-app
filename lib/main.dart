import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

// Import your screens
import 'package:untitled9/categories/add_category.dart';
import 'package:untitled9/pages/home_page.dart';
import 'package:untitled9/pages/navigationbar_page.dart';
import 'package:untitled9/screens/login_screen.dart';
import 'package:untitled9/screens/register_screen.dart';
import 'package:untitled9/screens/welcome_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Initialize Firebase safely
  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyAKDPFePJ--UlwD2eb_nDWsNDL1c3K-oLI",
        appId: "1:1078771179885:android:a35547546af266153c3a64",
        messagingSenderId: "1078771179885",
        projectId: "myfirstproject-48ed9",
        storageBucket: "myfirstproject-48ed9.firebasestorage.app",
      ),
    );
    print("✅ Firebase initialized successfully!");
  } catch (e) {
    print("❌ Firebase initialization failed: $e");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Notes',
      debugShowCheckedModeBanner: false, // Removes the "Debug" banner

      // 🎨 2. LIGHT THEME SETUP
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.deepOrange[900],
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),

      // 🌙 3. DARK THEME SETUP
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.deepOrange[900],
        scaffoldBackgroundColor: const Color(0xFF121212), // Pure Dark Grey
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1F1F1F),
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        cardTheme:  CardThemeData(
          color: Color(0xFF2C2C2C),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
        ),
      ),

      // Auto-switch based on user's phone settings
      themeMode: ThemeMode.system,

      // 🏠 4. THE ENTRY POINT
      // This widget decides: Are we logged in? Or do we need to login?
      home: const AuthCheck(),

      // 🗺️ 5. ROUTE MANAGER (Your Map)
      routes: {
        // Auth Routes
        "login": (context) => const LoginScreen(),
        "register": (context) => const RegisterScreen(),
        "welcome": (context) => const WelcomeScreen(),

        // Main App Routes
        "nav": (context) => const CustomNavBar(), // The Dashboard (Bottom Bar)
        "home": (context) => const HomePage(),    // Just the folders page
        "add": (context) => const AddCategory(),  // Screen to add new folders
      },
    );
  }
}

// 🛡️ 6. AUTH CHECKER (The Security Guard)
class AuthCheck extends StatelessWidget {
  const AuthCheck({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // State 1: Loading (Checking Firebase...)
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: Colors.deepOrange),
            ),
          );
        }

        // State 2: User is Logged In
        if (snapshot.hasData) {
          final user = snapshot.data!;
          if (user.emailVerified) {
            return const CustomNavBar(); // Go to App
          } else {
            // Optional: You could redirect to a "Please Verify Email" screen here
            // For now, we send them to login to handle verification logic
            return const LoginScreen();
          }
        }

        // State 3: User is Logged Out
        return const WelcomeScreen(); // Or LoginScreen()
      },
    );
  }
}