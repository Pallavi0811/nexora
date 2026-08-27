import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/pricing_recommendation_model.dart';
import '../../core/services/pricing_service.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/ai_badge.dart';

class SmartPricingScreen extends StatefulWidget {
  const SmartPricingScreen({super.key});

  @override
  State<SmartPricingScreen> createState() => _SmartPricingScreenState();
}

class _SmartPricingScreenState extends State<SmartPricingScreen> {
  double _rawCost = 110.0;
  double _labourCost = 80.0;
  double _packagingCost = 30.0;
  final double _overheadCost = 10.0;
  bool _isFestiveSeason = true;
  String _selectedCategory = 'Bags & Accessories';

  late PricingRecommendationModel _pricing;
  late double _customSellingPrice;

  @override
  void initState() {
    super.initState();
    _recalculate();
    _customSellingPrice = _pricing.recommendedPrice;
  }

  void _recalculate() {
    final res = PricingService.calculateSmartPrice(
      rawMaterialCost: _rawCost,
      labourCost: _labourCost,
      packagingCost: _packagingCost,
      overheadCost: _overheadCost,
      category: _selectedCategory,
      isFestiveSeason: _isFestiveSeason,
    );
    setState(() {
      _pricing = res;
      _customSellingPrice = res.recommendedPrice;
    });
  }

