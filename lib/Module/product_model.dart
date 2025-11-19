class ProductModel {
  String id;
  String productName;
  String productCode;
  String unitPrice;
  String quantity;

  ProductModel({
    required this.id,
    required this.productName,
    required this.productCode,
    required this.unitPrice,
    required this.quantity,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'] ?? "",
      productName: json['ProductName'] ?? "",
      productCode: json['ProductCode'] ?? "",
      unitPrice: json['UnitPrice'] ?? "",
      quantity: json['Qty'] ?? "",
    );
  }
}
