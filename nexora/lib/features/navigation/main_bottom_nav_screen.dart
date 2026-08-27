import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../shared/app_state.dart';
import '../artisan_dashboard/artisan_dashboard_screen.dart';
import '../products/catalogue_screen.dart';
import '../products/add_product_screen.dart';
import '../ai_copilot/ai_copilot_screen.dart';
import '../orders/orders_screen.dart';

class MainBottomNavScreen extends StatefulWidget {
  const MainBottomNavScreen({super.key});

  @override
  State<MainBottomNavScreen> createState() => _MainBottomNavScreenState();
}

class _MainBottomNavScreenState extends State<MainBottomNavScreen> {
  final List<Widget> _screens = const [
    ArtisanDashboardScreen(),
    CatalogueScreen(),
    AddProductScreen(),
    AiCopilotScreen(),
    OrdersScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final appState = AppState();
    final lang = appState.selectedLanguage;

    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        final currentIndex = appState.currentNavIndex;

        return Scaffold(
          body: IndexedStack(
            index: currentIndex,
            children: _screens,
          ),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 16,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: BottomNavigationBar(
              currentIndex: currentIndex,
              onTap: (index) => appState.setNavIndex(index),
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white,
              selectedItemColor: AppColors.primary,
              unselectedItemColor: AppColors.textMuted,
              selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 11),
              unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 11),
              items: [
                BottomNavigationBarItem(
                  icon: const Icon(Icons.home_rounded),
                  activeIcon: const Icon(Icons.home_rounded, color: AppColors.primary),
                  label: AppStrings.get('nav_home', lang: lang),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.inventory_2_outlined),
                  activeIcon: const Icon(Icons.inventory_2_rounded, color: AppColors.primary),
                  label: AppStrings.get('nav_catalogue', lang: lang),
                ),
                BottomNavigationBarItem(
                  icon: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 22),
                  ),
                  label: AppStrings.get('nav_add_product', lang: lang),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.auto_awesome_outlined),
                  activeIcon: const Icon(Icons.auto_awesome, color: AppColors.aiPurple),
                  label: AppStrings.get('nav_copilot', lang: lang),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.shopping_bag_outlined),
                  activeIcon: const Icon(Icons.shopping_bag_rounded, color: AppColors.primary),
                  label: AppStrings.get('nav_orders', lang: lang),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
