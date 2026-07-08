import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pet_shop_app/features/user/home/presentation/pages/sub_category_page.dart';

import '../../../../../core/di/injection.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_spacing.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';

import '../widgets/category_card.dart';
import '../widgets/home_app_bar.dart';

class UserHomePage extends StatelessWidget {
  const UserHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => Injection.homeBloc
        ..add(
          LoadCategoriesEvent(),
        ),
      child: const _UserHomeView(),
    );
  }
}

class _UserHomeView extends StatelessWidget {
  const _UserHomeView();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          HomeAppBar(
            onMenuTap: () {},
            onNotificationTap: () {},
          ),

          Expanded(
            child: BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                if (state is HomeLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (state is HomeError) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(24.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            color: AppColors.error,
                            size: 55.sp,
                          ),
                          SizedBox(height: 18.h),
                          Text(
                            state.message,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.subtitle,
                          ),
                          SizedBox(height: 18.h),
                          ElevatedButton(
                            onPressed: () {
                              context.read<HomeBloc>().add(
                                LoadCategoriesEvent(),
                              );
                            },
                            child: const Text("إعادة المحاولة"),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                if (state is HomeLoaded) {
                  if (state.categories.isEmpty) {
                    return Center(
                      child: Text(
                        "لا يوجد فئات حالياً",
                        style: AppTextStyles.subtitle,
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      context.read<HomeBloc>().add(
                        LoadCategoriesEvent(),
                      );
                    },
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(
                        AppSpacing.screenPadding,
                        8.h,
                        AppSpacing.screenPadding,
                        20.h, // قللنا الـ padding السفلي لأنه صار بملف منفصل
                      ),
                      children: [
                        Text(
                          "استكشف الفئات",
                          textAlign: TextAlign.right,
                          style: AppTextStyles.title.copyWith(
                            fontSize: 28.sp,
                            color: AppColors.onBackground,
                          ),
                        ),

                        SizedBox(height: 8.h),

                        Text(
                          "اختر نوع حيوانك الأليف للحصول على أفضل المنتجات",
                          textAlign: TextAlign.right,
                          style: AppTextStyles.subtitle,
                        ),

                        SizedBox(height: 24.h),

                        ...state.categories.map(
                              (category) => Padding(
                            padding: EdgeInsets.only(bottom: 16.h),
                            child: CategoryCard(
                              category: category,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => MultiBlocProvider(
                                      providers: [
                                        BlocProvider(
                                          create: (_) => Injection.subCategoryBloc,
                                        ),
                                        BlocProvider(
                                          create: (_) => Injection.searchProductBloc,
                                        ),
                                      ],
                                      child: SubCategoryPage(
                                        categoryId: category.id,
                                        categoryName: category.name,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }
}