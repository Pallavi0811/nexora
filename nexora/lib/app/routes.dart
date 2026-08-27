import 'package:flutter/material.dart';
import '../features/splash/splash_screen.dart';
import '../features/language/language_selection_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/role_selection/role_selection_screen.dart';
import '../features/authentication/login_screen.dart';
import '../features/authentication/register_screen.dart';
import '../features/authentication/otp_verification_screen.dart';
import '../features/navigation/main_bottom_nav_screen.dart';
import '../features/artisan_dashboard/artisan_dashboard_screen.dart';
import '../features/products/add_product_screen.dart';
import '../features/products/catalogue_screen.dart';
import '../features/products/product_detail_screen.dart';
import '../features/image_ai/image_ai_studio_screen.dart';
import '../features/voice_catalogue/voice_catalogue_screen.dart';
import '../features/ai_copilot/ai_copilot_screen.dart';
import '../features/pricing/smart_pricing_screen.dart';
import '../features/comparison/product_comparison_screen.dart';
import '../features/analytics/sales_analytics_screen.dart';
import '../features/demand_prediction/demand_prediction_screen.dart';
import '../features/marketing/marketing_assistant_screen.dart';
import '../features/marketplace/customer_marketplace_screen.dart';
import '../features/b2b/b2b_marketplace_screen.dart';
import '../features/orders/orders_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/notifications/notifications_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String language = '/language';
  static const String onboarding = '/onboarding';
  static const String roleSelection = '/role-selection';
  static const String login = '/login';
  static const String register = '/register';
  static const String otp = '/otp';
  static const String mainNav = '/main-nav';
  static const String dashboard = '/dashboard';
  static const String addProduct = '/add-product';
  static const String catalogue = '/catalogue';
  static const String productDetail = '/product-detail';
  static const String imageAiStudio = '/image-ai-studio';
  static const String voiceCatalogue = '/voice-catalogue';
  static const String aiCopilot = '/ai-copilot';
  static const String pricing = '/pricing';
  static const String comparison = '/comparison';
  static const String analytics = '/analytics';
  static const String demandPrediction = '/demand-prediction';
  static const String marketing = '/marketing';
  static const String marketplace = '/marketplace';
  static const String b2b = '/b2b';
  static const String orders = '/orders';
  static const String profile = '/profile';
  static const String notifications = '/notifications';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case language:
        return MaterialPageRoute(builder: (_) => const LanguageSelectionScreen());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case roleSelection:
        return MaterialPageRoute(builder: (_) => const RoleSelectionScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case otp:
        return MaterialPageRoute(
          builder: (_) => OtpVerificationScreen(
            phone: settings.arguments as String? ?? '+91 98765 43210',
          ),
        );
      case mainNav:
        return MaterialPageRoute(builder: (_) => const MainBottomNavScreen());
      case dashboard:
        return MaterialPageRoute(builder: (_) => const ArtisanDashboardScreen());
      case addProduct:
        return MaterialPageRoute(builder: (_) => const AddProductScreen());
      case catalogue:
        return MaterialPageRoute(builder: (_) => const CatalogueScreen());
      case productDetail:
        return MaterialPageRoute(
          builder: (_) => ProductDetailScreen(
            productId: settings.arguments as String? ?? 'prod_001',
          ),
        );
      case imageAiStudio:
        return MaterialPageRoute(
          builder: (_) => ImageAiStudioScreen(
            initialImageUrl: settings.arguments as String?,
          ),
        );
      case voiceCatalogue:
        return MaterialPageRoute(builder: (_) => const VoiceCatalogueScreen());
      case aiCopilot:
        return MaterialPageRoute(builder: (_) => const AiCopilotScreen());
      case pricing:
        return MaterialPageRoute(builder: (_) => const SmartPricingScreen());
      case comparison:
        return MaterialPageRoute(builder: (_) => const ProductComparisonScreen());
      case analytics:
        return MaterialPageRoute(builder: (_) => const SalesAnalyticsScreen());
      case demandPrediction:
        return MaterialPageRoute(builder: (_) => const DemandPredictionScreen());
      case marketing:
        return MaterialPageRoute(builder: (_) => const MarketingAssistantScreen());
      case marketplace:
        return MaterialPageRoute(builder: (_) => const CustomerMarketplaceScreen());
      case b2b:
        return MaterialPageRoute(builder: (_) => const B2bMarketplaceScreen());
      case orders:
        return MaterialPageRoute(builder: (_) => const OrdersScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsScreen());
      default:
        return MaterialPageRoute(builder: (_) => const MainBottomNavScreen());
    }
  }
}
