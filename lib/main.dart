import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/saving_provider.dart'; // pastikan path benar
import 'screens/home_screen.dart';      // pastikan path benar

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => SavingProvider(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Saving App',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}
