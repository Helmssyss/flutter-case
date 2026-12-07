import 'package:flutter/material.dart';
import 'package:flutter_case/data/components/custom_search_bar.dart';
import 'package:flutter_case/data/components/detail_product_bottom_sheet.dart';
import 'package:flutter_case/data/models/base/product_item_model.dart';
import 'package:flutter_case/data/models/view/product_screen_view_model.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends ProductScreenViewModel {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mini Ürün Kataloğu"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              context.push("/favourites");
            },
            icon: const Icon(Icons.favorite_outline_sharp),
          ),
        ],
      ),
      body: Column(
        children: [
          const Padding(padding: EdgeInsets.all(8.0), child: CustomSearchBar()),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => refresh(),
              child: PagingListener<int, ProductItemModel>(
                controller: pagingController,
                builder: (context, state, fetchNextPage) =>
                    PagedListView<int, ProductItemModel>(
                      state: state,
                      fetchNextPage: fetchNextPage,
                      builderDelegate: PagedChildBuilderDelegate(
                        itemBuilder: (context, item, index) =>
                            _itemWidget(context, item: item),
                        newPageProgressIndicatorBuilder: (context) =>
                            const Padding(
                              padding: EdgeInsets.all(16),
                              child: Center(child: CircularProgressIndicator()),
                            ),
                      ),
                    ),
              ),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _itemWidget(BuildContext context, {required ProductItemModel item}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Card(
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          clipBehavior: Clip.hardEdge,
          child: ListTile(
            onTap: () async => await openBottomDetailSheet(context, item.id),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            leading: CircleAvatar(
              radius: 28,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: item.thumbnail != null
                  ? NetworkImage(item.thumbnail!)
                  : null,
              child: item.thumbnail == null
                  ? const Icon(Icons.image_not_supported_rounded)
                  : null,
            ),
            title: Text(
              item.title ?? '???',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Row(
                children: [
                  const Icon(Icons.star_rounded, color: Colors.amber, size: 18),
                  const SizedBox(width: 4),
                  Text(
                    item.rating?.toString() ?? 'N/A',
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            trailing: Text(
              item.price != null
                  ? '\$${item.price!.toStringAsFixed(2)}'
                  : 'N/A',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> openBottomDetailSheet(BuildContext context, int? id) async {
    return showDialog(
      context: context,
      builder: (context) => DetailProductBottomSheet(id: id),
    );
  }
}
