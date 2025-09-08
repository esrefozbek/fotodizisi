import 'package:flutter/material.dart';

class HelloSayfa extends StatefulWidget {
  const HelloSayfa({super.key});

  @override
  State<HelloSayfa> createState() => _HelloSayfaState();
}

class _HelloSayfaState extends State<HelloSayfa> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Material App Bar')),
      body: const Center(child: Text('Hello World')),
    );
  }
}
