class CompetitorProduct {
  final String id;
  final String title;
  final String seller;
  final double price;
  final double rating;
  final String material;
  final String craftType; // Handmade vs Machine-made
  final String deliveryTime;
  final String image;
  final List<String> highlights;

  const CompetitorProduct({
    required this.id,
    required this.title,
    required this.seller,
    required this.price,
    required this.rating,
    required this.material,
    required this.craftType,
    required this.deliveryTime,
    required this.image,
    required this.highlights,
  });
}

class ProductComparisonModel {
  final String artisanProductName;
  final double artisanPrice;
  final String artisanMaterial;
  final double artisanRating;
  final String artisanCraftType;
  final double artisanProfit;
  final List<CompetitorProduct> competitors;
  final String aiVerdict;
  final String pricingAdvice;

  const ProductComparisonModel({
    required this.artisanProductName,
    required this.artisanPrice,
    required this.artisanMaterial,
    required this.artisanRating,
    this.artisanCraftType = '100% Handcrafted (Authentic)',
    required this.artisanProfit,
    required this.competitors,
    required this.aiVerdict,
    required this.pricingAdvice,
  });
}
