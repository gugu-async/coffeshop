import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffeshop/src/feactures/customize/state/extra_topping_provider.dart';
import 'package:coffeshop/src/feactures/customize/state/quantity_provider.dart';
import 'package:coffeshop/src/feactures/customize/state/size_or_quantity_provider.dart';

final totalCostProvider = Provider.autoDispose.family<double, double>((
  ref,
  value,
) {
  final quantityValue = ref.watch(quantityProvider);
  final sizeValue = ref.watch(sizeOrQueantityProvider);
  final extraToppingValue = ref.watch(extraToppingProvider);
  return ((sizeValue.tag == 'Normal' ? value : sizeValue.price) *
          quantityValue) +
      (extraToppingValue.where((it) => it.active).toList().length * 5);
});
