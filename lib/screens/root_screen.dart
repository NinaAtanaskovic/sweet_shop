import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sweet_shop/providers/cart_provider.dart';
import 'package:sweet_shop/screens/cart_screen.dart';
import 'package:sweet_shop/screens/home_screen.dart';
import 'package:sweet_shop/screens/profile_screen.dart';
import 'package:sweet_shop/screens/search_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}
//pamti samo koja je kartica izabrana
class _RootScreenState extends State<RootScreen> {
  late List<Widget> screens;
  int currentScreen = 0;
  late PageController controller;

  @override
  void initState() {
    super.initState();
    screens = const [
      HomeScreen(),
      SearchScreen(),
      CartScreen(),
      ProfileScreen(),
    ];
    controller = PageController(initialPage: currentScreen);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: controller,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar( //koji ekran je ce da se prikazuje
        selectedIndex: currentScreen,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 10,
        onDestinationSelected: (index) {
          setState(() {
            currentScreen = index;
          });
          controller.jumpToPage(currentScreen);
        },
        destinations: [
          const NavigationDestination(
            selectedIcon: Icon(Icons.home),
            icon: Icon(Icons.home_outlined),
            label: "Početna",
          ),
          const NavigationDestination(
            selectedIcon: Icon(Icons.search),
            icon: Icon(Icons.search_outlined),
            label: "Pretraga",
          ),
          NavigationDestination(
            selectedIcon: Consumer<CartProvider>(
              builder: (context, cartProvider, _) {
                final count = cartProvider.getItemsCount();
                return Badge(
                  label: Text("$count"),
                  isLabelVisible: count > 0,
                  child: const Icon(Icons.shopping_bag),
                );
              },
            ),
            icon: Consumer<CartProvider>(
              builder: (context, cartProvider, _) {
                final count = cartProvider.getItemsCount();
                return Badge(
                  label: Text("$count"),
                  isLabelVisible: count > 0,
                  child: const Icon(Icons.shopping_bag_outlined),
                );
              },
            ),
            label: "Korpa",
          ),
          const NavigationDestination(
            selectedIcon: Icon(Icons.person),
            icon: Icon(Icons.person_outlined),
            label: "Profil",
          ),
        ],
      ),
    );
  }
}