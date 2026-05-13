import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todocontroller/todocontroller.dart';
import 'package:todocontroller/todoscreen.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (context) => TaskProvider(),child: MyApp(),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Todoscreens());
  }
}
