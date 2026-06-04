import 'package:flutter/material.dart';

class PriceAndRatingW extends StatelessWidget {
  final double? offer;
  final double price;
  final double qualification;

  const PriceAndRatingW({
    super.key,
    this.offer,
    required this.price,
    required this.qualification,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        crossAxisAlignment: .end,
        mainAxisAlignment: .spaceBetween,
        children: [
          Row(
            crossAxisAlignment: .end,
            children: [
              Text(
                '\$${offer ?? price}',
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontWeight: .bold,
                  color: Theme.of(context).primaryColor,
                ),
              ),
              const SizedBox(width: 5),
              if (offer != null) ...[
                Opacity(
                  opacity: 0.5,
                  child: Text(
                    '\$$price',
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                      decoration: .lineThrough,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
              ],
            ],
          ),
          Row(
            children: [
              const Icon(
                Icons.star_purple500_sharp,
                size: 16,
                color: Colors.amber,
              ),
              SizedBox(width: 4),
              Text(
                '$qualification',
                style: Theme.of(
                  context,
                ).textTheme.labelMedium!.copyWith(fontWeight: .bold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
