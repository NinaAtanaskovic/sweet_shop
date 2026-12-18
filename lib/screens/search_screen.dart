import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sweet_shop/consts/app_colors.dart';
import 'package:sweet_shop/providers/products_provider.dart';
import 'package:sweet_shop/widgets/products/product_card_widget.dart';
import 'package:sweet_shop/widgets/title_text.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState(); //ekran pamti sta je ukucano u search bar
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  String _query = "";

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final productsProvider = Provider.of<ProductsProvider>(context);
    final results = _query.isEmpty
        ? <dynamic>[]
        : productsProvider.searchQuery(
            searchText: _query,
            passedList: productsProvider.getProducts,
          );

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _searchController,
          autofocus: false,
          decoration: const InputDecoration(
            hintText: "Pretraži poslastice...",
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.white70),
          ),
          style: const TextStyle(color: Colors.white),
          onChanged: (value) {
            setState(() {
              _query = value;
            });
          },
        ),
        actions: [
          if (_query.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                _searchController.clear();
                setState(() => _query = "");
              },
            ),
        ],
      ),
      body: _query.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: TitlesTextWidget(
                  label: "Ukucaj naziv poslastice za pretragu",
                  color: AppColors.mutedText,
                  fontSize: 15,
                ),
              ),
            )
          : results.isEmpty
              ? const Center(child: TitlesTextWidget(label: "Nema rezultata"))
              : Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: GridView.builder(
                    itemCount: results.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.68,
                    ),
                    itemBuilder: (context, index) => ProductCardWidget(product: results[index]),
                  ),
                ),
    );
  }
}