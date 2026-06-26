import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_dot.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:shimmer/shimmer.dart';

class TransactionSkeleton extends StatelessWidget {
  final int? length;

  const TransactionSkeleton({super.key, this.length});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 500,
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: ListView.builder(
          itemCount: 20,
          itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(24,20,16,24),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Container(
                      color: setColor(light: instantWithdrawLightBackground, dark: instantWithdrawDarkBackground),
                      child: Text("29 Dec, 2022 04:34 PM",
                        style: textTheme().bodyLarge?.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 12.0.sp,
                            color: setColor(
                                light: lightBodyColor,
                                dark: darkBodyColor)),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.fromLTRB(10,5,10,5),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(120),
                          color: setColor(light: instantWithdrawLightBackground, dark: instantWithdrawDarkBackground)
                      ),
                      child: Text("PENDING",
                        style: textTheme().bodySmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 10.0.sp,
                            color: setColor(
                                light: lightPendingTextColor,
                                dark: darkPendingTextColor)
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 6,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                color: setColor(
                light: lightTextColor,
                    dark: darkTextColor),
                          child: Text("Axis Mutual Fund",
                            style: textTheme().bodyLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 14.0.sp,
                                ),
                          ),
                        ),
                        const SizedBox(height: 8,),
                        Container(

                          decoration: BoxDecoration(
            color:setColor(
            light: lightTextColor,
            dark: darkTextColor),
                            borderRadius: BorderRadius.circular(120),
                            border: Border.all(width: 1,color: setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor)),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(8,4,8,4),
                            child: Row(
                              children: [
                                SvgPicture.asset(Assets.packages_mf_flutter_icons_left_down_arrow_svg,),
                                const SizedBox(width: 4,),
                                Text("ONE TIME",
                                  style: textTheme().bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 10.0.sp,
                                      color: setColor(
                                          light: lightTextColor,
                                          dark: darkTextColor)),
                                )
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                    Container(
                     color:  setColor(
                          light: lightTextColor,
                          dark: darkTextColor),
                      child: Row(
                        children: [
                          Text("₹1,300.00",
                            style: textTheme().bodyLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 14.0.sp,
                                color: setColor(
                                    light: lightTextColor,
                                    dark: darkTextColor)),
                          ),
                          const SizedBox(width: 4,),
                          SvgPicture.asset(Assets.packages_mf_flutter_icons_mf_forward_svg),
                        ],
                      ),
                    )
                  ],
                )
              ],
            ),
          );

        },),
      ),
    );

  }
}
