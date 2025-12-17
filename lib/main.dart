import 'package:flutter/material.dart';
import 'login_page.dart';
import 'livre_list.dart';
import 'session.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: isConnected ? const LivreList() : const LoginPage(),
    );
  }
}
