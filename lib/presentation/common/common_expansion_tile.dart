// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

class CustomExpansionTile extends StatefulWidget {
  final String title;
  final Widget body;
  final bool isExpanded;
  final void Function()? expandButtonOnTap;

  const CustomExpansionTile(
      {super.key, required this.title, required this.body, required this.isExpanded, this.expandButtonOnTap});

  @override
  _CustomExpansionTileState createState() => _CustomExpansionTileState();
}

class _CustomExpansionTileState extends State<CustomExpansionTile> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        GestureDetector(
          key: ValueKey('expansionTile'),
          onTap: widget.expandButtonOnTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5.0),
            child: Row(
              children: <Widget>[
                Text(widget.title,
                    style: textTheme().titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 16.sp,
                        color: setColor(light: lightTextColor, dark: darkTextColor))),
                const Spacer(),
                AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) {
                      return ScaleTransition(scale: animation, child: child);
                    },
                    child: widget.isExpanded
                        ? SvgPicture.asset(
                            Assets.packages_mf_flutter_icons_mutual_funds_dropup_button_svg,
                            colorFilter: ColorFilter.mode(
                                setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                                BlendMode.srcIn),
                          )
                        : SvgPicture.asset(
                            Assets.packages_mf_flutter_icons_mutual_funds_dropdown_button_svg,
                            colorFilter: ColorFilter.mode(
                                setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                                BlendMode.srcIn),
                          )),
              ],
            ),
          ),
        ),
        widget.isExpanded ? widget.body : const SizedBox.shrink(),
      ],
    );
  }
}
