import 'package:flutter/material.dart';
import 'package:iesc_app/societies_screen.dart'; // Import SocietiesScreen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IESC App',
      theme: ThemeData(
        primarySwatch: Colors.pink, // Or define a custom color scheme
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Set SocietiesScreen as the home directly for now
      // In a real app, this would be based on login state, e.g.,
      // home: Auth().currentUser == null ? LoginScreen() : SocietiesScreen(),
      home: const SocietiesScreen(), // <--- MODIFIED: This makes SocietiesScreen the starting point
      debugShowCheckedModeBanner: false, // Remove debug banner
    );
  }
}