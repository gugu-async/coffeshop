import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffeshop/src/feactures/home/data/models/product_model.dart';
import 'package:coffeshop/src/core/utils/state/riverpod.dart';
import 'package:coffeshop/src/feactures/home/data/local/product_data.dart';
import 'package:coffeshop/src/feactures/home/state/navigation_option_provider.dart';

final productProvider =
    StateNotifierProvider<ProductNotifier, List<ProductModel>>(
      (ref) => ProductNotifier(),
    );

class ProductNotifier extends StateNotifier<List<ProductModel>> {
  ProductNotifier() : super(products);

  void favorite(String title) {
    state = [
      ...state = state.map((it) {
        if (it.title == title) {
          it.favorite = !it.favorite;
          return it;
        } else {
          return it;
        }
      }).toList(),
    ];
  }
}

final filterProductsProvider = Provider<List<ProductModel>>((ref) {
  final filterCategory = ref.watch(selectedTabProvider);
  final navigationItemValue = ref.watch(navigationItem);
  final productList = ref.watch(productProvider);

  if (navigationItemValue.tag == 'Explorar') {
    return productList.where((it) => it.category == filterCategory).toList();
  } else if (navigationItemValue.tag == 'Favorito') {
    return productList.where((it) => it.favorite).toList();
  } else {
    return [];
  }
});
