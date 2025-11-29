import 'package:flutter/material.dart';
import 'package:playoor/widgets/player.dart';
import 'package:playoor/widgets/splash_screen.dart';

class App extends StatelessWidget {  // ← Debe ser "App" con mayúscula
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Spookify",
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xff8019a6),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xff4d0a5c),
          surface: Color(0xff1e1e2c),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xff55156a),
          elevation: 0,
          centerTitle: true,
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(
            fontFamily: "DMSerif",
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const Player(),
      },
    );
  }
}