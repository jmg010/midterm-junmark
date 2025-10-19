import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:midter_junmark_project/pages/home.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyCQFf1R9xwg0vSPwTaE9wfx16W6X_05yZw',
      appId: '1:796908296887:android:c16746780c2d7a531a0b32',
      messagingSenderId: '796908296887',
      projectId: 'midterm-junmark-project',
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Home(),
    );
  }
}
