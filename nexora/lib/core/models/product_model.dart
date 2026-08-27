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
