import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:coffeshop/src/feactures/customize/state/size_or_quantity_provider.dart';
import 'package:coffeshop/src/core/theme/app_colors.dart';
import 'package:coffeshop/src/feactures/home/data/models/product_variant_model.dart';

class ProductSizeW extends ConsumerWidget {
  final List<ProductVariantModel> sizesOrQuantities;
  final String icon;
  const ProductSizeW(this.sizesOrQuantities, this.icon, {super.key});

  @override
  Widget build(BuildContext context, ref) {
    final sizeOrQueantityValue = ref.watch(sizeOrQueantityProvider);
    return Row(
      crossAxisAlignment: .end,
      children: sizesOrQuantities
          .map(
            (it) => Padding(
              padding: .all(5),
              child: Column(
                children: [
                  GestureDetector(
                    child: Container(
                      height: 84,
                      width: 80,
                      padding: .all(5),
                      decoration: BoxDecoration(
                        borderRadius: .circular(10),
                        color: sizeOrQueantityValue.tag == it.title
                            ? Theme.of(context).primaryColor
                            : Theme.of(context).cardColor,
                      ),
                      child: Column(
                        mainAxisAlignment: it.labelSizeOrQuantity != null
                            ? .end
                            : .center,
                        children: [
                          SvgPicture.asset(icon, height: it.iconSize),
                          const SizedBox(height: 4),
                          if (it.labelSizeOrQuantity != null) ...[
                            Text(
                              it.labelSizeOrQuantity!,
                              style: Theme.of(context).textTheme.titleSmall!
                                  .copyWith(
                                    color: sizeOrQueantityValue.tag == it.title
                                        ? AppColors.white
                                        : Theme.of(context).primaryColor,
                                  ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    onTap: () => ref
                        .read(sizeOrQueantityProvider.notifier)
                        .update(
                          (state) => SizeOrQuantityState(
                            tag: it.title,
                            price: it.price,
                          ),
                        ),
                  ),
                  const SizedBox(height: 5),
                  Text(it.title, style: Theme.of(context).textTheme.titleSmall),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
