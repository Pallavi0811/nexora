import 'package:flutter/material.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/chat_message_model.dart';
import '../../core/services/ai_copilot_service.dart';
import '../../core/services/speech_service.dart';
import '../../core/utils/intent_detector.dart';
import '../../core/utils/formatters.dart';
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
      'intent': 'Pricing',
    },
    {
      'icon': '📊',
      'query': 'माझे कोणते product जास्त विकले?',
      'sub': 'Which product sells the most?',
      'intent': 'Sales',
    },
    {
      'icon': '📈',
      'query': 'दिवाळीत कोणते product बनवू?',
      'sub': 'What should I make for Diwali?',
      'intent': 'Demand',
    },
    {
      'icon': '📢',
      'query': 'माझ्या उत्पादनाला ग्राहक मिळत नाहीत.',
      'sub': 'How can I get more customers?',
      'intent': 'Marketing',
    },
    {
      'icon': '🔍',
      'query': 'माझ्या उत्पादनाची बाजारातील तुलना कर.',
      'sub': 'Compare with market competitors',
      'intent': 'Comparison',
    },
    {
      'icon': '📝',
      'query': 'या product ची description तयार कर.',
      'sub': 'Generate product description',
      'intent': 'Catalogue',
    },
  ];

  @override
  void initState() {
    super.initState();
    _messages.add(
      ChatMessageModel(
        id: 'welcome_msg',
        text: '👋 **नमस्कार रामेश्वरजी!** मी आपला **AI Artisan Copilot** — व्हर्च्युअल बिझनेस मॅनेजर आहे.\n\nमी आपल्या हस्तकला व्यवसायाची विक्री, योग्य किंमत, सणासुदीची मागणी, आणि ग्राहक वाढवण्यासाठी सज्ज आहे. खालीलपैकी कोणताही प्रश्न निवडा किंवा आवाजात बोला!',
        isUser: false,
        timestamp: DateTime.now(),
        detectedIntent: CopilotIntent.generalBusiness,
        actions: const [
          CopilotAction(label: '💰 Check Smart Price', route: '/pricing'),
          CopilotAction(label: '📈 Festive Demand', route: '/demand-prediction'),
          CopilotAction(label: '📢 Marketing Assistant', route: '/marketing'),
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
    final user = AppState().currentUser;
    final lang = AppState().selectedLanguage;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.auto_awesome, color: AppColors.aiPurple, size: 20),
                SizedBox(width: 6),
                Text('AI ARTISAN COPILOT', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 0.5)),
              ],
            ),
            Text(
              'Virtual Business Manager • ',
              style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Reset Conversation',
            onPressed: () {
              setState(() {
                _messages.clear();
                _messages.add(
                  ChatMessageModel(
                    id: 'welcome_reset',
                    text: '👋 संभाषण रीसेट झाले. नवीन प्रश्न विचारा!',
                    isUser: false,
                    timestamp: DateTime.now(),
                    detectedIntent: CopilotIntent.generalBusiness,
                  ),
                );
              });
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Quick Business Question Chips Carousel
            Container(
              height: 74,
              padding: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.white,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _quickQuestions.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final q = _quickQuestions[index];
                  return InkWell(
                    onTap: () => _sendMessage(q['query'] as String),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFAF4EE), Color(0xFFF6ECE1)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.primary.withOpacity(0.25)),
                      ),
                      child: Row(
                        children: [
                          Text(q['icon'] as String, style: const TextStyle(fontSize: 18)),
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

            // Messages List Stream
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

            // Live AI Thinking indicator
            if (_isTyping)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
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
                    const Text(
                      'AI Business Copilot is retrieving data and thinking...',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.aiPurple),
                    ),
                  ],
                ),
              ),

            // Dual Voice & Text Input Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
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
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _textController,
                      onSubmitted: _sendMessage,
                      decoration: InputDecoration(
                        hintText: lang == 'mr' ? 'व्यवसाय प्रश्न विचारा किंवा बोला...' : 'Ask business question or speak...',
                        hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
          margin: const EdgeInsets.only(bottom: 12, left: 50),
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
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with Intent Tag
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

            // Message text
            Text(
              msg.text.replaceAll('\\n', '\n'),
              style: const TextStyle(fontSize: 14, color: AppColors.textPrimary, height: 1.45),
            ),

            // Embedded Actionable Visual Widget
            if (msg.widgetType != CopilotWidgetType.none && msg.widgetData != null) ...[
              const SizedBox(height: 12),
              _buildEmbeddedWidget(msg.widgetType, msg.widgetData!),
            ],

            // Actionable Navigation Buttons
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

  Widget _buildEmbeddedWidget(CopilotWidgetType type, Map<String, dynamic> data) {
    switch (type) {
      case CopilotWidgetType.pricingCard:
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF9F6F0),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Recommended Price', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                  Text(
                    Formatters.formatCurrency((data['recommendedPrice'] as num).toDouble()),
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.primary),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: AppColors.successLight, borderRadius: BorderRadius.circular(8)),
                child: Text(
                  '+' + Formatters.formatCurrency((data['profit'] as num).toDouble()) + ' Profit',
                  style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.w800, fontSize: 11),
                ),
              ),
            ],
          ),
        );

      case CopilotWidgetType.analyticsCard:
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F4F9),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.secondary.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  const Text('Revenue', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                  Text(Formatters.formatCurrency((data['revenue'] as num).toDouble()), style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: AppColors.secondary)),
                ],
              ),
              Column(
                children: [
                  const Text('Net Profit', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                  Text(Formatters.formatCurrency((data['profit'] as num).toDouble()), style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: AppColors.success)),
                ],
              ),
              Column(
                children: [
                  const Text('MoM Growth', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                  Text(data['growth'].toString(), style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: AppColors.primary)),
                ],
              ),
            ],
          ),
        );

      case CopilotWidgetType.demandCard:
        final list = (data['topDemands'] as List<dynamic>?) ?? [];
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF7ED),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.warning.withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: list.map((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('• ' + item['item'].toString(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                    Text(item['surge'].toString(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.redAccent)),
                  ],
                ),
              );
            }).toList(),
          ),
        );

      case CopilotWidgetType.marketingCard:
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF2F9F2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.success.withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Suggested Promotional Copy:', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.success)),
              const SizedBox(height: 4),
              Text(data['promoText'].toString(), style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic)),
            ],
          ),
        );

      default:
        return const SizedBox();
    }
  }
}
