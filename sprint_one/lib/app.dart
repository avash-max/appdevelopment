import 'package:flutter/material.dart';

import 'pages/splash_page.dart';

class UnscrollApp extends StatelessWidget {
  const UnscrollApp({super.key});

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF176B40);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UNSCROLL',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF7F8F2),
        colorScheme: ColorScheme.fromSeed(seedColor: green, primary: green),
        useMaterial3: true,
        fontFamily: 'Georgia',
      ),
      home: const SplashPage(),
    );
  }
}
