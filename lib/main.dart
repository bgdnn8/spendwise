import 'package:flutter/material.dart';

void main() => runApp(const SpendWiseApp());

/// Root widget of the SpendWise application.
class SpendWiseApp extends StatelessWidget {
  const SpendWiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'SpendWise',
      home: Scaffold(
        body: Center(child: Text('SpendWise')),
      ),
    );
  }
}
