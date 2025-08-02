import 'package:flutter/material.dart';

import '../models/item.dart';

class ItemDetailsView extends StatelessWidget {
  final Item item;

  const ItemDetailsView({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    // This Scaffold is useful for when this view is pushed as a new route.
    // When used in a split-view, only its body will be rendered.
    return Scaffold(
      appBar: AppBar(
        title: Text(item.title),
        // The back button will automatically appear when pushed onto a navigator
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(item.icon, size: 80, color: Theme.of(context).primaryColor),
            const SizedBox(height: 20),
            Text(item.title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
            const Divider(height: 40),
            Text(item.longDescription, style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
