import 'package:flutter/material.dart';

class AnimatedPlaceholder extends StatefulWidget {
  final double height;
  final double width;
  final BorderRadius borderRadius;

  const AnimatedPlaceholder({
    this.height = 130,
    this.width = double.infinity,
    this.borderRadius = const BorderRadius.all(Radius.circular(0)),
    super.key,
  });

  @override
  State<AnimatedPlaceholder> createState() => _AnimatedPlaceholderState();
}

class _AnimatedPlaceholderState extends State<AnimatedPlaceholder> {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: widget.borderRadius,
      child: Container(
        height: widget.height,
        width: widget.width,
        color: Colors.grey[300],
        child: Center(
          child: Icon(
            Icons.fastfood_rounded,
            size: 40,
            color: Colors.orange[600],
          ),
        ),
      ),
    );
  }
}
