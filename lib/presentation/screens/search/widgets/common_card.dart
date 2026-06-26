import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_dashboard_card/watch_list_like_button.dart';
import 'package:mf_flutter/presentation/screens/search/model/global_search_model.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CommonCard extends StatelessWidget {
  const CommonCard({super.key, this.onTap, this.data});
  final void Function()? onTap;
  final ListOfHits? data;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: const ValueKey("common_card"),
      onTap: onTap,
      child: Container(
        // height: 100,
        width: MediaQuery.of(context).size.width - 75 + 24,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: ShapeDecoration(
          color: setColor(light: lightFillBackground, dark: darkFillBackground),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          shadows: [
            BoxShadow(
              color: Color(0x19061058),
              blurRadius: 6,
              offset: Offset(0, 0),
              spreadRadius: 0,
            )
          ],
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      commonImage(image: Uri.encodeFull(data!.sSource!.image!)),
                      const SizedBox(
                        width: 7,
                      ),
                      Flexible(
                        child: Text(
                          data!.sSource!.name!,
                          maxLines: 3,
                          style: textTheme().titleSmall?.copyWith(
                              // overflow: TextOverflow.ellipsis,
                              fontSize: 14.0.sp,
                              fontWeight: FontWeight.w500,
                              // 500 in Flutter corresponds to FontWeight.w500
                              fontStyle: FontStyle.normal,
                              fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                              color: setColor(light: lightTextColor, dark: darkTextColor)),
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                    ],
                  ),
                ),
                WatchListButton(key: const ValueKey("watch_like"), id: data!.sSource!.appreciateId!)
              ],
            ),
            const SizedBox(height: 10),
            Divider(
              color: setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor),
              thickness: 1,
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                    child: Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data!.sSource!.y3Return == null
                            ? "-"
                            : '${data!.sSource!.y3Return!.toPrecision(3).toString()}%',
                        style: textTheme().bodyMedium?.copyWith(
                              fontSize: 12.0.sp,
                              fontWeight: FontWeight.w700,
                              // 700 in Flutter corresponds to FontWeight.w700
                              fontStyle: FontStyle.normal,
                              fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                              height: 0,
                            ),
                      ),
                      Text(AppLocalizations.of(context)!.three_y_return,
                          style: textTheme().bodyMedium?.copyWith(
                                fontSize: 12.0.sp,
                                fontWeight: FontWeight.w400,
                                // 400 in Flutter corresponds to FontWeight.w400
                                fontStyle: FontStyle.normal,
                                fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                                color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                height: 0,
                              )),
                    ],
                  ),
                )),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      data!.sSource!.expenseRatio == null
                          ? "-"
                          : '${double.parse(data!.sSource!.expenseRatio.toString()).toPrecision(2).toString()}%',
                      style: textTheme().bodyMedium?.copyWith(
                        fontSize: 12.0.sp,
                        fontWeight: FontWeight.w700,
                        // 700 in Flutter corresponds to FontWeight.w700
                        fontStyle: FontStyle.normal,
                        height: 0,
                        fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                      ),
                    ),
                    Text(AppLocalizations.of(context)!.expense_ratio,
                        style: textTheme().bodyMedium?.copyWith(
                              fontSize: 12.0.sp,
                              fontWeight: FontWeight.w400,
                              // 400 in Flutter corresponds to FontWeight.w400
                              fontStyle: FontStyle.normal,
                              fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                              color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                              height: 0,
                            )),
                  ],
                ),
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      (data!.sSource!.risk.toString()),
                      style: textTheme().bodyMedium?.copyWith(
                        fontSize: 12.0.sp,
                        fontWeight: FontWeight.w700,
                        // 700 in Flutter corresponds to FontWeight.w700
                        fontStyle: FontStyle.normal,
                        height: 0,
                        fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                      ),
                    ),
                    Text(
                      AppLocalizations.of(context)!.risk,
                      style: textTheme().bodyMedium?.copyWith(
                            fontSize: 12.0.sp,
                            fontWeight: FontWeight.w400,
                            // 400 in Flutter corresponds to FontWeight.w400
                            fontStyle: FontStyle.normal,
                            fontFeatures: [FontFeature.enable('clig'), FontFeature.enable('liga')],
                            color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                            height: 0,
                          ),
                      textAlign: TextAlign.end,
                    ),
                  ],
                )),
              ],
            )
          ],
        ),
      ),
    );
  }
}
