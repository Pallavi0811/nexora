enum OrderStatus {
  newOrder,
  accepted,
  processing,
  shipped,
  delivered,
  cancelled
}

class OrderItemModel {
  final String productId;
  final String productName;
  final String productImage;
  final double unitPrice;
  final int quantity;
  final double total;

  const OrderItemModel({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.unitPrice,
    required this.quantity,
    required this.total,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      productImage: json['productImage'] as String,
      unitPrice: (json['unitPrice'] as num).toDouble(),
      quantity: json['quantity'] as int,
      total: (json['total'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'productName': productName,
    'productImage': productImage,
    'unitPrice': unitPrice,
    'quantity': quantity,
    'total': total,
  };
}

class OrderModel {
  final String id;
  final String customerName;
  final String customerPhone;
  final String deliveryAddress;
  final List<OrderItemModel> items;
  final double totalAmount;
  final double totalProfit;
  final OrderStatus status;
  final String paymentMethod;
  final DateTime orderDate;
  final DateTime? deliveryDate;

  const OrderModel({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.deliveryAddress,
    required this.items,
    required this.totalAmount,
    required this.totalProfit,
    required this.status,
    this.paymentMethod = 'UPI / Cash on Delivery',
    required this.orderDate,
    this.deliveryDate,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as String,
      customerName: json['customerName'] as String,
      customerPhone: json['customerPhone'] as String,
      deliveryAddress: json['deliveryAddress'] as String,
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalAmount: (json['totalAmount'] as num).toDouble(),
      totalProfit: (json['totalProfit'] as num).toDouble(),
      status: OrderStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => OrderStatus.newOrder,
      ),
      paymentMethod: json['paymentMethod'] as String? ?? 'UPI',
      orderDate: DateTime.tryParse(json['orderDate']?.toString() ?? '') ?? DateTime.now(),
      deliveryDate: json['deliveryDate'] != null
          ? DateTime.tryParse(json['deliveryDate'].toString())
          : null,
    );
  }

  OrderModel copyWith({
    String? id,
    String? customerName,
    String? customerPhone,
    String? deliveryAddress,
    List<OrderItemModel>? items,
    double? totalAmount,
    double? totalProfit,
    OrderStatus? status,
    String? paymentMethod,
    DateTime? orderDate,
    DateTime? deliveryDate,
  }) {
    return OrderModel(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      totalProfit: totalProfit ?? this.totalProfit,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      orderDate: orderDate ?? this.orderDate,
      deliveryDate: deliveryDate ?? this.deliveryDate,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'customerName': customerName,
    'customerPhone': customerPhone,
    'deliveryAddress': deliveryAddress,
    'items': items.map((e) => e.toJson()).toList(),
    'totalAmount': totalAmount,
    'totalProfit': totalProfit,
    'status': status.name,
    'paymentMethod': paymentMethod,
    'orderDate': orderDate.toIso8601String(),
    'deliveryDate': deliveryDate?.toIso8601String(),
  };
}
