abstract class ISpeechToTextService {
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
