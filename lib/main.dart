import 'package:flutter/material.dart';
import 'screen/spot_explore_screen.dart';

void main() {
  runApp(const RuteLokalApp());
}

class RuteLokalApp extends StatelessWidget {
  const RuteLokalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RuteLokal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFEA580C)),
        useMaterial3: true,
      ),
      home: const SpotExploreScreen(),
    );
  }
}