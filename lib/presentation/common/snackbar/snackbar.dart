import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import '../colors.dart';

void commonSnackBar(String title, {VoidCallback? onTap, bool showAction = false, String? actionText, String? imageAsset}) {
  final snackBar = SnackBar(
    backgroundColor: setColor(light: lightTextColor, dark: darkTextColor),
    content: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              if (imageAsset != null)
                Image.asset(
                  imageAsset,
                  height: 20,
                ),
              if (imageAsset != null)
                SizedBox(width: 8),
              Text(
                 title,
                style: TextStyle(color: setColor(light: lightFillBackground, dark: darkFillBackground)),
              ),
            ],
          ),
        ),
        if (showAction == true)
          TextButton(
            key: const ValueKey("snackbar"),
            onPressed: () {
              if (onTap != null) {
                onTap();
              }
            },
            child: Text(
              actionText!,
              style: TextStyle(color: powderBlue),
            ),
          ),
      ],
    ),
  );

  ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context).clearSnackBars();
  ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context).showSnackBar(snackBar);
}
