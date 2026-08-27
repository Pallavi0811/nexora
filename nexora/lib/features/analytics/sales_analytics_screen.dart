import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/analytics_model.dart';
import '../../core/services/demo_data_service.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/stat_card.dart';
import '../../core/widgets/ai_badge.dart';

class SalesAnalyticsScreen extends StatelessWidget {
  const SalesAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final summary = DemoDataService.analyticsSummary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sales Analytics & Insights'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Business Performance', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                  AiBadge(label: 'Real-time Analytics'),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: StatCard(
                      title: 'Total Revenue',
                      value: Formatters.formatCurrency(summary.totalRevenue),
                      icon: Icons.payments_rounded,
                      iconColor: AppColors.primary,
                      bgColor: AppColors.primaryLight,
                      subtitle: '+22% MoM',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      title: 'Net Profit',
                      value: Formatters.formatCurrency(summary.totalProfit),
                      icon: Icons.trending_up_rounded,
                      iconColor: AppColors.success,
                      bgColor: AppColors.successLight,
                      subtitle: '43.5% Margin',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Monthly Sales Trend (₹)', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: summary.monthlyTrend.map((point) {
                        const maxVal = 20000.0;
                        final barHeight = (point.salesAmount / maxVal) * 120;
                        return Column(
                          children: [
                            Text(
                              Formatters.formatCurrency(point.salesAmount),
                              style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.primary),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              width: 32,
                              height: barHeight,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [AppColors.primary, AppColors.accent],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(point.month, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
                          ],
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text('Product Performance Breakdown', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              ...summary.productPerformance.map((prod) => Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(prod.productName, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
                            Text(' Units Sold', style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(Formatters.formatCurrency(prod.revenue), style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14, color: AppColors.primary)),
                            Text('Profit +', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.success)),
                          ],
                        ),
                      ],
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
