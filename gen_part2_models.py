import os

base = r"C:\Users\LENOVO\.gemini\antigravity\scratch\nexora"

def save(rel, text):
    path = os.path.join(base, rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as f:
        f.write(text.strip() + "\n")
    print(f"Created: {rel}")

# 1. user_model.dart
save("lib/core/models/user_model.dart", """
enum UserRole { artisan, customer, b2bBuyer }

class UserModel {
  final String id;
  final String name;
  final String phone;
  final String location;
  final String language;
  final UserRole role;
  final String? shopName;
  final String? profilePhoto;
  final String? craftCategory;
  final double rating;
  final int totalProducts;

  const UserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.location,
    this.language = 'en',
    this.role = UserRole.artisan,
    this.shopName,
    this.profilePhoto,
    this.craftCategory,
    this.rating = 4.8,
    this.totalProducts = 0,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      location: json['location'] as String,
      language: json['language'] as String? ?? 'en',
      role: UserRole.values.firstWhere(
        (e) => e.name == json['role'],
        orElse: () => UserRole.artisan,
      ),
      shopName: json['shopName'] as String?,
      profilePhoto: json['profilePhoto'] as String?,
      craftCategory: json['craftCategory'] as String?,
      rating: (json['rating'] as num?)?.toDouble() ?? 4.8,
      totalProducts: json['totalProducts'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'phone': phone,
    'location': location,
    'language': language,
    'role': role.name,
    'shopName': shopName,
    'profilePhoto': profilePhoto,
    'craftCategory': craftCategory,
    'rating': rating,
    'totalProducts': totalProducts,
  };
}
""")

# 2. product_model.dart
save("lib/core/models/product_model.dart", """
class ProductModel {
  final String id;
  final String artisanId;
  final String artisanName;
  final String artisanLocation;
  final String name;
  final String description;
  final String category;
  final String material;
  final String size;
  final List<String> images;
  final double productionCost;
  final double rawMaterialCost;
  final double labourCost;
  final double packagingCost;
  final double sellingPrice;
  final double marketAvgPrice;
  final int quantity;
  final int minOrderQuantity;
  final double bulkPrice;
  final double rating;
  final int reviewsCount;
  final List<String> tags;
  final List<String> keywords;
  final bool isPublished;
  final bool isFeatured;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ProductModel({
    required this.id,
    required this.artisanId,
    required this.artisanName,
    this.artisanLocation = 'Maharashtra, India',
    required this.name,
    required this.description,
    required this.category,
    required this.material,
    this.size = 'Standard',
    required this.images,
    required this.productionCost,
    this.rawMaterialCost = 0.0,
    this.labourCost = 0.0,
    this.packagingCost = 0.0,
    required this.sellingPrice,
    this.marketAvgPrice = 0.0,
    required this.quantity,
    this.minOrderQuantity = 1,
    this.bulkPrice = 0.0,
    this.rating = 4.8,
    this.reviewsCount = 12,
    this.tags = const [],
    this.keywords = const [],
    this.isPublished = true,
    this.isFeatured = false,
    required this.createdAt,
    required this.updatedAt,
  });

  double get expectedProfit => sellingPrice - productionCost;
  double get profitMargin => sellingPrice > 0 ? ((sellingPrice - productionCost) / sellingPrice) * 100 : 0.0;

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      artisanId: json['artisanId'] as String,
      artisanName: json['artisanName'] as String? ?? 'Artisan',
      artisanLocation: json['artisanLocation'] as String? ?? 'India',
      name: json['name'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      material: json['material'] as String,
      size: json['size'] as String? ?? 'Standard',
      images: (json['images'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      productionCost: (json['productionCost'] as num).toDouble(),
      rawMaterialCost: (json['rawMaterialCost'] as num?)?.toDouble() ?? 0.0,
      labourCost: (json['labourCost'] as num?)?.toDouble() ?? 0.0,
      packagingCost: (json['packagingCost'] as num?)?.toDouble() ?? 0.0,
      sellingPrice: (json['sellingPrice'] as num).toDouble(),
      marketAvgPrice: (json['marketAvgPrice'] as num?)?.toDouble() ?? 0.0,
      quantity: json['quantity'] as int,
      minOrderQuantity: json['minOrderQuantity'] as int? ?? 1,
      bulkPrice: (json['bulkPrice'] as num?)?.toDouble() ?? 0.0,
      rating: (json['rating'] as num?)?.toDouble() ?? 4.8,
      reviewsCount: json['reviewsCount'] as int? ?? 0,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      keywords: (json['keywords'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      isPublished: json['isPublished'] as bool? ?? true,
      isFeatured: json['isFeatured'] as bool? ?? false,
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updatedAt']?.toString() ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'artisanId': artisanId,
    'artisanName': artisanName,
    'artisanLocation': artisanLocation,
    'name': name,
    'description': description,
    'category': category,
    'material': material,
    'size': size,
    'images': images,
    'productionCost': productionCost,
    'rawMaterialCost': rawMaterialCost,
    'labourCost': labourCost,
    'packagingCost': packagingCost,
    'sellingPrice': sellingPrice,
    'marketAvgPrice': marketAvgPrice,
    'quantity': quantity,
    'minOrderQuantity': minOrderQuantity,
    'bulkPrice': bulkPrice,
    'rating': rating,
    'reviewsCount': reviewsCount,
    'tags': tags,
    'keywords': keywords,
    'isPublished': isPublished,
    'isFeatured': isFeatured,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  ProductModel copyWith({
    String? id,
    String? artisanId,
    String? artisanName,
    String? artisanLocation,
    String? name,
    String? description,
    String? category,
    String? material,
    String? size,
    List<String>? images,
    double? productionCost,
    double? rawMaterialCost,
    double? labourCost,
    double? packagingCost,
    double? sellingPrice,
    double? marketAvgPrice,
    int? quantity,
    int? minOrderQuantity,
    double? bulkPrice,
    double? rating,
    int? reviewsCount,
    List<String>? tags,
    List<String>? keywords,
    bool? isPublished,
    bool? isFeatured,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      artisanId: artisanId ?? this.artisanId,
      artisanName: artisanName ?? this.artisanName,
      artisanLocation: artisanLocation ?? this.artisanLocation,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      material: material ?? this.material,
      size: size ?? this.size,
      images: images ?? this.images,
      productionCost: productionCost ?? this.productionCost,
      rawMaterialCost: rawMaterialCost ?? this.rawMaterialCost,
      labourCost: labourCost ?? this.labourCost,
      packagingCost: packagingCost ?? this.packagingCost,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      marketAvgPrice: marketAvgPrice ?? this.marketAvgPrice,
      quantity: quantity ?? this.quantity,
      minOrderQuantity: minOrderQuantity ?? this.minOrderQuantity,
      bulkPrice: bulkPrice ?? this.bulkPrice,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      tags: tags ?? this.tags,
      keywords: keywords ?? this.keywords,
      isPublished: isPublished ?? this.isPublished,
      isFeatured: isFeatured ?? this.isFeatured,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
""")

# 3. order_model.dart
save("lib/core/models/order_model.dart", """
enum OrderStatus {
  newOrder,
  accepted,
  processing,
  shipped,
  delivered,
  cancelled
}

class OrderItemModel {
  final String productId;
  final String productName;
  final String productImage;
  final double unitPrice;
  final int quantity;
  final double total;

  const OrderItemModel({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.unitPrice,
    required this.quantity,
    required this.total,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      productImage: json['productImage'] as String,
      unitPrice: (json['unitPrice'] as num).toDouble(),
      quantity: json['quantity'] as int,
      total: (json['total'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'productName': productName,
    'productImage': productImage,
    'unitPrice': unitPrice,
    'quantity': quantity,
    'total': total,
  };
}

class OrderModel {
  final String id;
  final String customerName;
  final String customerPhone;
  final String deliveryAddress;
  final List<OrderItemModel> items;
  final double totalAmount;
  final double totalProfit;
  final OrderStatus status;
  final String paymentMethod;
  final DateTime orderDate;
  final DateTime? deliveryDate;

  const OrderModel({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.deliveryAddress,
    required this.items,
    required this.totalAmount,
    required this.totalProfit,
    required this.status,
    this.paymentMethod = 'UPI / Cash on Delivery',
    required this.orderDate,
    this.deliveryDate,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as String,
      customerName: json['customerName'] as String,
      customerPhone: json['customerPhone'] as String,
      deliveryAddress: json['deliveryAddress'] as String,
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalAmount: (json['totalAmount'] as num).toDouble(),
      totalProfit: (json['totalProfit'] as num).toDouble(),
      status: OrderStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => OrderStatus.newOrder,
      ),
      paymentMethod: json['paymentMethod'] as String? ?? 'UPI',
      orderDate: DateTime.tryParse(json['orderDate']?.toString() ?? '') ?? DateTime.now(),
      deliveryDate: json['deliveryDate'] != null
          ? DateTime.tryParse(json['deliveryDate'].toString())
          : null,
    );
  }

  OrderModel copyWith({
    String? id,
    String? customerName,
    String? customerPhone,
    String? deliveryAddress,
    List<OrderItemModel>? items,
    double? totalAmount,
    double? totalProfit,
    OrderStatus? status,
    String? paymentMethod,
    DateTime? orderDate,
    DateTime? deliveryDate,
  }) {
    return OrderModel(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      totalProfit: totalProfit ?? this.totalProfit,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      orderDate: orderDate ?? this.orderDate,
      deliveryDate: deliveryDate ?? this.deliveryDate,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'customerName': customerName,
    'customerPhone': customerPhone,
    'deliveryAddress': deliveryAddress,
    'items': items.map((e) => e.toJson()).toList(),
    'totalAmount': totalAmount,
    'totalProfit': totalProfit,
    'status': status.name,
    'paymentMethod': paymentMethod,
    'orderDate': orderDate.toIso8601String(),
    'deliveryDate': deliveryDate?.toIso8601String(),
  };
}
""")

# 4. chat_message_model.dart
save("lib/core/models/chat_message_model.dart", """
import '../utils/intent_detector.dart';

class CopilotAction {
  final String label;
  final String route;
  final Map<String, dynamic>? arguments;

  const CopilotAction({
    required this.label,
    required this.route,
    this.arguments,
  });
}

class ChatMessageModel {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final CopilotIntent? detectedIntent;
  final String? detectedLanguage;
  final List<CopilotAction>? actions;
  final Map<String, dynamic>? structuredData;
  final bool isAudio;

  const ChatMessageModel({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.detectedIntent,
    this.detectedLanguage,
    this.actions,
    this.structuredData,
    this.isAudio = false,
  });
}
""")

# 5. pricing_recommendation_model.dart
save("lib/core/models/pricing_recommendation_model.dart", """
class PricingRecommendationModel {
  final double productionCost;
  final double rawMaterialCost;
  final double labourCost;
  final double packagingCost;
  final double recommendedPrice;
  final double minMarketPrice;
  final double maxMarketPrice;
  final double avgMarketPrice;
  final double expectedProfit;
  final double profitMargin;
  final String reasoning;
  final List<String> marketCompetitors;

  const PricingRecommendationModel({
    required this.productionCost,
    required this.rawMaterialCost,
    required this.labourCost,
    required this.packagingCost,
    required this.recommendedPrice,
    required this.minMarketPrice,
    required this.maxMarketPrice,
    required this.avgMarketPrice,
    required this.expectedProfit,
    required this.profitMargin,
    required this.reasoning,
    required this.marketCompetitors,
  });
}
""")

# 6. demand_prediction_model.dart
save("lib/core/models/demand_prediction_model.dart", """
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
""")

# 7. analytics_model.dart
save("lib/core/models/analytics_model.dart", """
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
""")

# 8. marketing_model.dart
save("lib/core/models/marketing_model.dart", """
class MarketingSuggestionModel {
  final String productId;
  final String productName;
  final String targetAudience;
  final String whatsappMessage;
  final String instagramCaption;
  final String hindiPromo;
  final String marathiPromo;
  final List<String> hashtags;
  final String festivalCampaignIdea;
  final String b2bSalesPitch;

  const MarketingSuggestionModel({
    required this.productId,
    required this.productName,
    required this.targetAudience,
    required this.whatsappMessage,
    required this.instagramCaption,
    required this.hindiPromo,
    required this.marathiPromo,
    required this.hashtags,
    required this.festivalCampaignIdea,
    required this.b2bSalesPitch,
  });
}
""")

# 9. comparison_model.dart
save("lib/core/models/comparison_model.dart", """
class CompetitorProduct {
  final String title;
  final String seller;
  final double price;
  final double rating;
  final String material;
  final String deliveryTime;
  final String image;

  const CompetitorProduct({
    required this.title,
    required this.seller,
    required this.price,
    required this.rating,
    required this.material,
    required this.deliveryTime,
    required this.image,
  });
}

class ProductComparisonModel {
  final String artisanProductName;
  final double artisanPrice;
  final String artisanMaterial;
  final double artisanRating;
  final List<CompetitorProduct> competitors;
  final String aiVerdict;
  final double suggestedPrice;

  const ProductComparisonModel({
    required this.artisanProductName,
    required this.artisanPrice,
    required this.artisanMaterial,
    required this.artisanRating,
    required this.competitors,
    required this.aiVerdict,
    required this.suggestedPrice,
  });
}
""")

# 10. notification_model.dart
save("lib/core/models/notification_model.dart", """
enum NotificationType { order, priceAlert, demandSurge, marketing, copilot }

class NotificationModel {
  final String id;
  final String title;
  final String message;
  final DateTime timestamp;
  final NotificationType type;
  final bool isRead;
  final String? targetRoute;

  const NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.type,
    this.isRead = false,
    this.targetRoute,
  });

  NotificationModel copyWith({bool? isRead}) {
    return NotificationModel(
      id: id,
      title: title,
      message: message,
      timestamp: timestamp,
      type: type,
      isRead: isRead ?? this.isRead,
      targetRoute: targetRoute,
    );
  }
}
""")

# 11. image_ai_model.dart
save("lib/core/models/image_ai_model.dart", """
enum ImageAiStep { original, backgroundRemoved, studioEnhanced, formattedCrop }

class ImageAiResult {
  final String originalImageUrl;
  final String backgroundRemovedUrl;
  final String enhancedImageUrl;
  final String studioShadowUrl;
  final double brightness;
  final double contrast;
  final String aspectRatio;
  final bool isProcessed;

  const ImageAiResult({
    required this.originalImageUrl,
    required this.backgroundRemovedUrl,
    required this.enhancedImageUrl,
    required this.studioShadowUrl,
    this.brightness = 1.0,
    this.contrast = 1.0,
    this.aspectRatio = '1:1',
    this.isProcessed = false,
  });

  ImageAiResult copyWith({
    String? originalImageUrl,
    String? backgroundRemovedUrl,
    String? enhancedImageUrl,
    String? studioShadowUrl,
    double? brightness,
    double? contrast,
    String? aspectRatio,
    bool? isProcessed,
  }) {
    return ImageAiResult(
      originalImageUrl: originalImageUrl ?? this.originalImageUrl,
      backgroundRemovedUrl: backgroundRemovedUrl ?? this.backgroundRemovedUrl,
      enhancedImageUrl: enhancedImageUrl ?? this.enhancedImageUrl,
      studioShadowUrl: studioShadowUrl ?? this.studioShadowUrl,
      brightness: brightness ?? this.brightness,
      contrast: contrast ?? this.contrast,
      aspectRatio: aspectRatio ?? this.aspectRatio,
      isProcessed: isProcessed ?? this.isProcessed,
    );
  }
}
""")

print("All 11 Data Models created successfully.")
