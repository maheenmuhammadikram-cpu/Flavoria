
class OrderItem {
  final String name;
  final String category;
  final String description;
  final String imageUrl;
  final int price;
  final int quantity;

  const OrderItem({
    required this.name,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.quantity,
  });

  int get totalPrice => price * quantity;

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'category': category,
      'description': description,
      'imageUrl': imageUrl,
      'price': price,
      'quantity': quantity,
    };
  }

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      name: json['name'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      price: json['price'] as int,
      quantity: json['quantity'] as int,
    );
  }
}

class OrderModel {
  final String orderId;
  final String customerName;
  final String phoneNumber;
  final String deliveryAddress;
  final String paymentMethod;
  final List<OrderItem> items;
  final int totalAmount;
  final String status;
  final DateTime orderDate;

  const OrderModel({
    required this.orderId,
    required this.customerName,
    required this.phoneNumber,
    required this.deliveryAddress,
    required this.paymentMethod,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.orderDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'customerName': customerName,
      'phoneNumber': phoneNumber,
      'deliveryAddress': deliveryAddress,
      'paymentMethod': paymentMethod,
      'items': items.map((item) => item.toJson()).toList(),
      'totalAmount': totalAmount,
      'status': status,
      'orderDate': orderDate.toIso8601String(),
    };
  }

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      orderId: json['orderId'] as String,
      customerName: json['customerName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      deliveryAddress: json['deliveryAddress'] as String,
      paymentMethod: json['paymentMethod'] as String,
      items: (json['items'] as List<dynamic>)
          .map(
            (item) => OrderItem.fromJson(
              Map<String, dynamic>.from(item as Map),
            ),
          )
          .toList(),
      totalAmount: json['totalAmount'] as int,
      status: json['status'] as String,
      orderDate: DateTime.parse(json['orderDate'] as String),
    );
  }
}
