import 'package:flutter/material.dart';

@immutable
class Item {
  final int id;
  final String title;
  final String shortDescription;
  final String longDescription;
  final IconData icon;

  const Item({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.longDescription,
    required this.icon,
  });
}

// Mock data for the demo
final List<Item> mockItems = List.generate(
  20,
  (index) => Item(
    id: index,
    title: 'Item ${index + 1}',
    shortDescription: 'This is a short description for item ${index + 1}.',
    longDescription:
        'This is the detailed, longer description for item ${index + 1}. '
        'It contains more information and text to demonstrate how the detail view would look when populated with real data. '
        'In a real app, this could be Markdown, HTML, or just plain text fetched from an API.',
    icon: Icons.api,
  ),
);
