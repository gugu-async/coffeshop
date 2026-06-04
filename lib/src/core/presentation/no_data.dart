import 'package:flutter/material.dart';

class NoData extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  const NoData({
    super.key,
    required this.title,
    this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: .center,
      crossAxisAlignment: .center,
      children: [
        Center(
          child: Container(
            padding: .all(10),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              shape: .circle,
            ),
            child: Icon(icon, color: Theme.of(context).primaryColor, size: 70),
          ),
        ),
        Text(
          title,
          textAlign: .center,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        if (subtitle != null) ...[
          Opacity(
            opacity: 0.6,
            child: Text(
              subtitle!,
              textAlign: .center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        ],
      ],
    );
  }
}
