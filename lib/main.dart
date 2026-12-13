import 'package:flutter/material.dart';

import 'screens/connexion.dart';
import 'utils/couleurs.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Voyagoo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Couleurs.brunFonce),
      ),
      home: PageConnexion(),
    );
  }
}
