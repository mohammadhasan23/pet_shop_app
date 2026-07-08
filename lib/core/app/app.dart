import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/user/cart/presentation/bloc/cart_bloc.dart';
import '../../features/user/cart/presentation/bloc/cart_event.dart';
import '../../features/user/home/presentation/bloc/home_bloc.dart';
import '../../features/user/home/presentation/bloc/sub_category_bloc.dart';
import '../../features/user/home/presentation/bloc/product_bloc.dart';
import '../../features/user/home/presentation/bloc/search_product_bloc.dart';
import '../../features/splash/presentation/pages/app_launcher_page.dart';
import '../di/injection.dart';
import '../theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: false,
      builder: (_, __) {
        return MultiBlocProvider(
          providers: [
            BlocProvider<AuthBloc>(
              create: (_) => Injection.authBloc,
            ),
            BlocProvider<HomeBloc>(
              create: (_) => Injection.homeBloc,
            ),
            BlocProvider<SubCategoryBloc>(
              create: (_) => Injection.subCategoryBloc,
            ),
            BlocProvider<ProductBloc>(
              create: (_) => Injection.productBloc,
            ),
            BlocProvider<SearchProductBloc>(
              create: (_) => Injection.searchProductBloc,
            ),
            // 🚀 ضخ الـ CartBloc وتجهيزه فوراً بحدث تحميل السلة
            BlocProvider<CartBloc>(
              create: (_) => Injection.cartBloc..add(LoadCartEvent()),
            ),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'PetNest',
            theme: AppTheme.light,
            home: const AppLauncherPage(),
          ),
        );
      },
    );
  }
}