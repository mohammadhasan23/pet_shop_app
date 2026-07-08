import 'package:flutter/material.dart';
import '../../data/models/sub_category_model.dart';
import '../../data/models/product_model.dart';
import 'horizontal_product_list.dart';

class SubCategorySection extends StatelessWidget {
  final SubCategoryModel subCategory;
  final List<ProductModel> products;

  const SubCategorySection({
    super.key,
    required this.subCategory,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          subCategory.name,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        HorizontalProductList(products: products),

        const SizedBox(height: 20),
      ],
    );
  }
}