import 'package:flutter/material.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/app_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppState();
    final user = appState.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Artisan Business Profile')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(colors: [AppColors.primary, AppColors.accent]),
                ),
                child: const Center(child: Icon(Icons.person, color: Colors.white, size: 50)),
              ),
              const SizedBox(height: 14),
              Text(user.name, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20)),
              Text(user.shopName ?? 'Artisan Studio', style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              Text(user.location, style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.translate, color: AppColors.primary),
                      title: const Text('Change App Language'),
                      subtitle: Text('Current: ' + appState.selectedLanguage.toUpperCase()),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.pushNamed(context, AppRoutes.language),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.notifications_outlined, color: AppColors.accent),
                      title: const Text('Notifications & Alerts'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.pushNamed(context, AppRoutes.notifications),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.support_agent_rounded, color: AppColors.aiPurple),
                      title: const Text('Help & Government Artisan Schemes'),
                      subtitle: const Text('PM Vishwakarma & Mudra Loan Info'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Opening PM Vishwakarma Yojana portal info...')),
                        );
                      },
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.logout_rounded, color: Colors.redAccent),
                      title: const Text('Logout', style: TextStyle(color: Colors.redAccent)),
                      onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.login),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
