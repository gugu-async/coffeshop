import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:coffeshop/src/core/assets/app_assets.dart';
import 'package:coffeshop/src/core/theme/app_colors.dart';
import 'package:coffeshop/src/core/utils/state/riverpod.dart';
import 'package:coffeshop/src/feactures/customize/painters/extended_option_painter.dart';

class ExtendedOptionW extends StatelessWidget {
  const ExtendedOptionW({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Align(
        alignment: .bottomCenter,
        child: CustomPaint(
          painter: ExtendedOptionPainter(color: Theme.of(context).primaryColor),
          child: SizedBox(
            width: .infinity,
            height: 26,
            child: Align(
              alignment: .topCenter,
              child: Consumer(
                builder: (ctx, ref, _) {
                  return InkWell(
                    child: Padding(
                      padding: .all(6),
                      child: SvgPicture.asset(
                        AppAssets.below,
                        height: 9.5,
                        colorFilter: .mode(AppColors.white, .srcIn),
                      ),
                    ),
                    onTap: () =>
                        ref.read(extended.notifier).update((state) => !state),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
