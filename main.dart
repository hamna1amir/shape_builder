import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'start_page.dart';
import 'core/level_manager.dart';

void main() async {
  // Ensure Flutter binding is initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize the level manager system early
  try {
    await LevelManager.initialize();
    print('Level Manager initialized successfully');
  } catch (e) {
    print('Error initializing Level Manager: $e');
  }

  // Set preferred orientations (optional - remove if you want to support all orientations)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const LittleGeniusShapesApp());
}

class LittleGeniusShapesApp extends StatelessWidget {
  const LittleGeniusShapesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Little Genius Shapes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // Custom theme for toddler-friendly design
        primarySwatch: Colors.pink,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'ComicNeue', // You can add a child-friendly font

        // Button theme for consistent styling
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        ),

        // Dialog theme
        dialogTheme: const DialogThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(25)),
          ),
        ),

        // App bar theme (if you use app bars)
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),

      // Error handling for the app
      builder: (context, child) {
        return MediaQuery(
          // Ensure text doesn't scale beyond readable limits for toddlers
          data: MediaQuery.of(context).copyWith(
            textScaleFactor: MediaQuery.of(context).textScaleFactor.clamp(0.8, 1.4),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },

      home: const StartPage(),

      // Optional: Define named routes if you want to use them
      routes: {
        '/start': (context) => const StartPage(),
        // You can add more routes here as needed
        // '/levels': (context) => const LevelSelectPage(),
      },

      // Handle unknown routes gracefully
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => const StartPage(),
        );
      },
    );
  }
}