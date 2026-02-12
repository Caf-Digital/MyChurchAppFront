import 'package:flutter/material.dart';

class GradientButton extends StatelessWidget 
{
  final VoidCallback onPressed;
  final Widget child;
  final List<Color> colors;
  final BorderRadius borderRadius;
  final double height;

  const GradientButton({
    super.key,
    required this.onPressed,
    required this.child,
    required this.colors,
    this.height = 52,
    this.borderRadius = const BorderRadius.all(Radius.circular(14)),
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: borderRadius,
      onTap: onPressed,
      child: Ink(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: borderRadius,
        ),
        child: Center(child: child),
      ),
    );
  }
}