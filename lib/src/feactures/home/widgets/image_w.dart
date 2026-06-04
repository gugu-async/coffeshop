import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:coffeshop/src/core/presentation/assets_image_widget.dart';
import 'package:coffeshop/src/feactures/home/state/product_provider.dart';

class ImageW extends StatelessWidget {
  final String image;
  final bool favorite;
  final String title;
  const ImageW({
    super.key,
    required this.image,
    required this.favorite,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.8,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Stack(
          children: [
            Padding(
              padding: .all(8.0),
              child: Center(child: AssetsImageWidget(url: image)),
            ),
            Positioned.fill(
              top: 3,
              right: 3,
              child: Align(
                alignment: .topRight,
                child: Container(
                  padding: .all(6),
                  decoration: BoxDecoration(
                    shape: .circle,
                    color: Theme.of(context).cardColor,
                  ),
                  child: Consumer(
                    builder: (context, ref, child) {
                      return GestureDetector(
                        child: Icon(
                          favorite ? Icons.favorite : Icons.favorite_border,
                          size: 19,
                          color: favorite
                              ? Theme.of(context).hintColor
                              : Theme.of(context).canvasColor,
                        ),
                        onTap: () =>
                            ref.read(productProvider.notifier).favorite(title),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
