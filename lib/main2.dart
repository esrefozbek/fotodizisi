import 'package:flutter/material.dart';
import 'package:fotodizisi/hello.dart';

Future<void> main() async {
  await Future.delayed(Duration(milliseconds: 7555));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App Çalışması "Eşref ÖZBEK" ',
      home: HelloSayfa(),
    );
  }
}
