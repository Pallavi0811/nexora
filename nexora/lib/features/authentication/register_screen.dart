import 'package:flutter/material.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/user_model.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';
import '../../shared/app_state.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController(text: 'Rameshwar Patil');
  final TextEditingController _phoneController = TextEditingController(text: '9876543210');
  final TextEditingController _locationController = TextEditingController(text: 'Yeola, Nashik, Maharashtra');
  final TextEditingController _craftController = TextEditingController(text: 'Paithani Sarees & Traditional Bags');
  bool _isLoading = false;

  void _handleRegister() {
    setState(() => _isLoading = true);
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() => _isLoading = false);
        final user = UserModel(
          id: 'artisan_',
          name: _nameController.text,
          phone: '+91 ',
          location: _locationController.text,
          craftCategory: _craftController.text,
          language: AppState().selectedLanguage,
          role: UserRole.artisan,
        );
        AppState().setUser(user);
        Navigator.pushReplacementNamed(context, AppRoutes.mainNav);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Artisan Registration')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Register Your Craft',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 4),
              const Text(
                'आपल्या हस्तकला व्यवसायाची नोंदणी करा',
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 24),
              CustomTextField(
                label: 'Artisan Full Name (पूर्ण नाव)',
                controller: _nameController,
                prefixIcon: Icons.person_outline_rounded,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Mobile Number (मोबाईल नंबर)',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                prefixIcon: Icons.phone_android_rounded,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Location / City (गाव किंवा शहर)',
                controller: _locationController,
                prefixIcon: Icons.location_on_outlined,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Craft Category (हस्तकला प्रकार)',
                controller: _craftController,
                prefixIcon: Icons.brush_outlined,
              ),
              const SizedBox(height: 28),
              CustomButton(
                text: 'Complete Registration (नोंदणी पूर्ण करा)',
                icon: Icons.check_circle_outline_rounded,
                isLoading: _isLoading,
                onPressed: _handleRegister,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
