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
