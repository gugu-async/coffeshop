import 'package:flutter_riverpod/legacy.dart';

final quantityProvider =
    StateNotifierProvider.autoDispose<QuantityNotifier, int>(
      (ref) => QuantityNotifier(),
    );

class QuantityNotifier extends StateNotifier<int> {
  QuantityNotifier() : super(1);

  void add() {
    if (state < 10) {
      state++;
    }
  }

  void minus() {
    if (state > 1) {
      state--;
    }
  }
}
