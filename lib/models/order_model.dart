import 'package:tienda/models/delivery_info_model.dart';
import 'package:tienda/models/product_model.dart';

class OrderModel {
  final String id;
  final String userId;
  final List<ProductModel> products;
  final DeliveryInfoModel deliveryInfo;
  final double total;
  final double delivery;
  final DateTime createdAt;

  const OrderModel({
    required this.id,
    required this.userId,
    required this.products,
    required this.deliveryInfo,
    required this.total,
    required this.delivery,
    required this.createdAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      products: (json['products'] as List<dynamic>)
          .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      deliveryInfo: DeliveryInfoModel.fromJson(
        json['delivery_info'] as Map<String, dynamic>,
      ),
      total: (json['total'] as num).toDouble(),
      delivery: (json['delivery'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'delivery_info': deliveryInfo.toJson(),
      'total': total,
      'delivery': delivery,
      'created_at': createdAt.toIso8601String(),
    };
  }

  OrderModel copyWith({
    String? id,
    String? userId,
    List<ProductModel>? products,
    DeliveryInfoModel? deliveryInfo,
    double? total,
    double? delivery,
    DateTime? createdAt,
  }) {
    return OrderModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      products: products ?? this.products,
      deliveryInfo: deliveryInfo ?? this.deliveryInfo,
      total: total ?? this.total,
      delivery: delivery ?? this.delivery,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
