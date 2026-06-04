import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffeshop/src/feactures/customize/state/quantity_provider.dart';

class QuantityW extends ConsumerWidget {
  const QuantityW({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final quantityValue = ref.watch(quantityProvider);
    return Container(
      margin: .symmetric(vertical: 20),
      padding: .symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: .circular(20),
        color: Theme.of(context).cardColor,
      ),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Text(
            'Cantidad',
            style: Theme.of(
              context,
            ).textTheme.labelLarge!.copyWith(fontWeight: .bold),
          ),
          Row(
            children: [
              GestureDetector(
                child: Container(
                  padding: .all(5),
                  decoration: BoxDecoration(
                    shape: .circle,
                    color: Theme.of(context).scaffoldBackgroundColor,
                  ),
                  child: Icon(
                    Icons.horizontal_rule_rounded,
                    color: Theme.of(context).primaryColor,
                    size: 15,
                  ),
                ),
                onTap: () => ref.read(quantityProvider.notifier).minus(),
              ),
              Padding(
                padding: .symmetric(horizontal: 20),
                child: Text(
                  '$quantityValue',
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall!.copyWith(fontWeight: .bold),
                ),
              ),
              GestureDetector(
                child: Container(
                  padding: .all(5),
                  decoration: BoxDecoration(
                    shape: .circle,
                    color: Theme.of(context).scaffoldBackgroundColor,
                  ),
                  child: Icon(
                    Icons.add,
                    color: Theme.of(context).primaryColor,
                    size: 15,
                  ),
                ),
                onTap: () => ref.read(quantityProvider.notifier).add(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
