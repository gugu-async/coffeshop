
import 'package:flutter_riverpod/legacy.dart';

final sizeOrQueantityProvider = StateProvider.autoDispose<SizeOrQuantityState>(
  (ref) => SizeOrQuantityState(tag: 'Normal', price: 0),
);

class SizeOrQuantityState {
  final String tag;
  final double price;
  SizeOrQuantityState({required this.tag, required this.price});
}
