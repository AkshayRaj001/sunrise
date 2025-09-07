import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'Controller/TaskController.dart';
import 'View/TaskScreen.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TaskController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do MVC App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      debugShowCheckedModeBanner: false,
      home: const TaskScreen(),
    );
  }
}
