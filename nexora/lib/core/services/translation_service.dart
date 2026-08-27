abstract class ITranslationService {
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
