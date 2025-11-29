import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'package:wallet_app_ui/pages/header.dart';
import 'package:wallet_app_ui/widgets/my_card.dart';
import 'package:wallet_app_ui/models/mcard.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Array de tarjetas con datos aleatorios
  final List<Mcard> cards = [
    Mcard(5250.20, 3456, 10, 2024, const Color.fromARGB(255, 26, 26, 26)),
    Mcard(8234.75, 7892, 3, 2025, Colors.blue[400]!),
    Mcard(1234.50, 4567, 7, 2026, Colors.teal[400]!),
    Mcard(9876.30, 1234, 12, 2023, Colors.orange[400]!),
  ];

  final _controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Column(
          children: [
            Header(),
            SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: PageView.builder(
                controller: _controller,
                scrollDirection: Axis.horizontal,
                itemCount: cards.length,
                itemBuilder: (context, index) {
                  return MyCard(item: cards[index]);
                },
              ),
            ),
            SizedBox(height: 25),
            SmoothPageIndicator(
              controller: _controller,
              count: cards.length,
              effect: ExpandingDotsEffect(activeDotColor: Colors.grey.shade800),
            ),
          ],
        ),
      ),
    );
  }
}
