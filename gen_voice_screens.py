import os
from writer import write

# 1. voice_catalogue_screen.dart
screen_code = """import 'package:flutter/material.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/voice_catalogue_result_model.dart';
import '../../core/services/speech_to_text_service.dart';
import '../../core/services/translation_service.dart';
import '../../core/services/description_generation_service.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/voice_mic_button.dart';
import '../../core/widgets/ai_badge.dart';
import '../../shared/app_state.dart';
import 'voice_description_review_screen.dart';

enum VoiceStep { idle, listening, transcribing, translating, generatingLlm, completed }

class VoiceCatalogueScreen extends StatefulWidget {
  const VoiceCatalogueScreen({super.key});

  @override
  State<VoiceCatalogueScreen> createState() => _VoiceCatalogueScreenState();
}

class _VoiceCatalogueScreenState extends State<VoiceCatalogueScreen> with SingleTickerProviderStateMixin {
  VoiceStep _currentStep = VoiceStep.idle;
  String _selectedLang = 'mr';
  String _transcript = '';
  Map<String, String> _translations = {};
  VoiceCatalogueResultModel? _generatedResult;

  final SpeechToTextService _sttService = SpeechToTextService();
  final TranslationService _transService = TranslationService();
  final DescriptionGenerationService _descService = DescriptionGenerationService();

  late AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _selectedLang = AppState().selectedLanguage;
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  void _startVoiceWorkflow([String? presetText]) async {
    setState(() {
      _currentStep = VoiceStep.listening;
      _transcript = '';
      _translations = {};
      _generatedResult = null;
    });

    String recognizedText = '';
    if (presetText != null) {
      await Future.delayed(const Duration(milliseconds: 800));
      recognizedText = presetText;
    } else {
      await Future.delayed(const Duration(milliseconds: 1500));
      recognizedText = await _sttService.stopRecordingAndTranscribe(language: _selectedLang);
    }

    if (!mounted) return;
    setState(() {
      _transcript = recognizedText;
      _currentStep = VoiceStep.transcribing;
    });

    // Step 2 -> Step 3 Translation
    await Future.delayed(const Duration(milliseconds: 800));
    final trans = await _transService.translateToAll(recognizedText, sourceLang: _selectedLang);

    if (!mounted) return;
    setState(() {
      _translations = trans;
      _currentStep = VoiceStep.translating;
    });

    // Step 3 -> Step 4 LLM Generation
    await Future.delayed(const Duration(milliseconds: 900));
    setState(() => _currentStep = VoiceStep.generatingLlm);

    final result = await _descService.generateProductDescription(
      transcript: recognizedText,
      language: _selectedLang,
    );

    if (!mounted) return;
    setState(() {
      _generatedResult = result;
      _currentStep = VoiceStep.completed;
    });

    // Auto navigate to Review & Approval Screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VoiceDescriptionReviewScreen(initialResult: result),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Voice-First Catalogue AI'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Language Selector Pills
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Speaking In:', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                    Row(
                      children: [
                        _buildLangChip('mr', '🚩 मराठी'),
                        const SizedBox(width: 6),
                        _buildLangChip('hi', '🇮🇳 हिन्दी'),
                        const SizedBox(width: 6),
                        _buildLangChip('en', '🌐 English'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Visual 4-Stage Progress Stepper
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStepBadge(1, 'Voice Input', _currentStep == VoiceStep.listening, Icons.mic),
                    const Icon(Icons.arrow_forward, size: 12, color: AppColors.textMuted),
                    _buildStepBadge(2, 'Whisper STT', _currentStep == VoiceStep.transcribing, Icons.transcribe),
                    const Icon(Icons.arrow_forward, size: 12, color: AppColors.textMuted),
                    _buildStepBadge(3, 'IndicTrans2', _currentStep == VoiceStep.translating, Icons.translate),
                    const Icon(Icons.arrow_forward, size: 12, color: AppColors.textMuted),
                    _buildStepBadge(4, 'LLM Copy', _currentStep == VoiceStep.generatingLlm || _currentStep == VoiceStep.completed, Icons.auto_awesome),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Animated Pulsing Mic
              VoiceMicButton(
                isListening: _currentStep == VoiceStep.listening,
                size: 110,
                label: _getMicStatusLabel(),
                onStart: () => _startVoiceWorkflow(),
                onStop: () => setState(() => _currentStep = VoiceStep.idle),
              ),

              const SizedBox(height: 28),

              // Live Status Box
              if (_currentStep != VoiceStep.idle)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(color: AppColors.primary, strokeWidth: 2.5),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          _getProcessingStatusText(),
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppColors.primaryDark),
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 32),

              // 1-Tap Sample Voice Presets for Instant Testing
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Tap a regional phrase to test workflow:', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
              ),
              const SizedBox(height: 12),

              _buildSampleAudioCard(
                title: 'Cotton Tote Bag (कापडी पिशवी)',
                lang: 'Marathi',
                phrase: 'ही हाताने बनवलेली १००% सेंद्रिय कापसाची कापडी पिशवी आहे. मोराची ब्लॉक प्रिंट नक्षी आणि मजबूत हँडल आहे.',
                icon: '🛍️',
                onTap: () {
                  setState(() => _selectedLang = 'mr');
                  _startVoiceWorkflow('ही हाताने बनवलेली १००% सेंद्रिय कापसाची कापडी पिशवी आहे. मोराची ब्लॉक प्रिंट नक्षी आणि मजबूत हँडल आहे.');
                },
              ),
              const SizedBox(height: 10),

              _buildSampleAudioCard(
                title: 'Paithani Silk Saree (पैठणी साडी)',
                lang: 'Marathi',
                phrase: 'ही येवल्याची अस्सल हातमागावर विणलेली पैठणी साडी आहे. शुद्ध तुतीचे रेशीम आणि सोन्याच्या जरीचा पदर आहे.',
                icon: '🥻',
                onTap: () {
                  setState(() => _selectedLang = 'mr');
                  _startVoiceWorkflow('ही येवल्याची अस्सल हातमागावर विणलेली पैठणी साडी आहे. शुद्ध तुतीचे रेशीम आणि सोन्याच्या जरीचा पदर आहे.');
                },
              ),
              const SizedBox(height: 10),

              _buildSampleAudioCard(
                title: 'Clay Diwali Diyas (मातीचे दिवे)',
                lang: 'Hindi',
                phrase: 'यह प्राकृतिक मिट्टी के १२ दीयों का सेट है जो हाथ से चाक पर बनाए गए हैं। दिवाली पूजा हेतु उत्तम।',
                icon: '🪔',
                onTap: () {
                  setState(() => _selectedLang = 'hi');
                  _startVoiceWorkflow('यह प्राकृतिक मिट्टी के १२ दीयों का सेट है जो हाथ से चाक पर बनाए गए हैं। दिवाली पूजा हेतु उत्तम।');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLangChip(String code, String label) {
    final isSelected = _selectedLang == code;
    return InkWell(
      onTap: () => setState(() => _selectedLang = code),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.background,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textPrimary,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget _buildStepBadge(int num, String label, bool isActive, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primary : AppColors.primaryLight,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: isActive ? Colors.white : AppColors.primary, size: 16),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: isActive ? FontWeight.w800 : FontWeight.w600,
            color: isActive ? AppColors.primary : AppColors.textMuted,
          ),
        ),
      ],
    );
  }

  String _getMicStatusLabel() {
    switch (_currentStep) {
      case VoiceStep.idle:
        return 'Tap to speak about your product (उत्पादनाबद्दल बोला)';
      case VoiceStep.listening:
        return '🎙️ Listening... Speak in ${_selectedLang.toUpperCase()}';
      case VoiceStep.transcribing:
        return 'Processing speech with Whisper AI...';
      case VoiceStep.translating:
        return 'Translating with IndicTrans2...';
      case VoiceStep.generatingLlm:
        return 'Generating professional product description...';
      case VoiceStep.completed:
        return '✨ Ready! Opening Review & Approval screen...';
    }
  }

  String _getProcessingStatusText() {
    switch (_currentStep) {
      case VoiceStep.listening:
        return 'Capturing voice in real-time...';
      case VoiceStep.transcribing:
        return 'Whisper AI: Transcribing regional voice to text...';
      case VoiceStep.translating:
        return 'IndicTrans2: Translating to Hindi & English...';
      case VoiceStep.generatingLlm:
        return 'LLM: Extracting material, features, and SEO copywriting...';
      default:
        return 'Processing complete!';
    }
  }

  Widget _buildSampleAudioCard({
    required String title,
    required String lang,
    required String phrase,
    required String icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            Text(icon, style: const TextStyle(fontSize: 26)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: AppColors.accentLight, borderRadius: BorderRadius.circular(6)),
                        child: Text(lang, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: AppColors.warning)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text('\"$phrase\"', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary), maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.play_circle_fill_rounded, color: AppColors.primary, size: 28),
          ],
        ),
      ),
    );
  }
}
"""
write("lib/features/voice_catalogue/voice_catalogue_screen.dart", screen_code)