  @override
  Widget build(BuildContext context) {
    final totalCost = _rawCost + _labourCost + _packagingCost + _overheadCost;
    final customProfit = _customSellingPrice - totalCost;
    final customMargin = _customSellingPrice > 0 ? (customProfit / _customSellingPrice) * 100 : 0.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Pricing & Profit Engine'),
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
                  Text(
                    'AI Dynamic Pricing Model',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.textPrimary),
                  ),
                  AiBadge(label: 'Scikit-Learn ML'),
                ],
              ),
              const SizedBox(height: 4),
              const Text(
                'Considers production cost, market benchmarks, historical sales velocity, and seasonal demand elasticity.',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 18),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Product Category:', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                        DropdownButton<String>(
                          value: _selectedCategory,
                          underline: const SizedBox(),
                          items: [
                            'Bags & Accessories',
                            'Textiles & Sarees',
                            'Home Decor & Pottery',
                            'Wooden Handicrafts',
                          ].map((c) => DropdownMenuItem(value: c, child: Text(c, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)))).toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedCategory = val);
                              if (val.contains('Saree')) {
                                _rawCost = 3800.0;
                                _labourCost = 2400.0;
                                _packagingCost = 300.0;
                              } else if (val.contains('Pottery')) {
                                _rawCost = 40.0;
                                _labourCost = 60.0;
                                _packagingCost = 20.0;
                              } else {
                                _rawCost = 110.0;
                                _labourCost = 80.0;
                                _packagingCost = 30.0;
                              }
                              _recalculate();
                            }
                          },
                        ),
                      ],
                    ),
                    const Divider(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.wb_sunny_rounded, color: AppColors.warning, size: 18),
                            const SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Festive Season Surge', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                                Text(_isFestiveSeason ? 'Diwali Demand Multiplier: +15%' : 'Standard Market Demand', style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                              ],
                            ),
                          ],
                        ),
                        Switch.adaptive(
                          value: _isFestiveSeason,
                          activeColor: AppColors.primary,
                          onChanged: (val) {
                            setState(() => _isFestiveSeason = val);
                            _recalculate();
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('1. Production Cost Breakdown', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                        Text('Total: ' + Formatters.formatCurrency(totalCost), style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.primary, fontSize: 15)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildCostSlider('Raw Material (कच्चा माल)', _rawCost, 0, _selectedCategory.contains('Saree') ? 8000 : 800, (v) {
                      setState(() => _rawCost = v);
                      _recalculate();
                    }),
                    _buildCostSlider('Labour & Time (मजुरी व वेळ)', _labourCost, 0, _selectedCategory.contains('Saree') ? 5000 : 500, (v) {
                      setState(() => _labourCost = v);
                      _recalculate();
                    }),
                    _buildCostSlider('Packaging (पॅकेजिंग)', _packagingCost, 0, 500, (v) {
                      setState(() => _packagingCost = v);
                      _recalculate();
                    }),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFEFDF9), Color(0xFFF9F3EA)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.08),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('2. AI Recommended Selling Price', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.primaryDark)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(6)),
                          child: const Text('ML Optimized', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          Formatters.formatCurrency(_pricing.recommendedPrice),
                          style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w900, color: AppColors.primary),
                        ),
                        const SizedBox(width: 12),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            'Market Range: ' + Formatters.formatCurrency(_pricing.minMarketPrice) + ' - ' + Formatters.formatCurrency(_pricing.maxMarketPrice),
                            style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.successLight,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            'Expected Profit: +' + Formatters.formatCurrency(_pricing.expectedProfit),
                            style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.w800, fontSize: 13),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.accentLight,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            'Profit Margin: ' + _pricing.profitMargin.toStringAsFixed(1) + '%',
                            style: const TextStyle(color: AppColors.warning, fontWeight: FontWeight.w800, fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Text(
                      _pricing.reasoning,
                      style: const TextStyle(fontSize: 13, color: AppColors.textPrimary, height: 1.4),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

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
                    const Text('3. Interactive Seller Profit Simulator', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                    const SizedBox(height: 4),
                    const Text('Drag slider to test custom prices and see real-time profit impact:', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                    const SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Custom Price:', style: TextStyle(fontWeight: FontWeight.w700)),
                        Text(Formatters.formatCurrency(_customSellingPrice), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.primary)),
                      ],
                    ),
                    Slider(
                      value: _customSellingPrice.clamp(totalCost, _pricing.maxMarketPrice * 1.3),
                      min: totalCost,
                      max: (_pricing.maxMarketPrice * 1.3).clamp(totalCost + 100, 30000.0),
                      divisions: 50,
                      activeColor: AppColors.primary,
                      onChanged: (val) {
                        setState(() => _customSellingPrice = (val / 10).round() * 10.0);
                      },
                    ),

                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: customMargin >= 30 ? AppColors.successLight : (customMargin >= 15 ? AppColors.accentLight : AppColors.errorLight),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                customMargin >= 30 ? '🟢 Highly Profitable Margin' : (customMargin >= 15 ? '🟡 Moderate Margin' : '🔴 Low Margin Warning'),
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 12,
                                  color: customMargin >= 30 ? AppColors.success : (customMargin >= 15 ? AppColors.warning : AppColors.error),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Net Profit: +' + Formatters.formatCurrency(customProfit),
                                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900),
                              ),
                            ],
                          ),
                          Text(
                            customMargin.toStringAsFixed(1) + '%',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: customMargin >= 30 ? AppColors.success : (customMargin >= 15 ? AppColors.warning : AppColors.error),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F8FA),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.functions_rounded, color: AppColors.secondary, size: 18),
                        SizedBox(width: 8),
                        Text('Transparent Mathematical Breakdown', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppColors.secondary)),
                      ],
                    ),
                    const Divider(height: 16),
                    Text(
                      _pricing.formulaExplanation,
                      style: const TextStyle(fontSize: 12, color: AppColors.textPrimary, height: 1.5, fontFamily: 'monospace'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.infoLight,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.info.withOpacity(0.3)),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline, color: AppColors.info, size: 18),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Disclaimer: AI price recommendations are estimates generated using machine learning market data. Predictions are not guaranteed and should be reviewed by the artisan before finalizing sales.',
                        style: TextStyle(color: AppColors.info, fontSize: 11, fontWeight: FontWeight.w500, height: 1.35),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCostSlider(String label, double value, double min, double max, ValueChanged<double> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
              Text(Formatters.formatCurrency(value), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
            ],
          ),
          Slider(
            value: value.clamp(min, max),
            min: min,
            max: max,
            activeColor: AppColors.primary,
            onChanged: (v) => onChanged((v / 5).round() * 5.0),
          ),
        ],
      ),
    );
  }
}
