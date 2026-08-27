import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/product_model.dart';
import '../../core/services/demo_data_service.dart';
import '../../core/utils/formatters.dart';

class B2bMarketplaceScreen extends StatelessWidget {
  const B2bMarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = DemoDataService.products;

    return Scaffold(
      appBar: AppBar(
        title: const Text('B2B Wholesale & Bulk Hub'),
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: products.length,
          separatorBuilder: (_, __) => const SizedBox(height: 14),
          itemBuilder: (context, index) {
            final p = products[index];
            return Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      p.images.first,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(width: 80, height: 80, color: AppColors.primaryLight),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                        Text('Maker: ' + p.artisanName + ' • ' + p.artisanLocation, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppColors.secondaryLight,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text('MOQ: ' + p.minOrderQuantity.toString() + ' pcs', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.secondary)),
                            ),
                            const SizedBox(width: 8),
                            Text('Bulk: ' + Formatters.formatCurrency(p.bulkPrice > 0 ? p.bulkPrice : p.sellingPrice * 0.8) + '/pc', style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.primary, fontSize: 13)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Bulk inquiry sent to ' + p.artisanName)),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    ),
                    child: const Text('Inquire', style: TextStyle(fontSize: 11)),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
