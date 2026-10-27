import 'package:flutter/material.dart';

// Import prostego ekranu głównego
import 'simple_home_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SimpleHomeScreen());
  }
}