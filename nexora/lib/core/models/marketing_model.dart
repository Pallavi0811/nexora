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
