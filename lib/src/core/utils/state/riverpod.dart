import 'package:flutter_riverpod/legacy.dart';

final selectedTabProvider = StateProvider((ref) => 'Bebidas');
final isDarkModeProvider = StateProvider<bool>((ref) => false);
final discountCoupon = StateProvider<int>((ref) => 0);
final extended = StateProvider.autoDispose<bool>((ref) => false);
