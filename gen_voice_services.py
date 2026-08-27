import os
from writer import write

# 1. voice_catalogue_result_model.dart
model_code = """class VoiceCatalogueResultModel {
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
"""
write("lib/core/models/voice_catalogue_result_model.dart", model_code)

# 2. speech_to_text_service.dart
stt_code = """abstract class ISpeechToTextService {
  Future<String> transcribeAudio({String language = 'mr', String? audioFilePath});
  Future<bool> startRecording();
  Future<String> stopRecordingAndTranscribe({String language = 'mr'});
}

class SpeechToTextService implements ISpeechToTextService {
  final String whisperApiUrl;
  final bool useRemoteServer;

  SpeechToTextService({
    this.whisperApiUrl = 'http://localhost:8000/api/ai/speech-to-text',
    this.useRemoteServer = false,
  });

  // Curated regional speech sample dictionary
  static const Map<String, List<String>> speechPresets = {
    'mr': [
      'ही हाताने बनवलेली १००% सेंद्रिय कापसाची कापडी पिशवी आहे. पारंपरिक मोराची ब्लॉक प्रिंट नक्षी आणि मजबूत हँडल आहे. भाज्या आणि किराणा खरेदीसाठी खूप टिकाऊ आहे. यासाठी कच्चा माल ११० रुपये आणि मजुरी ८० रुपये लागली आहे.',
      'ही येवल्याची अस्सल हातमागावर विणलेली पैठणी साडी आहे. शुद्ध तुतीचे रेशीम आणि सोन्याच्या जरीचा पदर आहे. लग्न आणि सणांसाठी खास पारंपारिक डिझाइन आहे. उत्पादन खर्च ६५०० रुपये आला आहे.',
      'हे नैसर्गिक मातीचे १२ दिवे आहेत. आम्ही कुंभार कारागिरांनी स्वतः हाताने चक्रावर बनवले आहेत. दिवाळीच्या पूजेसाठी तेल जास्त वेळ टिकते. उत्पादन खर्च १२० रुपये आहे.',
      'हे चन्नपट्टणचे लाकडी खेळणे आहे. नैसर्गिक रंगात बनवलेले, लहान मुलांसाठी पूर्णपणे सुरक्षित आणि बिनविषारी आहे. ३५० रुपये खर्च आला आहे.',
    ],
    'hi': [
      'यह १००% जैविक कॉटन से बना हुआ हाथ का थैला है। इसमें सुंदर मोर की ब्लॉक प्रिंट डिजाइन है और यह बहुत मजबूत है। लागत लगभग २२० रुपये है।',
      'यह बनारसी जरी की शुद्ध रेशमी साड़ी है। हाथ से बुनी हुई और शादियों के लिए उत्तम। उत्पादन खर्च ६५०० रुपये है।',
      'यह मिट्टी के १२ दीयों का सेट है जो हाथ से चाक पर बनाए गए हैं। दिवाली के लिए विशेष। लागत १२० रुपये है।',
    ],
    'en': [
      'This is a handcrafted 100% organic cotton tote bag featuring traditional peacock hand-block print. Durable handles and eco-friendly design.',
      'Authentic handloom pure silk Paithani saree with gold zari peacock pallu, crafted in Yeola Maharashtra.',
      'Handmade terracotta Diwali diyas set of 12 crafted from organic clay for festive celebrations.',
    ],
  };

  int _currentIndex = 0;

  @override
  Future<bool> startRecording() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return true;
  }

  @override
  Future<String> stopRecordingAndTranscribe({String language = 'mr'}) async {
    // Simulates Whisper neural ASR latency
    await Future.delayed(const Duration(milliseconds: 1400));
    final list = speechPresets[language] ?? speechPresets['mr']!;
    final transcript = list[_currentIndex % list.length];
    _currentIndex++;
    return transcript;
  }

  @override
  Future<String> transcribeAudio({String language = 'mr', String? audioFilePath}) async {
    return stopRecordingAndTranscribe(language: language);
  }
}
"""
write("lib/core/services/speech_to_text_service.dart", stt_code)

