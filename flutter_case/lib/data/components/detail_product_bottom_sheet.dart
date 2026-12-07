import 'package:flutter/material.dart';
import 'package:flutter_case/data/core/delegates/draggable_container_delegate.dart';
import 'package:flutter_case/data/models/base/product_item_model.dart';
import 'package:flutter_case/data/providers/favourite_provider.dart';
import 'package:flutter_case/data/service/product_service.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class DetailProductBottomSheet extends StatefulWidget {
  const DetailProductBottomSheet({super.key, this.id});
  final int? id;

  @override
  State<DetailProductBottomSheet> createState() =>
      _DetailProductBottomSheetState();
}

class _DetailProductBottomSheetState extends State<DetailProductBottomSheet> {
  late final DraggableScrollableController sheetController;
  late final PageController pageController;
  int currentPage = 0;
  ProductItemModel? item;

  @override
  void initState() {
    sheetController = DraggableScrollableController();
    pageController = PageController();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (widget.id != null) {
        ProductService s = ProductService();
        final detail = await s.productDetail(productID: widget.id!);
        setState(() {
          item = detail;
        });
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    sheetController.dispose();
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      controller: sheetController,
      initialChildSize: 0.5,
      minChildSize: 0.35,
      maxChildSize: 1,
      builder: (context, scrollController) => Container(
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(
          color: Colors.blueGrey,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: item == null
            ? const Center(child: CircularProgressIndicator())
            : CustomScrollView(
                controller: scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPersistentHeader(
                    delegate: DraggableContainerDelegate(),
                    pinned: true,
                    floating: false,
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: 260,
                      width: MediaQuery.sizeOf(context).width,
                      child: Stack(
                        children: [
                          Column(
                            children: [
                              Expanded(
                                child: PageView.builder(
                                  controller: pageController,
                                  scrollDirection: Axis.horizontal,
                                  itemCount: item?.images?.length ?? 0,
                                  onPageChanged: (index) {
                                    setState(() {
                                      currentPage = index;
                                    });
                                  },
                                  itemBuilder: (context, index) {
                                    return Image.network(item!.images![index]);
                                  },
                                ),
                              ),
                              if ((item?.images?.length ?? 0) > 1)
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: List.generate(
                                      item!.images!.length,
                                      (index) {
                                        final isActive = currentPage == index;

                                        return AnimatedContainer(
                                          duration: const Duration(
                                            milliseconds: 250,
                                          ),
                                          margin: const EdgeInsets.symmetric(
                                            horizontal: 4,
                                          ),
                                          width: isActive ? 20 : 8,
                                          height: 8,
                                          decoration: BoxDecoration(
                                            color: isActive
                                                ? Colors.white
                                                : Colors.white54,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          Row(
                            children: [
                              IconButton(
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.white,
                                ),
                                onPressed: () {
                                  context.pop();
                                },
                                icon: const Icon(Icons.close),
                              ),
                              const Spacer(),
                              IconButton(
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.white,
                                ),
                                onPressed: () {
                                  if (item == null) return;

                                  final favouriteProvider = context
                                      .read<FavouriteProvider>();
                                  final bool isFavourite = favouriteProvider
                                      .isFavourite(item!);
                                  if (isFavourite) {
                                    favouriteProvider.removeFavourite(item!);
                                  } else {
                                    favouriteProvider.saveFavourite(item!);
                                  }
                                },
                                icon: Selector<FavouriteProvider, bool>(
                                  selector: (p0, p1) => item == null
                                      ? false
                                      : p1.isFavourite(item!),
                                  builder: (context, isFavourite, _) =>
                                      isFavourite
                                      ? const Icon(Icons.favorite_outlined)
                                      : const Icon(Icons.favorite_outline),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.all(20),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        // Ürün başlığı
                        Text(
                          item?.title ?? 'İsimsiz Ürün',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              item?.brand ?? 'Marka belirtilmemiş',
                              style: const TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              '•',
                              style: TextStyle(color: Colors.white54),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              item?.category ?? 'Kategori belirtilmemiş',
                              style: const TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              '\$${item?.price?.toStringAsFixed(2) ?? '0.00'}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            if (item?.discountPercentage != null) ...[
                              const SizedBox(width: 10),
                              Text(
                                '%${item?.discountPercentage!.toStringAsFixed(1)} indirim',
                                style: const TextStyle(
                                  color: Colors.greenAccent,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ],
                        ),

                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 20,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              item?.rating?.toStringAsFixed(1) ?? '-',
                              style: const TextStyle(color: Colors.white),
                            ),
                            const SizedBox(width: 16),
                            Text(
                              'Stok: ${item?.stock ?? 0}',
                              style: const TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),
                        const Divider(color: Colors.white24),
                        const SizedBox(height: 16),

                        _sectionTitle('Ürün Açıklaması'),
                        const SizedBox(height: 8),
                        _description(item?.description),

                        const SizedBox(height: 24),

                        // Etiketler
                        if (item?.tags?.isNotEmpty ?? false) ...[
                          _sectionTitle('Etiketler'),
                          const SizedBox(height: 10),
                          Row(
                            children: item!.tags!
                                .map(
                                  (tag) => Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      "#$tag",
                                      style: const TextStyle(
                                        color: Colors.white54,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 24),
                        ],

                        _sectionTitle('Ürün Özellikleri'),
                        const SizedBox(height: 12),

                        _detailRow('Ürün Kodu', item?.sku),
                        _detailRow(
                          'Ağırlık',
                          item?.weight != null ? '${item?.weight} g' : null,
                        ),
                        _detailRow(
                          'Minimum Sipariş',
                          item?.minimumOrderQuantity?.toString(),
                        ),

                        if (item?.dimensions != null) ...[
                          _detailRow(
                            'Genişlik',
                            '${item?.dimensions!.width ?? '-'}',
                          ),
                          _detailRow(
                            'Yükseklik',
                            '${item?.dimensions!.height ?? '-'}',
                          ),
                          _detailRow(
                            'Derinlik',
                            '${item?.dimensions!.depth ?? '-'}',
                          ),
                        ],

                        const SizedBox(height: 24),

                        _sectionTitle('Teslimat ve Stok'),
                        const SizedBox(height: 12),

                        _detailRow('Durum', item?.availabilityStatus),
                        _detailRow('Kargo', item?.shippingInformation),

                        const SizedBox(height: 24),
                        _sectionTitle('Garanti ve İade'),
                        const SizedBox(height: 12),

                        _detailRow('Garanti', item?.warrantyInformation),
                        _detailRow('İade Politikası', item?.returnPolicy),

                        const SizedBox(height: 24),

                        _sectionTitle('Müşteri Yorumları'),
                        const SizedBox(height: 12),

                        if (item?.reviews?.isNotEmpty ?? false)
                          ...item!.reviews!.map((review) => _reviewCard(review))
                        else
                          const Text(
                            'Henüz müşteri yorumu bulunmuyor.',
                            style: TextStyle(color: Colors.white70),
                          ),

                        const SizedBox(height: 30),
                      ]),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _description(String? value) {
    return Text(
      value?.isNotEmpty == true ? value! : 'Açıklama bulunmuyor.',
      style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.6),
    );
  }

  Widget _detailRow(String title, String? value) {
    if (value == null || value.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(title, style: const TextStyle(color: Colors.white60)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _reviewCard(Reviews review) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(child: Icon(Icons.person)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  review.reviewerName ?? 'Anonim',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Icon(Icons.star, color: Colors.amber, size: 16),
              const SizedBox(width: 4),
              Text(
                review.rating?.toString() ?? '-',
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            review.comment ?? '',
            style: const TextStyle(color: Colors.white70, height: 1.5),
          ),
          if (review.date != null) ...[
            const SizedBox(height: 8),
            Text(
              review.date!,
              style: const TextStyle(color: Colors.white38, fontSize: 12),
            ),
          ],
        ],
      ),
    );
  }
}
