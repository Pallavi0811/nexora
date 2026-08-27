class CostBreakdown {
  final double rawMaterial;
  final double labour;
  final double packaging;
  final double overhead;

  const CostBreakdown({
    required this.rawMaterial,
    required this.labour,
    required this.packaging,
    this.overhead = 10.0,
  });

  double get totalCost => rawMaterial + labour + packaging + overhead;
}

class PricingRecommendationModel {
  final CostBreakdown costBreakdown;
  final double recommendedPrice;
  final double minMarketPrice;
  final double maxMarketPrice;
  final double avgMarketPrice;
  final double expectedProfit;
  final double profitMargin;
  final double demandMultiplier; // e.g. 1.15 for festive season
  final int historicalMonthlySales;
  final String reasoning;
  final List<String> marketCompetitors;
  final String formulaExplanation;

  const PricingRecommendationModel({
    required this.costBreakdown,
    required this.recommendedPrice,
    required this.minMarketPrice,
    required this.maxMarketPrice,
    required this.avgMarketPrice,
    required this.expectedProfit,
    required this.profitMargin,
    this.demandMultiplier = 1.0,
    this.historicalMonthlySales = 38,
    required this.reasoning,
    required this.marketCompetitors,
    required this.formulaExplanation,
  });
}
