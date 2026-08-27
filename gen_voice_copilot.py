import os
import base64

base = r"C:\Users\LENOVO\.gemini\antigravity\scratch\nexora"

def save(rel, content):
    p = os.path.join(base, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w", encoding="utf-8") as f:
        f.write(content.strip() + "\n")
    print("Created:", rel)

# 1. voice_catalogue_screen.dart
voice_code = """import 'package:flutter/material.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/product_model.dart';
import '../../core/services/speech_service.dart';
import '../../core/services/translation_service.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/voice_mic_button.dart';
import '../../core/widgets/ai_badge.dart';
import '../../shared/app_state.dart';

class VoiceCatalogueScreen extends StatefulWidget {
  const VoiceCatalogueScreen({super.key});

  @override
  State<VoiceCatalogueScreen> createState() => _VoiceCatalogueScreenState();
}

class _VoiceCatalogueScreenState extends State<VoiceCatalogueScreen> {
  bool _isListening = false;
  bool _isProcessing = false;
  String _transcript = '';
  Map<String, String> _translations = {};
  bool _hasResult = false;

  final SpeechService _speechService = SpeechService();

  void _startListening() async {
    setState(() {
      _isListening = true;
      _hasResult = false;
    });

    final text = await _speechService.listenAndTranscribe(
      languageCode: AppState().selectedLanguage,
    );

    setState(() {
      _isListening = false;
      _isProcessing = true;
      _transcript = text;
    });

    final trans = await TranslationService.translateAll(
      text,
      AppState().selectedLanguage,
    );

    setState(() {
      _isProcessing = false;
      _translations = trans;
      _hasResult = true;
    });
  }

  void _addToCatalogue() {
    final newProduct = ProductModel(
      id: 'prod_' + DateTime.now().millisecondsSinceEpoch.toString(),
      artisanId: AppState().currentUser.id,
      artisanName: AppState().currentUser.name,
      artisanLocation: AppState().currentUser.location,
      name: _translations['en'] != null && _translations['en']!.contains('Paithani')
          ? 'Handloom Pure Silk Paithani Saree'
          : 'Handcrafted Organic Cotton Bag',
      description: _translations['en'] ?? _transcript,
      category: _translations['en'] != null && _translations['en']!.contains('Paithani')
          ? 'Textiles & Sarees'
          : 'Bags & Accessories',
      material: '100% Organic Cotton / Pure Silk',
      images: const [
        'https://images.unsplash.com/photo-1544816155-12df9643f363?auto=format&fit=crop&w=600&q=80',
      ],
      productionCost: 220.0,
      rawMaterialCost: 110.0,
      labourCost: 80.0,
      packagingCost: 30.0,
      sellingPrice: 480.0,
      quantity: 30,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    AppState().addProduct(newProduct);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('🎉 Voice Created Product Published to Catalogue!'),
        backgroundColor: AppColors.success,
      ),
    );

    Navigator.pushReplacementNamed(context, AppRoutes.mainNav);
    AppState().setNavIndex(1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Voice-First Catalogue'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.accentLight,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.accent.withOpacity(0.4)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.record_voice_over_rounded, color: AppColors.accent, size: 24),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Whisper + IndicTrans2 AI pipeline: Speak naturally in Marathi, Hindi, or English.',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              VoiceMicButton(
                isListening: _isListening,
                size: 96,
                label: 'Tap to speak about your product (उत्पादनाबद्दल बोला)',
                onStart: _startListening,
                onStop: () => setState(() => _isListening = false),
              ),
              const SizedBox(height: 24),
              if (_isProcessing)
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(color: AppColors.primary, strokeWidth: 2.5),
                      ),
                      SizedBox(width: 14),
                      Text(
                        'AI Speech-to-Text & Translation processing...',
                        style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
              if (_hasResult) ...[
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.cardBorder),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AiBadge(label: 'AI Extracted Product Details'),
                          Text('100% Match', style: TextStyle(color: AppColors.success, fontWeight: FontWeight.w700, fontSize: 12)),
                        ],
                      ),
                      const Divider(height: 22),
                      const Text('Original Voice Transcript (मराठी/हिंदी):', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppColors.textMuted)),
                      const SizedBox(height: 4),
                      Text('\"' + _transcript + '\"', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.primaryDark, fontStyle: FontStyle.italic)),
                      const SizedBox(height: 14),
                      const Text('AI English Translation:', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppColors.textMuted)),
                      const SizedBox(height: 4),
                      Text(_translations['en'] ?? _transcript, style: const TextStyle(fontSize: 14, color: AppColors.textPrimary)),
                      const SizedBox(height: 14),
                      const Text('AI Hindi Translation:', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppColors.textMuted)),
                      const SizedBox(height: 4),
                      Text(_translations['hi'] ?? _transcript, style: const TextStyle(fontSize: 14, color: AppColors.textPrimary)),
                      const SizedBox(height: 20),
                      CustomButton(
                        text: 'Approve & Publish to Catalogue (कॅटलॉगमध्ये जोडा)',
                        icon: Icons.check_circle_rounded,
                        onPressed: _addToCatalogue,
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 30),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Suggested Phrases to Try:', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
              ),
              const SizedBox(height: 10),
              _buildSuggestionChip('🚩 \"ही हाताने बनवलेली कापडी पिशवी आहे. १००% कापूस वापरला आहे.\"'),
              _buildSuggestionChip('🚩 \"ही येवल्याची अस्सल रेशमी पैठणी साडी आहे. लग्नासाठी उत्तम आहे.\"'),
              _buildSuggestionChip('🇮🇳 \"यह मिट्टी के १२ दीयों का सेट है जो हाथ से बनाए गए हैं।\"'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuggestionChip(String text) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Text(text, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
    );
  }
}
"""
save("lib/features/voice_catalogue/voice_catalogue_screen.dart", voice_code)

# 2. ai_copilot_screen.dart
copilot_code = """import 'package:flutter/material.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/chat_message_model.dart';
import '../../core/services/ai_copilot_service.dart';
import '../../core/services/speech_service.dart';
import '../../core/utils/intent_detector.dart';
import '../../core/widgets/ai_badge.dart';
import '../../shared/app_state.dart';

class AiCopilotScreen extends StatefulWidget {
  const AiCopilotScreen({super.key});

  @override
  State<AiCopilotScreen> createState() => _AiCopilotScreenState();
}

class _AiCopilotScreenState extends State<AiCopilotScreen> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;
  bool _isListening = false;

  final List<ChatMessageModel> _messages = [];

  final List<Map<String, dynamic>> _quickQuestions = [
    {
      'icon': '💰',
      'query': 'माझ्या या वस्तूची किंमत किती ठेवू?',
      'sub': 'What price should I keep?',
    },
    {
      'icon': '📊',
      'query': 'माझे कोणते product जास्त विकले?',
      'sub': 'Which product sells the most?',
    },
    {
      'icon': '📈',
      'query': 'दिवाळीत कोणते product बनवू?',
      'sub': 'What should I make for Diwali?',
    },
    {
      'icon': '📢',
      'query': 'माझ्या उत्पादनाला ग्राहक मिळत नाहीत.',
      'sub': 'How can I get more customers?',
    },
    {
      'icon': '📝',
      'query': 'या product ची description तयार कर.',
      'sub': 'Create product description',
    },
  ];

  @override
  void initState() {
    super.initState();
    _messages.add(
      ChatMessageModel(
        id: 'welcome_msg',
        text: '👋 **नमस्कार रामेश्वरजी!** मी आपला **AI Artisan Copilot** — व्हर्च्युअल बिझनेस मॅनेजर आहे.\\n\\nमी तुम्हाला उत्पादन किंमत, विक्री वाढ, सणासुदीची मागणी, आणि मार्केटिंगमध्ये मदत करू शकतो. खालील प्रश्न निवडा किंवा आवाजात विचारा!',
        isUser: false,
        timestamp: DateTime.now(),
        detectedIntent: CopilotIntent.generalBusiness,
        actions: const [
          CopilotAction(label: '💰 Check Smart Price', route: '/pricing'),
          CopilotAction(label: '📈 Festive Demand', route: '/demand-prediction'),
        ],
      ),
    );
  }

  void _sendMessage(String query) async {
    if (query.trim().isEmpty) return;

    final userMsg = ChatMessageModel(
      id: 'user_' + DateTime.now().millisecondsSinceEpoch.toString(),
      text: query,
      isUser: true,
      timestamp: DateTime.now(),
    );

    setState(() {
      _messages.add(userMsg);
      _isTyping = true;
      _textController.clear();
    });

    _scrollToBottom();

    final response = await AiCopilotService.processQuery(
      query,
      lang: AppState().selectedLanguage,
    );

    if (mounted) {
      setState(() {
        _messages.add(response);
        _isTyping = false;
      });
      _scrollToBottom();
    }
  }

  void _handleVoiceQuery() async {
    setState(() => _isListening = true);
    final speech = SpeechService();
    final text = await speech.listenAndTranscribe(languageCode: AppState().selectedLanguage);
    setState(() => _isListening = false);
    _sendMessage(text);
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 150), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final lang = AppState().selectedLanguage;

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.auto_awesome, color: AppColors.aiPurple, size: 20),
                SizedBox(width: 6),
                Text('AI ARTISAN COPILOT', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 0.5)),
              ],
            ),
            Text(
              'Your Virtual Business Manager',
              style: TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Clear Chat',
            onPressed: () {
              setState(() => _messages.clear());
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 72,
              padding: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.white,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _quickQuestions.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final q = _quickQuestions[index];
                  return InkWell(
                    onTap: () => _sendMessage(q['query'] as String),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                      ),
                      child: Row(
                        children: [
                          Text(q['icon'] as String, style: const TextStyle(fontSize: 16)),
                          const SizedBox(width: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                q['query'] as String,
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.primaryDark),
                              ),
                              Text(
                                q['sub'] as String,
                                style: const TextStyle(fontSize: 10, color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const Divider(height: 1, color: AppColors.cardBorder),
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final msg = _messages[index];
                  return _buildMessageBubble(msg);
                },
              ),
            ),
            if (_isTyping)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: AppColors.aiPurpleLight,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.auto_awesome, color: AppColors.aiPurple, size: 16),
                    ),
                    const SizedBox(width: 10),
                    const Text('AI Copilot is thinking...', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.aiPurple)),
                  ],
                ),
              ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  InkWell(
                    onTap: _handleVoiceQuery,
                    borderRadius: BorderRadius.circular(24),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: _isListening ? Colors.redAccent : AppColors.primaryLight,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _isListening ? Icons.stop : Icons.mic_rounded,
                        color: _isListening ? Colors.white : AppColors.primary,
                        size: 22,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _textController,
                      onSubmitted: _sendMessage,
                      decoration: InputDecoration(
                        hintText: lang == 'mr' ? 'प्रश्न विचारा किंवा आवाजात बोला...' : 'Ask your business question...',
                        hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        filled: true,
                        fillColor: AppColors.background,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.send_rounded, color: AppColors.primary),
                    onPressed: () => _sendMessage(_textController.text),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessageModel msg) {
    if (msg.isUser) {
      return Align(
        alignment: Alignment.centerRight,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12, left: 40),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: const BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(18),
              topRight: Radius.circular(18),
              bottomLeft: Radius.circular(18),
            ),
          ),
          child: Text(
            msg.text,
            style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ),
      );
    }

    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16, right: 30),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(18),
            bottomRight: Radius.circular(18),
          ),
          border: Border.all(color: AppColors.cardBorder),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.auto_awesome, color: AppColors.aiPurple, size: 16),
                    SizedBox(width: 6),
                    Text(
                      'AI Business Copilot',
                      style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12, color: AppColors.aiPurple),
                    ),
                  ],
                ),
                if (msg.detectedIntent != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      IntentDetector.getIntentLabel(msg.detectedIntent!, lang: AppState().selectedLanguage),
                      style: const TextStyle(color: AppColors.primaryDark, fontSize: 10, fontWeight: FontWeight.w700),
                    ),
                  ),
              ],
            ),
            const Divider(height: 16),
            Text(
              msg.text.replaceAll('\\\\n', '\\n'),
              style: const TextStyle(fontSize: 14, color: AppColors.textPrimary, height: 1.45),
            ),
            if (msg.actions != null && msg.actions!.isNotEmpty) ...[
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: msg.actions!.map((action) {
                  return ElevatedButton.icon(
                    onPressed: () => Navigator.pushNamed(context, action.route),
                    icon: const Icon(Icons.arrow_forward_rounded, size: 14),
                    label: Text(action.label, style: const TextStyle(fontSize: 12)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      minimumSize: const Size(0, 36),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
"""
save("lib/features/ai_copilot/ai_copilot_screen.dart", copilot_code)

print("Voice Catalogue and AI Copilot screens created.")
