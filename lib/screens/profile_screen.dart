import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sweet_shop/consts/app_colors.dart';
import 'package:sweet_shop/providers/auth_provider.dart';
import 'package:sweet_shop/screens/auth/login_screen.dart';
import 'package:sweet_shop/screens/inner_screen/orders_screen.dart';
import 'package:sweet_shop/screens/inner_screen/view_recently_screen.dart';
import 'package:sweet_shop/screens/inner_screen/wishlist_screen.dart';
import 'package:sweet_shop/widgets/subtitle_text.dart';
import 'package:sweet_shop/widgets/title_text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final isLoggedIn = authProvider.isLoggedIn;

    return Scaffold(
      appBar: AppBar(title: const Text("Profil")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: AppColors.accent,
                  child: Icon(
                    isLoggedIn ? Icons.person : Icons.person_outline,
                    size: 36,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TitlesTextWidget(label: isLoggedIn ? authProvider.userName! : "Gost"),
                    const SizedBox(height: 4),
                    SubtitleTextWidget(
                      label: isLoggedIn ? authProvider.userEmail! : "Niste prijavljeni",
                      color: AppColors.mutedText,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TitlesTextWidget(label: "Opšte", fontSize: 18),
                const SizedBox(height: 8),
                ListTile(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const OrdersScreen()));
                  },
                  leading: const Icon(Icons.receipt_long, color: AppColors.primary),
                  title: const SubtitleTextWidget(label: "Moje porudžbine"),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                ),
                ListTile(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const WishlistScreen()));
                  },
                  leading: const Icon(Icons.favorite_border, color: AppColors.primary),
                  title: const SubtitleTextWidget(label: "Lista želja"),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                ),
                ListTile(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const ViewRecentlyScreen()));
                  },
                  leading: const Icon(Icons.history, color: AppColors.primary),
                  title: const SubtitleTextWidget(label: "Nedavno viđeno"),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                ),
                if (!isLoggedIn)
                  ListTile(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
                    },
                    leading: const Icon(Icons.login, color: AppColors.primary),
                    title: const SubtitleTextWidget(label: "Prijava / Registracija"),
                    trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  )
                else
                  ListTile(
                    onTap: () {
                      authProvider.logout();
                    },
                    leading: const Icon(Icons.logout, color: Colors.redAccent),
                    title: const SubtitleTextWidget(label: "Odjavi se"),
                    trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}