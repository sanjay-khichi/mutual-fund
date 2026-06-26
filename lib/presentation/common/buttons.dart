import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/text.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

InkWell tradeButton(
    {VoidCallback? onPressed,
    required String title,
    required Color borderColor,
    required Color buttonColor,
    required Color textColor,
    List<BoxShadow>? boxShadow,
    required EdgeInsetsGeometry padding}) {
  return InkWell(
    key: ValueKey("tradeButton"),
    onTap: onPressed,
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration:
          BoxDecoration(borderRadius: BorderRadius.circular(16), color: buttonColor, boxShadow: boxShadow),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: textTheme().titleMedium?.copyWith(color: textColor,fontWeight: FontWeight.w500),
      ),
    ),
  );
}

Center cupertinoButton({VoidCallback? onPressed, required String title, Color? color, Key? key}) => Center(
    child: SizedBox(
        width: double.infinity, //312
        height: 47,
        child: CupertinoButton(
            key: const ValueKey('CupertinoBtn'),
            // disabledColor: disbaleButtonColor,
            color: color ?? buttonColor,
            onPressed: () {
              if (FocusManager.instance.primaryFocus != null) {
                FocusManager.instance.primaryFocus!.unfocus();
              }

              onPressed!();
            },
            borderRadius: const BorderRadius.all(Radius.circular(15.0)),
            child: MyText(
              title: title,
              textAlign: TextAlign.center,
              size: 14,
              fontWeight: FontWeight.w500,
              color: pureWhite,
            ))));
