import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sweet_shop/consts/app_colors.dart';
import 'package:sweet_shop/models/product_model.dart';
import 'package:sweet_shop/providers/viewed_provider.dart';
import 'package:sweet_shop/screens/inner_screen/product_details.dart';
import 'package:sweet_shop/widgets/products/heart_btn.dart';
import 'package:sweet_shop/widgets/subtitle_text.dart';
import 'package:sweet_shop/widgets/title_text.dart';

class ProductCardWidget extends StatelessWidget {
  const ProductCardWidget({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () { //proveri da li je vidjeno
        context.read<ViewedProvider>().addToViewed(product.productId);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProductDetailsScreen(product: product)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
          boxShadow: const [
            BoxShadow(color: Color(0x1A6B3FA0), blurRadius: 10, offset: Offset(0, 4)),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 1.2,
                  child: Image.network(
                    product.productImage,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return const Center(child: CircularProgressIndicator(strokeWidth: 2));
                    },
                    errorBuilder: (context, error, stackTrace) => const Center(
                      child: Icon(Icons.image_not_supported_outlined),
                    ),
                  ),
                ),
                Positioned(
                  top: 2,
                  right: 2,
                  child: HeartButtonWidget(productId: product.productId, size: 18),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitlesTextWidget(label: product.productTitle, fontSize: 15, maxLines: 1),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SubtitleTextWidget(
                        label: "${product.productPrice.toStringAsFixed(0)} RSD",
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star_rounded, size: 16, color: AppColors.accent),
                          const SizedBox(width: 2),
                          SubtitleTextWidget(label: product.productRating.toString(), fontSize: 13, color: AppColors.mutedText),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}