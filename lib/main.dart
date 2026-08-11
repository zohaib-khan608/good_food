import 'package:flutter/material.dart';
import 'package:good_food/screens/discover_screen.dart';

void main()
{
  runApp(Goodfoodapp());
}

class Goodfoodapp extends StatelessWidget {
  const Goodfoodapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Good Food",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Popins'
      ),
      home: DiscoverScreen(),
    );
  }
}
