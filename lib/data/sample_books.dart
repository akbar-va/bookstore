import 'package:flutter/material.dart';
import '../models/book.dart';

const List<Book> sampleBooks = [
  Book(
    id: '1',
    title: 'Atomic Habits',
    author: 'James Clear',
    category: 'Self-Help',
    priceInr: 499,
    rating: 4.8,
    imageUrl: 'https://covers.openlibrary.org/b/isbn/9780735211292-L.jpg',
    description:
        'An easy and proven way to build good habits and break bad ones. Tiny changes can lead to remarkable results over time.',
    pages: 320,
    accentColor: Color(0xFF1E3A5F),
  ),
  Book(
    id: '2',
    title: 'The Alchemist',
    author: 'Paulo Coelho',
    category: 'Fiction',
    priceInr: 299,
    rating: 4.7,
    imageUrl: 'https://covers.openlibrary.org/b/isbn/9780062315007-L.jpg',
    description:
        'A magical fable about following your dreams, listening to your heart, and recognizing opportunity along life’s journey.',
    pages: 208,
    accentColor: Color(0xFFB45309),
  ),
  Book(
    id: '3',
    title: 'Wings of Fire',
    author: 'A.P.J. Abdul Kalam',
    category: 'Biography',
    priceInr: 349,
    rating: 4.9,
    imageUrl: 'https://covers.openlibrary.org/b/isbn/9788173711466-L.jpg',
    description:
        'The inspiring autobiography of Dr. A.P.J. Abdul Kalam, tracing his journey from Rameswaram to becoming India’s Missile Man and President.',
    pages: 180,
    accentColor: Color(0xFF0F766E),
  ),
  Book(
    id: '4',
    title: 'Clean Code',
    author: 'Robert C. Martin',
    category: 'Technology',
    priceInr: 1299,
    rating: 4.6,
    imageUrl: 'https://covers.openlibrary.org/b/isbn/9780132350884-L.jpg',
    description:
        'A handbook of agile software craftsmanship that teaches how to write readable, maintainable, and testable code.',
    pages: 464,
    accentColor: Color(0xFF334155),
  ),
  Book(
    id: '5',
    title: 'The Palace of Illusions',
    author: 'Chitra Banerjee Divakaruni',
    category: 'Fiction',
    priceInr: 399,
    rating: 4.6,
    imageUrl: 'https://covers.openlibrary.org/b/isbn/9780385515993-L.jpg',
    description:
        'A vivid retelling of the Mahabharata from Draupadi’s perspective, exploring love, destiny, and resilience.',
    pages: 384,
    accentColor: Color(0xFF9D174D),
  ),
  Book(
    id: '6',
    title: 'Sapiens',
    author: 'Yuval Noah Harari',
    category: 'History',
    priceInr: 549,
    rating: 4.7,
    imageUrl: 'https://covers.openlibrary.org/b/isbn/9780062316097-L.jpg',
    description:
        'A brief history of humankind, examining how Homo sapiens came to dominate the Earth through cognitive, agricultural, and scientific revolutions.',
    pages: 464,
    accentColor: Color(0xFF7C2D12),
  ),
  Book(
    id: '7',
    title: 'The Psychology of Money',
    author: 'Morgan Housel',
    category: 'Self-Help',
    priceInr: 349,
    rating: 4.8,
    imageUrl: 'https://covers.openlibrary.org/b/isbn/9780857197689-L.jpg',
    description:
        'Timeless lessons on wealth, greed, and happiness—showing that doing well with money is more about behavior than math.',
    pages: 256,
    accentColor: Color(0xFF15803D),
  ),
  Book(
    id: '8',
    title: 'Malgudi Days',
    author: 'R.K. Narayan',
    category: 'Fiction',
    priceInr: 249,
    rating: 4.8,
    imageUrl: 'https://covers.openlibrary.org/b/isbn/9780143039655-L.jpg',
    description:
        'A beloved collection of short stories set in the fictional South Indian town of Malgudi, capturing everyday life with warmth and wit.',
    pages: 264,
    accentColor: Color(0xFF4338CA),
  ),
];
