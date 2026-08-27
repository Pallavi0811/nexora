enum DemandLevel { high, medium, low }

class DemandPredictionItem {
  final String categoryName;
  final String seasonOrFestival;
  final DemandLevel demandLevel;
  final double growthPercentage;
  final String actionableTip;
  final List<String> recommendedProducts;

  const DemandPredictionItem({
    required this.categoryName,
    required this.seasonOrFestival,
    required this.demandLevel,
    required this.growthPercentage,
    required this.actionableTip,
    required this.recommendedProducts,
  });
}

class DemandPredictionModel {
  final String seasonName;
  final String forecastPeriod;
  final List<DemandPredictionItem> predictions;
  final String aiInsight;

  const DemandPredictionModel({
    required this.seasonName,
    required this.forecastPeriod,
    required this.predictions,
    required this.aiInsight,
  });
}
