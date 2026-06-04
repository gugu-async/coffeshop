import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffeshop/src/core/utils/state/riverpod.dart';
import 'package:coffeshop/src/feactures/customize/state/total_cost_provider.dart';
import 'package:coffeshop/src/core/presentation/assets_image_widget.dart';
import 'package:coffeshop/src/feactures/home/data/models/product_model.dart';
import 'package:coffeshop/src/core/theme/app_colors.dart';
import 'package:coffeshop/src/core/theme/app_themes.dart';
import 'package:coffeshop/src/core/presentation/bottom_bar_.dart';
import 'package:coffeshop/src/feactures/customize/widgets/button_add_order_w.dart';
import 'package:coffeshop/src/feactures/customize/widgets/extended_option_w.dart';
import 'package:coffeshop/src/feactures/customize/widgets/extra_ingredients_selector_w.dart';
import 'package:coffeshop/src/feactures/customize/widgets/header_w.dart';
import 'package:coffeshop/src/feactures/customize/widgets/quantity_w.dart';
import 'package:coffeshop/src/feactures/customize/widgets/product_size_w.dart';

class CustomizeScreen extends StatelessWidget {
  final ProductModel product;
  const CustomizeScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: .all(8.0),
          child: Column(
            children: [
              HeaderW(title: product.title),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: .all(8.0),
                    child: Column(
                      crossAxisAlignment: .stretch,
                      children: [
                        Stack(
                          children: [
                            AspectRatio(
                              aspectRatio: 1.7,
                              child: Container(
                                padding: .all(10),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  borderRadius: .circular(20),
                                  boxShadow: [AppThemes.boxShadow(context)],
                                ),
                                child: Container(
                                  padding: .all(20),
                                  margin: .only(bottom: 13),
                                  decoration: BoxDecoration(
                                    color: Theme.of(
                                      context,
                                    ).scaffoldBackgroundColor,
                                    borderRadius: .circular(20),
                                  ),
                                  child: AssetsImageWidget(url: product.image),
                                ),
                              ),
                            ),
                            const ExtendedOptionW(),
                          ],
                        ),
                        Container(
                          padding: .only(left: 20, right: 20, bottom: 10),
                          decoration: BoxDecoration(
                            color: Theme.of(context).primaryColor,
                            borderRadius: .only(
                              bottomLeft: .circular(20),
                              bottomRight: .circular(20),
                            ),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      product.title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(
                                            color: AppColors.white,
                                            fontWeight: .bold,
                                          ),
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.grade,
                                        color: Colors.amber,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        '${product.qualification}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelMedium!
                                            .copyWith(
                                              color: AppColors.white,
                                              fontWeight: .bold,
                                            ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Consumer(
                                builder: (context, ref, child) {
                                  var extendedValue = ref.watch(extended);
                                  if (extendedValue) {
                                    return Padding(
                                      padding: .only(top: 10),
                                      child: Text(
                                        product.description,
                                        textAlign: .justify,
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelLarge!
                                            .copyWith(
                                              color: AppColors.white.withValues(
                                                alpha: 0.8,
                                              ),
                                            ),
                                      ),
                                    );
                                  }
                                  return SizedBox();
                                },
                              ),
                            ],
                          ),
                        ),
                        const QuantityW(),
                        Text(
                          'Seleccione el tamaño',
                          style: Theme.of(
                            context,
                          ).textTheme.titleMedium!.copyWith(fontWeight: .bold),
                        ),
                        const SizedBox(height: 10),
                        ProductSizeW(product.sizesOrQuantities, product.icon),
                        const SizedBox(height: 10),
                        if (product.extraTopping) ...[
                          Text(
                            'Adicional',
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(fontWeight: FontWeight.bold),
                          ),
                          const ExtraIngredientsSelectorW(),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: BottomBar(
          height: 75,
          child: Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Column(
                children: [
                  Opacity(
                    opacity: 0.6,
                    child: Text(
                      'Costo Total',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ),
                  Consumer(
                    builder: (context, ref, _) {
                      var totalCostValue = ref.watch(
                        totalCostProvider(product.offer ?? product.price),
                      );
                      return Text(
                        '\$ $totalCostValue',
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontWeight: .bold,
                        ),
                      );
                    },
                  ),
                ],
              ),
              ButtonAddOrderW(product),
            ],
          ),
        ),
      ),
    );
  }
}
