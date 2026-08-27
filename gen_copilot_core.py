import os
from writer import write

# 1. chat_message_model.dart
chat_model_code = """import '../utils/intent_detector.dart';

enum CopilotWidgetType {
  none,
  pricingCard,
  analyticsCard,
  demandCard,
  marketingCard,
  comparisonCard,
  catalogueCard,
}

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
  final CopilotWidgetType widgetType;
  final Map<String, dynamic>? widgetData;
  final bool isAudio;

  const ChatMessageModel({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.detectedIntent,
    this.detectedLanguage,
    this.actions,
    this.widgetType = CopilotWidgetType.none,
    this.widgetData,
    this.isAudio = false,
  });
}
"""
write("lib/core/models/chat_message_model.dart", chat_model_code)

# 2. ai_copilot_service.dart
copilot_service_code = """import '../models/chat_message_model.dart';
import '../models/pricing_recommendation_model.dart';
import '../utils/intent_detector.dart';
import '../services/demo_data_service.dart';
import '../services/pricing_service.dart';
import '../services/marketing_service.dart';

class AiCopilotService {
  final String apiUrl;
  final bool useRemoteServer;

  AiCopilotService({
    this.apiUrl = 'http://localhost:8000/api/ai/copilot',
    this.useRemoteServer = false,
  });

  static Future<ChatMessageModel> processQuery(String userQuery, {String lang = 'mr'}) async {
    // 1. Intent Detection
    final intent = IntentDetector.detectIntent(userQuery);
    final now = DateTime.now();

    // 2. Simulated latency: RAG context retrieval (artisan inventory + sales history + competitor prices)
    await Future.delayed(const Duration(milliseconds: 1100));

    switch (intent) {
      case CopilotIntent.pricing:
        final pricing = PricingService.calculateSmartPrice(
          rawMaterialCost: 110,
          labourCost: 80,
          packagingCost: 30,
          category: 'Bags & Accessories',
          isFestiveSeason: true,
        );

        final text = lang == 'mr'
            ? '💰 **किंमत सल्ला (Smart Pricing Advisor)**\\n\\nतुमच्या **कापडी पिशवीसाठी (Cotton Tote Bag)**:\\n- उत्पादन खर्च: **₹२२०**\\n- बाजारातील सरासरी किंमत: **₹५५०**\\n- **AI शिफारस केलेली विक्री किंमत: ₹४८०**\\n- अपेक्षित नफा: **₹२६० (५४.१% नफा)**\\n\\nया किमतीत तुमची पिशवी बाजारात इतर स्पर्धकांपेक्षा अधिक वेगाने खपेल!'
            : (lang == 'hi'
                ? '💰 **मूल्य निर्धारण सुझाव (Smart Pricing)**\\n\\nआपके **कॉटन बैग (Cotton Tote Bag)** के लिए:\\n- लागत मूल्य: **₹220**\\n- बाजार औसत: **₹550**\\n- **AI अनुशंसित मूल्य: ₹480**\\n- आपका मुनाफा: **₹260 (54.1%)**'
                : '💰 **Smart Pricing Recommendation**\\n\\nFor your **Cotton Tote Bag**:\\n- Production Cost: **₹220**\\n- Market Average: **₹550**\\n- **AI Recommended Selling Price: ₹480**\\n- Expected Profit: **₹260 (54.1% margin)**\\n\\nThis price offers superior competitiveness while securing healthy margins.');

        return ChatMessageModel(
          id: 'copilot_' + now.millisecondsSinceEpoch.toString(),
          text: text,
          isUser: false,
          timestamp: now,
          detectedIntent: intent,
          detectedLanguage: lang,
          widgetType: CopilotWidgetType.pricingCard,
          widgetData: {
            'productName': 'Handcrafted Cotton Tote Bag',
            'recommendedPrice': pricing.recommendedPrice,
            'cost': pricing.costBreakdown.totalCost,
            'profit': pricing.expectedProfit,
            'margin': pricing.profitMargin,
            'marketMin': pricing.minMarketPrice,
            'marketMax': pricing.maxMarketPrice,
          },
          actions: const [
            CopilotAction(label: '💰 Open Full Pricing Engine', route: '/pricing'),
            CopilotAction(label: '🔍 Market Comparison', route: '/comparison'),
          ],
        );

      case CopilotIntent.salesAnalytics:
        final text = lang == 'mr'
            ? '📊 **विक्री विश्लेषण (Sales Analytics Insights)**\\n\\n- या महिन्यात **कापडी पिशव्या (Cotton Bags)** सर्वाधिक विकल्या गेल्या (**३८ नमुने**).\\n- एकूण उत्पन्न: **₹६८,४५०**\\n- एकूण नफा: **₹२९,८००** (गेल्या महिन्यापेक्षा **२५% वाढ**)\\n\\n💡 **टीप**: पैठणी साड्यांची मागणी शनिवार-रविवार जास्त असते.'
            : '📊 **Sales Performance Insights**\\n\\n- Your **Cotton Tote Bags** are your top seller this month with **38 units sold**.\\n- Total Revenue: **₹68,450**\\n- Total Profit: **₹29,800** (+25% MoM growth).\\n\\n💡 **Insight**: Paithani Silk Sarees generate the highest profit per unit (₹5,000/saree).';

        return ChatMessageModel(
          id: 'copilot_' + now.millisecondsSinceEpoch.toString(),
          text: text,
          isUser: false,
          timestamp: now,
          detectedIntent: intent,
          detectedLanguage: lang,
          widgetType: CopilotWidgetType.analyticsCard,
          widgetData: {
            'revenue': 68450.0,
            'profit': 29800.0,
            'topProduct': 'Cotton Tote Bag (38 sold)',
            'growth': '+25% MoM',
          },
          actions: const [
            CopilotAction(label: '📊 View Detailed Analytics', route: '/analytics'),
            CopilotAction(label: '🛒 Manage Active Orders', route: '/orders'),
          ],
        );

      case CopilotIntent.demandPrediction:
        final text = lang == 'mr'
            ? '📈 **दिवाळी सण मागणी अंदाज (Festive Demand Forecast)**\\n\\n१. **मातीचे दिवे आणि पूजा साहित्य**: **१४५% मागणी वाढ (HIGH)** 🔴\\n२. **गिफ्टिंग कापडी पिशव्या**: **७८% मागणी वाढ (HIGH)** 🔴\\n३. **पैठणी साड्या आणि शेले**: **९२% मागणी वाढ (HIGH)** 🔴\\n\\n💡 **सल्ला**: दसऱ्यापूर्वी किमान १५० दिवे आणि ५० बॅगचा साठा तयार ठेवा.'
            : '📈 **Festive Demand Forecast (Diwali & Navratri)**\\n\\n1. **Terracotta Diyas & Puja Decor**: **+145% Surge (HIGH)** 🔴\\n2. **Cotton & Jute Gifting Bags**: **+78% Surge (HIGH)** 🔴\\n3. **Paithani Silk Handlooms**: **+92% Surge (HIGH)** 🔴\\n\\n💡 **Action**: Stock at least 150 diya sets and 50 tote bags before Navratri starts.';

        return ChatMessageModel(
          id: 'copilot_' + now.millisecondsSinceEpoch.toString(),
          text: text,
          isUser: false,
          timestamp: now,
          detectedIntent: intent,
          detectedLanguage: lang,
          widgetType: CopilotWidgetType.demandCard,
          widgetData: {
            'season': 'Festive Season (Diwali & Navratri)',
            'topDemands': [
              {'item': 'Clay Diyas', 'surge': '+145%', 'level': 'HIGH'},
              {'item': 'Paithani Sarees', 'surge': '+92%', 'level': 'HIGH'},
              {'item': 'Cotton Tote Bags', 'surge': '+78%', 'level': 'HIGH'},
            ],
          },
          actions: const [
            CopilotAction(label: '📈 View Full Demand Matrix', route: '/demand-prediction'),
            CopilotAction(label: '📢 Prepare Festive Campaign', route: '/marketing'),
          ],
        );

      case CopilotIntent.marketing:
        final text = lang == 'mr'
            ? '📢 **नवीन ग्राहक मिळवण्यासाठी AI मार्केटिंग उपाय**\\n\\n१. **WhatsApp ब्रॉडकास्ट**: तुमच्या जुन्या २०+ ग्राहकांना नवीन डिझाईनचा फोटो पाठवा.\\n२. **सण कॉम्बो ऑफर**: "२ पिशव्यांवर १ मोफत मातीचा दिवा" अशी ऑफर द्या.\\n३. **B2B बल्क ऑर्डर**: स्थानिक मिठाई आणि कपड्यांच्या दुकानांना भेट द्या.'
            : '📢 **Strategies to Attract More Buyers**\\n\\n1. **WhatsApp Broadcast**: Send curated festive product catalogues to your previous 20+ buyers.\\n2. **Festive Combo**: Offer a Free Clay Diya with every Cotton Bag purchased.\\n3. **B2B Outreach**: Target local sweet shops and corporate gift suppliers for bulk packaging orders.';

        return ChatMessageModel(
          id: 'copilot_' + now.millisecondsSinceEpoch.toString(),
          text: text,
          isUser: false,
          timestamp: now,
          detectedIntent: intent,
          detectedLanguage: lang,
          widgetType: CopilotWidgetType.marketingCard,
          widgetData: {
            'promoText': '✨ खास हस्तकला सण भेट! 100% सेंद्रिय कापडी पिशव्या आणि मोफत मातीचे दिवे. ऑर्डर करण्यासाठी आत्ताच संपर्क करा!',
            'targetAudience': 'Local Families & Corporate Gifting',
          },
          actions: const [
            CopilotAction(label: '📢 Generate WhatsApp Post', route: '/marketing'),
            CopilotAction(label: '🏢 View B2B Marketplace', route: '/b2b'),
          ],
        );

      case CopilotIntent.productComparison:
        final text = lang == 'mr'
            ? '🔍 **बाजारपेठ तुलना (Market Comparison)**\\n\\n- बाजारात अशाच प्रकारच्या कापडी पिशव्या **₹५२० ते ₹६५०** ला विकल्या जातात.\\n- तुमची पिशवी **१००% सेंद्रिय कापूस** आणि हाताने ब्लॉक प्रिंट केलेली असल्यामुळे तिची गुणवत्ता बाजारापेक्षा श्रेष्ठ आहे.\\n- ₹४८० किंमत ठेवल्यास ग्राहक तुमच्याकडे आकर्षित होतील.'
            : '🔍 **Market Comparison Analysis**\\n\\n- Competitor cotton bags sell for **₹520 - ₹650** on e-commerce platforms.\\n- Your product features genuine **100% Organic Hand-block prints**, offering higher artisanal authenticity.\\n- Pricing at ₹480 gives you an unbeatable value advantage.';

        return ChatMessageModel(
          id: 'copilot_' + now.millisecondsSinceEpoch.toString(),
          text: text,
          isUser: false,
          timestamp: now,
          detectedIntent: intent,
          detectedLanguage: lang,
          widgetType: CopilotWidgetType.comparisonCard,
          widgetData: {
            'yourPrice': 480.0,
            'competitorPrice': 650.0,
            'quality': '100% Organic Cotton vs Polyester Blend',
          },
          actions: const [
            CopilotAction(label: '🔍 Detailed Comparison Matrix', route: '/comparison'),
          ],
        );

      case CopilotIntent.catalogue:
        final text = lang == 'mr'
            ? '📝 **उत्पादन वर्णन तयार आहे!**\\n\\n"शुद्ध सेंद्रिय कापसापासून हाताने बनवलेली टिकाऊ कापडी पिशवी. पारंपरिक मोराची नक्षी आणि मजबूत हँडल. खरेदी आणि दैनंदिन वापरासाठी अतिशय उपयुक्त."\\n\\nतुम्ही हे लगेच तुमच्या उत्पादनामध्ये जोडू शकता.'
            : '📝 **AI Generated Product Description**\\n\\n"Eco-friendly handcrafted pure organic cotton tote bag with traditional peacock block print. Durable handles, spacious capacity, washable, and perfect for sustainable shopping."\\n\\nWould you like to publish this to your catalogue?';

        return ChatMessageModel(
          id: 'copilot_' + now.millisecondsSinceEpoch.toString(),
          text: text,
          isUser: false,
          timestamp: now,
          detectedIntent: intent,
          detectedLanguage: lang,
          widgetType: CopilotWidgetType.catalogueCard,
          actions: const [
            CopilotAction(label: '➕ Add to Catalogue', route: '/add-product'),
            CopilotAction(label: '📦 View Catalogue', route: '/catalogue'),
          ],
        );

      case CopilotIntent.generalBusiness:
        final text = lang == 'mr'
            ? '🤖 **मी तुमचा AI व्यवसाय सहाय्यक (NEXORA Copilot) आहे!**\\n\\nमी तुम्हाला मदत करू शकतो:\\n- उत्पादनांची योग्य किंमत ठरवण्यासाठी 💰\\n- विक्री आणि नफ्याचा हिशोब ठेवण्यासाठी 📊\\n- सणासुदीच्या मागणीचा अंदाज घेण्यासाठी 📈\\n- नवीन ग्राहकांसाठी जाहिरात बनवण्यासाठी 📢\\n\\nखालीलपैकी कोणताही प्रश्न विचारा किंवा आवाजात बोला!'
            : '🤖 **Hello! I am your AI Artisan Copilot & Virtual Business Manager.**\\n\\nI can help you with:\\n- Smart Pricing & Profit Margin Calculation 💰\\n- Sales Performance & Revenue Analytics 📊\\n- Festival Demand Forecasting (Diwali/Navratri) 📈\\n- WhatsApp Marketing & Social Captions 📢\\n\\nTap any suggestion below or speak by voice!';

        return ChatMessageModel(
          id: 'copilot_' + now.millisecondsSinceEpoch.toString(),
          text: text,
          isUser: false,
          timestamp: now,
          detectedIntent: intent,
          detectedLanguage: lang,
          actions: const [
            CopilotAction(label: '💰 Check Smart Price', route: '/pricing'),
            CopilotAction(label: '📈 Check Demand', route: '/demand-prediction'),
            CopilotAction(label: '📢 Marketing Assistant', route: '/marketing'),
          ],
        );
    }
  }
}
"""
write("lib/core/services/ai_copilot_service.dart", copilot_service_code)

print("ChatMessageModel and AICopilotService updated.")
