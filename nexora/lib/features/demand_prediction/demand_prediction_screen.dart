import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/demand_prediction_model.dart';
import '../../core/services/demo_data_service.dart';
import '../../core/widgets/ai_badge.dart';

class DemandPredictionScreen extends StatelessWidget {
  const DemandPredictionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final forecast = DemoDataService.demandForecast;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Festive Demand Forecast'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFF3E0), Color(0xFFFFE0B2)],
                  ),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.warning.withOpacity(0.4)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.wb_sunny_rounded, color: AppColors.warning, size: 28),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(forecast.seasonName, style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.warning, fontSize: 14)),
                          Text(forecast.forecastPeriod, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                        ],
                      ),
                    ),
                    const AiBadge(label: 'Scikit-learn ML'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                forecast.aiInsight,
                style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.4),
              ),
              const SizedBox(height: 20),

              const Text('Category Demand Breakdown', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),

              ...forecast.predictions.map((item) => Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.cardBorder),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(item.categoryName, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: item.demandLevel == DemandLevel.high ? Colors.redAccent.withOpacity(0.15) : AppColors.accentLight,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                item.demandLevel == DemandLevel.high ? '🔴 HIGH (+' + item.growthPercentage.toStringAsFixed(0) + '%)' : '🟡 MEDIUM',
                                style: TextStyle(
                                  color: item.demandLevel == DemandLevel.high ? Colors.redAccent : AppColors.warning,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(item.seasonOrFestival, style: const TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        Text('💡 ' + item.actionableTip, style: const TextStyle(fontSize: 13, color: AppColors.textPrimary, height: 1.35)),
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
