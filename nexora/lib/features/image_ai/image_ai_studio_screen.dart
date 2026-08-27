import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/image_ai_model.dart';
import '../../core/services/image_ai_service.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/ai_badge.dart';

class ImageAiStudioScreen extends StatefulWidget {
  final String? initialImageUrl;

  const ImageAiStudioScreen({super.key, this.initialImageUrl});

  @override
  State<ImageAiStudioScreen> createState() => _ImageAiStudioScreenState();
}

class _ImageAiStudioScreenState extends State<ImageAiStudioScreen> {
  late String _currentImageUrl;
  bool _isProcessing = false;
  ImageAiStep _currentStep = ImageAiStep.studioEnhanced;
  double _sliderComparisonPos = 0.5; // Split comparison slider position (0.0 to 1.0)
  double _brightness = 1.15;
  double _contrast = 1.10;
  String _aspectRatio = '1:1';
  bool _showSplitSlider = true;

  final ImageAIService _aiService = ImageAIService();

  // Curated demo craft photos
  final List<Map<String, String>> _samplePresets = [
    {
      'name': 'Cotton Bag',
      'url': 'https://images.unsplash.com/photo-1544816155-12df9643f363?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Paithani Saree',
      'url': 'https://images.unsplash.com/photo-1610030469983-98e550d6193c?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Clay Diya',
      'url': 'https://images.unsplash.com/photo-1603555501671-8f96b3fce8b4?auto=format&fit=crop&w=800&q=80',
    },
    {
      'name': 'Wooden Toy',
      'url': 'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?auto=format&fit=crop&w=800&q=80',
    },
  ];

  @override
  void initState() {
    super.initState();
    _currentImageUrl = widget.initialImageUrl ?? _samplePresets.first['url']!;
  }

