import 'package:flutter/material.dart';
import 'package:wallet_app_ui/models/m_button.dart' show MButton;

class MyButton extends StatelessWidget {
  final MButton item;

  const MyButton({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 100,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade400,
                blurRadius: 10,
                spreadRadius: 10,
              ),
            ],
          ),
          child: Center(child: Image.asset(item.iconImagePath)),
        ),
        SizedBox(height: 12),
        Text(
          item.buttonText,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }
}
