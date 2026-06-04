import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:coffeshop/src/feactures/home/state/product_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HeaderW extends StatelessWidget {
  final String title;
  const HeaderW({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          GestureDetector(
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).cardColor,
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Theme.of(context).primaryColor,
              ),
            ),
            onTap: () => context.pushReplacement("/"),
          ),
          Expanded(
            child: Text(
              'Personalizar',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          Consumer(
            builder: (context, ref, child) {
              final productValue = ref.watch(productProvider);
              final favorite = productValue
                  .where((it) => it.title == title)
                  .first
                  .favorite;
              return GestureDetector(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).cardColor,
                  ),
                  child: Icon(
                    favorite ? Icons.favorite : Icons.favorite_border,
                    size: 19,
                    color: favorite
                        ? Theme.of(context).hintColor
                        : Theme.of(context).canvasColor,
                  ),
                ),
                onTap: () => ref.read(productProvider.notifier).favorite(title),
              );
            },
          ),
        ],
      ),
    );
  }
}
