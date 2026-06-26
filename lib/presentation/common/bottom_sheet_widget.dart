import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

void commonMutualFundsBottomSheet(BuildContext context,
    {String? title = "No Title",
    double titleTextSize = 14,
    bool showTitle = true,
    double? cornerRadius,
    required Widget child,
    Color? bgColor,
    EdgeInsets? padding,
    BoxConstraints? bottomSheetBoxConstraints,
    BorderRadiusGeometry? borderRadius,
    TextStyle? titleTextStyle}) async {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: bgColor ?? Colors.transparent,
    builder: (BuildContext context) {
      return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              ConstrainedBox(
                constraints: bottomSheetBoxConstraints ??
                    BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.9),
                child: Container(
                  decoration: BoxDecoration(
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                            color: setColor(
                                light: Colors.black.withOpacity(0.3), dark: Colors.white.withOpacity(0.3)),
                            blurRadius: 15.0,
                            offset: const Offset(0.0, 0.75))
                      ],
                      color: bgColor ?? setColor(light: lightFillBackground, dark: darkScaffoldBackground),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16.sp),
                        topRight: Radius.circular(16.sp),
                      )),
                  padding: EdgeInsets.only(top: 16.sp),
                  child: showTitle != true
                      ? SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (showTitle)
                                Padding(
                                    padding: EdgeInsets.only(left: 24.sp, bottom: 24.sp, top: 10.sp),
                                    child: Text(
                                      title!,
                                      style: titleTextStyle ??
                                          textTheme().titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                    )),
                              Padding(
                                  padding: padding ?? EdgeInsets.only(left: 10.sp, right: 10.sp),
                                  child: child),
                              const SizedBox(height: 10)
                            ],
                          ),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (showTitle)
                              Padding(
                                padding: EdgeInsets.only(left: 24.sp, bottom: 12.sp, top: 10.sp),
                                child: Text(
                                  title!,
                                  style: titleTextStyle ??
                                      textTheme().titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                ),
                              ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(left: 10.sp, right: 10.sp),
                                child: SingleChildScrollView(child: child),
                              ),
                            ),
                            SizedBox(
                              height: 10.sp,
                            )
                          ],
                        ),
                ),
              ),
              Positioned(
                  top: -44.sp,
                  right: 16.sp,
                  child: InkWell(
                    key: const ValueKey("close_bottom_sheet"),
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 25.0.sp,
                      height: 25.0.sp,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: <BoxShadow>[
                            BoxShadow(
                                color: setColor(
                                    light: Colors.black.withOpacity(0.3),
                                    dark: Colors.white.withOpacity(0.3)),
                                blurRadius: 16.sp,
                                offset: const Offset(0.0, 0.75))
                          ],
                          color: setColor(light: lightFillBackground, dark: darkFillBackground)),
                      child: Center(
                          child: SvgPicture.asset(Assets.packages_mf_flutter_icons_mutual_funds_close_svg,
                              colorFilter: ColorFilter.mode(
                                  setColor(light: darkFillBackground, dark: lightFillBackground),
                                  BlendMode.srcIn),
                              height: 8.sp,
                              width: 8.sp)),
                    ),
                  ))
            ],
          ));
    },
  );
}

void commonBottomSheet(BuildContext context,
    {String? title = "No Title",
    double titleTextSize = 14,
    bool showTitle = true,
    required Widget child,
    Color? bgColor,
    EdgeInsets? padding}) async {
  showModalBottomSheet(
    elevation: 1.2,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    context: context,
    builder: (context) => FractionallySizedBox(
        child: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                key: ValueKey("search_bottom_sheet_close"),
                onTap: () => Navigator.pop(context),
                child: Container(
                  height: 25.sp,
                  width: 25.sp,
                  decoration: BoxDecoration(
                      color: setColor(light: lightFillBackground, dark: darkFillBackground),
                      shape: BoxShape.circle),
                  child: Center(
                      child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: SvgPicture.asset(Assets.packages_mf_flutter_icons_mutual_funds_close_svg,
                        colorFilter: ColorFilter.mode(
                            setColor(light: darkFillBackground, dark: lightFillBackground), BlendMode.srcIn),
                        height: 8.sp,
                        width: 8.sp),
                  )),
                ),
              ),
            ],
          ),
        ),
        ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.9),
          child: Container(
            decoration: BoxDecoration(
              color: setColor(light: lightFillBackground, dark: darkFillBackground),
              borderRadius:
                  const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (showTitle)
                  Padding(
                    padding: const EdgeInsets.only(left: 16, right: 24, top: 24),
                    child: Text(
                      title ?? "",
                      style: textTheme().titleMedium?.copyWith(
                          color: setColor(light: lightTextColor, dark: darkTextColor),
                          fontWeight: FontWeight.w800,
                          fontSize: 16.sp),
                    ),
                  ),
                const SizedBox(height: 16),
                child
              ],
            ),
          ),
        ),
      ],
    )),
  );
}
