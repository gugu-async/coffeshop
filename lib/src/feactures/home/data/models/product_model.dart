import 'package:coffeshop/src/feactures/home/data/models/product_variant_model.dart';

class ProductModel {
  final String image;
  final String title;
  final String subTitle;
  final String description;
  final String category;
  final String icon;
  final double? offer;
  final double price;
  final double qualification;
  late bool favorite;
  final bool extraTopping;
  final List<ProductVariantModel> sizesOrQuantities;
  ProductModel({
    required this.image,
    required this.title,
    required this.subTitle,
    required this.description,
    this.offer,
    required this.price,
    required this.qualification,
    this.favorite = false,
    required this.category,
    required this.icon,
    this.extraTopping = false,
    required this.sizesOrQuantities,
  });
}
