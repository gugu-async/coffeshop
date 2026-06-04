class ProductVariantModel {
  final String title;
  final String? labelSizeOrQuantity;
  final double price;
  final double iconSize;
  ProductVariantModel({
    required this.title,
    this.labelSizeOrQuantity,
    required this.price,
    required this.iconSize,
  });
}
