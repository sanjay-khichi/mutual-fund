import 'package:flutter/material.dart';

class DisableOverscrollGlow extends StatelessWidget {
  final Widget child;
  const DisableOverscrollGlow({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return NotificationListener<OverscrollIndicatorNotification>(
      onNotification: (OverscrollIndicatorNotification overscroll) {
        overscroll.disallowIndicator();
        return true;
      },
      child: child,
    );
  }
}
