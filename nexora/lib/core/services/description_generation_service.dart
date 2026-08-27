import '../models/voice_catalogue_result_model.dart';
import 'translation_service.dart';

abstract class IDescriptionGenerationService {
  Future<VoiceCatalogueResultModel> generateProductDescription({
    required String transcript,
    required String language,
    String tone = 'Authentic & Artisanal',
  });
}

class DescriptionGenerationService implements IDescriptionGenerationService {
  final String llmApiUrl;
  final bool useRemoteServer;

  DescriptionGenerationService({
    this.llmApiUrl = 'http://localhost:8000/api/ai/generate-description',
    this.useRemoteServer = false,
  });

  @override
  Future<VoiceCatalogueResultModel> generateProductDescription({
    required String transcript,
    required String language,
    String tone = 'Authentic & Artisanal',
  }) async {
    // Simulates LLM structured attribute extraction & SEO copywriting
    await Future.delayed(const Duration(milliseconds: 1200));

    final trans = await TranslationService.translateAll(transcript, language);
    final lower = transcript.toLowerCase();

    if (lower.contains('पैठणी') || lower.contains('साडी') || lower.contains('साड़ी') || lower.contains('saree')) {
      return VoiceCatalogueResultModel(
        originalTranscript: transcript,
        sourceLanguage: language,
        translatedHindi: trans['hi'] ?? transcript,
        translatedEnglish: trans['en'] ?? transcript,
        productName: 'Handwoven Pure Silk Yeola Paithani Saree',
        shortDescription: 'Authentic pure mulberry silk Paithani with intricate peacock zari pallu and handloom heritage certification.',
        detailedDescription: '''
Experience the royal heritage of Maharashtra with this authentic Yeola Paithani Saree. Handwoven painstakingly over 180+ hours by master artisans in Nashik, it features pure mulberry silk, lustrous golden zari threads, and the signature muniya peacock motif on the grand pallu.

Ideal for weddings, festive pujas, and heirloom collections. Comes with an unstitched matching pure silk blouse piece.
'''.trim(),
        category: 'Textiles & Sarees',
        material: '100% Pure Mulberry Silk & Gold Zari',
        size: '6.3 Meters (With Blouse Piece)',
        keyFeatures: [
          'Silk Mark Certified 100% Pure Silk',
          'Handwoven on traditional pit looms in Yeola',
          'Intricate Gold Zari Peacock (Mor) Motif Pallu',
          'Rich heavy border with traditional buttis',
        ],
        usageInstructions: 'Dry clean only. Store wrapped in pure muslin or cotton cloth. Avoid direct perfume spray on zari.',
        seoKeywords: ['paithani saree', 'yeola paithani', 'pure silk handloom saree', 'wedding silk saree', 'marathi bride saree'],
        tags: ['Paithani', 'Pure Silk', 'Handloom', 'Wedding Wear', 'Heritage Craft'],
        suggestedPrice: 11500.0,
        estimatedProductionCost: 6500.0,
        sampleImage: 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=800&q=80',
      );
    } else if (lower.contains('दिवे') || lower.contains('दीये') || lower.contains('diya')) {
      return VoiceCatalogueResultModel(
        originalTranscript: transcript,
        sourceLanguage: language,
        translatedHindi: trans['hi'] ?? transcript,
        translatedEnglish: trans['en'] ?? transcript,
        productName: 'Handcrafted Terracotta Diwali Diyas (Set of 12)',
        shortDescription: 'Earthy handmade clay diyas painted with natural non-toxic mineral pigments for auspicious festive illumination.',
        detailedDescription: '''
Handcrafted from rich alluvial river clay by traditional potters of Gorakhpur, these eco-friendly Diwali Diyas celebrate sustainable Indian traditions. Each diya is sculpted on the potter's wheel and fired in wood kilns for optimal oil retention and long-lasting flame.
'''.trim(),
        category: 'Home Decor & Pottery',
        material: 'Natural Alluvial Clay & Organic Colors',
        size: '3 inch Diameter x 1.2 inch Height',
        keyFeatures: [
          '100% Natural River Clay & Biodegradable',
          'Deep oil well for 4+ hours of steady burning',
          'Hand-painted with vibrant festive mineral colors',
          'Packed securely in eco-friendly straw packaging',
        ],
        usageInstructions: 'Soak in clean water for 15 minutes before first use to prevent oil absorption.',
        seoKeywords: ['terracotta diya', 'clay diya set of 12', 'diwali puja lighting', 'handmade earthen lamps'],
        tags: ['Diwali', 'Terracotta', 'Clay Diya', 'Puja Item', 'Eco Friendly'],
        suggestedPrice: 299.0,
        estimatedProductionCost: 120.0,
        sampleImage: 'https://images.unsplash.com/photo-1603555501671-8f96b3fce8b4?auto=format&fit=crop&w=800&q=80',
      );
    } else if (lower.contains('खेळणे') || lower.contains('खिलौना') || lower.contains('toy')) {
      return VoiceCatalogueResultModel(
        originalTranscript: transcript,
        sourceLanguage: language,
        translatedHindi: trans['hi'] ?? transcript,
        translatedEnglish: trans['en'] ?? transcript,
        productName: 'Channapatna Handcrafted Wooden Toy Train',
        shortDescription: 'Traditional GI-tagged ivory wood toy train colored with non-toxic organic vegetable lacquer dyes.',
        detailedDescription: '''
Crafted in the historic toy town of Channapatna, Karnataka, this wooden train is turned on traditional lathes and polished using natural palm leaves with non-toxic vegetable lacquer. Completely safe for toddlers and children.
'''.trim(),
        category: 'Wooden Handicrafts',
        material: 'Wrightia Tinctoria (Ivory Wood) & Natural Vegetable Dyes',
        size: '28 x 8 x 6 cm',
        keyFeatures: [
          'GI-Tagged authentic Channapatna craft',
          '100% Lead-Free & Non-Toxic natural vegetable dyes',
          'Smooth rounded child-safe edges',
          'Durable heirloom quality solid wood',
        ],
        usageInstructions: 'Wipe with soft damp cloth. Keep away from prolonged water submersion.',
        seoKeywords: ['channapatna toys', 'wooden toy train', 'montessori wooden toys', 'non toxic kids toys'],
        tags: ['Channapatna', 'Wooden Toy', 'Non Toxic', 'Kids Gift', 'Eco Toy'],
        suggestedPrice: 750.0,
        estimatedProductionCost: 350.0,
        sampleImage: 'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?auto=format&fit=crop&w=800&q=80',
      );
    }

    // Default: Organic Cotton Bag
    return VoiceCatalogueResultModel(
      originalTranscript: transcript,
      sourceLanguage: language,
      translatedHindi: trans['hi'] ?? transcript,
      translatedEnglish: trans['en'] ?? transcript,
      productName: 'Handcrafted Organic Cotton Peacock Tote Bag',
      shortDescription: 'Eco-friendly pure cotton reusable tote bag with traditional peacock hand-block print and heavy-duty stitching.',
      detailedDescription: '''
Crafted from 100% unbleached organic cotton canvas, this artisanal tote bag combines timeless Indian heritage with everyday sustainability. Featuring hand-carved wooden block prints with natural azo-free dyes, it offers spacious gusseted volume and cross-stitched handles capable of carrying up to 10 kg.
'''.trim(),
      category: 'Bags & Accessories',
      material: '100% Organic Cotton Canvas (300 GSM)',
      size: '15 x 16 inches (Handle Drop: 11 inches)',
      keyFeatures: [
        'Pure Organic Unbleached Cotton Canvas',
        'Hand-block printed using natural herbal dyes',
        'Reinforced cross-stitched handles (holds up to 10 kg)',
        'Machine washable & eco-friendly plastic alternative',
      ],
      usageInstructions: 'Machine wash cold on gentle cycle. Air dry in shade to preserve block print vibrancy.',
      seoKeywords: ['cotton tote bag', 'handblock print bag', 'organic shopping bag', 'reusable cloth bag', 'peacock tote bag'],
      tags: ['Cotton Bag', 'Eco Friendly', 'Block Print', 'Handmade', 'Shopping Bag'],
      suggestedPrice: 480.0,
      estimatedProductionCost: 220.0,
      sampleImage: 'https://images.unsplash.com/photo-1544816155-12df9643f363?auto=format&fit=crop&w=800&q=80',
    );
  }
}
