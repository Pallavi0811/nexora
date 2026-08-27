import os

base = r"C:\Users\LENOVO\.gemini\antigravity\scratch\nexora"

def save(rel, text):
    path = os.path.join(base, rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as f:
        f.write(text.strip() + "\n")
    print(f"Created: {rel}")

# 1. image_ai_service.dart
save("lib/core/services/image_ai_service.dart", """
import '../models/image_ai_model.dart';

abstract class IImageAIService {
  Future<ImageAiResult> processStudioEnhance(String sourceImageUrl, {
    double brightness = 1.15,
    double contrast = 1.10,
    String aspectRatio = '1:1',
  });
  Future<String> removeBackground(String imageUrl);
  Future<String> enhanceLighting(String imageUrl, {double brightness, double contrast});
  Future<String> applyStudioShadow(String imageUrl);
}

class ImageAIService implements IImageAIService {
  // Remote AI endpoint for Python FastAPI (OpenCV + rembg)
  final String apiBaseUrl;
  final bool useRemoteServer;

  ImageAIService({
    this.apiBaseUrl = 'http://localhost:8000/api/ai',
    this.useRemoteServer = false,
  });

  // Sample curated handicraft photography datasets for instant prototype testing
  static const Map<String, Map<String, String>> sampleStudioPresets = {
    'bag': {
      'original': 'https://images.unsplash.com/photo-1544816155-12df9643f363?auto=format&fit=crop&w=800&q=80',
      'bg_removed': 'https://images.unsplash.com/photo-1544816155-12df9643f363?auto=format&fit=crop&w=800&q=80',
      'enhanced': 'https://images.unsplash.com/photo-1544816155-12df9643f363?auto=format&fit=crop&w=800&q=95',
      'studio_shadow': 'https://images.unsplash.com/photo-1544816155-12df9643f363?auto=format&fit=crop&w=800&q=95',
    },
    'saree': {
      'original': 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=800&q=80',
      'bg_removed': 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=800&q=80',
      'enhanced': 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=800&q=95',
      'studio_shadow': 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=800&q=95',
    },
    'pottery': {
      'original': 'https://images.unsplash.com/photo-1603555501671-8f96b3fce8b4?auto=format&fit=crop&w=800&q=80',
      'bg_removed': 'https://images.unsplash.com/photo-1603555501671-8f96b3fce8b4?auto=format&fit=crop&w=800&q=80',
      'enhanced': 'https://images.unsplash.com/photo-1603555501671-8f96b3fce8b4?auto=format&fit=crop&w=800&q=95',
      'studio_shadow': 'https://images.unsplash.com/photo-1603555501671-8f96b3fce8b4?auto=format&fit=crop&w=800&q=95',
    },
    'toy': {
      'original': 'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?auto=format&fit=crop&w=800&q=80',
      'bg_removed': 'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?auto=format&fit=crop&w=800&q=80',
      'enhanced': 'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?auto=format&fit=crop&w=800&q=95',
      'studio_shadow': 'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?auto=format&fit=crop&w=800&q=95',
    },
  };

  @override
  Future<ImageAiResult> processStudioEnhance(String sourceImageUrl, {
    double brightness = 1.15,
    double contrast = 1.10,
    String aspectRatio = '1:1',
  }) async {
    // Simulate AI pipeline latency: Rembg background extraction + OpenCV studio illumination
    await Future.delayed(const Duration(milliseconds: 1400));

    return ImageAiResult(
      originalImageUrl: sourceImageUrl,
      backgroundRemovedUrl: sourceImageUrl,
      enhancedImageUrl: sourceImageUrl,
      studioShadowUrl: sourceImageUrl,
      brightness: brightness,
      contrast: contrast,
      aspectRatio: aspectRatio,
      isProcessed: true,
    );
  }

  @override
  Future<String> removeBackground(String imageUrl) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return imageUrl;
  }

  @override
  Future<String> enhanceLighting(String imageUrl, {double brightness = 1.15, double contrast = 1.1}) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return imageUrl;
  }

  @override
  Future<String> applyStudioShadow(String imageUrl) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return imageUrl;
  }
}
""")

# 2. speech_service.dart
save("lib/core/services/speech_service.dart", """
abstract class ISpeechService {
  Future<String> listenAndTranscribe({String languageCode = 'mr'});
  Future<void> stopListening();
}

class SpeechService implements ISpeechService {
  static const Map<String, List<String>> demoPhrases = {
    'mr': [
      'ही हाताने बनवलेली शुद्ध सुती कापडी पिशवी आहे. यासाठी १००% सेंद्रिय कापूस वापरला आहे. खूप मजबूत आणि टिकाऊ आहे.',
      'ही येवल्याची अस्सल रेशमी पैठणी साडी आहे. यावर मोराची नक्षी आणि सोन्याची जर आहे. लग्नसमारंभासाठी उत्तम आहे.',
      'हे मातीचे १२ दिवे आहेत. आम्ही स्वतः हाताने चक्रावर बनवले आहेत. दिवाळीच्या पूजेसाठी खूप छान जळतात.',
      'माझ्या या बॅगची किंमत किती ठेवू?',
      'दिवाळीत कोणते उत्पादन जास्त विकले जाईल?',
      'माझ्या उत्पादनाला ग्राहक मिळत नाहीत, काय करू?',
    ],
    'hi': [
      'यह हाथ से बना हुआ कॉटन बैग है। बहुत मजबूत और धोने योग्य है।',
      'यह शुद्ध रेशम की हाथ से बुनी साड़ी है। इसमें मोर की पारंपरिक डिजाइन है।',
      'यह मिट्टी के १२ दीयों का सेट है जो हाथ से बनाए गए हैं।',
      'मेरे इस उत्पाद की सही कीमत क्या होनी चाहिए?',
      'दिवाली में कौन सा सामान सबसे ज्यादा बिकेगा?',
      'ग्राहकों तक कैसे पहुंचे?',
    ],
    'en': [
      'This is a handcrafted pure organic cotton tote bag with peacock block print.',
      'Authentic pure silk handloom Paithani saree with zari pallu.',
      'Handmade terracotta diyas set of 12 for festive home lighting.',
      'What is the best selling price for this product?',
      'Which products have highest demand in festive season?',
    ],
  };

  int _phraseIndex = 0;

  @override
  Future<String> listenAndTranscribe({String languageCode = 'mr'}) async {
    await Future.delayed(const Duration(milliseconds: 1800));
    final list = demoPhrases[languageCode] ?? demoPhrases['en']!;
    final phrase = list[_phraseIndex % list.length];
    _phraseIndex++;
    return phrase;
  }

  @override
  Future<void> stopListening() async {}
}
""")

# 3. translation_service.dart
save("lib/core/services/translation_service.dart", """
class TranslationService {
  // Simulates IndicTrans2 AI model
  static Future<Map<String, String>> translateAll(String text, String sourceLang) async {
    await Future.delayed(const Duration(milliseconds: 700));

    if (sourceLang == 'mr') {
      if (text.contains('कापडी पिशवी') || text.contains('बॅग')) {
        return {
          'mr': text,
          'hi': 'यह हाथ से बना हुआ शुद्ध सूती कॉटन बैग है। १००% जैविक कपास से निर्मित, मजबूत और टिकाऊ।',
          'en': 'Handcrafted Pure Cotton Eco-Friendly Tote Bag. Made from 100% organic cotton, sturdy and washable.',
        };
      } else if (text.contains('पैठणी') || text.contains('साडी')) {
        return {
          'mr': text,
          'hi': 'यह शुद्ध रेशम की हाथ से बुनी येवला पैठणी साड़ी है, जिसमें मोर की पारंपरिक जरी का पल्लू है।',
          'en': 'Authentic Handloom Pure Silk Yeola Paithani Saree with Peacock Zari Pallu.',
        };
      }
    }

    return {
      'mr': text,
      'hi': text,
      'en': text,
    };
  }
}
""")

# 4. pricing_service.dart
save("lib/core/services/pricing_service.dart", """
import '../models/pricing_recommendation_model.dart';

class PricingService {
  static PricingRecommendationModel calculateSmartPrice({
    required double rawMaterialCost,
    required double labourCost,
    required double packagingCost,
    String category = 'Handicrafts',
  }) {
    final double totalProductionCost = rawMaterialCost + labourCost + packagingCost;

    // AI Pricing algorithm considering artisan craft premium + market elasticity
    double markupFactor = 1.45; // baseline 45% margin for handmade
    if (category.toLowerCase().contains('textile') || category.toLowerCase().contains('saree')) {
      markupFactor = 1.70; // 70% markup for intricate handloom
    } else if (category.toLowerCase().contains('pottery') || category.toLowerCase().contains('diya')) {
      markupFactor = 2.20; // higher multiplier due to lower unit base cost
    }

    final double recommendedPrice = ((totalProductionCost * markupFactor) / 10).round() * 10.0;
    final double minMarketPrice = ((totalProductionCost * 1.25) / 10).round() * 10.0;
    final double maxMarketPrice = ((totalProductionCost * 1.85) / 10).round() * 10.0;
    final double avgMarketPrice = ((minMarketPrice + maxMarketPrice) / 2);
    final double expectedProfit = recommendedPrice - totalProductionCost;
    final double profitMargin = recommendedPrice > 0 ? (expectedProfit / recommendedPrice) * 100 : 0.0;

    String reasoning = 'Based on ₹\${totalProductionCost.toStringAsFixed(0)} base cost, competitor listings average ₹\${avgMarketPrice.toStringAsFixed(0)}. Selling at ₹\${recommendedPrice.toStringAsFixed(0)} gives a healthy \${profitMargin.toStringAsFixed(1)}% profit margin while staying competitive.';

    return PricingRecommendationModel(
      productionCost: totalProductionCost,
      rawMaterialCost: rawMaterialCost,
      labourCost: labourCost,
      packagingCost: packagingCost,
      recommendedPrice: recommendedPrice,
      minMarketPrice: minMarketPrice,
      maxMarketPrice: maxMarketPrice,
      avgMarketPrice: avgMarketPrice,
      expectedProfit: expectedProfit,
      profitMargin: profitMargin,
      reasoning: reasoning,
      marketCompetitors: [
        'Craftsvilla Handmades: ₹\${(recommendedPrice * 1.08).round()}',
        'FabIndia Artisanal: ₹\${(recommendedPrice * 1.25).round()}',
        'Local Market Standard: ₹\${(recommendedPrice * 0.92).round()}',
      ],
    );
  }
}
""")

# 5. demand_service.dart
save("lib/core/services/demand_service.dart", """
import '../models/demand_prediction_model.dart';
import 'demo_data_service.dart';

class DemandService {
  static Future<DemandPredictionModel> getForecast() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return DemoDataService.demandForecast;
  }
}
""")

# 6. marketing_service.dart
save("lib/core/services/marketing_service.dart", """
import '../models/marketing_model.dart';
import '../models/product_model.dart';

class MarketingService {
  static Future<MarketingSuggestionModel> generateCampaign(ProductModel product) async {
    await Future.delayed(const Duration(milliseconds: 900));

    return MarketingSuggestionModel(
      productId: product.id,
      productName: product.name,
      targetAudience: 'Eco-conscious shoppers, wedding buyers, and Indian handicraft lovers (Age 22-55)',
      whatsappMessage: '''
✨ *खास हस्तकला भेट! Exclusive Handcrafted Collection* ✨

नमस्कार! आम्ही घेऊन आलो आहोत अस्सल हस्तकलेची अप्रतिम कलाकृती:
🌟 *\${product.name}*

✔ १००% अस्सल आणि हाताने बनवलेले
✔ थेट स्थानिक कारागिराकडून (Yeola, Maharashtra)
✔ मर्यादित साठा उपलब्ध!

💰 विशेष किंमत: *₹\${product.sellingPrice.toStringAsFixed(0)}*
📦 मोफत होम डिलिव्हरी उपलब्ध!

📲 ऑर्डर करण्यासाठी किंवा अधिक माहितीसाठी आत्ताच उत्तर द्या किंवा कॉल करा: +91 98765 43210
#VocalForLocal #HandmadeInIndia
'''.trim(),
      instagramCaption: '''
The soul of Indian craftsmanship in every stitch & mold ✨

Bringing you our authentic \${product.name}, handwoven with passion and centuries of tradition in Maharashtra.

🌿 100% Eco-friendly & Authentic
🎨 Intricate traditional artisanal detailing
🛍️ Tap the link in bio to support our local weavers & buy direct!

Price: ₹\${product.sellingPrice.toStringAsFixed(0)}
.
#VocalForLocal #HandmadeWithLove #ArtisansOfIndia #IndianHandlooms #MakeInIndia #HandcraftedDecor
'''.trim(),
      hindiPromo: 'त्योहारों पर अपने घर लाएं पारंपरिक हस्तकला! \${product.name} अब मात्र ₹\${product.sellingPrice.toStringAsFixed(0)} में। सीधे कारीगर से खरीदें और भारतीय संस्कृति को बढ़ावा दें। ऑर्डर हेतु संपर्क करें।',
      marathiPromo: 'आपल्या सणासुदीला अस्सल भारतीय हस्तकलेची जोड द्या! \${product.name} थेट कारागिराकडून खरेदी करा फक्त ₹\${product.sellingPrice.toStringAsFixed(0)} मध्ये. घरपोच डिलिव्हरी उपलब्ध.',
      hashtags: ['#VocalForLocal', '#HandmadeInIndia', '#ArtisanCraft', '#IndianHandloom', '#ShopLocal'],
      festivalCampaignIdea: 'Diwali Festive Combo: Buy 1 \${product.name} and get a Free Set of Handcrafted Clay Diyas + Festive Gift Packaging.',
      b2bSalesPitch: 'Offer bulk corporate gifting sets with custom logo engraving/embroidery for batches of 50+ units at ₹\${product.bulkPrice > 0 ? product.bulkPrice.toStringAsFixed(0) : (product.sellingPrice * 0.8).toStringAsFixed(0)} / unit.',
    );
  }
}
""")

# 7. ai_copilot_service.dart
save("lib/core/services/ai_copilot_service.dart", """
import '../models/chat_message_model.dart';
import '../utils/intent_detector.dart';
import 'demo_data_service.dart';

class AiCopilotService {
  static Future<ChatMessageModel> processQuery(String userQuery, {String lang = 'mr'}) async {
    await Future.delayed(const Duration(milliseconds: 1100));

    final intent = IntentDetector.detectIntent(userQuery);
    final now = DateTime.now();

    switch (intent) {
      case CopilotIntent.pricing:
        return ChatMessageModel(
          id: 'copilot_\${now.millisecondsSinceEpoch}',
          text: lang == 'mr'
              ? '💰 **किंमत सल्ला (Pricing Recommendation)**\\n\\nतुमच्या **कापडी पिशवीसाठी (Cotton Tote Bag)**:\\n- उत्पादन खर्च: **₹२२०**\\n- बाजारातील सरासरी किंमत: **₹५५०**\\n- **AI शिफारस केलेली विक्री किंमत: ₹४८०**\\n- अपेक्षित नफा: **₹२६० (५४.१% नफा)**\\n\\nया किमतीत तुमची पिशवी बाजारात इतर स्पर्धकांपेक्षा अधिक वेगाने खपेल!'
              : (lang == 'hi'
                  ? '💰 **मूल्य निर्धारण सुझाव**\\n\\nआपके **कॉटन बैग** के लिए:\\n- लागत मूल्य: **₹220**\\n- बाजार औसत: **₹550**\\n- **AI अनुशंसित मूल्य: ₹480**\\n- आपका मुनाफा: **₹260 (54.1%)**'
                  : '💰 **Smart Pricing Recommendation**\\n\\nFor your **Cotton Tote Bag**:\\n- Production Cost: **₹220**\\n- Market Average: **₹550**\\n- **AI Recommended Selling Price: ₹480**\\n- Expected Profit: **₹260 (54.1% margin)**\\n\\nThis price offers superior competitiveness while securing healthy margins.'),
          isUser: false,
          timestamp: now,
          detectedIntent: intent,
          actions: const [
            CopilotAction(label: '💰 Open Smart Pricing Tool', route: '/pricing'),
            CopilotAction(label: '🔍 Compare with Market', route: '/comparison'),
          ],
        );

      case CopilotIntent.salesAnalytics:
        return ChatMessageModel(
          id: 'copilot_\${now.millisecondsSinceEpoch}',
          text: lang == 'mr'
              ? '📊 **तुमचे विक्री विश्लेषण (Sales Insights)**\\n\\n- या महिन्यात **कापडी पिशव्या (Cotton Bags)** सर्वाधिक विकल्या गेल्या (**३८ नमुने**).\\n- एकूण उत्पन्न: **₹६८,४५०**\\n- एकूण नफा: **₹२९,८००** (गेल्या महिन्यापेक्षा **२५% वाढ**)\\n\\n💡 **टीप**: पैठणी साड्यांची मागणी शनिवार-रविवार जास्त असते.'
              : (lang == 'hi'
                  ? '📊 **बिक्री विश्लेषण**\\n\\n- इस महीने **कॉटन बैग** सबसे ज्यादा बिके (**38 यूनिट्स**)।\\n- कुल कमाई: **₹68,450**\\n- कुल मुनाफा: **₹29,800** (पिछले महीने से **25% अधिक**)।'
                  : '📊 **Sales Performance Insights**\\n\\n- Your **Cotton Tote Bags** are your top seller this month with **38 units sold**.\\n- Total Revenue: **₹68,450**\\n- Total Profit: **₹29,800** (+25% MoM growth).\\n\\n💡 **Insight**: Paithani Silk Sarees generate the highest profit per unit (₹5,000/saree).'),
          isUser: false,
          timestamp: now,
          detectedIntent: intent,
          actions: const [
            CopilotAction(label: '📊 View Full Analytics', route: '/analytics'),
            CopilotAction(label: '📦 Manage Orders', route: '/orders'),
          ],
        );

      case CopilotIntent.demandPrediction:
        return ChatMessageModel(
          id: 'copilot_\${now.millisecondsSinceEpoch}',
          text: lang == 'mr'
              ? '📈 **दिवाळी सण मागणी अंदाज (Diwali Forecast)**\\n\\n१. **मातीचे दिवे आणि पूजा साहित्य**: **१४५% मागणी वाढ (HIGH)** 🔴\\n२. **गिफ्टिंग कापडी पिशव्या**: **७८% मागणी वाढ (HIGH)** 🔴\\n३. **पैठणी साड्या आणि शेले**: **९२% मागणी वाढ (HIGH)** 🔴\\n\\n💡 **सल्ला**: दसऱ्यापूर्वी किमान १५० दिवे आणि ५० बॅगचा साठा तयार ठेवा.'
              : (lang == 'hi'
                  ? '📈 **दिवाली त्योहार मांग पूर्वानुमान**\\n\\n१. **मिट्टी के दीये**: **145% भारी मांग (HIGH)** 🔴\\n२. **कॉटन/जूट गिफ्ट बैग**: **78% मांग (HIGH)** 🔴\\n३. **हैंडलूम सिल्क साड़ियाँ**: **92% मांग (HIGH)** 🔴'
                  : '📈 **Festive Demand Forecast (Diwali & Navratri)**\\n\\n1. **Terracotta Diyas & Puja Decor**: **+145% Surge (HIGH)** 🔴\\n2. **Cotton & Jute Gifting Bags**: **+78% Surge (HIGH)** 🔴\\n3. **Paithani Silk Handlooms**: **+92% Surge (HIGH)** 🔴\\n\\n💡 **Action**: Stock at least 150 diya sets and 50 tote bags before Navratri starts.'),
          isUser: false,
          timestamp: now,
          detectedIntent: intent,
          actions: const [
            CopilotAction(label: '📈 View Demand Forecast', route: '/demand-prediction'),
            CopilotAction(label: '📢 Prepare Festive Campaign', route: '/marketing'),
          ],
        );

      case CopilotIntent.marketing:
        return ChatMessageModel(
          id: 'copilot_\${now.millisecondsSinceEpoch}',
          text: lang == 'mr'
              ? '📢 **नवीन ग्राहक मिळवण्यासाठी AI उपाय**\\n\\n१. **WhatsApp ब्रॉडकास्ट**: तुमच्या जुन्या २०+ ग्राहकांना नवीन डिझाईनचा फोटो पाठवा.\\n२. **सण ऑफर**: "२ पिशव्यांवर १ मोफत मातीचा दिवा" अशी कॉम्बो ऑफर द्या.\\n३. **B2B बल्क ऑर्डर**: स्थानिक मिठाई आणि कपड्यांच्या दुकानांना भेट द्या.'
              : (lang == 'hi'
                  ? '📢 **नए ग्राहक पाने के 3 आसान उपाय**\\n\\n१. **WhatsApp स्टेटस और ब्रॉडकास्ट**: सुंदर फोटो और वीडियो शेयर करें।\\n२. **कॉम्बो ऑफर**: त्योहार पर आकर्षक छूट दें।\\n३. **थोक खरीदार (B2B)**: नजदीकी बुटीक और दुकानों से संपर्क करें।'
                  : '📢 **Strategies to Attract More Buyers**\\n\\n1. **WhatsApp Broadcast**: Send curated festive product catalogues to your previous 20+ buyers.\\n2. **Festive Combo**: Offer a Free Clay Diya with every Cotton Bag purchased.\\n3. **B2B Outreach**: Target local sweet shops and corporate gift suppliers for bulk packaging orders.'),
          isUser: false,
          timestamp: now,
          detectedIntent: intent,
          actions: const [
            CopilotAction(label: '📢 Generate WhatsApp Post', route: '/marketing'),
            CopilotAction(label: '🏢 View B2B Marketplace', route: '/b2b'),
          ],
        );

      case CopilotIntent.productComparison:
        return ChatMessageModel(
          id: 'copilot_\${now.millisecondsSinceEpoch}',
          text: lang == 'mr'
              ? '🔍 **बाजारपेठ तुलना (Market Comparison)**\\n\\n- बाजारात अशाच प्रकारच्या कापडी पिशव्या **₹५२० ते ₹६५०** ला विकल्या जातात.\\n- तुमची पिशवी **१००% सेंद्रिय कापूस** आणि हाताने ब्लॉक प्रिंट केलेली असल्यामुळे तिची गुणवत्ता बाजारापेक्षा श्रेष्ठ आहे.\\n- ₹४८० किंमत ठेवल्यास ग्राहक तुमच्याकडे आकर्षित होतील.'
              : '🔍 **Market Comparison Analysis**\\n\\n- Competitor cotton bags sell for **₹520 - ₹650** on e-commerce platforms.\\n- Your product features genuine **100% Organic Hand-block prints**, offering higher artisanal authenticity.\\n- Pricing at ₹480 gives you an unbeatable value advantage.'),
          isUser: false,
          timestamp: now,
          detectedIntent: intent,
          actions: const [
            CopilotAction(label: '🔍 Detailed Comparison Matrix', route: '/comparison'),
          ],
        );

      case CopilotIntent.catalogue:
        return ChatMessageModel(
          id: 'copilot_\${now.millisecondsSinceEpoch}',
          text: lang == 'mr'
              ? '📝 **उत्पादन वर्णन तयार आहे!**\\n\\n"शुद्ध सेंद्रिय कापसापासून हाताने बनवलेली टिकाऊ कापडी पिशवी. पारंपरिक मोराची नक्षी आणि मजबूत हँडल. खरेदी आणि दैनंदिन वापरासाठी अतिशय उपयुक्त."\\n\\nतुम्ही हे लगेच तुमच्या उत्पादनामध्ये जोडू शकता.'
              : '📝 **AI Generated Product Description**\\n\\n"Eco-friendly handcrafted pure organic cotton tote bag with traditional peacock block print. Durable handles, spacious capacity, washable, and perfect for sustainable shopping."\\n\\nWould you like to publish this to your catalogue?',
          isUser: false,
          timestamp: now,
          detectedIntent: intent,
          actions: const [
            CopilotAction(label: '➕ Add to Catalogue', route: '/add-product'),
            CopilotAction(label: '📦 View Catalogue', route: '/catalogue'),
          ],
        );

      case CopilotIntent.generalBusiness:
        return ChatMessageModel(
          id: 'copilot_\${now.millisecondsSinceEpoch}',
          text: lang == 'mr'
              ? '🤖 **मी तुमचा AI व्यवसाय सहाय्यक (NEXORA Copilot) आहे!**\\n\\nमी तुम्हाला मदत करू शकतो:\\n- उत्पादनांची योग्य किंमत ठरवण्यासाठी 💰\\n- विक्री आणि नफ्याचा हिशोब ठेवण्यासाठी 📊\\n- सणासुदीच्या मागणीचा अंदाज घेण्यासाठी 📈\\n- नवीन ग्राहकांसाठी जाहिरात बनवण्यासाठी 📢\\n\\nखालीलपैकी कोणताही प्रश्न विचारा किंवा आवाजात बोला!'
              : (lang == 'hi'
                  ? '🤖 **मैं आपका AI बिजनेस मैनेजर (NEXORA Copilot) हूँ!**\\n\\nमैं आपकी मदद कर सकता हूँ:\\n- सही कीमत तय करने में 💰\\n- बिक्री और मुनाफे के विश्लेषण में 📊\\n- त्योहारी मांग का अनुमान लगाने में 📈\\n- WhatsApp और सोशल मीडिया विज्ञापन बनाने में 📢'
                  : '🤖 **Hello! I am your AI Artisan Copilot & Virtual Business Manager.**\\n\\nI can help you with:\\n- Smart Pricing & Profit Margin Calculation 💰\\n- Sales Performance & Revenue Analytics 📊\\n- Festival Demand Forecasting (Diwali/Navratri) 📈\\n- WhatsApp Marketing & Social Captions 📢\\n\\nTap any suggestion below or speak by voice!'),
          isUser: false,
          timestamp: now,
          detectedIntent: intent,
          actions: const [
            CopilotAction(label: '💰 Check Smart Price', route: '/pricing'),
            CopilotAction(label: '📈 Check Demand', route: '/demand-prediction'),
            CopilotAction(label: '📢 Marketing Assistant', route: '/marketing'),
          ],
        );
    }
  }
}
""")

# 8. auth_service.dart
save("lib/core/services/auth_service.dart", """
import '../models/user_model.dart';
import 'demo_data_service.dart';

class AuthService {
  static UserModel? _currentUser = DemoDataService.currentArtisan;

  static UserModel? get currentUser => _currentUser;
  static bool get isAuthenticated => _currentUser != null;

  static Future<UserModel> loginWithPhone(String phone) async {
    await Future.delayed(const Duration(milliseconds: 700));
    _currentUser = DemoDataService.currentArtisan;
    return _currentUser!;
  }

  static Future<UserModel> register({
    required String name,
    required String phone,
    required String location,
    required String language,
    required UserRole role,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    _currentUser = UserModel(
      id: 'artisan_\${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      phone: phone,
      location: location,
      language: language,
      role: role,
      shopName: '\$name Handicrafts',
    );
    return _currentUser!;
  }

  static Future<bool> verifyOtp(String otp) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return true; // Mock verification
  }

  static void logout() {
    _currentUser = null;
  }
}
""")

# 9. product_service.dart
save("lib/core/services/product_service.dart", """
import '../models/product_model.dart';
import 'demo_data_service.dart';

class ProductService {
  static final List<ProductModel> _products = List.from(DemoDataService.products);

  static List<ProductModel> getAllProducts() => List.unmodifiable(_products);

  static List<ProductModel> getArtisanProducts(String artisanId) =>
      _products.where((p) => p.artisanId == artisanId).toList();

  static ProductModel? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  static Future<ProductModel> addProduct(ProductModel product) async {
    await Future.delayed(const Duration(milliseconds: 600));
    _products.insert(0, product);
    return product;
  }

  static Future<bool> deleteProduct(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _products.removeWhere((p) => p.id == id);
    return true;
  }

  static Future<ProductModel> updateProduct(ProductModel product) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      _products[index] = product;
    }
    return product;
  }
}
""")

# 10. order_service.dart
save("lib/core/services/order_service.dart", """
import '../models/order_model.dart';
import 'demo_data_service.dart';

class OrderService {
  static final List<OrderModel> _orders = List.from(DemoDataService.orders);

  static List<OrderModel> getAllOrders() => List.unmodifiable(_orders);

  static List<OrderModel> getOrdersByStatus(OrderStatus status) =>
      _orders.where((o) => o.status == status).toList();

  static Future<OrderModel> updateOrderStatus(String orderId, OrderStatus newStatus) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      final updated = _orders[index].copyWith(status: newStatus);
      _orders[index] = updated;
      return updated;
    }
    throw Exception('Order not found');
  }
}
""")

# 11. shared/app_state.dart
save("lib/shared/app_state.dart", """
import 'package:flutter/material.dart';
import '../core/models/user_model.dart';
import '../core/models/product_model.dart';
import '../core/models/order_model.dart';
import '../core/models/notification_model.dart';
import '../core/services/demo_data_service.dart';
import '../core/services/product_service.dart';
import '../core/services/order_service.dart';

class AppState extends ChangeNotifier {
  static final AppState _instance = AppState._internal();
  factory AppState() => _instance;
  AppState._internal();

  UserModel _currentUser = DemoDataService.currentArtisan;
  String _selectedLanguage = 'en'; // default English, toggleable to hi, mr
  UserRole _selectedRole = UserRole.artisan;
  List<ProductModel> _products = List.from(DemoDataService.products);
  List<OrderModel> _orders = List.from(DemoDataService.orders);
  List<NotificationModel> _notifications = List.from(DemoDataService.notifications);
  int _currentNavIndex = 0;

  // Getters
  UserModel get currentUser => _currentUser;
  String get selectedLanguage => _selectedLanguage;
  UserRole get selectedRole => _selectedRole;
  List<ProductModel> get products => _products;
  List<ProductModel> get myProducts => _products.where((p) => p.artisanId == _currentUser.id).toList();
  List<OrderModel> get orders => _orders;
  List<NotificationModel> get notifications => _notifications;
  int get unreadNotificationCount => _notifications.where((n) => !n.isRead).length;
  int get currentNavIndex => _currentNavIndex;

  // Metrics
  int get totalProductsCount => myProducts.length;
  int get totalOrdersCount => _orders.length;
  double get totalRevenue => _orders.fold(0.0, (sum, o) => sum + o.totalAmount);
  double get totalProfit => _orders.fold(0.0, (sum, o) => sum + o.totalProfit);

  void setLanguage(String langCode) {
    _selectedLanguage = langCode;
    notifyListeners();
  }

  void setRole(UserRole role) {
    _selectedRole = role;
    notifyListeners();
  }

  void setUser(UserModel user) {
    _currentUser = user;
    notifyListeners();
  }

  void setNavIndex(int index) {
    _currentNavIndex = index;
    notifyListeners();
  }

  void addProduct(ProductModel product) {
    ProductService.addProduct(product);
    _products = ProductService.getAllProducts();
    notifyListeners();
  }

  void deleteProduct(String id) {
    ProductService.deleteProduct(id);
    _products = ProductService.getAllProducts();
    notifyListeners();
  }

  void updateOrderStatus(String orderId, OrderStatus newStatus) {
    OrderService.updateOrderStatus(orderId, newStatus);
    _orders = OrderService.getAllOrders();
    notifyListeners();
  }

  void markNotificationRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
      notifyListeners();
    }
  }
}
""")

print("All Core Services and AppState created.")
