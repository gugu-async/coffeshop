import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final IconData icon;
  final String tag;
  const Header({super.key, required this.icon, required this.tag});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .only(bottom: 5),
      child: Row(
        mainAxisAlignment: .center,
        children: [
          Container(
            padding: .all(5),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              shape: .circle,
            ),
            child: Icon(icon, color: Theme.of(context).primaryColor, size: 23),
          ),
          const SizedBox(width: 10),
          Text(
            tag,
            textAlign: .center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}
