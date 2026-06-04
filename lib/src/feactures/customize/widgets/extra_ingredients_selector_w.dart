import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffeshop/src/core/theme/app_colors.dart';
import 'package:coffeshop/src/feactures/customize/state/extra_topping_provider.dart';

class ExtraIngredientsSelectorW extends ConsumerWidget {
  const ExtraIngredientsSelectorW({super.key});

  @override
  Widget build(BuildContext context, ref) {
    var extraToppingValue = ref.watch(extraToppingProvider);
    return SizedBox(
      height: 60,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        scrollDirection: .horizontal,
        itemCount: extraToppingValue.length,
        itemBuilder: (BuildContext context, int index) {
          var it = extraToppingValue[index];
          return Padding(
            padding: .symmetric(horizontal: 5),
            child: FilterChip(
              label: Text(it.tag),
              labelStyle: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: it.active ? AppColors.white : null,
              ),
              selected: it.active,
              onSelected: (bool selected) =>
                  ref.read(extraToppingProvider.notifier).editStatus(it.tag),
              selectedColor: Theme.of(context).primaryColor,
              checkmarkColor: AppColors.white,
              backgroundColor: Theme.of(context).cardColor,
            ),
          );
        },
      ),
    );
  }
}
