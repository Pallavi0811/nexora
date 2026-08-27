class MonthlySalesPoint {
  final String month;
  final double salesAmount;
  final int orderCount;
  final double profit;

  const MonthlySalesPoint({
    required this.month,
    required this.salesAmount,
    required this.orderCount,
    required this.profit,
  });
}

class ProductSalesPoint {
  final String productName;
  final int unitsSold;
  final double revenue;
  final double profit;

  const ProductSalesPoint({
    required this.productName,
    required this.unitsSold,
    required this.revenue,
    required this.profit,
  });
}

class AnalyticsSummaryModel {
  final double totalRevenue;
  final double totalProfit;
  final int totalOrders;
  final int totalProductsSold;
  final String bestSellingProductName;
  final int bestSellingUnits;
  final String leastSellingProductName;
  final List<MonthlySalesPoint> monthlyTrend;
  final List<ProductSalesPoint> productPerformance;

  const AnalyticsSummaryModel({
    required this.totalRevenue,
    required this.totalProfit,
    required this.totalOrders,
    required this.totalProductsSold,
    required this.bestSellingProductName,
    required this.bestSellingUnits,
    required this.leastSellingProductName,
    required this.monthlyTrend,
    required this.productPerformance,
  });
}
