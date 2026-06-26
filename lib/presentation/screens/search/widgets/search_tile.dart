import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_dashboard_card/watch_list_like_button.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MFSearchTile extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final String appreciateId;

  const MFSearchTile(
      {super.key,
      required this.image,
      required this.title,
      required this.subtitle,
      required this.appreciateId});

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: ListTile(
        leading: commonImage(image: Uri.encodeFull(image)),
        title: Text(title,
            maxLines: 2,
            style: textTheme().titleMedium?.copyWith(
                color: setColor(light: lightTextColor, dark: darkTextColor),
                fontSize: 14.0.sp,
                fontWeight: FontWeight.w500)),
        subtitle: Text(subtitle,
            maxLines: 1,
            style: textTheme().titleMedium?.copyWith(
                color: setColor(light: lightTextColor, dark: darkTextColor),
                fontSize: 14.0.sp,
                overflow: TextOverflow.ellipsis,
                fontWeight: FontWeight.w500)),
        trailing: WatchListButton(key: const ValueKey("watch_like"), id: appreciateId),
      ),
    );
  }
}
