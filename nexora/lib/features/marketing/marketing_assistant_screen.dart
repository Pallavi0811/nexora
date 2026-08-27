import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/marketing_model.dart';
import '../../core/services/demo_data_service.dart';
import '../../core/services/marketing_service.dart';
import '../../core/widgets/ai_badge.dart';

class MarketingAssistantScreen extends StatefulWidget {
  const MarketingAssistantScreen({super.key});

  @override
  State<MarketingAssistantScreen> createState() => _MarketingAssistantScreenState();
}

class _MarketingAssistantScreenState extends State<MarketingAssistantScreen> {
  MarketingSuggestionModel? _campaign;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCampaign();
  }

  void _loadCampaign() async {
    final product = DemoDataService.products.first;
    final campaign = await MarketingService.generateCampaign(product);
    if (mounted) {
      setState(() {
        _campaign = campaign;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Marketing Assistant'),
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
            : SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Campaign Generator', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                        AiBadge(label: 'Generative AI'),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text('Auto-generated promotional copy for ' + _campaign!.productName, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                    const SizedBox(height: 20),

                    _buildContentCard(
                      title: '📲 WhatsApp Broadcast Message',
                      content: _campaign!.whatsappMessage,
                      badge: 'Ready to Send',
                    ),

                    const SizedBox(height: 16),

                    _buildContentCard(
                      title: '📸 Instagram & Facebook Post',
                      content: _campaign!.instagramCaption,
                      badge: 'Social Media',
                    ),

                    const SizedBox(height: 16),

                    _buildContentCard(
                      title: '🚩 प्रादेशिक जाहिरात (मराठी)',
                      content: _campaign!.marathiPromo,
                      badge: 'Regional Audio/SMS',
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildContentCard({required String title, required String content, required String badge}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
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
              Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppColors.textPrimary)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(badge, style: const TextStyle(color: AppColors.primaryDark, fontSize: 10, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const Divider(height: 18),
          Text(content, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.45)),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Copied promotional copy to clipboard!')),
                  );
                },
                icon: const Icon(Icons.copy_rounded, size: 14),
                label: const Text('Copy Text', style: TextStyle(fontSize: 12)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  minimumSize: const Size(0, 36),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
