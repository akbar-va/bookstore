import 'package:flutter/material.dart';

/// Represents a book available in the online bookstore.
class Book {
  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.priceInr,
    required this.rating,
    required this.imageUrl,
    required this.description,
    required this.pages,
    required this.accentColor,
  });

  final String id;
  final String title;
  final String author;
  final String category;
  final int priceInr;
  final double rating;
  final String imageUrl;
  final String description;
  final int pages;
  final Color accentColor;
}

/// Formats an integer amount in Indian Rupees (e.g. `1299` -> `₹1,299`).
String formatInr(int amount) {
  final digits = amount.toString();
  if (digits.length <= 3) {
    return '₹$digits';
  }

  final lastThree = digits.substring(digits.length - 3);
  final remaining = digits.substring(0, digits.length - 3);
  final buffer = StringBuffer();

  for (var i = 0; i < remaining.length; i++) {
    final posFromRight = remaining.length - i;
    buffer.write(remaining[i]);
    if (posFromRight > 1 && posFromRight % 2 == 1) {
      buffer.write(',');
    }
  }

  return '₹${buffer.toString()},$lastThree';
}
