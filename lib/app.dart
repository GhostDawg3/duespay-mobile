import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

class DuesPayApp extends StatelessWidget {
  const DuesPayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DuesPay',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.indigo,
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
