import 'package:equatable/equatable.dart';

class ProductModel extends Equatable {
  final int id;
  final String name;
  final String description;
  final String image;
  final double rating;
  final double price;

  const ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.rating,
    required this.price,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'],
    name: json['name'],
    description: json['description'],
    image: json['image'],
    rating: double.tryParse(json['rating'].toString())!,
    price: double.tryParse(json['price'].toString())!,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'image': image,
    'rating': rating,
    'price': price,
  };

  @override
  List<Object?> get props => [id, name, description, image, rating, price];
}
