import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sweet_shop/consts/app_colors.dart';
import 'package:sweet_shop/providers/orders_provider.dart';
import 'package:sweet_shop/widgets/subtitle_text.dart';
import 'package:sweet_shop/widgets/title_text.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ordersProvider = Provider.of<OrdersProvider>(context);
    final orders = ordersProvider.orders;

    return Scaffold(
      appBar: AppBar(title: const Text("Moje porudžbine")),
      body: orders.isEmpty
          ? const Center(child: TitlesTextWidget(label: "Još uvek nemate porudžbina"))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [ //za datum
                          TitlesTextWidget(
                            label:
                                "${order.orderDate.day}.${order.orderDate.month}.${order.orderDate.year}. u ${order.orderDate.hour}:${order.orderDate.minute.toString().padLeft(2, '0')}",
                            fontSize: 14,
                          ),
                          SubtitleTextWidget( //cena
                            label: "${order.totalPrice.toStringAsFixed(0)} RSD",
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8), //mapa porudzbina
                      SubtitleTextWidget(
                        label: order.products.map((p) => p.productTitle).join(", "),
                        color: AppColors.mutedText,
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}