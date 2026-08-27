import '../models/user_model.dart';
import 'demo_data_service.dart';

class AuthService {
  static UserModel? _currentUser = DemoDataService.currentArtisan;

  static UserModel? get currentUser => _currentUser;
  static bool get isAuthenticated => _currentUser != null;

  static Future<UserModel> loginWithPhone(String phone) async {
    await Future.delayed(const Duration(milliseconds: 700));
    _currentUser = DemoDataService.currentArtisan;
    return _currentUser!;
  }

  static Future<UserModel> register({
    required String name,
    required String phone,
    required String location,
    required String language,
    required UserRole role,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    _currentUser = UserModel(
      id: 'artisan_\${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      phone: phone,
      location: location,
      language: language,
      role: role,
      shopName: '\$name Handicrafts',
    );
    return _currentUser!;
  }

  static Future<bool> verifyOtp(String otp) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return true; // Mock verification
  }

  static void logout() {
    _currentUser = null;
  }
}