# 3. translation_service.dart
trans_code = """abstract class ITranslationService {
  Future<String> translateText(String text, {required String sourceLang, required String targetLang});
  Future<Map<String, String>> translateToAll(String text, {required String sourceLang});
}

class TranslationService implements ITranslationService {
  final String indicTransApiUrl;
  final bool useRemoteServer;

  TranslationService({
    this.indicTransApiUrl = 'http://localhost:8000/api/ai/translate',
    this.useRemoteServer = false,
  });

  @override
  Future<String> translateText(String text, {required String sourceLang, required String targetLang}) async {
    final all = await translateToAll(text, sourceLang: sourceLang);
    return all[targetLang] ?? text;
  }

  @override
  Future<Map<String, String>> translateToAll(String text, {required String sourceLang}) async {
    // Simulates IndicTrans2 model inference
    await Future.delayed(const Duration(milliseconds: 900));

    final lower = text.toLowerCase();

    if (lower.contains('पिशवी') || lower.contains('थैला') || lower.contains('bag')) {
      return {
        'mr': 'ही हाताने बनवलेली १००% सेंद्रिय कापसाची कापडी पिशवी आहे. पारंपरिक मोराची ब्लॉक प्रिंट नक्षी आणि मजबूत हँडल आहे.',
        'hi': 'यह हाथ से बना हुआ १००% जैविक कॉटन बैग है। पारंपरिक मोर ब्लॉक प्रिंट और मजबूत हैंडल के साथ।',
        'en': 'Handcrafted 100% Organic Cotton Eco-Friendly Tote Bag with traditional peacock hand-block print and reinforced handles.',
      };
    } else if (lower.contains('पैठणी') || lower.contains('साडी') || lower.contains('साड़ी') || lower.contains('saree')) {
      return {
        'mr': 'ही येवल्याची अस्सल हातमागावर विणलेली पैठणी साडी आहे. शुद्ध रेशीम आणि सोन्याच्या जरीचा पदर आहे.',
        'hi': 'यह येवला की प्रामाणिक हाथ से बुनी पैठणी रेशमी साड़ी है। शुद्ध रेशम और सोने की जरी का पल्लू।',
        'en': 'Authentic Handloom Pure Silk Yeola Paithani Saree with Handwoven Gold Zari Peacock Pallu.',
      };
    } else if (lower.contains('दिवे') || lower.contains('दीये') || lower.contains('diya')) {
      return {
        'mr': 'हे नैसर्गिक मातीचे १२ दिवे आहेत. आम्ही स्वतः हाताने चक्रावर बनवले आहेत. दिवाळी पूजेसाठी उत्तम.',
        'hi': 'यह प्राकृतिक मिट्टी के १२ दीयों का सेट है जो हाथ से चाक पर बनाए गए हैं। दिवाली पूजा हेतु उत्तम।',
        'en': 'Handcrafted Natural Clay Terracotta Diwali Diyas (Set of 12) made on traditional potter wheels.',
      };
    } else if (lower.contains('खेळणे') || lower.contains('खिलौना') || lower.contains('toy')) {
      return {
        'mr': 'हे चन्नपट्टणचे लाकडी खेळणे आहे. नैसर्गिक रंगात बनवलेले, लहान मुलांसाठी पूर्णपणे सुरक्षित.',
        'hi': 'यह चन्नापटना का लकड़ी का पारंपरिक खिलौना है। प्राकृतिक वानस्पतिक रंगों से सुरक्षित निर्मित।',
        'en': 'Traditional Channapatna Handcrafted Wooden Toy Train made with non-toxic natural vegetable lac dyes.',
      };
    }

    return {
      'mr': text,
      'hi': text,
      'en': text,
    };
  }

  // Static backward compatibility helper
  static Future<Map<String, String>> translateAll(String text, String sourceLang) async {
    return TranslationService().translateToAll(text, sourceLang: sourceLang);
  }
}
"""
write("lib/core/services/translation_service.dart", trans_code)

# 4. description_generation_service.dart
desc_code = """import '../models/voice_catalogue_result_model.dart';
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
"""
write("lib/core/services/description_generation_service.dart", desc_code)

print("Voice Catalogue Services and Models created.")
