import 'package:flutter/material.dart';

class BottomBar extends StatelessWidget {
  final Widget child;
  final double height;
  const BottomBar({super.key, required this.child, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: .symmetric(vertical: 10, horizontal: 15),
      decoration: BoxDecoration(
        borderRadius: .only(topLeft: .circular(20), topRight: .circular(20)),
        color: Theme.of(context).cardColor,
        boxShadow: const [
          BoxShadow(
            spreadRadius: 0.3,
            blurRadius: 0.3,
            color: Colors.grey,
            offset: Offset(0, 0.8),
          ),
        ],
      ),
      child: child,
    );
  }
}
