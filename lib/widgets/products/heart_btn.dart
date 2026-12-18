import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sweet_shop/consts/app_colors.dart';
import 'package:sweet_shop/providers/wishlist_provider.dart';

class HeartButtonWidget extends StatelessWidget {
  const HeartButtonWidget({
    super.key,
    required this.productId,
    this.bkgColor = Colors.white,
    this.size = 20,
  });

  final String productId;
  final Color bkgColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    final wishlistProvider = Provider.of<WishlistProvider>(context);
    final isInWishlist = wishlistProvider.isProdInWishlist(productId: productId);
    return Container(
      decoration: BoxDecoration(color: bkgColor, shape: BoxShape.circle),
      child: IconButton(
        onPressed: () { //klik na srce dodaje ili brise iz wl
          wishlistProvider.addOrRemoveFromWishlist(productId: productId);
        },
        icon: Icon( //ako je u wishlisti onda srce, ako nije onda prazno srce
          isInWishlist ? Icons.favorite : Icons.favorite_border_outlined,
          size: size,
          color: isInWishlist ? AppColors.accent : AppColors.primary,
        ),
      ),
    );
  }
}