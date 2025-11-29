import 'package:flutter/material.dart';

import 'package:wallet_app_ui/pages/header.dart';
import 'package:wallet_app_ui/widgets/my_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
              child: PageView(
                scrollDirection: Axis.horizontal,
                children: [MyCard(), MyCard(), MyCard(), MyCard()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
