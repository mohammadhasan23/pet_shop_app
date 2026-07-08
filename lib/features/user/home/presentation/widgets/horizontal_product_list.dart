import 'package:flutter/material.dart';
import '../../data/models/product_model.dart';
import 'product_card.dart';

class HorizontalProductList extends StatelessWidget {
  final List<ProductModel> products;

  const HorizontalProductList({
    super.key,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    // تحديد ارتفاع مناسب بناءً على حجم الكرت الداخلي المقدر من عرض الشاشة
    final listHeight = (screenWidth * 0.45) * 1.55;

    return SizedBox(
      height: listHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        physics: const BouncingScrollPhysics(),
        itemCount: products.length,
        separatorBuilder: (_, __) => const SizedBox(width: 4),
        itemBuilder: (_, index) {
          return ProductCard(
            product: products[index],
          );
        },
      ),
    );
  }
}