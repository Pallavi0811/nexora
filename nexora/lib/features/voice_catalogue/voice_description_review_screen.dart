import 'package:flutter/material.dart';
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
