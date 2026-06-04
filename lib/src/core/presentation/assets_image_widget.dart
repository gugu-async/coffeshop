import 'package:coffeshop/src/core/assets/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AssetsImageWidget extends StatelessWidget {
  final String url;
  final double? imageHeight;
  final double? imageWidth;
  final double? progressHeight;
  final double? progressWidth;
  final double? iconSize;

  const AssetsImageWidget({
    super.key,
    required this.url,
    this.imageHeight,
    this.imageWidth,
    this.progressHeight = 60,
    this.progressWidth = 60,
    this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      url,
      fit: .contain,
      width: imageWidth,
      height: imageHeight,
      frameBuilder:
          (
            BuildContext context,
            Widget child,
            int? frame,
            bool wasSynchronouslyLoaded,
          ) {
            if (wasSynchronouslyLoaded) {
              return child;
            }

            return AnimatedSwitcher(
              duration: Duration(milliseconds: 300),
              child: frame != null
                  ? child
                  : Center(
                      child: SizedBox(
                        height: progressHeight,
                        width: progressWidth,
                        child: CircularProgressIndicator(
                          color: Theme.of(context).primaryColor,
                          strokeWidth: 4,
                        ),
                      ),
                    ),
            );
          },
      errorBuilder: (_, _, _) => SvgPicture.asset(
        AppAssets.error,
        height: iconSize,
        colorFilter: .mode(Theme.of(context).primaryColor, .srcIn),
      ),
    );
  }
}
