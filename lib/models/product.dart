class Product {
  String? id;
  String? title;
  double? price;
  int? stockQuantity;
  String? categoryId;

  Product({
    this.id,
    this.title,
    this.price,
    this.stockQuantity,
    this.categoryId,
  });

  Product.fromJson(Map<String, dynamic> json) {
    id = json['_id']?.toString() ?? json['id']?.toString();
    title = json['title']?.toString();
    price = json['price'] != null ? double.tryParse(json['price'].toString()) : null;
    stockQuantity = json['stock_quantity'] != null
        ? int.tryParse(json['stock_quantity'].toString())
        : null;
    categoryId = json['category_id']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['price'] = price;
    data['stock_quantity'] = stockQuantity;
    data['category_id'] = categoryId;
    return data;
  }
}
