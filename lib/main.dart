import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: Scaffold(body: PageViewSlider())));
}

class PageViewSlider extends StatefulWidget {
  const PageViewSlider({super.key});

  @override
  _PageViewSliderState createState() => _PageViewSliderState();
}

class _PageViewSliderState extends State<PageViewSlider> {
  final List<String> imageUrls = [
    //  Resimler listesi scroll
    'https://images.pexels.com/photos/4033956/pexels-photo-4033956.jpeg',

    'https://images.pexels.com/photos/4038245/pexels-photo-4038245.jpeg',
    'https://images.pexels.com/photos/27219304/pexels-photo-27219304.jpeg',
    'https://cdn.pixabay.com/photo/2023/02/12/10/57/church-7784756_1280.jpg',
    'https://cdn.pixabay.com/photo/2015/10/16/09/19/izmir-990733_1280.jpg',
    'https://images.pexels.com/photos/19306415/pexels-photo-19306415.jpeg',

    'https://images.pexels.com/photos/46174/strawberries-berries-fruit-freshness-46174.jpeg',

    'https://images.pexels.com/photos/8206533/pexels-photo-8206533.jpeg',

    'https://images.pexels.com/photos/18164733/pexels-photo-18164733.jpeg',
  ];

  int currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: 4), (_) {
      setState(() {
        currentIndex = (currentIndex + 1) % imageUrls.length;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedSwitcher(
        duration: Duration(milliseconds: 1500),
        child: Image.network(
          imageUrls[currentIndex],
          key: ValueKey<String>(imageUrls[currentIndex]),
          width: 500,
          height: 600,
          fit: BoxFit.cover,
        ),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }
}
