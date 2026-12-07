import 'package:flutter/material.dart';
import 'package:flutter_case/data/components/detail_product_bottom_sheet.dart';
import 'package:flutter_case/data/providers/favourite_provider.dart';
import 'package:provider/provider.dart';

class FavouriteProductsScreen extends StatefulWidget {
  const FavouriteProductsScreen({super.key});

  @override
  State<FavouriteProductsScreen> createState() =>
      _FavouriteProductsScreenState();
}

class _FavouriteProductsScreenState extends State<FavouriteProductsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favori Ürünler"), centerTitle: true),
      body: Consumer<FavouriteProvider>(
        builder: (context, provider, child) {
          final products = provider.favouriteProducts;

          if (products.isEmpty) {
            return const Center(child: Text("Henüz favori ürünün bulunmuyor."));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final item = products[index];

              return Card(
                child: ListTile(
                  onTap: () async {
                    await showDialog(
                      context: context,
                      builder: (context) =>
                          DetailProductBottomSheet(id: item.id),
                    );
                  },
                  contentPadding: const EdgeInsets.all(10),
                  leading: Image.network(
                    item.thumbnail ?? '',
                    width: 65,
                    height: 65,
                    fit: BoxFit.cover,
                  ),
                  title: Text(
                    item.title ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    '\$${item.price ?? 0}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: IconButton(
                    onPressed: () => provider.removeFavourite(item),
                    icon: const Icon(Icons.favorite, color: Colors.red),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
