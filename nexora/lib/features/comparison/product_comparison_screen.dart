import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/comparison_model.dart';
import '../../core/services/comparison_service.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/ai_badge.dart';

class ProductComparisonScreen extends StatefulWidget {
  const ProductComparisonScreen({super.key});

  @override
  State<ProductComparisonScreen> createState() => _ProductComparisonScreenState();
}

class _ProductComparisonScreenState extends State<ProductComparisonScreen> {
  String _selectedProduct = 'Cotton Tote Bag';
  ProductComparisonModel? _comparison;
  bool _isLoading = true;

  final List<String> _products = [
    'Cotton Tote Bag',
    'Paithani Silk Saree',
  ];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    setState(() => _isLoading = true);
    final data = await ComparisonService.getComparisonForProduct(_selectedProduct);
    if (mounted) {
      setState(() {
        _comparison = data;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Market Comparison'),
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
            : SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Select Your Product:', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
                        Row(
                          children: _products.map((p) {
                            final isSel = _selectedProduct == p;
                            return Padding(
                              padding: const EdgeInsets.only(left: 6),
                              child: ChoiceChip(
                                label: Text(p),
                                selected: isSel,
                                onSelected: (_) {
                                  setState(() => _selectedProduct = p);
                                  _loadData();
                                },
                                selectedColor: AppColors.primary,
                                labelStyle: TextStyle(
                                  color: isSel ? Colors.white : AppColors.textPrimary,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 11,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    const Text('Direct Feature & Quality Comparison', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 10),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.cardBorder),
                      ),
                      child: Column(
                        children: [
                          _buildRow('Attribute', 'Your Artisan Craft', 'Commercial E-Com A', isHeader: true),
                          const Divider(height: 1),
                          _buildRow('Selling Price', Formatters.formatCurrency(_comparison!.artisanPrice), Formatters.formatCurrency(_comparison!.competitors.first.price)),
                          const Divider(height: 1),
                          _buildRow('Material', _comparison!.artisanMaterial, _comparison!.competitors.first.material),
                          const Divider(height: 1),
                          _buildRow('Crafting Method', _comparison!.artisanCraftType, _comparison!.competitors.first.craftType),
                          const Divider(height: 1),
                          _buildRow('Customer Rating', ' ★ (Artisan)', ' ★ (Commercial)'),
                          const Divider(height: 1),
                          _buildRow('Estimated Profit', '+' + Formatters.formatCurrency(_comparison!.artisanProfit), 'High Retail Markup'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 22),

                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFF2F7F2), Color(0xFFE8F5E9)],
                        ),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.success.withOpacity(0.4)),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.success.withOpacity(0.08),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.verified_rounded, color: AppColors.success, size: 20),
                                  SizedBox(width: 8),
                                  Text('AI Market Value Analysis', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.success, fontSize: 14)),
                                ],
                              ),
                              AiBadge(label: 'Value vs Price'),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            _comparison!.aiVerdict,
                            style: const TextStyle(fontSize: 13, color: AppColors.textPrimary, height: 1.45),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.tips_and_updates, color: AppColors.accent, size: 16),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    _comparison!.pricingAdvice,
                                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.primaryDark),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    const Text('Competitor Product Profiles', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 10),

                    ..._comparison!.competitors.map((comp) => Container(
                          margin: const EdgeInsets.only(bottom: 12),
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
                                  comp.image,
                                  width: 70,
                                  height: 70,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(width: 70, height: 70, color: AppColors.primaryLight),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(comp.title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
                                    Text(comp.seller, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Text(Formatters.formatCurrency(comp.price), style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.primary, fontSize: 14)),
                                        const SizedBox(width: 8),
                                        Text(' ★', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.accent)),
                                      ],
                                    ),
                                  ],
                                ),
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

  Widget _buildRow(String title, String val1, String val2, {bool isHeader = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              title,
              style: TextStyle(
                fontWeight: isHeader ? FontWeight.w900 : FontWeight.w600,
                fontSize: 11,
                color: isHeader ? AppColors.textPrimary : AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              val1,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 11,
                color: isHeader ? AppColors.primary : AppColors.primaryDark,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              val2,
              style: TextStyle(
                fontWeight: isHeader ? FontWeight.w800 : FontWeight.w500,
                fontSize: 11,
                color: isHeader ? AppColors.textPrimary : AppColors.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
