import 'package:flutter/material.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/user_model.dart';
import '../../core/widgets/custom_button.dart';
import '../../shared/app_state.dart';

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  UserRole _selectedRole = UserRole.artisan;

  final List<Map<String, dynamic>> _roles = [
    {
      'role': UserRole.artisan,
      'title': '👩‍🎨 Artisan / Seller',
      'marathiTitle': 'कारागीर / उत्पादक',
      'desc': 'Digitize products, get AI pricing, sales copilot, and manage orders.',
      'badge': 'Recommended Flow',
    },
    {
      'role': UserRole.customer,
      'title': '🛒 Customer',
      'marathiTitle': 'ग्राहक',
      'desc': 'Discover and purchase authentic handcrafted products directly from makers.',
      'badge': 'Direct Craft',
    },
    {
      'role': UserRole.b2bBuyer,
      'title': '🏢 B2B Buyer',
      'marathiTitle': 'घाऊक व्यापारी (B2B)',
      'desc': 'Order bulk handicraft batches, festive gifting, and custom requirements.',
      'badge': 'Wholesale',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Your Role')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'How will you use NEXORA?',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'आपली भूमिका निवडा (Select your profile type)',
                style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.separated(
                  itemCount: _roles.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final item = _roles[index];
                    final role = item['role'] as UserRole;
                    final isSelected = _selectedRole == role;

                    return InkWell(
                      onTap: () => setState(() => _selectedRole = role),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.primaryLight : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected ? AppColors.primary : AppColors.cardBorder,
                            width: isSelected ? 2.2 : 1.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: isSelected
                                  ? AppColors.primary.withOpacity(0.12)
                                  : Colors.black.withOpacity(0.03),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  item['title'] as String,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    color: isSelected ? AppColors.primaryDark : AppColors.textPrimary,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: isSelected ? AppColors.primary : AppColors.accentLight,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    item['badge'] as String,
                                    style: TextStyle(
                                      color: isSelected ? Colors.white : AppColors.warning,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item['marathiTitle'] as String,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['desc'] as String,
                              style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              CustomButton(
                text: 'Continue with Role',
                icon: Icons.check_circle_outline_rounded,
                onPressed: () {
                  AppState().setRole(_selectedRole);
                  if (_selectedRole == UserRole.customer) {
                    Navigator.pushReplacementNamed(context, AppRoutes.marketplace);
                  } else if (_selectedRole == UserRole.b2bBuyer) {
                    Navigator.pushReplacementNamed(context, AppRoutes.b2b);
                  } else {
                    Navigator.pushReplacementNamed(context, AppRoutes.login);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
