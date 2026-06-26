import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/common_dot.dart';
import 'package:mf_flutter/presentation/common/top_indicator.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/views/mutual_funds.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../common/colors.dart';
import '../../../../common/themes.dart';
import 'package:mf_flutter/presentation/common/custom_tabbar/custom_tabbar.dart' as tab;
class PlSkeleton extends StatelessWidget {
  const PlSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: setColor(light: Colors.grey[300]!, dark: Colors.grey[700]!),
      highlightColor: setColor(light: Colors.grey[100]!, dark: Colors.grey[500]!),
      child: Padding(
        padding: EdgeInsets.only(bottom: 52.h, top: 20.h),
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            Container(
              width: MediaQuery.of(context).size.width.sp,
              height: 130.h,
              decoration: BoxDecoration(
                color: setColor(
                    light: lightFillSecondarySuccessBackground,
                    dark: darkFillSecondarySuccessBackground),
                border: Border.all(
                    color:
                    setColor(light: lightFillSuccessBackground, dark: darkFillSuccessBackground)),
                borderRadius: BorderRadius.circular(16.sp),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      "value0",
                      style: textTheme().headlineSmall?.copyWith(
                          color: setColor(light: lightSuccessTextColor, dark: darkSuccessTextColor),
                          height: 0,
                          fontWeight: FontWeight.w800,
                          fontSize: 24.sp)),
                  SizedBox(width: 12.sp),
                  Container(
                      padding:  EdgeInsets.all(3.sp),
                      decoration: BoxDecoration(
                          color: setColor(light: lightFillSuccessBackground, dark: lightFillSuccessBackground),
                          borderRadius: BorderRadius.circular(5.sp)),
                      child: Icon(
                          Icons.arrow_upward,
                          color: setColor(
                              light: lightFillBackground, dark: darkFillBackground),
                          size: 10.sp)),
                  SizedBox(width: 4.sp),
                  Text(
                   " value.currentIndex == 0",
                    style: textTheme().bodyLarge?.copyWith(
                      height: 0,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: setColor(light: lightWarningTextColor, dark: darkWarningTextColor),

                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              child: DefaultTabController(
                length: 3,
                child: SizedBox(
                  height: 40.sp,
                  child: ClipRRect(
                    borderRadius:  BorderRadius.only(
                        bottomLeft: Radius.circular(20.0.sp), bottomRight: Radius.circular(20.0.sp)),
                    child: Material(
                      color: setColor(
                          light: lightFillBackground, dark: darkFillBackground),
                      child: tab.TabBar(
                        key: ValueKey('plTabBar'),
                        unselectedLabelColor: Colors.transparent,
                        isScrollable: true,
                        indicatorSize: TabBarIndicatorSize.tab,
                        indicator: TopIndicator(),
                        tabs: [
                          Padding(
                            padding:  EdgeInsets.only(left: 14.sp, right: 14.sp),
                            child: commonText(
                              "Total P&L",
                              true ,
                            ),
                          ),
                          Container(
                            width: 5.sp,
                            height: 5.sp,
                            decoration: BoxDecoration(
                                color: setColor(
                                    light: lightFillIndigoBackground,
                                    dark: darkFillIndigoBackground),
                                shape: BoxShape.circle),
                          ),
                          Padding(
                            padding:  EdgeInsets.only(left: 14.sp, right: 14.sp),
                            child: commonText(
                              "Day’s P&L",
                              false,
                            ),
                          )
                        ],
                        onTap: (position) {

                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -38.h,
              child: Container(
                padding:   EdgeInsets.only(left: 16.sp,right: 16.sp,top: 12.sp,bottom: 12.sp),
                width: MediaQuery.sizeOf(context).width.w - 75,
                decoration: BoxDecoration(
                    color: setColor(
                        light: lightFillBackground, dark: darkFillBackground),
                    borderRadius: BorderRadius.circular(16.sp),
                    boxShadow: const []),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Invested",
                            style: textTheme().bodyMedium?.copyWith(
                                height: 0,
                                color: setColor(
                                    light: lightBodyTextColor,
                                    dark: darkBodyTextColor),
                                fontWeight: FontWeight.w500),
                          ),
                          SizedBox(height: 4.sp),
                          Text(
                            "totalInvested" ,
                            style: textTheme()
                                .bodyMedium
                                ?.copyWith(
                                height: 0,
                                fontWeight: FontWeight.w800, fontSize: 14.sp),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "Current",
                            style: textTheme().bodyMedium?.copyWith(
                                fontSize: 14.sp,
                                height: 0,
                                color: setColor(
                                    light: lightBodyTextColor,
                                    dark: darkBodyTextColor),
                                fontWeight: FontWeight.w500),
                          ),
                          SizedBox(height: 4.sp),
                          Text(
                            "currentValue",
                            style: textTheme()
                                .bodyMedium
                                ?.copyWith(
                                height: 0,
                                fontWeight: FontWeight.w800, fontSize: 14.sp),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
      // child: Padding(
      //   padding: EdgeInsets.only(bottom: 115),
      //   child: Stack(
      //     clipBehavior: Clip.none,
      //     alignment: Alignment.topCenter,
      //     children: [
      //       Container(
      //         width: MediaQuery.of(context).size.width,
      //         height: 160,
      //         decoration: BoxDecoration(
      //           border: Border.all(
      //               color: setColor(light: lightFillSuccessBackground, dark: darkFillSuccessBackground)),
      //           borderRadius: BorderRadius.circular(16),
      //         ),
      //         child: Padding(
      //           padding: EdgeInsets.only(left: 20, right: 20, top: 60),
      //           child: Row(
      //             mainAxisAlignment: MainAxisAlignment.center,
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //               Shimmer.fromColors(
      //                 baseColor: setColor(light: Colors.grey[300]!, dark: Colors.grey[700]!),
      //                 highlightColor: setColor(light: Colors.grey[100]!, dark: Colors.grey[500]!),
      //                 child: Container(
      //                   width: 100,
      //                   height: 20,
      //                   color: Colors.white,
      //                 ),
      //               ),
      //               SizedBox(width: 15),
      //               Container(
      //                 padding: EdgeInsets.all(2),
      //                 decoration: BoxDecoration(
      //                   color: setColor(light: lightFillSuccessBackground, dark: lightFillSuccessBackground),
      //                   borderRadius: BorderRadius.circular(5),
      //                 ),
      //                 child: Shimmer.fromColors(
      //                   baseColor: setColor(light: Colors.grey[300]!, dark: Colors.grey[700]!),
      //                   highlightColor: setColor(light: Colors.grey[100]!, dark: Colors.grey[500]!),
      //                   child: Icon(Icons.arrow_upward, color: Colors.white, size: 10),
      //                 ),
      //               ),
      //               SizedBox(width: 5),
      //               Shimmer.fromColors(
      //                 baseColor: setColor(light: Colors.grey[300]!, dark: Colors.grey[700]!),
      //                 highlightColor: setColor(light: Colors.grey[100]!, dark: Colors.grey[500]!),
      //                 child: Container(
      //                   width: 100,
      //                   height: 20,
      //                   color: Colors.white,
      //                 ),
      //               ),
      //             ],
      //           ),
      //         ),
      //       ),
      //       Positioned(
      //         top: 0,
      //         child: Row(
      //           children: [
      //             Container(
      //               padding: const EdgeInsets.all(15),
      //               height: 35,
      //               width: 100,
      //               decoration: BoxDecoration(
      //                 color: setColor(light: lightFillBackground, dark: darkFillBackground),
      //                 borderRadius: BorderRadius.circular(5),
      //                 boxShadow: const [],
      //               ),
      //             ),
      //             Dot(),
      //             Container(
      //               padding: const EdgeInsets.all(15),
      //               height: 35,
      //               width: 100,
      //               decoration: BoxDecoration(
      //                 color: setColor(light: lightFillBackground, dark: darkFillBackground),
      //                 borderRadius: BorderRadius.circular(5),
      //                 boxShadow: const [],
      //               ),
      //             ),
      //           ],
      //         ),
      //       ),
      //       Positioned(
      //         bottom: -100,
      //         child: Container(
      //           padding: const EdgeInsets.all(15),
      //           width: MediaQuery.sizeOf(context).width - 40,
      //           decoration: BoxDecoration(
      //             color: setColor(light: lightFillBackground, dark: darkFillBackground),
      //             borderRadius: BorderRadius.circular(15),
      //             boxShadow: const [],
      //           ),
      //           child: Column(
      //             children: [
      //               keyValueSkeleton(),
      //               const SizedBox(height: 18),
      //               keyValueSkeleton(),
      //               const SizedBox(height: 18),
      //               keyValueSkeleton(),
      //               const SizedBox(height: 18),
      //               keyValueSkeleton(),
      //             ],
      //           ),
      //         ),
      //       )
      //     ],
      //   ),
      // ),
    );
  }


  Widget keyValueSkeleton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Shimmer.fromColors(
          baseColor: setColor(light: Colors.grey[300]!, dark: Colors.grey[700]!),
          highlightColor: setColor(light: Colors.grey[100]!, dark: Colors.grey[500]!),
          child: Container(
            width: 100,
            height: 20,
            color: Colors.white,
          ),
        ),
        Shimmer.fromColors(
          baseColor: setColor(light: Colors.grey[300]!, dark: Colors.grey[700]!),
          highlightColor: setColor(light: Colors.grey[100]!, dark: Colors.grey[500]!),
          child: Container(
            width: 100,
            height: 20,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
