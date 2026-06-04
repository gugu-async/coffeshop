import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffeshop/src/core/theme/app_colors.dart';
import 'package:coffeshop/src/core/utils/state/riverpod.dart';

class TapButtonW extends ConsumerWidget {
  final String tag;
  const TapButtonW(this.tag, {super.key});

  @override
  Widget build(BuildContext context, ref) {
    var categoryValue = ref.watch(selectedTabProvider);
    return Expanded(
      child: GestureDetector(
        child: Container(
          padding: .all(8),
          decoration: BoxDecoration(
            borderRadius: .circular(15),
            color: categoryValue == tag
                ? Theme.of(context).primaryColor
                : Theme.of(context).cardColor,
          ),
          child: Text(
            tag,
            textAlign: .center,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
              color: categoryValue == tag ? AppColors.white : null,
              fontWeight: .bold,
            ),
          ),
        ),
        onTap: () =>
            ref.read(selectedTabProvider.notifier).update((state) => tag),
      ),
    );
  }
}
