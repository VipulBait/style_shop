import 'base_model.dart';

class ProductModel extends BaseModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final ProductRating rating;

  const ProductModel({
    this.id = 0,
    this.title = '',
    this.price = 0,
    this.description = '',
    this.category = '',
    this.image = '',
    this.rating = const ProductRating(),
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: SafeParser.parseInt(json['id']),
      title: SafeParser.parseString(json['title']),
      price: SafeParser.parseDouble(json['price']),
      description: SafeParser.parseString(json['description']),
      category: SafeParser.parseString(json['category']),
      image: SafeParser.parseString(json['image']),
      rating: ProductRating.fromJson(SafeParser.parseMap(json['rating'])),
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'price': price,
    'description': description,
    'category': category,
    'image': image,
    'rating': rating.toJson(),
  };

  static List<ProductModel> listFromJson(dynamic json) {
    if (json is! List) return const [];
    return json
        .whereType<Map>()
        .map((item) => ProductModel.fromJson(SafeParser.parseMap(item)))
        .toList(growable: false);
  }
}

class ProductRating extends BaseModel {
  final double rate;
  final int count;

  const ProductRating({this.rate = 0, this.count = 0});

  factory ProductRating.fromJson(Map<String, dynamic> json) => ProductRating(
    rate: SafeParser.parseDouble(json['rate']),
    count: SafeParser.parseInt(json['count']),
  );

  @override
  Map<String, dynamic> toJson() => {'rate': rate, 'count': count};
}
