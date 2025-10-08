// API Response Model
class CustomerAnalyticsResponse {
  final String status;
  final String message;
  final CustomerPayload payload;
  final int statusCode;

  CustomerAnalyticsResponse({
    required this.status,
    required this.message,
    required this.payload,
    required this.statusCode,
  });

  factory CustomerAnalyticsResponse.fromJson(Map<String, dynamic> json) {
    return CustomerAnalyticsResponse(
      status: json['status'],
      message: json['message'],
      payload: CustomerPayload.fromJson(json['payload']),
      statusCode: json['statusCode'],
    );
  }
}

// Payload Model with Pagination
class CustomerPayload {
  final List<Customer> content;
  final int totalElements;
  final int totalPages;
  final int currentPage;
  final int size;

  CustomerPayload({
    required this.content,
    required this.totalElements,
    required this.totalPages,
    required this.currentPage,
    required this.size,
  });

  factory CustomerPayload.fromJson(Map<String, dynamic> json) {
    return CustomerPayload(
      content: (json['content'] as List)
          .map((item) => Customer.fromJson(item))
          .toList(),
      totalElements: json['totalElements'],
      totalPages: json['totalPages'],
      currentPage: json['currentPage'],
      size: json['size'],
    );
  }
}

// Customer Model
class Customer {
  final int id;
  final String customerName;
  final String customerPhone;
  final String customerVillage;
  final List<SoldItem> soldItems;

  Customer({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.customerVillage,
    required this.soldItems,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'],
      customerName: json['customerName'],
      customerPhone: json['customerPhone'],
      customerVillage: json['customerVillage'],
      soldItems: (json['soldItems'] as List)
          .map((item) => SoldItem.fromJson(item))
          .toList(),
    );
  }
}

// Sold Item Model
class SoldItem {
  final int id;
  final String company;
  final String model;
  final int quantity;
  final double unitPrice;
  final double totalPrice;
  final String imei;
  final String color;
  final int ram;
  final int rom;

  SoldItem({
    required this.id,
    required this.company,
    required this.model,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
    required this.imei,
    required this.color,
    required this.ram,
    required this.rom,
  });

  factory SoldItem.fromJson(Map<String, dynamic> json) {
    return SoldItem(
      id: json['id'],
      company: json['company'],
      model: json['model'],
      quantity: json['quantity'],
      unitPrice: (json['unitPrice'] as num).toDouble(),
      totalPrice: (json['totalPrice'] as num).toDouble(),
      imei: json['imei'],
      color: json['color'],
      ram: json['ram'],
      rom: json['rom'],
    );
  }
}