# 2. voice_description_review_screen.dart
review_code = """import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/product_model.dart';
import '../../core/models/voice_catalogue_result_model.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';
import '../../core/widgets/ai_badge.dart';
import '../../shared/app_state.dart';

class VoiceDescriptionReviewScreen extends StatefulWidget {
  final VoiceCatalogueResultModel initialResult;

  const VoiceDescriptionReviewScreen({super.key, required this.initialResult});

  @override
  State<VoiceDescriptionReviewScreen> createState() => _VoiceDescriptionReviewScreenState();
}

class _VoiceDescriptionReviewScreenState extends State<VoiceDescriptionReviewScreen> {
  late TextEditingController _nameController;
  late TextEditingController _categoryController;
  late TextEditingController _materialController;
  late TextEditingController _sizeController;
  late TextEditingController _shortDescController;
  late TextEditingController _detailedDescController;
  late TextEditingController _priceController;

  String _selectedTone = 'Authentic & Artisanal';
  bool _isRegenerating = false;

  final List<String> _tones = [
    '✨ Authentic & Artisanal',
    '🛍️ Modern E-Commerce',
    '🌟 Festive & Gifting',
  ];

  @override
  void initState() {
    super.initState();
    final r = widget.initialResult;
    _nameController = TextEditingController(text: r.productName);
    _categoryController = TextEditingController(text: r.category);
    _materialController = TextEditingController(text: r.material);
    _sizeController = TextEditingController(text: r.size);
    _shortDescController = TextEditingController(text: r.shortDescription);
    _detailedDescController = TextEditingController(text: r.detailedDescription);
    _priceController = TextEditingController(text: r.suggestedPrice.toStringAsFixed(0));
  }

  void _regenerateTone(String tone) async {
    setState(() {
      _selectedTone = tone;
      _isRegenerating = true;
    });

    await Future.delayed(const Duration(milliseconds: 900));

    if (mounted) {
      setState(() {
        _isRegenerating = false;
        if (tone.contains('Festive')) {
          _shortDescController.text = 'Perfect festive gift! Handcrafted with traditional auspicious motifs, eco-friendly materials, and premium craftsmanship.';
          _detailedDescController.text = 'Illuminate your celebrations with this authentic handcrafted masterpiece. Created specifically for the festive season, it brings traditional charm and prosperity to any home.';
        } else if (tone.contains('Modern')) {
          _shortDescController.text = 'Contemporary sustainable lifestyle essential. Handcrafted from 100% natural materials with durable modern finish.';
          _detailedDescController.text = 'Minimalist, sustainable, and versatile. Crafted by master artisans, this piece seamlessly complements modern living while supporting traditional weavers.';
        } else {
          _shortDescController.text = widget.initialResult.shortDescription;
          _detailedDescController.text = widget.initialResult.detailedDescription;
        }
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('✨ Regenerated in $tone tone!')),
      );
    }
  }

  void _approveAndPublish() {
    final price = double.tryParse(_priceController.text) ?? widget.initialResult.suggestedPrice;
    final cost = widget.initialResult.estimatedProductionCost;

    final newProduct = ProductModel(
      id: 'prod_' + DateTime.now().millisecondsSinceEpoch.toString(),
      artisanId: AppState().currentUser.id,
      artisanName: AppState().currentUser.name,
      artisanLocation: AppState().currentUser.location,
      name: _nameController.text,
      description: _detailedDescController.text,
      category: _categoryController.text,
      material: _materialController.text,
      size: _sizeController.text,
      images: [widget.initialResult.sampleImage],
      productionCost: cost,
      rawMaterialCost: cost * 0.5,
      labourCost: cost * 0.35,
      packagingCost: cost * 0.15,
      sellingPrice: price,
      quantity: 25,
      tags: widget.initialResult.tags,
      keywords: widget.initialResult.seoKeywords,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    AppState().addProduct(newProduct);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('🎉 Verified Product Published to Digital Catalogue & Marketplace!'),
        backgroundColor: AppColors.success,
      ),
    );

    Navigator.pop(context);
    Navigator.pop(context);
    AppState().setNavIndex(1); // Go to catalogue
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.initialResult;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Review AI Description'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Artisan Verification Notice
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.edit_note_rounded, color: AppColors.primary, size: 24),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Review and edit AI-generated attributes before publishing. You have full control.',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primaryDark),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Tone selector chips
              const Text('Select AI Tone:', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _tones.map((tone) {
                    final isSelected = _selectedTone == tone;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(tone),
                        selected: isSelected,
                        onSelected: (_) => _regenerateTone(tone),
                        selectedColor: AppColors.aiPurple,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : AppColors.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 11,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 20),

              // Form fields
              CustomTextField(
                label: 'Product Title (उत्पादनाचे नाव)',
                controller: _nameController,
                prefixIcon: Icons.shopping_bag_outlined,
              ),
              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'Category (प्रकार)',
                      controller: _categoryController,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomTextField(
                      label: 'Material (साहित्य)',
                      controller: _materialController,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              CustomTextField(
                label: 'Short Summary',
                controller: _shortDescController,
                maxLines: 2,
              ),
              const SizedBox(height: 14),

              CustomTextField(
                label: 'Detailed Craft Story & Description',
                controller: _detailedDescController,
                maxLines: 4,
              ),
              const SizedBox(height: 14),

              // Price & Margin Box
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        label: 'Selling Price (₹)',
                        controller: _priceController,
                        keyboardType: TextInputType.number,
                        prefixIcon: Icons.currency_rupee,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Cost Estimate', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                        Text(Formatters.formatCurrency(r.estimatedProductionCost), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                        const SizedBox(height: 4),
                        const Text('Expected Margin', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                        const Text('~54.1% Profit', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.success, fontSize: 13)),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // SEO Keywords & Tags preview
              const Text('SEO Keywords & Discovery Tags', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: r.seoKeywords.map((kw) => Chip(
                      label: Text(kw, style: const TextStyle(fontSize: 11)),
                      backgroundColor: AppColors.accentLight,
                    )).toList(),
              ),

              const SizedBox(height: 28),

              // Action Buttons
              CustomButton(
                text: 'Approve & Publish Product (मान्यता द्या व प्रकाशित करा)',
                icon: Icons.check_circle_rounded,
                variant: ButtonVariant.primary,
                onPressed: _approveAndPublish,
              ),
              const SizedBox(height: 12),
              CustomButton(
                text: 'Regenerate with AI (पुन्हा तयार करा)',
                icon: Icons.refresh_rounded,
                variant: ButtonVariant.outline,
                isLoading: _isRegenerating,
                onPressed: () => _regenerateTone(_selectedTone),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
"""
write("lib/features/voice_catalogue/voice_description_review_screen.dart", review_code)

print("Voice Catalogue screens and review approval flow generated successfully.")
