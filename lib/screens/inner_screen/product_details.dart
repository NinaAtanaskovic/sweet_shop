import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sweet_shop/consts/app_colors.dart';
import 'package:sweet_shop/models/product_model.dart';
import 'package:sweet_shop/providers/cart_provider.dart';
import 'package:sweet_shop/widgets/products/heart_btn.dart';
import 'package:sweet_shop/widgets/subtitle_text.dart';
import 'package:sweet_shop/widgets/title_text.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final inCart = cartProvider.isProdInCart(productId: product.productId);
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(title: Text(product.productTitle)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              product.productImage,
              height: size.height * 0.35,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: size.height * 0.35,
                color: AppColors.border,
                child: const Icon(Icons.image_not_supported_outlined, size: 40),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: TitlesTextWidget(label: product.productTitle, fontSize: 22),
                      ),
                      SubtitleTextWidget(
                        label: "${product.productPrice.toStringAsFixed(0)} RSD",
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, color: AppColors.accent, size: 18),
                      const SizedBox(width: 4),
                      SubtitleTextWidget(label: product.productRating.toString(), color: AppColors.mutedText),
                      const SizedBox(width: 12),
                      SubtitleTextWidget(label: "Kategorija: ${product.productCategory}", color: AppColors.mutedText),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      HeartButtonWidget(productId: product.productId, bkgColor: AppColors.scaffoldBackground),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          onPressed: () {
                            if (!inCart) {
                              cartProvider.addProductToCart(productId: product.productId);
                            }
                          },
                          icon: Icon(inCart ? Icons.check : Icons.add_shopping_cart, color: Colors.white),
                          label: Text(
                            inCart ? "U korpi" : "Dodaj u korpu",
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const TitlesTextWidget(label: "Opis", fontSize: 18),
                  const SizedBox(height: 8),
                  SubtitleTextWidget(label: product.productDescription, color: AppColors.mutedText),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}