import 'package:flutter/material.dart';
import '../core/models/user_model.dart';
import '../core/models/product_model.dart';
import '../core/models/order_model.dart';
import '../core/models/notification_model.dart';
import '../core/services/demo_data_service.dart';
import '../core/services/product_service.dart';
import '../core/services/order_service.dart';

class AppState extends ChangeNotifier {
  static final AppState _instance = AppState._internal();
  factory AppState() => _instance;
  AppState._internal();

  UserModel _currentUser = DemoDataService.currentArtisan;
  String _selectedLanguage = 'en'; // default English, toggleable to hi, mr
  UserRole _selectedRole = UserRole.artisan;
  List<ProductModel> _products = List.from(DemoDataService.products);
  List<OrderModel> _orders = List.from(DemoDataService.orders);
  List<NotificationModel> _notifications = List.from(DemoDataService.notifications);
  int _currentNavIndex = 0;

  // Getters
  UserModel get currentUser => _currentUser;
  String get selectedLanguage => _selectedLanguage;
  UserRole get selectedRole => _selectedRole;
  List<ProductModel> get products => _products;
  List<ProductModel> get myProducts => _products.where((p) => p.artisanId == _currentUser.id).toList();
  List<OrderModel> get orders => _orders;
  List<NotificationModel> get notifications => _notifications;
  int get unreadNotificationCount => _notifications.where((n) => !n.isRead).length;
  int get currentNavIndex => _currentNavIndex;

  // Metrics
  int get totalProductsCount => myProducts.length;
  int get totalOrdersCount => _orders.length;
  double get totalRevenue => _orders.fold(0.0, (sum, o) => sum + o.totalAmount);
  double get totalProfit => _orders.fold(0.0, (sum, o) => sum + o.totalProfit);

  void setLanguage(String langCode) {
    _selectedLanguage = langCode;
    notifyListeners();
  }

  void setRole(UserRole role) {
    _selectedRole = role;
    notifyListeners();
  }

  void setUser(UserModel user) {
    _currentUser = user;
    notifyListeners();
  }

  void setNavIndex(int index) {
    _currentNavIndex = index;
    notifyListeners();
  }

  void addProduct(ProductModel product) {
    ProductService.addProduct(product);
    _products = ProductService.getAllProducts();
    notifyListeners();
  }

  void deleteProduct(String id) {
    ProductService.deleteProduct(id);
    _products = ProductService.getAllProducts();
    notifyListeners();
  }

  void updateOrderStatus(String orderId, OrderStatus newStatus) {
    OrderService.updateOrderStatus(orderId, newStatus);
    _orders = OrderService.getAllOrders();
    notifyListeners();
  }

  void markNotificationRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
      notifyListeners();
    }
  }
}
