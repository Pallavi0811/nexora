import 'package:flutter/material.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/product_model.dart';
import '../../core/services/speech_service.dart';
import '../../core/services/translation_service.dart';
import '../../core/services/pricing_service.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';
import '../../core/widgets/ai_badge.dart';
import '../../shared/app_state.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _materialController = TextEditingController();
  final TextEditingController _sizeController = TextEditingController(text: 'Standard');
  final TextEditingController _rawCostController = TextEditingController();
  final TextEditingController _labourCostController = TextEditingController();
  final TextEditingController _packagingCostController = TextEditingController();
  final TextEditingController _sellingPriceController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController(text: '20');

  String _selectedCategory = 'Bags & Accessories';
  String _selectedImage = 'https://images.unsplash.com/photo-1544816155-12df9643f363?auto=format&fit=crop&w=600&q=80';
  bool _isListening = false;
  bool _isGeneratingDesc = false;

  final List<String> _categories = [
    'Bags & Accessories',
    'Textiles & Sarees',
    'Home Decor & Pottery',
    'Wooden Handicrafts',
    'Home & Kitchen',
    'Handmade Jewellery',
  ];

  Future<void> _handleVoiceInput() async {
    setState(() => _isListening = true);
    final speechService = SpeechService();
    final transcript = await speechService.listenAndTranscribe(languageCode: AppState().selectedLanguage);
    setState(() => _isListening = false);

    final translations = await TranslationService.translateAll(transcript, AppState().selectedLanguage);
    setState(() {
      _descController.text = translations['en'] ?? transcript;
      if (transcript.contains('पिशवी') || transcript.contains('बैग') || transcript.contains('bag')) {
        _nameController.text = 'Handcrafted Organic Cotton Bag';
        _materialController.text = '100% Organic Cotton';
        _rawCostController.text = '110';
        _labourCostController.text = '80';
        _packagingCostController.text = '30';
        _sellingPriceController.text = '480';
      } else if (transcript.contains('साडी') || transcript.contains('साड़ी') || transcript.contains('saree')) {
        _nameController.text = 'Handloom Pure Silk Paithani Saree';
        _materialController.text = 'Pure Silk & Gold Zari';
        _rawCostController.text = '3800';
        _labourCostController.text = '2400';
        _packagingCostController.text = '300';
        _sellingPriceController.text = '11500';
      } else {
        _nameController.text = 'Handcrafted Artisanal Product';
        _materialController.text = 'Natural Clay / Fabric';
        _rawCostController.text = '150';
        _labourCostController.text = '100';
        _packagingCostController.text = '30';
        _sellingPriceController.text = '450';
      }
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✨ Voice transcribed & fields auto-populated by AI!'),
          backgroundColor: AppColors.success,
        ),
      );
    }
  }

  void _calculateSmartPrice() {
    final raw = double.tryParse(_rawCostController.text) ?? 0.0;
    final labour = double.tryParse(_labourCostController.text) ?? 0.0;
    final pack = double.tryParse(_packagingCostController.text) ?? 0.0;

    if (raw + labour + pack <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter production costs first')),
      );
      return;
    }

    final pricing = PricingService.calculateSmartPrice(
      rawMaterialCost: raw,
      labourCost: labour,
      packagingCost: pack,
      category: _selectedCategory,
    );

    setState(() {
      _sellingPriceController.text = pricing.recommendedPrice.toStringAsFixed(0);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('💰 AI Recommended Price: ₹\ (Profit +₹\)'),
        backgroundColor: AppColors.primaryDark,
      ),
    );
  }

  void _generateAiDescription() {
    setState(() => _isGeneratingDesc = true);
    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted) {
        setState(() {
          _isGeneratingDesc = false;
          _descController.text = 'Premium eco-friendly handcrafted item made from pure . Features traditional heritage craftsmanship, durable build, and authentic finish.';
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('✨ Professional AI description generated!')),
        );
      }
    });
  }

  void _publishProduct() {
    if (_nameController.text.isEmpty || _sellingPriceController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill product name and selling price')),
      );
      return;
    }

    final raw = double.tryParse(_rawCostController.text) ?? 100.0;
    final labour = double.tryParse(_labourCostController.text) ?? 50.0;
    final pack = double.tryParse(_packagingCostController.text) ?? 20.0;
    final sell = double.tryParse(_sellingPriceController.text) ?? 300.0;

    final newProduct = ProductModel(
      id: 'prod_',
      artisanId: AppState().currentUser.id,
      artisanName: AppState().currentUser.name,
      artisanLocation: AppState().currentUser.location,
      name: _nameController.text,
      description: _descController.text.isNotEmpty ? _descController.text : 'Handmade authentic artisanal craft item.',
      category: _selectedCategory,
      material: _materialController.text.isNotEmpty ? _materialController.text : 'Artisanal Material',
      size: _sizeController.text,
      images: [_selectedImage],
      productionCost: raw + labour + pack,
      rawMaterialCost: raw,
      labourCost: labour,
      packagingCost: pack,
      sellingPrice: sell,
      quantity: int.tryParse(_quantityController.text) ?? 10,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    AppState().addProduct(newProduct);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('🎉 Product Published to Digital Catalogue & Marketplace!'),
        backgroundColor: AppColors.success,
      ),
    );

    AppState().setNavIndex(1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Product'),
        actions: [
          IconButton(
            icon: const Icon(Icons.auto_fix_high, color: AppColors.aiPurple),
            tooltip: 'AI Image Studio',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.imageAiStudio, arguments: _selectedImage),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFFAF0), Color(0xFFFEEFE5)],
                  ),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    InkWell(
                      onTap: _handleVoiceInput,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _isListening ? Colors.redAccent : AppColors.primary,
                        ),
                        child: Icon(
                          _isListening ? Icons.stop : Icons.mic_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _isListening ? 'Listening... Speak in Marathi/Hindi' : 'Describe Product by Voice',
                            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppColors.primaryDark),
                          ),
                          const Text(
                            'आवाजात सांगा • AI will auto-fill all details',
                            style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text('Product Photograph', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
              const SizedBox(height: 8),
              Center(
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 190,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.cardBorder),
                        image: DecorationImage(
                          image: NetworkImage(_selectedImage),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 12,
                      right: 12,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.pushNamed(context, AppRoutes.imageAiStudio, arguments: _selectedImage),
                        icon: const Icon(Icons.auto_fix_high_rounded, size: 16),
                        label: const Text('AI Image Studio', style: TextStyle(fontSize: 12)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.aiPurple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: 'Product Name (उत्पादनाचे नाव)',
                hint: 'e.g. Handcrafted Cotton Bag',
                controller: _nameController,
                prefixIcon: Icons.shopping_bag_outlined,
              ),
              const SizedBox(height: 14),
              const Text('Category (प्रकार)', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.cardBorder, width: 1.2),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedCategory,
                    isExpanded: true,
                    items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                    onChanged: (val) => setState(() => _selectedCategory = val!),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'Material (साहित्य)',
                      hint: 'e.g. Pure Cotton',
                      controller: _materialController,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomTextField(
                      label: 'Size (आकार)',
                      hint: '15 x 16 inches',
                      controller: _sizeController,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Product Description', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  TextButton.icon(
                    onPressed: _generateAiDescription,
                    icon: const Icon(Icons.auto_awesome, size: 14, color: AppColors.aiPurple),
                    label: const Text('Generate AI Description', style: TextStyle(fontSize: 12, color: AppColors.aiPurple, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
              CustomTextField(
                label: '',
                hint: 'Describe materials, benefits, wash care...',
                controller: _descController,
                maxLines: 3,
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Cost Breakdown (खर्च तपशील)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                        TextButton.icon(
                          onPressed: _calculateSmartPrice,
                          icon: const Icon(Icons.calculate_rounded, size: 16, color: AppColors.primary),
                          label: const Text('Get Smart Price', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            label: 'Raw Material (₹)',
                            hint: '110',
                            controller: _rawCostController,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: CustomTextField(
                            label: 'Labour (₹)',
                            hint: '80',
                            controller: _labourCostController,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: CustomTextField(
                            label: 'Packaging (₹)',
                            hint: '30',
                            controller: _packagingCostController,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            label: 'Final Selling Price (₹)',
                            hint: '480',
                            controller: _sellingPriceController,
                            keyboardType: TextInputType.number,
                            prefixIcon: Icons.currency_rupee_rounded,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: CustomTextField(
                            label: 'Available Stock',
                            hint: '20',
                            controller: _quantityController,
                            keyboardType: TextInputType.number,
                            prefixIcon: Icons.inventory_rounded,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              CustomButton(
                text: 'Publish Product (उत्पादन प्रकाशित करा)',
                icon: Icons.check_circle_rounded,
                onPressed: _publishProduct,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
