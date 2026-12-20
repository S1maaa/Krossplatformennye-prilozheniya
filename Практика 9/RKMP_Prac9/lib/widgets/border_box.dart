import 'package:flutter/material.dart';

// рамка блока макета
class BorderBox extends StatelessWidget {
  const BorderBox({
    super.key,
    required this.child,
    this.height,
    this.width,
  });

  final Widget child;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF1E1E1E) : Colors.white,
        border: Border.all(
          color: dark ? const Color(0xFFC6FF00) : Colors.black,
          width: 2,
        ),
      ),
      child: child,
    );
  }
}
