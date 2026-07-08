import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../../cart/presentation/bloc/cart_event.dart';
import '../../../cart/presentation/pages/cart_page.dart';
import '../bloc/search_product_bloc.dart';
import '../bloc/search_product_event.dart';
import '../bloc/search_product_state.dart';
import '../bloc/sub_category_bloc.dart';
import '../bloc/sub_category_event.dart';
import '../bloc/sub_category_state.dart';
import '../widgets/horizontal_product_list.dart';
import '../widgets/product_card.dart';
import '../widgets/sub_category_title.dart';

class SubCategoryPage extends StatefulWidget {
  final int categoryId;
  final String categoryName;

  const SubCategoryPage({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  State<SubCategoryPage> createState() => _SubCategoryPageState();
}

class _SubCategoryPageState extends State<SubCategoryPage> {
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<SubCategoryBloc>().add(
      LoadSubCategoriesEvent(widget.categoryId),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          widget.categoryName,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        actions: [

          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: AppColors.primary),
            onPressed: () {
              context.read<CartBloc>().add(LoadCartEvent());

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CartPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "ابحث عن منتج...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchController.text.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    searchController.clear();
                    context.read<SearchProductBloc>().add(ClearSearchEvent());
                    setState(() {});
                  },
                )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onChanged: (value) {
                setState(() {});
                if (value.trim().isEmpty) {
                  context.read<SearchProductBloc>().add(ClearSearchEvent());
                } else {
                  context.read<SearchProductBloc>().add(SearchProductsEvent(value));
                }
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<SearchProductBloc, SearchProductState>(
              builder: (context, searchState) {
                if (searchState is SearchProductLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (searchState is SearchProductLoaded && searchController.text.trim().isNotEmpty) {
                  if (searchState.products.isEmpty) {
                    return const Center(
                      child: Text("لا توجد منتجات مطابقة للبحث"),
                    );
                  }

                  return GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    physics: const BouncingScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.65,
                      crossAxisSpacing: 2,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: searchState.products.length,
                    itemBuilder: (context, index) {
                      return ProductCard(
                        product: searchState.products[index],
                      );
                    },
                  );
                }

                return BlocBuilder<SubCategoryBloc, SubCategoryState>(
                  builder: (context, state) {
                    if (state is SubCategoryLoading) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    if (state is SubCategoryError) {
                      return Center(
                        child: Text(state.message),
                      );
                    }

                    if (state is SubCategoryLoaded) {
                      return ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: state.subCategories.length,
                        itemBuilder: (context, index) {
                          final sub = state.subCategories[index];
                          final products = state.products[sub.id] ?? [];

                          if (products.isEmpty) return const SizedBox();

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SubCategoryTitle(
                                title: sub.name,
                              ),
                              HorizontalProductList(
                                products: products,
                              ),
                              const SizedBox(height: 16),
                            ],
                          );
                        },
                      );
                    }

                    return const SizedBox();
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}