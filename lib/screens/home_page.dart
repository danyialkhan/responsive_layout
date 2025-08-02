import 'package:flutter/material.dart';

import '../models/item.dart';
import '../responsive/responsive_builder.dart';
import '../responsive/responsive_sizing_info.dart';
import '../widgets/home_tab_content.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  Item? _selectedItem;

  // This callback handles selection from both BottomNavigationBar and NavigationRail
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // This callback handles item selection within the HomeTabContent for split-view
  void _onItemSelectedInSplitView(Item item) {
    setState(() {
      _selectedItem = item;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Define the content for each tab.
    // This is built once and passed to the layout builders.
    final List<Widget> pageContent = <Widget>[
      HomeTabContent(items: mockItems, selectedItem: _selectedItem, onItemSelected: _onItemSelectedInSplitView),
      const Center(child: Text('Search Page', style: TextStyle(fontSize: 24))),
      const Center(child: Text('Profile Page', style: TextStyle(fontSize: 24))),
    ];

    // Use IndexedStack to preserve the state of the content when switching tabs.
    final Widget currentBody = IndexedStack(index: _selectedIndex, children: pageContent);

    return ResponsiveBuilder(
      builder: (context, sizingInfo) {
        // Condition to determine if we should use side navigation.
        // This is true for desktop, or for tablets in landscape mode.
        final bool useSideNav =
            sizingInfo.formFactor == FormFactor.Desktop ||
            (sizingInfo.formFactor == FormFactor.Tablet && sizingInfo.orientation == Orientation.landscape);

        if (useSideNav) {
          // Build the layout with a NavigationRail on the left
          return _buildDesktopLayout(currentBody);
        } else {
          // Build the layout with a BottomNavigationBar
          return _buildMobileLayout(currentBody);
        }
      },
    );
  }

  /// Builds the Scaffold for mobile and tablet-portrait layouts.
  Widget _buildMobileLayout(Widget body) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responsive App')),
      body: body,
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }

  /// Builds the Scaffold for desktop and tablet-landscape layouts.
  Widget _buildDesktopLayout(Widget body) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responsive App (Desktop)')),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: _onItemTapped,
            labelType: NavigationRailLabelType.all, // Show labels for all items
            destinations: const <NavigationRailDestination>[
              NavigationRailDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: Text('Home')),
              NavigationRailDestination(
                icon: Icon(Icons.search_outlined),
                selectedIcon: Icon(Icons.search),
                label: Text('Search'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.person_outlined),
                selectedIcon: Icon(Icons.person),
                label: Text('Profile'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          // This is the main content.
          Expanded(child: body),
        ],
      ),
    );
  }
}
