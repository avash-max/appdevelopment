
import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF176B40),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('UNSCROLL'),
      ),
      body: const SizedBox.expand(),
    );
  }
}
