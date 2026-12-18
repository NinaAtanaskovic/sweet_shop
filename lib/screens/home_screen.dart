import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sweet_shop/consts/app_constants.dart';
import 'package:sweet_shop/providers/products_provider.dart';
import 'package:sweet_shop/screens/about_screen.dart';
import 'package:sweet_shop/widgets/products/category_chip_widget.dart';
import 'package:sweet_shop/widgets/products/product_card_widget.dart';
import 'package:sweet_shop/widgets/title_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? selectedCategory; //ovo ekran pamti

  @override
  Widget build(BuildContext context) {
    final productsProvider = Provider.of<ProductsProvider>(context);
    final categories = productsProvider.categories;
    final products = selectedCategory == null
        ? productsProvider.getProducts
        : productsProvider.findByCategory(categoryName: selectedCategory!);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Sweet Shop"),
        actions: [
          IconButton(   //o nama ekran, put do AboutScreen
            icon: const Icon(Icons.info_outline),
            tooltip: "O nama",
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()));
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TitlesTextWidget(label: "Kategorije", fontSize: 18),
            const SizedBox(height: 10),
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  CategoryChipWidget(
                    label: "Sve",
                    icon: Icons.grid_view_rounded,
                    isSelected: selectedCategory == null,
                    onTap: () => setState(() => selectedCategory = null),
                  ),
                  ...categories.map(
                    (c) => CategoryChipWidget(
                      label: c,
                      icon: AppConstants.categoryIcons[c] ?? Icons.cake_rounded,
                      isSelected: selectedCategory == c,
                      onTap: () => setState(() => selectedCategory = c),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TitlesTextWidget(
              label: selectedCategory ?? "Svi proizvodi", 
              fontSize: 18,
            ),
            const SizedBox(height: 10),
            Expanded(
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.68,
                ),
                itemBuilder: (context, index) {
                  return ProductCardWidget(product: products[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}