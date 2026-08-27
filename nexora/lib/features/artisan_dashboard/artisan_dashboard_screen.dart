import 'package:flutter/material.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/models/product_model.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/stat_card.dart';
import '../../core/widgets/section_header.dart';
import '../../shared/app_state.dart';

class ArtisanDashboardScreen extends StatelessWidget {
  const ArtisanDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppState();
    final lang = appState.selectedLanguage;
    final user = appState.currentUser;
    final myProducts = appState.myProducts;
    final bestSeller = myProducts.isNotEmpty ? myProducts.first : null;
    final recentOrders = appState.orders.take(3).toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.accent],
                ),
              ),
              child: const Center(
                child: Icon(Icons.person, color: Colors.white, size: 22),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.name,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    user.shopName ?? 'Artisan Studio',
                    style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.translate_rounded, color: AppColors.primary),
            tooltip: 'Change Language',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.language),
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined, color: AppColors.textPrimary),
                onPressed: () => Navigator.pushNamed(context, AppRoutes.notifications),
              ),
              if (appState.unreadNotificationCount > 0)
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.redAccent,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      appState.unreadNotificationCount.toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.profile),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Greeting
              Text(
                AppStrings.get('welcome_greeting', lang: lang),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textPrimary,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                AppStrings.get('welcome_subtitle', lang: lang),
                style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),

              // AI Flagship Copilot Banner Card
              InkWell(
                onTap: () => appState.setNavIndex(3),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF5E35B1), Color(0xFFC85A32)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF5E35B1).withOpacity(0.3),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.auto_awesome, color: Colors.white, size: 28),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  'AI ARTISAN COPILOT',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                SizedBox(width: 6),
                                Icon(Icons.verified, color: Colors.amberAccent, size: 14),
                              ],
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Your Virtual Business Manager • Tap to ask questions',
                              style: TextStyle(color: Colors.white70, fontSize: 11),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 16),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // 4 Summary Metrics Cards
              Row(
                children: [
                  Expanded(
                    child: StatCard(
                      title: AppStrings.get('total_products', lang: lang),
                      value: appState.totalProductsCount.toString(),
                      icon: Icons.inventory_2_rounded,
                      iconColor: AppColors.primary,
                      bgColor: AppColors.primaryLight,
                      onTap: () => appState.setNavIndex(1),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      title: AppStrings.get('total_sales', lang: lang),
                      value: ' Orders',
                      icon: Icons.shopping_bag_rounded,
                      iconColor: AppColors.secondary,
                      bgColor: AppColors.secondaryLight,
                      onTap: () => appState.setNavIndex(4),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: StatCard(
                      title: AppStrings.get('total_revenue', lang: lang),
                      value: Formatters.formatCurrency(appState.totalRevenue),
                      icon: Icons.payments_rounded,
                      iconColor: AppColors.accent,
                      bgColor: AppColors.accentLight,
                      subtitle: '+18% MoM',
                      onTap: () => Navigator.pushNamed(context, AppRoutes.analytics),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      title: AppStrings.get('total_profit', lang: lang),
                      value: Formatters.formatCurrency(appState.totalProfit),
                      icon: Icons.trending_up_rounded,
                      iconColor: AppColors.success,
                      bgColor: AppColors.successLight,
                      subtitle: '43.5% Margin',
                      onTap: () => Navigator.pushNamed(context, AppRoutes.pricing),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // AI Recommendation Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F7F2),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.success.withOpacity(0.3)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.insights_rounded, color: Colors.white, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppStrings.get('ai_recommendation', lang: lang),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                  color: AppColors.success,
                                ),
                              ),
                              const Text('Just now', style: TextStyle(fontSize: 10, color: AppColors.textMuted)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Your handmade bags are selling 25% better this month. Consider stocking 30 more units before Diwali.',
                            style: TextStyle(fontSize: 13, color: AppColors.textPrimary, height: 1.3),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // 8 Quick AI Action Cards Grid
              SectionHeader(
                title: AppStrings.get('quick_actions', lang: lang),
                subtitle: 'Essential AI tools to run your craft business',
              ),
              const SizedBox(height: 10),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 12,
                childAspectRatio: 0.78,
                children: [
                  _buildToolCard(
                    context: context,
                    icon: Icons.camera_alt_rounded,
                    label: 'Add Product',
                    marathi: 'वस्तू जोडा',
                    color: AppColors.primary,
                    onTap: () => appState.setNavIndex(2),
                  ),
                  _buildToolCard(
                    context: context,
                    icon: Icons.mic_rounded,
                    label: 'Voice Cat.',
                    marathi: 'आवाज कॅटलॉग',
                    color: Colors.deepOrange,
                    onTap: () => Navigator.pushNamed(context, AppRoutes.voiceCatalogue),
                  ),
                  _buildToolCard(
                    context: context,
                    icon: Icons.auto_fix_high_rounded,
                    label: 'AI Studio',
                    marathi: 'फोटो AI',
                    color: AppColors.aiPurple,
                    onTap: () => Navigator.pushNamed(context, AppRoutes.imageAiStudio),
                  ),
                  _buildToolCard(
                    context: context,
                    icon: Icons.price_check_rounded,
                    label: 'Smart Price',
                    marathi: 'योग्य किंमत',
                    color: Colors.teal,
                    onTap: () => Navigator.pushNamed(context, AppRoutes.pricing),
                  ),
                  _buildToolCard(
                    context: context,
                    icon: Icons.compare_arrows_rounded,
                    label: 'Compare',
                    marathi: 'बाजार तुलना',
                    color: Colors.indigo,
                    onTap: () => Navigator.pushNamed(context, AppRoutes.comparison),
                  ),
                  _buildToolCard(
                    context: context,
                    icon: Icons.bar_chart_rounded,
                    label: 'Analytics',
                    marathi: 'विक्री आकडे',
                    color: Colors.blueAccent,
                    onTap: () => Navigator.pushNamed(context, AppRoutes.analytics),
                  ),
                  _buildToolCard(
                    context: context,
                    icon: Icons.trending_up_rounded,
                    label: 'Demand',
                    marathi: 'मागणी अंदाज',
                    color: AppColors.accent,
                    onTap: () => Navigator.pushNamed(context, AppRoutes.demandPrediction),
                  ),
                  _buildToolCard(
                    context: context,
                    icon: Icons.campaign_rounded,
                    label: 'Marketing',
                    marathi: 'जाहिरात',
                    color: Colors.pink,
                    onTap: () => Navigator.pushNamed(context, AppRoutes.marketing),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Best Selling Product
              if (bestSeller != null) ...[
                SectionHeader(
                  title: AppStrings.get('best_selling', lang: lang),
                  actionText: 'View All',
                  onAction: () => appState.setNavIndex(1),
                ),
                const SizedBox(height: 8),
                _buildBestSellerCard(context, bestSeller),
              ],

              const SizedBox(height: 24),

              // Recent Orders
              SectionHeader(
                title: AppStrings.get('recent_orders', lang: lang),
                actionText: 'View Orders',
                onAction: () => appState.setNavIndex(4),
              ),
              const SizedBox(height: 8),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recentOrders.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final order = recentOrders[index];
                  return Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.cardBorder.withOpacity(0.6)),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            order.items.isNotEmpty ? order.items.first.productImage : '',
                            width: 48,
                            height: 48,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 48,
                              height: 48,
                              color: AppColors.primaryLight,
                              child: const Icon(Icons.shopping_bag, color: AppColors.primary),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                order.customerName,
                                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                              ),
                              Text(
                                ' item(s) • ',
                                style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            order.status.name.toUpperCase(),
                            style: const TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.w800),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToolCard({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String marathi,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.cardBorder.withOpacity(0.6)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.025),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              marathi,
              style: TextStyle(fontSize: 9, fontWeight: FontWeight.w500, color: color),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBestSellerCard(BuildContext context, ProductModel product) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, AppRoutes.productDetail, arguments: product.id),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.cardBorder.withOpacity(0.7)),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.network(
                product.images.isNotEmpty ? product.images.first : '',
                width: 84,
                height: 84,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 84,
                  height: 84,
                  color: AppColors.primaryLight,
                  child: const Icon(Icons.image, color: AppColors.primary),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.accentLight,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      '🔥 Top Performer (38 Sold)',
                      style: TextStyle(color: AppColors.warning, fontSize: 10, fontWeight: FontWeight.w800),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.name,
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        Formatters.formatCurrency(product.sellingPrice),
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.primary),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.successLight,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'Profit +',
                          style: const TextStyle(color: AppColors.success, fontSize: 11, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
