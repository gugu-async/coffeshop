import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffeshop/src/core/presentation/assets_image_widget.dart';
import 'package:coffeshop/src/core/theme/app_colors.dart';
import 'package:coffeshop/src/core/theme/app_themes.dart';
import 'package:coffeshop/src/feactures/home/state/shopping_provider.dart';

class ShoppingListW extends StatelessWidget {
  final List<Shopping> data;
  const ShoppingListW({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: data.length,
        padding: .only(bottom: 10),
        itemBuilder: (BuildContext context, int index) {
          final it = data[index];
          return Container(
            margin: .only(bottom: 10),
            padding: .all(5),
            decoration: BoxDecoration(
              borderRadius: .circular(10),
              color: Theme.of(context).cardColor,
              boxShadow: [AppThemes.boxShadow(context)],
            ),
            child: Column(
              children: [
                Row(
                  spacing: 10,
                  children: [
                    AssetsImageWidget(
                      url: it.productImage,
                      imageHeight: 60,
                      imageWidth: 60,
                      iconSize: 50,
                      progressHeight: 50,
                      progressWidth: 50,
                    ),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Row(
                            spacing: 10,
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              Flexible(
                                child: Text(
                                  it.productName,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                  maxLines: 2,
                                  overflow: .ellipsis,
                                ),
                              ),
                              Consumer(
                                builder: (context, ref, _) => GestureDetector(
                                  child: Opacity(
                                    opacity: 0.5,
                                    child: Icon(
                                      Icons.delete,
                                      color: Theme.of(context).canvasColor,
                                      size: 25,
                                    ),
                                  ),
                                  onTap: () => ref
                                      .read(shoppingProvider.notifier)
                                      .delete(index),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            spacing: 20,
                            children: [
                              Container(
                                padding: .symmetric(vertical: 3, horizontal: 8),
                                decoration: BoxDecoration(
                                  borderRadius: .circular(30),
                                  color: Theme.of(context).primaryColor,
                                ),
                                child: Text(
                                  it.typeProduct,
                                  style: Theme.of(context).textTheme.labelSmall!
                                      .copyWith(
                                        color: AppColors.white,
                                        fontWeight: .bold,
                                      ),
                                ),
                              ),
                              Text(
                                '\$${it.priceProduct}',
                                style: Theme.of(context).textTheme.titleMedium!
                                    .copyWith(fontWeight: .bold),
                              ),
                            ],
                          ),
                          if (it.extraTopping.isNotEmpty) ...[
                            const SizedBox(height: 5),
                            SizedBox(
                              height: 25,
                              child: ListView.builder(
                                physics: const BouncingScrollPhysics(),
                                scrollDirection: .horizontal,
                                itemCount: it.extraTopping.length,
                                itemBuilder: (BuildContext context, int index) {
                                  var shopping = it.extraTopping[index];
                                  return Container(
                                    padding: .symmetric(
                                      vertical: 3,
                                      horizontal: 8,
                                    ),
                                    margin: .symmetric(horizontal: 3),
                                    decoration: BoxDecoration(
                                      borderRadius: .circular(20),
                                      border: .all(
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                    child: Text(
                                      shopping.tag,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.labelMedium,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
