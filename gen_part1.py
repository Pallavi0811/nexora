import os

base = r"C:\Users\LENOVO\.gemini\antigravity\scratch\nexora"

def save(rel, text):
    path = os.path.join(base, rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as f:
        f.write(text.strip() + "\n")
    print(f"Created: {rel}")

# 1. pubspec.yaml
save("pubspec.yaml", """
name: nexora
description: "NEXORA - AI-Powered Digital Commerce and Virtual Business Manager for Traditional Artisans"
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  intl: ^0.19.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0

flutter:
  uses-material-design: true
""")

# 2. analysis_options.yaml
save("analysis_options.yaml", """
include: package:flutter_lints/flutter.yaml

linter:
  rules:
    prefer_const_constructors: true
    prefer_const_declarations: true
    avoid_print: false
""")

# 3. web/index.html
save("web/index.html", """
<!DOCTYPE html>
<html>
<head>
  <base href="$FLUTTER_BASE_HREF">
  <meta charset="UTF-8">
  <meta content="IE=Edge" http-equiv="X-UA-Compatible">
  <meta name="description" content="NEXORA - AI-Powered Digital Commerce and Virtual Business Manager for Traditional Artisans">
  <title>NEXORA - AI Artisan Copilot</title>
</head>
<body>
  <script src="flutter_bootstrap.js" async></script>
</body>
</html>
""")

# 4. core/constants/app_colors.dart
save("lib/core/constants/app_colors.dart", """
import 'package:flutter/material.dart';

class AppColors {
  // Primary Palette - Indian Terracotta & Warm Artisan Tones
  static const Color primary = Color(0xFFC85A32);
  static const Color primaryDark = Color(0xFFA6421F);
  static const Color primaryLight = Color(0xFFF7EBE6);

  // Secondary - Deep Indigo / Royal Craftsman Navy
  static const Color secondary = Color(0xFF203A60);
  static const Color secondaryLight = Color(0xFFE9EFF7);

  // Accent - Warm Golden Marigold / Haldi Yellow
  static const Color accent = Color(0xFFF5A623);
  static const Color accentLight = Color(0xFFFEF6E9);

  // Neutral Background & Surface
  static const Color background = Color(0xFFFAF7F2); // Warm off-white
  static const Color surface = Colors.white;
  static const Color cardBorder = Color(0xFFEAE3D9);

  // Text Colors
  static const Color textPrimary = Color(0xFF1E1E1E);
  static const Color textSecondary = Color(0xFF6B655F);
  static const Color textMuted = Color(0xFF9E9891);

  // Functional / Feedback
  static const Color success = Color(0xFF2E7D32); // Sage / Basil Green for profit
  static const Color successLight = Color(0xFFE8F5E9);
  static const Color warning = Color(0xFFE65100);
  static const Color warningLight = Color(0xFFFFF3E0);
  static const Color error = Color(0xFFC62828);
  static const Color errorLight = Color(0xFFFFEBEE);
  static const Color info = Color(0xFF0277BD);
  static const Color infoLight = Color(0xFFE1F5FE);

  // AI Glow & Badges
  static const Color aiPurple = Color(0xFF7C4DFF);
  static const Color aiPurpleLight = Color(0xFFEDE7F6);
  static const Color aiGradientStart = Color(0xFF6200EA);
  static const Color aiGradientEnd = Color(0xFFC85A32);
}
""")

# 5. core/constants/app_assets.dart
save("lib/core/constants/app_assets.dart", """
class AppAssets {
  static const String logo = 'assets/images/logo.png';
  static const String artisanIllustration = 'assets/images/artisan_hero.png';
  static const String potterySample = 'assets/images/sample_pottery.jpg';
  static const String sareeSample = 'assets/images/sample_saree.jpg';
  static const String bagSample = 'assets/images/sample_bag.jpg';
  static const String diyaSample = 'assets/images/sample_diya.jpg';
}
""")

# 6. core/constants/app_strings.dart
save("lib/core/constants/app_strings.dart", """
class AppStrings {
  static const String appName = 'NEXORA';
  static const String appSubtitle = 'Your AI-Powered Business Manager';
  static const String copilotTitle = 'AI ARTISAN COPILOT';
  static const String copilotSubtitle = 'Your Virtual Business Manager';

  // Supported Languages
  static const Map<String, String> languages = {
    'en': 'English',
    'hi': 'हिन्दी',
    'mr': 'मराठी',
  };

  // Multilingual dictionary
  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'welcome_greeting': 'Hello, Artisan 👋',
      'welcome_subtitle': 'Grow your business with AI',
      'nav_home': 'Home',
      'nav_catalogue': 'Catalogue',
      'nav_add_product': 'Add Product',
      'nav_copilot': 'Copilot',
      'nav_orders': 'Orders',
      'total_products': 'Total Products',
      'total_sales': 'Total Sales',
      'total_revenue': 'Total Revenue',
      'total_profit': 'Total Profit',
      'quick_actions': 'Quick AI Tools',
      'add_product': 'Add Product',
      'voice_catalogue': 'Voice Catalogue',
      'smart_pricing': 'Smart Pricing',
      'compare_products': 'Compare Products',
      'sales_analytics': 'Sales Analytics',
      'demand_prediction': 'Demand Prediction',
      'marketing_assistant': 'Marketing Assistant',
      'ai_artisan_copilot': 'AI Artisan Copilot',
      'best_selling': 'Best Selling Product',
      'recent_orders': 'Recent Orders',
      'ai_recommendation': 'AI Recommendation',
      'continue_btn': 'Continue',
      'get_started': 'Get Started',
      'login': 'Login',
      'register': 'Register',
      'verify_otp': 'Verify OTP',
      'phone_number': 'Mobile Number',
      'full_name': 'Full Name',
      'location': 'Location / City',
      'select_role': 'Select Your Role',
      'role_artisan': '👩‍🎨 Artisan / Seller',
      'role_customer': '🛒 Customer',
      'role_b2b': '🏢 B2B Buyer',
      'describe_voice': 'Describe your product by voice',
      'enhance_image': 'Enhance Image',
      'generate_description': 'Generate Description',
      'get_smart_price': 'Get Smart Price',
      'publish_product': 'Publish Product',
    },
    'hi': {
      'welcome_greeting': 'नमस्ते, कारीगर 👋',
      'welcome_subtitle': 'AI के साथ अपना व्यापार बढ़ाएं',
      'nav_home': 'होम',
      'nav_catalogue': 'कैटलॉग',
      'nav_add_product': 'उत्पाद जोड़ें',
      'nav_copilot': 'को-पायलट',
      'nav_orders': 'ऑर्डर्स',
      'total_products': 'कुल उत्पाद',
      'total_sales': 'कुल बिक्री',
      'total_revenue': 'कुल आय',
      'total_profit': 'कुल मुनाफा',
      'quick_actions': 'AI टूल्स',
      'add_product': 'उत्पाद जोड़ें',
      'voice_catalogue': 'आवाज से कैटलॉग',
      'smart_pricing': 'सही मूल्य निर्धारण',
      'compare_products': 'उत्पादों की तुलना',
      'sales_analytics': 'बिक्री विश्लेषण',
      'demand_prediction': 'मांग का अनुमान',
      'marketing_assistant': 'मार्केटिंग सहायक',
      'ai_artisan_copilot': 'AI कारीगर को-पायलट',
      'best_selling': 'सबसे ज्यादा बिकने वाला उत्पाद',
      'recent_orders': 'हाल के ऑर्डर्स',
      'ai_recommendation': 'AI सुझाव',
      'continue_btn': 'आगे बढ़ें',
      'get_started': 'शुरू करें',
      'login': 'लॉग इन',
      'register': 'पंजीकरण करें',
      'verify_otp': 'OTP सत्यापित करें',
      'phone_number': 'मोबाइल नंबर',
      'full_name': 'पूरा नाम',
      'location': 'स्थान / शहर',
      'select_role': 'अपनी भूमिका चुनें',
      'role_artisan': '👩‍🎨 कारीगर / विक्रेता',
      'role_customer': '🛒 ग्राहक',
      'role_b2b': '🏢 थोक खरीदार (B2B)',
      'describe_voice': 'आवाज में अपने उत्पाद का वर्णन करें',
      'enhance_image': 'फोटो सुधारें',
      'generate_description': 'विवरण तैयार करें',
      'get_smart_price': 'सही कीमत जानें',
      'publish_product': 'उत्पाद प्रकाशित करें',
    },
    'mr': {
      'welcome_greeting': 'नमस्कार, कारागीर 👋',
      'welcome_subtitle': 'AI च्या मदतीने आपला व्यवसाय वाढवा',
      'nav_home': 'मुख्यपृष्ठ',
      'nav_catalogue': 'कॅटलॉग',
      'nav_add_product': 'वस्तू जोडा',
      'nav_copilot': 'को-पायलट',
      'nav_orders': 'ऑर्डर्स',
      'total_products': 'एकूण उत्पादने',
      'total_sales': 'एकूण विक्री',
      'total_revenue': 'एकूण उत्पन्न',
      'total_profit': 'एकूण नफा',
      'quick_actions': 'AI टूल्स',
      'add_product': 'वस्तू जोडा',
      'voice_catalogue': 'आवाजातून कॅटलॉग',
      'smart_pricing': 'योग्य किंमत सल्ला',
      'compare_products': 'बाजारातील तुलना',
      'sales_analytics': 'विक्री विश्लेषण',
      'demand_prediction': 'मागणी अंदाज',
      'marketing_assistant': 'मार्केटिंग मदतनीस',
      'ai_artisan_copilot': 'AI कारागीर को-पायलट',
      'best_selling': 'सर्वाधिक खपाचे उत्पादन',
      'recent_orders': 'नुकत्याच आलेल्या ऑर्डर्स',
      'ai_recommendation': 'AI व्यावसायिक सल्ला',
      'continue_btn': 'पुढे जा',
      'get_started': 'सुरू करा',
      'login': 'लॉग इन करा',
      'register': 'नोंदणी करा',
      'verify_otp': 'OTP तपासा',
      'phone_number': 'मोबाईल नंबर',
      'full_name': 'पूर्ण नाव',
      'location': 'गाव / शहर',
      'select_role': 'आपली भूमिका निवडा',
      'role_artisan': '👩‍🎨 कारागीर / उत्पादक',
      'role_customer': '🛒 ग्राहक',
      'role_b2b': '🏢 घाऊक व्यापारी (B2B)',
      'describe_voice': 'तुमच्या उत्पादनाबद्दल आवाजात सांगा',
      'enhance_image': 'फोटो सुधारित करा',
      'generate_description': 'उत्पादनाचे वर्णन बनवा',
      'get_smart_price': 'योग्य किंमत ठरवा',
      'publish_product': 'उत्पादन प्रकाशित करा',
    },
  };

  static String get(String key, {String lang = 'en'}) {
    return _localizedValues[lang]?[key] ?? _localizedValues['en']?[key] ?? key;
  }
}
""")

# 7. core/utils/formatters.dart
save("lib/core/utils/formatters.dart", """
import 'package:intl/intl.dart';

class Formatters {
  static String formatCurrency(double amount) {
    final format = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);
    return format.format(amount);
  }

  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  static String formatDateTime(DateTime date) {
    return DateFormat('dd MMM yyyy, hh:mm a').format(date);
  }

  static String formatPercentage(double percent) {
    return '\${percent.toStringAsFixed(1)}%';
  }
}
""")

# 8. core/utils/intent_detector.dart
save("lib/core/utils/intent_detector.dart", """
enum CopilotIntent {
  pricing,
  salesAnalytics,
  demandPrediction,
  marketing,
  catalogue,
  productComparison,
  generalBusiness,
}

class IntentDetector {
  static CopilotIntent detectIntent(String query) {
    final q = query.toLowerCase();

    // Marathi / Hindi / English keyword matches
    if (q.contains('किंमत') || q.contains('भाव') || q.contains('कीमत') ||
        q.contains('दाम') || q.contains('price') || q.contains('rate') ||
        q.contains('cost') || q.contains('profit') || q.contains('नफा') || q.contains('मुनाफा')) {
      return CopilotIntent.pricing;
    }

    if (q.contains('विकले') || q.contains('खप') || q.contains('बिक्री') ||
        q.contains('बिका') || q.contains('sales') || q.contains('sold') ||
        q.contains('revenue') || q.contains('कमाई') || q.contains('उत्पन्न')) {
      return CopilotIntent.salesAnalytics;
    }

    if (q.contains('दिवाळी') || q.contains('सण') || q.contains('दिवाली') ||
        q.contains('त्योहार') || q.contains('demand') || q.contains('मांग') ||
        q.contains('मागणी') || q.contains('trend') || q.contains('season') || q.contains('हंगाम')) {
      return CopilotIntent.demandPrediction;
    }

    if (q.contains('ग्राहक') || q.contains('कस्टमर') || q.contains('customer') ||
        q.contains('मार्केटिंग') || q.contains('marketing') || q.contains('promote') ||
        q.contains('whatsapp') || q.contains('advertisement') || q.contains('जाहिरात')) {
      return CopilotIntent.marketing;
    }

    if (q.contains('तुलना') || q.contains('compare') || q.contains('similar') ||
        q.contains('दुसरे') || q.contains('मार्केट') || q.contains('स्पर्धक')) {
      return CopilotIntent.productComparison;
    }

    if (q.contains('description') || q.contains('वर्णन') || q.contains('नाव') ||
        q.contains('कॅटलॉग') || q.contains('catalogue') || q.contains('फोटो') || q.contains('photo')) {
      return CopilotIntent.catalogue;
    }

    return CopilotIntent.generalBusiness;
  }

  static String getIntentLabel(CopilotIntent intent, {String lang = 'en'}) {
    switch (intent) {
      case CopilotIntent.pricing:
        return lang == 'mr' ? '💰 किंमत निर्धारण' : (lang == 'hi' ? '💰 मूल्य निर्धारण' : '💰 Pricing Advisor');
      case CopilotIntent.salesAnalytics:
        return lang == 'mr' ? '📊 विक्री विश्लेषण' : (lang == 'hi' ? '📊 बिक्री विश्लेषण' : '📊 Sales Analytics');
      case CopilotIntent.demandPrediction:
        return lang == 'mr' ? '📈 सण/मागणी अंदाज' : (lang == 'hi' ? '📈 मांग पूर्वानुमान' : '📈 Demand Prediction');
      case CopilotIntent.marketing:
        return lang == 'mr' ? '📢 ग्राहक व मार्केटिंग' : (lang == 'hi' ? '📢 विपणन व ग्राहक' : '📢 Marketing Strategy');
      case CopilotIntent.productComparison:
        return lang == 'mr' ? '🔍 बाजार तुलना' : (lang == 'hi' ? '🔍 बाजार तुलना' : '🔍 Market Comparison');
      case CopilotIntent.catalogue:
        return lang == 'mr' ? '📝 उत्पादन कॅटलॉग' : (lang == 'hi' ? '📝 उत्पाद कैटलॉग' : '📝 Product Catalogue');
      case CopilotIntent.generalBusiness:
        return lang == 'mr' ? '🤖 व्यावसायिक सल्ला' : (lang == 'hi' ? '🤖 व्यापार परामर्श' : '🤖 Business Advisor');
    }
  }
}
""")

print("Constants and Utils created successfully.")
