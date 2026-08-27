class VoiceCatalogueResultModel {
  final String originalTranscript;
  final String sourceLanguage;
  final String translatedHindi;
  final String translatedEnglish;
  final String productName;
  final String shortDescription;
  final String detailedDescription;
  final String category;
  final String material;
  final String size;
  final List<String> keyFeatures;
  final String usageInstructions;
  final List<String> seoKeywords;
  final List<String> tags;
  final double suggestedPrice;
  final double estimatedProductionCost;
  final String sampleImage;

  const VoiceCatalogueResultModel({
    required this.originalTranscript,
    required this.sourceLanguage,
    required this.translatedHindi,
    required this.translatedEnglish,
    required this.productName,
    required this.shortDescription,
    required this.detailedDescription,
    required this.category,
    required this.material,
    this.size = 'Standard',
    this.keyFeatures = const [],
    this.usageInstructions = 'Hand wash with cold water. Store in dry cloth bag.',
    this.seoKeywords = const [],
    this.tags = const [],
    required this.suggestedPrice,
    required this.estimatedProductionCost,
    required this.sampleImage,
  });

  VoiceCatalogueResultModel copyWith({
    String? originalTranscript,
    String? sourceLanguage,
    String? translatedHindi,
    String? translatedEnglish,
    String? productName,
    String? shortDescription,
    String? detailedDescription,
    String? category,
    String? material,
    String? size,
    List<String>? keyFeatures,
    String? usageInstructions,
    List<String>? seoKeywords,
    List<String>? tags,
    double? suggestedPrice,
    double? estimatedProductionCost,
    String? sampleImage,
  }) {
    return VoiceCatalogueResultModel(
      originalTranscript: originalTranscript ?? this.originalTranscript,
      sourceLanguage: sourceLanguage ?? this.sourceLanguage,
      translatedHindi: translatedHindi ?? this.translatedHindi,
      translatedEnglish: translatedEnglish ?? this.translatedEnglish,
      productName: productName ?? this.productName,
      shortDescription: shortDescription ?? this.shortDescription,
      detailedDescription: detailedDescription ?? this.detailedDescription,
      category: category ?? this.category,
      material: material ?? this.material,
      size: size ?? this.size,
      keyFeatures: keyFeatures ?? this.keyFeatures,
      usageInstructions: usageInstructions ?? this.usageInstructions,
      seoKeywords: seoKeywords ?? this.seoKeywords,
      tags: tags ?? this.tags,
      suggestedPrice: suggestedPrice ?? this.suggestedPrice,
      estimatedProductionCost: estimatedProductionCost ?? this.estimatedProductionCost,
      sampleImage: sampleImage ?? this.sampleImage,
    );
  }
}
