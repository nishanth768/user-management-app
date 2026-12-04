import 'package:flutter/material.dart';

void main() => runApp(const UserManagementApp());

class UserManagementApp extends StatelessWidget {
  const UserManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User Management',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF0F766E),
      ),
      home: const Scaffold(body: Center(child: Text('Setup complete'))),
    );
  }
}
