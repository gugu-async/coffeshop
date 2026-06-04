import 'package:flutter_riverpod/legacy.dart';
import 'package:coffeshop/src/feactures/customize/state/extra_topping_provider.dart';

class Shopping {
  final String productName;
  final String productImage;
  final String typeProduct;
  final double priceProduct;
  final List<ExtraTopping> extraTopping;
  Shopping({
    required this.productName,
    required this.productImage,
    required this.typeProduct,
    required this.priceProduct,
    required this.extraTopping,
  });
}

final shoppingProvider =
    StateNotifierProvider<ShoppingNotifier, List<Shopping>>(
        (ref) => ShoppingNotifier());

class ShoppingNotifier extends StateNotifier<List<Shopping>> {
  ShoppingNotifier() : super([]);

  void add(Shopping product) => state = [...state, product];

  void delete(int index) => state = [...state..removeAt(index)];
}
