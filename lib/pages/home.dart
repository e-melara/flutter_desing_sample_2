import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:wallet_app_ui/models/m_tile.dart';

import 'package:wallet_app_ui/pages/header.dart';
import 'package:wallet_app_ui/widgets/my_card.dart';
import 'package:wallet_app_ui/widgets/my_button.dart';

import 'package:wallet_app_ui/models/m_card.dart';
import 'package:wallet_app_ui/models/m_button.dart';
import 'package:wallet_app_ui/widgets/my_list_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Mcard> cards = [
    Mcard(5250.20, 3456, 10, 2024, const Color.fromARGB(255, 26, 26, 26)),
    Mcard(8234.75, 7892, 3, 2025, Colors.blue[400]!),
    Mcard(1234.50, 4567, 7, 2026, Colors.teal[400]!),
    Mcard(9876.30, 1234, 12, 2023, Colors.orange[400]!),
  ];

  final List<MButton> buttons = [
    MButton(iconImagePath: 'lib/icons/send-money.png', buttonText: 'Send'),
    MButton(iconImagePath: 'lib/icons/credit-card.png', buttonText: 'Pay'),
    MButton(iconImagePath: 'lib/icons/bill.png', buttonText: 'Bills'),
  ];

  final List<MTile> tiles = [
    MTile(
      iconImagePath: 'lib/icons/analitica.png',
      tileName: 'Statistics',
      tileSubname: 'Payment and Icome',
    ),
    MTile(
      iconImagePath: 'lib/icons/factura.png',
      tileName: 'Transactions',
      tileSubname: 'Transaction History',
    ),
  ];

  final _controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.pink,
        child: Icon(Icons.monetization_on, color: Colors.white, size: 32),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: Colors.grey[200],
        child: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.home, size: 32, color: Colors.pink[200]),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.settings, size: 32, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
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
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 25.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [for (var button in buttons) MyButton(item: button)],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [for (var tile in tiles) MyListTile(tile: tile)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
