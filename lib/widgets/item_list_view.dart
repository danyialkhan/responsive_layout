import 'package:flutter/material.dart';

import '../models/item.dart';

class ItemListView extends StatelessWidget {
  final List<Item> items;
  final ValueChanged<Item> onItemSelected;
  final Item? selectedItem; // To highlight the selected item in split-view

  const ItemListView({super.key, required this.items, required this.onItemSelected, this.selectedItem});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return ListTile(
          leading: Icon(item.icon),
          title: Text(item.title),
          subtitle: Text(item.shortDescription, maxLines: 1, overflow: TextOverflow.ellipsis),
          onTap: () => onItemSelected(item),
          selected: selectedItem?.id == item.id, // Highlight if selected
          selectedTileColor: Theme.of(context).primaryColor.withOpacity(0.1),
        );
      },
    );
  }
}
