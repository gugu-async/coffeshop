import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffeshop/src/core/theme/app_colors.dart';
import 'package:coffeshop/src/feactures/home/data/models/product_model.dart';
import 'package:coffeshop/src/feactures/customize/state/extra_topping_provider.dart';
import 'package:coffeshop/src/feactures/home/state/shopping_provider.dart';
import 'package:coffeshop/src/feactures/customize/state/size_or_quantity_provider.dart';
import 'package:coffeshop/src/feactures/customize/state/total_cost_provider.dart';

class ButtonAddOrderW extends ConsumerStatefulWidget {
  final ProductModel product;

  const ButtonAddOrderW(this.product, {super.key});

  @override
  ButtonAddOrderWState createState() => ButtonAddOrderWState();
}

class ButtonAddOrderWState extends ConsumerState<ButtonAddOrderW>
    with TickerProviderStateMixin {
  late AnimationController _animationController;

  final translateX = StateProvider<double>((ref) => 0);
  final translateY = StateProvider<double>((ref) => 0);
  final rotate = StateProvider<double>((ref) => 0);
  final scale = StateProvider<double>((ref) => 1);
  final animationPadding = StateProvider<bool>((ref) => false);
  final animationText = StateProvider<bool>((ref) => false);
  late double _animationValue;
  late AnimationStatus _animationStatus;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    ); // milliseconds: 1800

    _animationController.addStatusListener(
      (status) => _animationStatus = status,
    );

    _animationController.addListener(() {
      _animationValue = _animationController.value;
      if (_animationValue >= 0.2 && _animationValue <= 0.5) {
        if (_animationStatus == AnimationStatus.forward) {
          ref.read(animationPadding.notifier).state = true;
          ref.read(animationText.notifier).state = true;
          ref.read(translateY.notifier).state = -6.0;
        } else if (_animationStatus == AnimationStatus.reverse) {
          ref.read(animationPadding.notifier).state = false;
          ref.read(animationText.notifier).state = false;
          ref.read(translateY.notifier).state = 0.0;
        }
        ref.read(translateX.notifier).state = 0;
        ref.read(rotate.notifier).state = 0;
        ref.read(scale.notifier).state = 1;
      } else if (_animationStatus == AnimationStatus.forward &&
          _animationValue >= 0.6 &&
          _animationValue <= 0.8) {
        ref.read(translateX.notifier).state = 80.0;
        ref.read(rotate.notifier).state = -20.0;
        ref.read(scale.notifier).state = 0.1;
      } else if (_animationStatus == AnimationStatus.reverse &&
          _animationValue >= 0.6 &&
          _animationValue <= 0.7) {
        ref.read(translateX.notifier).state = 80.0;
        ref.read(rotate.notifier).state = -20.0;
        ref.read(scale.notifier).state = 0.1;
      } else if (_animationValue >= 0.85 && _animationValue <= 91) {
        ref.read(translateX.notifier).state = 0;
        ref.read(rotate.notifier).state = 0;
        ref.read(scale.notifier).state = 1;
        if (_animationStatus == AnimationStatus.forward) {
          ref.read(translateY.notifier).state = 0.0;
          ref.read(animationPadding.notifier).state = false;
          ref.read(animationText.notifier).state = false;
        } else if (_animationStatus == AnimationStatus.reverse) {
          ref.read(animationPadding.notifier).state = true;
          ref.read(animationText.notifier).state = true;
          ref.read(translateY.notifier).state = -6.0;
        }
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var animationPaddingValue = ref.watch(animationPadding);
    var sizeValue = ref.watch(sizeOrQueantityProvider);
    var extraToppingValue = ref.watch(extraToppingProvider);
    var filterExtraTopping = extraToppingValue
        .where((it) => it.active)
        .toList();

    var totalCostValue = ref.watch(
      totalCostProvider(widget.product.offer ?? widget.product.price),
    );

    return GestureDetector(
      child: Container(
        padding: .only(
          top: 12,
          bottom: 12,
          left: animationPaddingValue ? 5 : 30,
          right: animationPaddingValue ? 55 : 30,
        ),
        decoration: BoxDecoration(
          borderRadius: .circular(20),
          color: Theme.of(context).primaryColor,
        ),
        child: Row(
          children: [
            Consumer(
              builder: (context, ref, child) {
                var animationTextValue = ref.watch(animationText);
                return AnimatedDefaultTextStyle(
                  duration: Duration(milliseconds: 500),
                  style: animationTextValue
                      ? Theme.of(context).textTheme.titleLarge!.copyWith(
                          color: AppColors.white,
                          fontWeight: .bold,
                          fontSize: 16.5,
                        )
                      : Theme.of(context).textTheme.titleMedium!.copyWith(
                          color: AppColors.white,
                          fontWeight: .bold,
                        ),
                  child: const Text('Agregar compra'),
                );
              },
            ),
            const SizedBox(width: 5),
            Consumer(
              builder: (context, ref, child) {
                final translateXValue = ref.watch(translateX);
                final translateYXValue = ref.watch(translateY);
                final rotateValue = ref.watch(rotate);
                final scaleValue = ref.watch(scale);
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.fastOutSlowIn,
                  transform:
                      Matrix4.translationValues(
                          translateXValue,
                          translateYXValue,
                          0,
                        )
                        ..rotateZ(rotateValue)
                        ..scale(scaleValue),
                  child: Icon(
                    Icons.shopping_bag_outlined,
                    size: 22,
                    color: AppColors.white,
                  ),
                );
              },
            ),
          ],
        ),
      ),
      onTap: () {
        if (_animationController.isCompleted) {
          _animationController.reverse();
        } else if (_animationController.isDismissed) {
          _animationController.forward();
        }
        ref
            .read(shoppingProvider.notifier)
            .add(
              Shopping(
                productName: widget.product.title,
                productImage: widget.product.image,
                typeProduct: sizeValue.tag,
                priceProduct: totalCostValue,
                extraTopping: filterExtraTopping,
              ),
            );
      },
    );
  }
}
