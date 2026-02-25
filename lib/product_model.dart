class Product{
  final String id;
  final num price;
  final String title;
  final String? description;
  final String categoryId;
  final List<String> images;
  final String createDate;
  final String size;
  final double? discount;
  final String? companyName;
  final bool? isFavorite;

  const Product({required this.id, required this.price, required this.title, this.description, required this.categoryId,
    required this.images, required this.createDate, required this.size, this.discount, this.companyName, this.isFavorite});

  factory Product.fromJson(Map<String, Object?> json) {
    return Product(
        id: json["id"] as String,
        price: json["price"] as num,
        title: json["title"] as String,
        description: json["description"] as String?,
        categoryId: json["categoryId"] as String,
        images: json["images"] as List<String>,
        createDate: json["createdDate"] as String,
        size: json["size"] as String,
        companyName: json["companyName"] as String?,
        discount: json["discount"] as double?,
        isFavorite: json["isFavorite"] as bool?
    );
  }

  Map<String, Object?> toJson() {
    Map<String, Object?> map = {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'categoryId': categoryId,
      'images': images,
      'createdDate': createDate,
      'size': size,
      'companyName': companyName,
      'discount': discount,
      'isFavorite':isFavorite
    };
    return map;
  }

  @override
  bool operator ==(Object other) => identical(this, other) || other is Product && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => super.hashCode;

  Product copyWith({
    String? id,
    num? price,
    String? title,
    String? description,
    String? categoryId,
    List<String>? images,
    String? createdDate,
    String? size,
    double? discount,
    String? companyName,
    bool? isFavorite
  }) {
    return Product(
        id: id ?? this.id,
        price: price ?? this.price,
        title: title ?? this.title,
        description: description ?? this.description,
        categoryId: categoryId ?? this.categoryId,
        images: images ?? this.images,
        createDate: createdDate ?? this.createDate,
        size: size ?? this.size,
        discount: discount ?? this.discount,
        companyName: companyName ?? this.companyName,
        isFavorite: isFavorite ?? this.isFavorite
    );
  }

}