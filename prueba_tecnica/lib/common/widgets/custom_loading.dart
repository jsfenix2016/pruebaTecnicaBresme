import 'package:flutter/material.dart';

class CustomLoading extends StatelessWidget {
  final bool isOverlay;
  final Color? color;

  const CustomLoading({super.key, this.isOverlay = false, this.color});

  @override
  Widget build(BuildContext context) {
    final widget = Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(
          color ?? Theme.of(context).primaryColor,
        ),
        strokeWidth: 3.0,
      ),
    );

    if (isOverlay) {
      return Container(color: Colors.black.withOpacity(0.3), child: widget);
    }

    return widget;
  }
}