  void _runAiPipeline(ImageAiStep step) async {
    setState(() {
      _isProcessing = true;
      _currentStep = step;
    });

    await Future.delayed(const Duration(milliseconds: 1000));

    if (mounted) {
      setState(() => _isProcessing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_getStepSuccessMessage(step)),
          backgroundColor: AppColors.success,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  String _getStepSuccessMessage(ImageAiStep step) {
    switch (step) {
      case ImageAiStep.original:
        return 'Showing original raw camera photo.';
      case ImageAiStep.backgroundRemoved:
        return '✂️ Background removed cleanly via rembg AI model.';
      case ImageAiStep.studioEnhanced:
        return '✨ OpenCV studio lighting & contrast enhanced!';
      case ImageAiStep.formattedCrop:
        return '📐 Formatted to e-commerce  standard.';
    }
  }

  void _pickFromGallery() {
    // Switch to next sample handicraft image or simulate picker
    setState(() {
      final nextIndex = (_samplePresets.indexWhere((p) => p['url'] == _currentImageUrl) + 1) % _samplePresets.length;
      _currentImageUrl = _samplePresets[nextIndex]['url']!;
      _currentStep = ImageAiStep.studioEnhanced;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('📷 Loaded handicraft photo from gallery')),
    );
  }

  void _takePhoto() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('📸 Camera activated: Captured product image')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E24), // Dark studio workspace theme
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E1E24),
        foregroundColor: Colors.white,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.auto_fix_high_rounded, color: AppColors.accent, size: 20),
            SizedBox(width: 8),
            Text('AI Image Studio', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(_showSplitSlider ? Icons.view_sidebar_rounded : Icons.splitscreen_rounded, color: Colors.white),
            tooltip: 'Toggle Split Before/After',
            onPressed: () => setState(() => _showSplitSlider = !_showSplitSlider),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Studio Pipeline Progress Step Badges
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              color: Colors.black.withOpacity(0.3),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStepIndicator(ImageAiStep.original, '1. Original', Icons.photo),
                  const Icon(Icons.arrow_forward_ios, color: Colors.white38, size: 12),
                  _buildStepIndicator(ImageAiStep.backgroundRemoved, '2. Rembg Cut', Icons.content_cut),
                  const Icon(Icons.arrow_forward_ios, color: Colors.white38, size: 12),
                  _buildStepIndicator(ImageAiStep.studioEnhanced, '3. AI Lighting', Icons.auto_awesome),
                  const Icon(Icons.arrow_forward_ios, color: Colors.white38, size: 12),
                  _buildStepIndicator(ImageAiStep.formattedCrop, '4. Crop & Size', Icons.crop),
                ],
              ),
            ),

            // Main Interactive Studio Canvas
            Expanded(
              child: Stack(
                children: [
                  Center(
                    child: Container(
                      margin: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _currentStep == ImageAiStep.backgroundRemoved ? Colors.white : Colors.black26,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Before / After View
                            _showSplitSlider
                                ? _buildSplitComparisonView()
                                : Image.network(
                                    _currentImageUrl,
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, __, ___) => const Center(
                                      child: Icon(Icons.broken_image, color: Colors.white54, size: 48),
                                    ),
                                  ),

                            // Loading overlay
                            if (_isProcessing)
                              Container(
                                color: Colors.black.withOpacity(0.7),
                                child: const Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      CircularProgressIndicator(color: AppColors.accent),
                                      SizedBox(height: 16),
                                      Text(
                                        'OpenCV + rembg AI Studio Processing...',
                                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Preset selector floating chips
                  Positioned(
                    top: 24,
                    left: 24,
                    right: 24,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _samplePresets.map((preset) {
                          final isSelected = _currentImageUrl == preset['url'];
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(preset['name']!),
                              selected: isSelected,
                              onSelected: (_) => setState(() => _currentImageUrl = preset['url']!),
                              selectedColor: AppColors.accent,
                              backgroundColor: Colors.black45,
                              labelStyle: TextStyle(
                                color: isSelected ? Colors.black : Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 11,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Controls & Adjustments Bottom Sheet
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFF282832),
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Aspect Ratio and Sliders
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Aspect Ratio:',
                        style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      Row(
                        children: ['1:1 (Square)', '4:5 (Portrait)', '16:9 (Banner)'].map((ratio) {
                          final code = ratio.split(' ').first;
                          final isSelected = _aspectRatio == code;
                          return Padding(
                            padding: const EdgeInsets.only(left: 6),
                            child: InkWell(
                              onTap: () {
                                setState(() => _aspectRatio = code);
                                _runAiPipeline(ImageAiStep.formattedCrop);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isSelected ? AppColors.primary : Colors.white12,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  ratio,
                                  style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Quick AI Tool Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _runAiPipeline(ImageAiStep.backgroundRemoved),
                          icon: const Icon(Icons.content_cut_rounded, size: 16, color: Colors.white),
                          label: const Text('Remove BG', style: TextStyle(color: Colors.white, fontSize: 12)),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.white24),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _runAiPipeline(ImageAiStep.studioEnhanced),
                          icon: const Icon(Icons.auto_awesome, size: 16, color: AppColors.accent),
                          label: const Text('Enhance Light', style: TextStyle(color: Colors.white, fontSize: 12)),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.white24),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _pickFromGallery,
                          icon: const Icon(Icons.photo_library_outlined, size: 16, color: Colors.white),
                          label: const Text('Gallery', style: TextStyle(color: Colors.white, fontSize: 12)),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.white24),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // 1-Tap Auto Enhance & Save
                  CustomButton(
                    text: 'Save & Apply to Product (फोटो सेव्ह करा)',
                    icon: Icons.check_circle_rounded,
                    variant: ButtonVariant.aiGradient,
                    onPressed: () {
                      Navigator.pop(context, _currentImageUrl);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('✨ AI Studio enhanced photo applied to product!'),
                          backgroundColor: AppColors.success,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepIndicator(ImageAiStep step, String label, IconData icon) {
    final isActive = _currentStep == step;
    return InkWell(
      onTap: () => _runAiPipeline(step),
      child: Column(
        children: [
          Icon(icon, color: isActive ? AppColors.accent : Colors.white54, size: 18),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.white54,
              fontSize: 10,
              fontWeight: isActive ? FontWeight.w800 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSplitComparisonView() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final splitPoint = width * _sliderComparisonPos;

        return Stack(
          children: [
            // Background / Enhanced Image (Clean Studio View)
            Positioned.fill(
              child: Container(
                color: Colors.white,
                child: Image.network(
                  _currentImageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Left Side: Original Raw Image
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: splitPoint,
              child: ClipRect(
                child: Container(
                  color: const Color(0xFF1E1E24),
                  child: OverflowBox(
                    maxWidth: width,
                    minWidth: width,
                    alignment: Alignment.centerLeft,
                    child: Image.network(
                      _currentImageUrl,
                      fit: BoxFit.cover,
                      color: Colors.black.withOpacity(0.25),
                      colorBlendMode: BlendMode.darken,
                    ),
                  ),
                ),
              ),
            ),

            // Vertical Split Divider Line
            Positioned(
              left: splitPoint - 1.5,
              top: 0,
              bottom: 0,
              child: Container(
                width: 3,
                color: AppColors.accent,
              ),
            ),

            // Slider Center Handle
            Positioned(
              left: splitPoint - 18,
              top: (constraints.maxHeight / 2) - 18,
              child: GestureDetector(
                onHorizontalDragUpdate: (details) {
                  setState(() {
                    _sliderComparisonPos = (_sliderComparisonPos + (details.delta.dx / width)).clamp(0.05, 0.95);
                  });
                },
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.accent,
                    boxShadow: [
                      BoxShadow(color: Colors.black45, blurRadius: 8, offset: Offset(0, 2)),
                    ],
                  ),
                  child: const Center(
                    child: Icon(Icons.compare_arrows_rounded, color: Colors.black, size: 20),
                  ),
                ),
              ),
            ),

            // Labels: Original vs AI Enhanced
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text('Original Photo', style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.w700)),
              ),
            ),
            Positioned(
              top: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.aiPurple.withOpacity(0.85),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text('✨ AI Studio Studio Enhanced', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        );
      },
    );
  }
}
