import 'package:flutter/material.dart';
import 'package:sweet_shop/consts/app_colors.dart';
import 'package:sweet_shop/widgets/subtitle_text.dart';
import 'package:sweet_shop/widgets/title_text.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("O nama")),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              child: Image.network(
                "https://thumbs.dreamstime.com/b/indulge-visual-feast-pastry-shop-s-showcase-adorned-array-exquisite-cakes-each-cake-masterpiece-310957318.jpg",
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 200,
                  color: AppColors.border,
                  child: const Icon(Icons.image_not_supported_outlined, size: 40),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TitlesTextWidget(label: "Sweet Shop — Novi Sad", fontSize: 20),
                  const SizedBox(height: 4),
                  const SubtitleTextWidget(
                    label: "Pravimo slatke trenutke od 2016. godine",
                    color: AppColors.mutedText,
                  ),
                  const SizedBox(height: 20),
                  const TitlesTextWidget(label: "Naša priča", fontSize: 18),
                  const SizedBox(height: 8),
                  const SubtitleTextWidget(
                    label:
                        "Sweet Shop je porodična poslastičarnica smeštena u srcu Novog Sada, osnovana 2016. godine sa jednom jedinom misijom — da svaki zalogaj bude poseban. Koristimo isključivo domaće, sveže sastojke, a svaka torta se pravi po porudžbini, sa puno pažnje i još više ljubavi.",
                    color: AppColors.mutedText,
                  ),
                  const SizedBox(height: 24),
                  const TitlesTextWidget(label: "Zašto Sweet Shop?", fontSize: 18),
                  const SizedBox(height: 12),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.5,
                    children: const [
                      _ValueCard(emoji: "🍰", title: "Uvek sveže", text: "Pečemo sveže, svakog dana za tebe."),
                      _ValueCard(emoji: "🌾", title: "Domaći sastojci", text: "Saradnja sa lokalnim dobavljačima iz Vojvodine."),
                      _ValueCard(emoji: "💜", title: "Sa ljubavlju", text: "Svaki detalj je ručni rad."),
                      _ValueCard(emoji: "🚚", title: "Dostava", text: "Dostavljamo po Novom Sadu."),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const TitlesTextWidget(label: "Posetite nas", fontSize: 18),
                  const SizedBox(height: 12),
                  const _ContactRow(icon: Icons.location_on_outlined, title: "Adresa", value: "Zmaj Jovina 12, Novi Sad"),
                  const _ContactRow(
                    icon: Icons.access_time_rounded,
                    title: "Radno vreme",
                    value: "Pon – Pet: 08:00 – 20:00\nSub – Ned: 09:00 – 18:00",
                  ),
                  const _ContactRow(icon: Icons.phone_outlined, title: "Telefon", value: "+381 21 123 456"),
                  const _ContactRow(icon: Icons.email_outlined, title: "Email", value: "sweet.shop@gmail.com"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ValueCard extends StatelessWidget {
  const _ValueCard({required this.emoji, required this.title, required this.text});

  final String emoji;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.scaffoldBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 4),
          TitlesTextWidget(label: title, fontSize: 14),
          const SizedBox(height: 2),
          Expanded(
            child: SubtitleTextWidget(label: text, fontSize: 12, color: AppColors.mutedText),
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({required this.icon, required this.title, required this.value});

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitlesTextWidget(label: title, fontSize: 15),
                const SizedBox(height: 2),
                SubtitleTextWidget(label: value, color: AppColors.mutedText),
              ],
            ),
          ),
        ],
      ),
    );
  }
}