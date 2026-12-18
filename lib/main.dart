import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sweet_shop/consts/app_constants.dart';
import 'package:sweet_shop/consts/theme_data.dart';
import 'package:sweet_shop/providers/auth_provider.dart';
import 'package:sweet_shop/providers/cart_provider.dart';
import 'package:sweet_shop/providers/orders_provider.dart';
import 'package:sweet_shop/providers/products_provider.dart';
import 'package:sweet_shop/providers/viewed_provider.dart';
import 'package:sweet_shop/providers/wishlist_provider.dart';
import 'package:sweet_shop/screens/root_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(  //provider mora ici pre nego MaterialApp da bi mogao da se koristi u celom app-u
      providers: [
        ChangeNotifierProvider(create: (_) => ProductsProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => OrdersProvider()),
        ChangeNotifierProvider(create: (_) => ViewedProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: AppConstants.appName,
        theme: Styles.themeData(context: context),
        home: const RootScreen(),
      ),
    );
  }
}