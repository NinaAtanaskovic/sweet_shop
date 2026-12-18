import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sweet_shop/providers/products_provider.dart';
import 'package:sweet_shop/providers/viewed_provider.dart';
import 'package:sweet_shop/widgets/products/product_card_widget.dart';
import 'package:sweet_shop/widgets/title_text.dart';

class ViewRecentlyScreen extends StatelessWidget {
  const ViewRecentlyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewedProvider = Provider.of<ViewedProvider>(context);
    final productsProvider = Provider.of<ProductsProvider>(context);
    final viewedProducts = viewedProvider.getViewedIds
        .map((id) => productsProvider.findByProductId(id))
        .whereType<dynamic>()   //uzme listu sifara i za svaku nadje proizvod
        .where((p) => p != null)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: TitlesTextWidget(label: "Nedavno viđeno (${viewedProducts.length})", fontSize: 18),
        actions: [
          if (viewedProducts.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_forever_rounded),
              onPressed: () => viewedProvider.clearViewed(),  //cisti na kantu
            ),
        ],
      ),
      body: viewedProducts.isEmpty
          ? const Center(child: TitlesTextWidget(label: "Još uvek niste pogledali nijednu poslasticu"))
          : Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                itemCount: viewedProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.68,
                ),
                itemBuilder: (context, index) => ProductCardWidget(product: viewedProducts[index]),
              ),
            ),
    );
  }
}