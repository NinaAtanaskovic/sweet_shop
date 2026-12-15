import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sweet_shop/providers/products_provider.dart';
import 'package:sweet_shop/providers/wishlist_provider.dart';
import 'package:sweet_shop/widgets/products/product_card_widget.dart';
import 'package:sweet_shop/widgets/title_text.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlistProvider = Provider.of<WishlistProvider>(context);
    final productsProvider = Provider.of<ProductsProvider>(context);
    final wishlistProducts = productsProvider.getProducts
        .where((p) => wishlistProvider.isProdInWishlist(productId: p.productId))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Lista želja")),
      body: wishlistProducts.isEmpty
          ? const Center(child: TitlesTextWidget(label: "Nema sačuvanih poslastica"))
          : Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                itemCount: wishlistProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.68,
                ),
                itemBuilder: (context, index) => ProductCardWidget(product: wishlistProducts[index]),
              ),
            ),
    );
  }
}