import 'package:flutter/material.dart';
import '../ui/live_location_tracker.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LiveLocationTracker(),
    );
  }
}
