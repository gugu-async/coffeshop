import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:coffeshop/src/core/utils/state/riverpod.dart';
import 'package:coffeshop/src/feactures/home/data/models/product_model.dart';
import 'package:coffeshop/src/core/assets/app_assets.dart';
import 'package:coffeshop/src/core/theme/app_colors.dart';
import 'package:coffeshop/src/core/theme/app_themes.dart';
import 'package:coffeshop/src/core/presentation/bottom_bar_.dart';
import 'package:coffeshop/src/core/presentation/header.dart';
import 'package:coffeshop/src/core/presentation/no_data.dart';
import 'package:coffeshop/src/feactures/home/state/navigation_option_provider.dart';
import 'package:coffeshop/src/feactures/home/state/product_provider.dart';
import 'package:coffeshop/src/feactures/home/state/shopping_provider.dart';
import 'package:coffeshop/src/feactures/home/widgets/tap_button_w.dart';
import 'package:coffeshop/src/feactures/home/widgets/discount_coupon_w.dart';
import 'package:coffeshop/src/feactures/home/widgets/image_w.dart';
import 'package:coffeshop/src/feactures/home/widgets/navigation_options_w.dart';
import 'package:coffeshop/src/feactures/home/widgets/price_and_rating_w.dart';
import 'package:coffeshop/src/feactures/home/widgets/shopping_list_w.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var ctrlCupon = TextEditingController(text: '');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: .all(9),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Opacity(
                opacity: 0.6,
                child: Text(
                  'Coffee shop',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              Expanded(
                child: Consumer(
                  builder: (context, ref, _) {
                    final navigationItemValue = ref.watch(navigationItem);
                    return IndexedStack(
                      index: navigationItemValue.index,
                      children: [
                        // Contenido de la opcion de EXPLORAR
                        Column(
                          children: [
                            if (navigationItemValue.tag == 'Explorar') ...[
                              Container(
                                margin: .all(10),
                                decoration: BoxDecoration(
                                  borderRadius: .circular(15),
                                  color: Theme.of(context).cardColor,
                                  boxShadow: [AppThemes.boxShadow(context)],
                                ),
                                child: const Row(
                                  children: [
                                    TapButtonW('Bebidas'),
                                    TapButtonW('Postres'),
                                  ],
                                ),
                              ),
                            ] else ...[
                              const Header(
                                icon: Icons.favorite_border_outlined,
                                tag: 'Favoritos',
                              ),
                            ],
                            // Contenido de la opcion de FAVORITO
                            Consumer(
                              builder: (context, ref, _) {
                                var filterProductsValue = ref.watch(
                                  filterProductsProvider,
                                );
                                if (filterProductsValue.isEmpty) {
                                  return Expanded(
                                    child: NoData(
                                      title: 'Aun no tienes Productos Favoritos',
                                      icon: Icons.favorite_border,
                                    ),
                                  );
                                }
                                return Expanded(
                                  child: GridView.builder(
                                    physics: BouncingScrollPhysics(),
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 2,
                                          mainAxisSpacing: 8.0,
                                          crossAxisSpacing: 8.0,
                                          childAspectRatio: 0.9,
                                        ),
                                    itemCount: filterProductsValue.length,
                                    itemBuilder: (context, index) {
                                      ProductModel it =
                                          filterProductsValue[index];
                                      return GestureDetector(
                                        child: Container(
                                          padding: .all(8),
                                          decoration: BoxDecoration(
                                            boxShadow: [
                                              AppThemes.boxShadow(context),
                                            ],
                                            borderRadius: .circular(8),
                                            color: Theme.of(context).cardColor,
                                          ),
                                          child: Column(
                                            crossAxisAlignment: .start,
                                            children: [
                                              ImageW(
                                                image: it.image,
                                                favorite: it.favorite,
                                                title: it.title,
                                              ),
                                              const SizedBox(height: 10),
                                              Text(
                                                it.title,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelMedium!
                                                    .copyWith(
                                                      fontWeight: .bold,
                                                    ),
                                                maxLines: 2,
                                                overflow: .ellipsis,
                                              ),
                                              Opacity(
                                                opacity: 0.3,
                                                child: Text(
                                                  it.subTitle,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall!
                                                      .copyWith(
                                                        fontWeight: .bold,
                                                      ),
                                                  maxLines: 1,
                                                  overflow: .ellipsis,
                                                ),
                                              ),
                                              PriceAndRatingW(
                                                price: it.price,
                                                offer: it.offer,
                                                qualification: it.qualification,
                                              ),
                                            ],
                                          ),
                                        ),
                                        onTap: () => context.pushNamed(
                                          "customize",
                                          extra: it,
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        // Contenido de la opcion de BOLSA
                        Consumer(
                          builder: (context, ref, _) {
                            var shoppingValue = ref.watch(shoppingProvider);
                            shoppingValue.isEmpty ? ctrlCupon.text = '' : null;
                            if (shoppingValue.isEmpty) {
                              return NoData(
                                title: 'Aun no tienes Compras',
                                subtitle: 'Personaliza un producto y agrégalo',
                                icon: Icons.shopping_bag_outlined,
                              );
                            }
                            return Column(
                              children: [
                                const Header(
                                  icon: Icons.shopping_bag_outlined,
                                  tag: 'Compras',
                                ),
                                ShoppingListW(data: shoppingValue),
                                DiscountCouponW(ctrlCupon: ctrlCupon),
                                Row(
                                  mainAxisAlignment: .spaceBetween,
                                  children: [
                                    Text(
                                      'Total',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleLarge,
                                    ),
                                    Consumer(
                                      builder: (context, ref, child) {
                                        final shoppingValue = ref.watch(
                                          shoppingProvider,
                                        );
                                        final discountCouponValue = ref.watch(
                                          discountCoupon,
                                        );
                                        var total = shoppingValue
                                            .map((it) => it.priceProduct)
                                            .reduce(
                                              (value, element) =>
                                                  value + element,
                                            );
                                        return Text(
                                          '\$ ${discountCouponValue != 0 ? ((100 - discountCouponValue) * total) / 100 : total}',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge!
                                              .copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  width: .infinity,
                                  padding: .all(8),
                                  decoration: BoxDecoration(
                                    borderRadius: .circular(10),
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  child: Text(
                                    'Ordenar Ahora',
                                    textAlign: .center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium!
                                        .copyWith(
                                          color: AppColors.white,
                                          fontWeight: .bold,
                                        ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: BottomBar(
          height: 60,
          child: Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              const Expanded(child: NavigationOptionW()),
              Consumer(
                builder: (context, ref, child) {
                  return GestureDetector(
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: const BoxDecoration(shape: .circle),
                      child: ClipRRect(
                        borderRadius: .circular(40),
                        child: Image.asset(AppAssets.perfil, fit: .cover),
                      ),
                    ),
                    onTap: () => ref
                        .read(isDarkModeProvider.notifier)
                        .update((state) => !state),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
