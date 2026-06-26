import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewsTile extends StatelessWidget {
  const NewsTile(
      {super.key,
      required this.width,
      required this.height,
      required this.image,
      required this.title,
      required this.subtitle,
      required this.newsID,
      required this.isNews,
      this.onTap});

  final double width;
  final double height;
  final String image;
  final String title;
  final String subtitle;
  final String newsID;
  final bool isNews;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          padding: EdgeInsets.symmetric(horizontal: width * 0.007, vertical: height * 0.02),
          decoration: BoxDecoration(
            color: setColor(light: lightFillBackground, dark: darkFillBackground),
            borderRadius: BorderRadius.circular(16.0),
            boxShadow: [
              BoxShadow(
                blurRadius: 20.0,
                offset: const Offset(0, 2),
                color: setColor(light: boxShadowColor, dark: boxShadowColor),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: setColor(light: lightBorderMuteBackground, dark: darkBorderMuteBackground),
                  child: SvgPicture.asset(Assets.packages_mf_flutter_icons_mutual_funds_news_icon_svg),
                ),
                SizedBox(width: width * 0.03),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        style: textTheme().titleMedium?.copyWith(
                            overflow: TextOverflow.ellipsis,
                            fontWeight: FontWeight.w500,
                            fontSize: 14.0.sp,
                            color: setColor(light: lightTextColor, dark: darkTextColor)),
                      ),
                      SizedBox(height: height * 0.005),
                      Text(
                        subtitle,
                        style: textTheme().bodyLarge?.copyWith(
                            fontSize: 12.0.sp,
                            color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                      )
                    ],
                  ),
                )
              ],
            ),
          )),
    );
  }
}
