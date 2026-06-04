import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffeshop/src/core/theme/app_colors.dart';
import 'package:coffeshop/src/feactures/home/state/navigation_option_provider.dart';
import 'package:coffeshop/src/feactures/home/state/shopping_provider.dart';

class NavigationOptionW extends ConsumerWidget {
  const NavigationOptionW({super.key});

  @override
  Widget build(BuildContext context, ref) {
    var navigationItemValue = ref.watch(navigationItem);
    var shoppingProviderValue = ref.watch(shoppingProvider);
    return Row(
      mainAxisAlignment: .spaceAround,
      children: navigationItems
          .map(
            (it) => GestureDetector(
              child: Container(
                padding: .symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: navigationItemValue.tag == it.tag
                      ? Theme.of(context).primaryColor
                      : null,
                  borderRadius: .circular(10),
                ),
                child: Row(
                  spacing: 5,
                  children: [
                    Stack(
                      children: [
                        Icon(
                          it.icon,
                          size: 25,
                          color: navigationItemValue.tag == it.tag
                              ? Colors.white
                              : Theme.of(context).primaryColor,
                        ),
                        if (it.tag == 'Bolsa' &&
                            shoppingProviderValue.isNotEmpty) ...[
                          Positioned.fill(
                            child: Align(
                              alignment: .topRight,
                              child: Container(
                                height: 10,
                                width: 10,
                                decoration: BoxDecoration(
                                  shape: .circle,
                                  color: Colors.redAccent,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    if (navigationItemValue.tag == it.tag) ...[
                      Text(
                        it.tag,
                        style: Theme.of(context).textTheme.labelLarge!.copyWith(
                          fontWeight: .bold,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              onTap: () =>
                  ref.read(navigationItem.notifier).update((state) => it),
            ),
          )
          .toList(),
    );
  }
}
