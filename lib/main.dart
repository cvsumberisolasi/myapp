import 'package:flutter/material.dart';
import 'pages/dashboard_page.dart'; // pastikan path-nya sesuai

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CatetCok Dashboard',
      theme: ThemeData.dark(), // gunakan dark theme default
      home: const DashboardPage(), // arahkan ke dashboard
    );
  }
}
