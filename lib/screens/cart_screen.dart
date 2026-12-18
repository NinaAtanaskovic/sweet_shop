import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sweet_shop/consts/app_colors.dart';
import 'package:sweet_shop/models/product_model.dart';
import 'package:sweet_shop/providers/auth_provider.dart';
import 'package:sweet_shop/providers/cart_provider.dart';
import 'package:sweet_shop/providers/orders_provider.dart';
import 'package:sweet_shop/providers/products_provider.dart';
import 'package:sweet_shop/screens/auth/login_screen.dart';
import 'package:sweet_shop/screens/inner_screen/orders_screen.dart';
import 'package:sweet_shop/widgets/subtitle_text.dart';
import 'package:sweet_shop/widgets/title_text.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final productsProvider = Provider.of<ProductsProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final cartItems = cartProvider.getCartItems.values.toList();
    //za svaki cart item, pronadji product u productsProvider po productId
    return Scaffold(
      appBar: AppBar(title: const Text("Korpa")),
      body: cartItems.isEmpty
          ? const Center(child: TitlesTextWidget(label: "Korpa je prazna"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final cartItem = cartItems[index];
                      final product = productsProvider.findByProductId(cartItem.productId);
                      if (product == null) return const SizedBox.shrink();
                      return Container( //pojedinacni proizvod u korpi
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row( //jedan red sa slikom i svime oko proizvoda
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                product.productImage,
                                width: 64,
                                height: 64,
                                fit: BoxFit.cover,
                                errorBuilder: (c, e, s) => Container(
                                  width: 64,
                                  height: 64,
                                  color: AppColors.border,
                                  child: const Icon(Icons.image_not_supported_outlined),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TitlesTextWidget(label: product.productTitle, fontSize: 15, maxLines: 1),
                                  const SizedBox(height: 4),
                                  SubtitleTextWidget( 
                                    label: "${product.productPrice.toStringAsFixed(0)} RSD",
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ],
                              ),
                            ),
                            IconButton( //minus
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () => cartProvider.updateQty(
                                productId: cartItem.productId,
                                qty: cartItem.quantity - 1,
                              ),
                            ),
                            Text("${cartItem.quantity}", style: const TextStyle(fontWeight: FontWeight.bold)),
                            IconButton( //plus
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: () => cartProvider.updateQty(
                                productId: cartItem.productId,
                                qty: cartItem.quantity + 1,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                              onPressed: () => cartProvider.removeOneItem(productId: cartItem.productId),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [BoxShadow(color: Color(0x14000000), blurRadius: 8, offset: Offset(0, -2))],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const TitlesTextWidget(label: "Ukupno", fontSize: 18),
                          TitlesTextWidget(
                            label: "${cartProvider.getTotal(productsProvider: productsProvider).toStringAsFixed(0)} RSD",
                            fontSize: 18,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          onPressed: () { //provera logovanja
                            if (!authProvider.isLoggedIn) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Morate biti prijavljeni da biste poručili")),
                              );
                              Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
                              return;
                            }

                            final total = cartProvider.getTotal(productsProvider: productsProvider);
                            final orderedProducts = cartItems
                                .map((item) => productsProvider.findByProductId(item.productId))
                                .whereType<ProductModel>()
                                .toList();

                            context.read<OrdersProvider>().placeOrder( //kreira order
                                  products: orderedProducts,
                                  totalPrice: total,
                                );
                            cartProvider.clearCart();
                                              //izracuna sve i isprazni korpu
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const OrdersScreen()),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Porudžbina je uspešno kreirana (plaćanje stiže uz backend u KT3)"),
                              ),
                            );
                          },
                          child: const Text("Nastavi na plaćanje", style: TextStyle(color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}