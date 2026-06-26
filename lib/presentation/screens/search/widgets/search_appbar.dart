import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/screens/search/view_model/search_view_model.dart';

import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SearchAppBar extends StatelessWidget {
  const SearchAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SearchFilterVM>(
      builder: (context, value, child) {
        if (isNotEmptyCondition(value.getPopularFundsList.otherData)) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 50, left: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    commonBack(key: ValueKey("back_key"), isLastScreen: true),
                    const SizedBox(
                      height: 15,
                    ),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width / 2,
                      child: Text(
                        value.getPopularFundsList.otherData!.title!,
                        style: textTheme().titleLarge,
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    SizedBox(
                        width: MediaQuery.sizeOf(context).width / 1.6,
                        child: Text(
                          value.getPopularFundsList.otherData!.description!,
                          style: textTheme()
                              .bodyMedium
                              ?.copyWith(color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                        )),
                  ],
                ),
              ),
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 80,
                    height: MediaQuery.of(context).size.width / 2.1,
                    decoration: BoxDecoration(
                        color: setColor(light: lightAquaPrimaryIconColor, dark: darkAquaPrimaryIconColor),
                        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(20))),
                  ),
                  Positioned(
                    right: MediaQuery.of(context).size.width / 9,
                    child: commonImage(
                        image: Uri.encodeFull(value.getPopularFundsList.otherData!.icon!),
                        height: 80,
                        width: 80),
                  )
                ],
              )
            ],
          );
        }

        return const SizedBox();
      },
    );
  }
}

class NoDataText extends StatelessWidget {
  const NoDataText({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        AppLocalizations.of(context)!.no_search_data_found,
        style: textTheme().bodyMedium?.copyWith(
            color: setColor(light: lightInActiveColor, dark: darkInActiveColor),
            fontWeight: FontWeight.w400,
            fontSize: 14.sp),
      ),
    );
  }
}
