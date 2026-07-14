import 'package:flutter/material.dart';

import '../farms/presentation/pages/farms_list_page.dart';
import '../farms/presentation/pages/farms_map_page.dart';
import '../plots/presentation/pages/plots_list_page.dart';
import '../plots/presentation/pages/plots_map_page.dart';

// IndexedStack keeps all 4 tabs alive so switching doesn't reload data
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const _pages = [
    FarmsListPage(),
    FarmsMapPage(),
    PlotsListPage(),
    PlotsMapPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.list_alt), label: 'Farms'),
          NavigationDestination(icon: Icon(Icons.map), label: 'Farm Map'),
          NavigationDestination(icon: Icon(Icons.grass), label: 'Plots'),
          NavigationDestination(icon: Icon(Icons.satellite_alt), label: 'Plot Map'),
        ],
      ),
    );
  }
}
