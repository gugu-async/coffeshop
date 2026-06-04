import 'package:flutter_riverpod/legacy.dart';

class ExtraTopping {
  final String tag;
  final bool active;
  ExtraTopping({required this.tag, this.active = false});

  ExtraTopping copyWith({String? tag, bool? active}) {
    return ExtraTopping(tag: tag ?? this.tag, active: active ?? this.active);
  }
}

var extraToppings = [
  ExtraTopping(tag: 'Queso'),
  ExtraTopping(tag: 'Canela'),
  ExtraTopping(tag: 'Crema'),
  ExtraTopping(tag: 'Chocolate'),
  ExtraTopping(tag: 'Nuez'),
  ExtraTopping(tag: 'Fresas'),
];

class ExtraToppingsNotifier extends StateNotifier<List<ExtraTopping>> {
  ExtraToppingsNotifier() : super(extraToppings);

  void editStatus(String tag) => state = state
      .map((it) => it.tag == tag ? it.copyWith(active: !it.active) : it)
      .toList();
}

final extraToppingProvider =
    StateNotifierProvider.autoDispose<
      ExtraToppingsNotifier,
      List<ExtraTopping>
    >((ref) => ExtraToppingsNotifier());
