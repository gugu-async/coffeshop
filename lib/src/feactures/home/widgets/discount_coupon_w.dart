import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffeshop/src/core/utils/state/riverpod.dart';

class DiscountCouponW extends StatelessWidget {
  final TextEditingController ctrlCupon;
  const DiscountCouponW({super.key, required this.ctrlCupon});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      expandedAlignment: .centerLeft,
      tilePadding: .zero,
      title: Text(
        "Utilizar un cupon",
        style: Theme.of(context).textTheme.titleMedium!.copyWith(
          color: Theme.of(context).primaryColor,
          fontWeight: .bold,
        ),
      ),
      iconColor: Theme.of(context).primaryColor,
      collapsedIconColor: Theme.of(context).primaryColor,
      childrenPadding: .zero,

      children: [
        Padding(
          padding: .symmetric(horizontal: 10),
          child: Column(
            children: [
              Consumer(
                builder: (context, ref, child) {
                  var discountCouponValue = ref.watch(discountCoupon);
                  return TextFormField(
                    controller: ctrlCupon,
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium!.copyWith(fontWeight: .bold),
                    onChanged: (value) {
                      // Example
                      if (value == 'gugu-async') {
                        ref.read(discountCoupon.notifier).update((state) => 10);
                      } else {
                        ref.read(discountCoupon.notifier).update((state) => 0);
                      }
                    },
                    decoration: InputDecoration(
                      contentPadding: .symmetric(horizontal: 10),
                      suffixIcon: discountCouponValue != 0
                          ? Icon(
                              Icons.check_circle,
                              color: Theme.of(context).primaryColor,
                            )
                          : null,
                    ),
                  );
                },
              ),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    'Cupo de descuento:',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  Consumer(
                    builder: (context, ref, child) => Text(
                      '-${ref.watch(discountCoupon)}%',
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: Theme.of(context).hintColor,
                        fontWeight: .bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: .symmetric(vertical: 10),
          child: Row(
            children: List.generate(20, (index) {
              return Expanded(
                child: Padding(
                  padding: .only(left: 8.0),
                  child: Container(
                    height: 2,
                    decoration: BoxDecoration(
                      borderRadius: .circular(20),
                      color: Theme.of(
                        context,
                      ).textTheme.titleLarge!.color!.withValues(alpha: 0.3),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
