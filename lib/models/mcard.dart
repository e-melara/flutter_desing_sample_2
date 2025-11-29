import 'package:flutter/material.dart';

class Mcard {
  final double balance;
  final int cardNumber;
  final int expiryMonth;
  final int expiryYear;
  final Color color;

  Mcard(
    this.balance,
    this.cardNumber,
    this.expiryMonth,
    this.expiryYear,
    this.color,
  );
}

