class ProductModel {
  final String? id;
  final String productName;
  final int productCode;
  final String img;
  final int qty;
  final int unitPrice;
  final int totalPrice;

  ProductModel({
    this.id,
    required this.productName,
    required this.productCode,
    required this.img,
    required this.qty,
    required this.unitPrice,
    required this.totalPrice,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'],
      productName: json['ProductName'] ?? '',
      productCode: json['ProductCode'] ?? 0,
      img: json['Img'] ?? '',
      qty: json['Qty'] ?? 0,
      unitPrice: json['UnitPrice'] ?? 0,
      totalPrice: json['TotalPrice'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ProductName': productName,
      'ProductCode': productCode,
      'Img': img,
      'Qty': qty,
      'UnitPrice': unitPrice,
      'TotalPrice': totalPrice,
    };
  }
}
