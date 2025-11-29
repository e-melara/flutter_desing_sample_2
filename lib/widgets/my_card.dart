import 'package:flutter/material.dart';
import 'package:wallet_app_ui/models/m_card.dart';

class MyCard extends StatelessWidget {
  final Mcard item;

  const MyCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Container(
        width: 300,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: item.color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Text('Balance', style: TextStyle(color: Colors.white)),
            SizedBox(height: 10),
            Text(
              '\$${item.balance.toString()}',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '****** ${item.cardNumber}',
                  style: TextStyle(color: Colors.white),
                ),
                Text(
                  '${item.expiryMonth.toString()}/${item.expiryYear.toString()}',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
