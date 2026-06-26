import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';

AppBar commonAppBar(
    {String? title,
    required BuildContext context,
    List<Widget>? actions,
    void Function()? onTap,
    TextStyle? textStyle,
    isBackButton = true,
    bool isLastScreen =false
    }) {
  return AppBar(
      backgroundColor: setColor(light: lightScaffoldBackground, dark: darkScaffoldBackground),
      elevation: 0,
      centerTitle: true,
      surfaceTintColor: Colors.transparent,
      actions: actions,
      title: Text(
        title ?? "",
        style: textStyle ??
            textTheme()
                .titleMedium
                ?.copyWith(color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
      ),
      leading: Visibility(
          visible: isBackButton,
          child: Padding(
            padding: const EdgeInsets.only(left: 20, top: 15, bottom: 15),
            child: commonBack(key: ValueKey("back_key"), isLastScreen: isLastScreen),
          )));
}
