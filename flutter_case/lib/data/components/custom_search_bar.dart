import 'package:flutter/material.dart';
import 'package:flutter_case/data/components/detail_product_bottom_sheet.dart';
import 'package:flutter_case/data/models/base/product_item_model.dart';
import 'package:flutter_case/data/models/view/custom_search_bar_view_model.dart';

class CustomSearchBar extends StatefulWidget {
  const CustomSearchBar({super.key});

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends CustomSearchBarViewModel {
  @override
  Widget build(BuildContext context) {
    return SearchAnchor(
      searchController: searchController,
      isFullScreen: false,
      viewHintText: "Ürün Ara",
      viewOnChanged: (value) async => await searchQuery(value),
      builder: (context, _) => SearchBar(
        leading: const Icon(Icons.search),
        autoFocus: false,
        onTap: searchController.openView,
        hintText: "Ürün Ara",
      ),
      suggestionsBuilder: (context, controller) => [
        ValueListenableBuilder<List<ProductItemModel>>(
          valueListenable: suggestionListNotifier,
          builder: (context, suggestionList, child) {
            if (suggestionList.isEmpty) {
              return const Text(
                "Ürün bulunamadı",
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 3,
              );
            } else {
              return Column(
                children: suggestionList
                    .map(
                      (item) => Card(
                        child: Material(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                          clipBehavior: Clip.hardEdge,
                          child: ListTile(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) =>
                                    DetailProductBottomSheet(id: item.id),
                              );
                            },
                            leading: CircleAvatar(
                              radius: 28,
                              backgroundColor: Colors.grey.shade200,
                              backgroundImage: item.thumbnail != null
                                  ? NetworkImage(item.thumbnail!)
                                  : null,
                              child: item.thumbnail == null
                                  ? const Icon(
                                      Icons.image_not_supported_rounded,
                                    )
                                  : null,
                            ),
                            title: Text(
                              item.title ?? '???',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.star_rounded,
                                    color: Colors.amber,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    item.rating?.toString() ?? 'N/A',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            trailing: Text(
                              item.price != null
                                  ? '\$${item.price!.toStringAsFixed(2)}'
                                  : 'N/A',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              );
            }
          },
        ),
      ],
    );
  }
}
