import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';

class HomeBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap; // أضفنا هذا السطر لاستقبال الضغطة

  const HomeBottomNavBar({
    super.key,
    required this.currentIndex,
    this.onTap, // مررناه هنا في الـ constructor
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap, // قمنا بربط التنقل هنا
      backgroundColor: AppColors.surfaceContainerLowest,
      indicatorColor: AppColors.primary.withValues(alpha: .15),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: "الرئيسية",
        ),
        NavigationDestination(
          icon: Icon(Icons.shopping_cart_outlined),
          selectedIcon: Icon(Icons.shopping_cart),
          label: "السلة",
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: "حسابي",
        ),
      ],
    );
  }
}