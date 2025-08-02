import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/item.dart';
import '../responsive/responsive_builder.dart';
import '../responsive/responsive_sizing_info.dart';
import 'item_details_view.dart';
import 'item_list_view.dart';

class HomeTabContent extends StatelessWidget {
  final List<Item> items;
  final Item? selectedItem;
  final Function(Item) onItemSelected;

  const HomeTabContent({super.key, required this.items, this.selectedItem, required this.onItemSelected});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInfo) {
        // Define the condition for split-view layout
        final bool isSplitView =
            (sizingInfo.formFactor == FormFactor.Tablet && sizingInfo.orientation == Orientation.landscape) ||
            sizingInfo.formFactor == FormFactor.Desktop;

        if (isSplitView) {
          return _buildSplitViewLayout();
        } else {
          return _buildPopupLayout(context);
        }
      },
    );
  }

  // Layout for Tablet Landscape and Desktop
  Widget _buildSplitViewLayout() {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: ItemListView(items: items, onItemSelected: onItemSelected, selectedItem: selectedItem),
        ),
        const VerticalDivider(width: 1),
        Expanded(
          flex: 2,
          child: selectedItem != null
              ? ItemDetailsView(item: selectedItem!)
              // When used in split-view, the Scaffold from ItemDetailsView is ignored,
              // and only its body is rendered, which is perfect.
              : const Center(
                  child: Text('Select an item from the list', style: TextStyle(fontSize: 18, color: Colors.grey)),
                ),
        ),
      ],
    );
  }

  // Layout for Mobile (Portrait/Landscape) and Tablet Portrait
  Widget _buildPopupLayout(BuildContext context) {
    return ItemListView(
      items: items,
      onItemSelected: (item) {
        // For popup layout, the state is managed by the page route,
        // so we don't need to call the onItemSelected callback which updates the parent state.
        // Instead, we navigate.
        showCupertinoModalPopup(
          context: context,
          barrierDismissible: true,
          builder: (BuildContext context) => ItemDetailsView(item: item),
        );
      },
    );
  }
}
