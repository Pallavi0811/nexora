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
