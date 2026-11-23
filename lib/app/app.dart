
import 'package:flutter/material.dart';

class StudyOrganizerApp extends StatelessWidget {
  const StudyOrganizerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'موادي الدراسية',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('موادي الدراسية'),
        ),
        body: const Center(
          child: Text('مرحباً بك في تطبيق موادي الدراسية'),
        ),
      ),
    );
  }
}
