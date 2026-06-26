import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/search/model/recently_viewed_response.dart';
import 'package:mf_flutter/presentation/screens/search/view_model/search_view_model.dart';
import 'package:mf_flutter/presentation/screens/search/widgets/search_tile.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class RecentlyViewedWidget extends StatelessWidget {
  final List<RecentlyViewedData> list;

  const RecentlyViewedWidget({super.key, required this.list});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Consumer<SearchFilterVM>(
      builder: (context, value, child) {
        debugPrint('value.recentlyViewedList length ${value.recentlyViewedList!.length}}');
        return value.isLoadingRecently
            ? Center(
                child: CircularProgressIndicator.adaptive(
                    backgroundColor: setColor(light: lightPrimary, dark: darkPrimary)))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // const SizedBox(height: 10),
                  if (isNotEmptyCondition(value.recentlyViewedList))
                    customListViewTitle(AppLocalizations.of(context)!.recently_viewed, () {
                      showViewAll(context, size, AppLocalizations.of(context)!.recently_viewed, data: list);
                    }, value.recentlyViewedList ?? [],context),
                  Expanded(
                      child: Padding(
                          padding: const EdgeInsets.only(left: 27, right: 27),
                          child: customListView(list, isViewAll: false))),
                ],
              );
      },
    );
  }

  void showViewAll(BuildContext context, Size size, String title, {required List<RecentlyViewedData> data}) {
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
                    height: 32,
                    width: 32,
                    decoration: BoxDecoration(
                        color: setColor(light: lightFillBackground, dark: darkFillBackground),
                        shape: BoxShape.circle),
                    child: Center(
                        child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: SvgPicture.asset(
                        Assets.packages_mf_flutter_icons_mutual_funds_close_svg,
                        height: 28,
                        width: 28,
                        colorFilter: ColorFilter.mode(
                            setColor(light: darkFillBackground, dark: lightFillBackground), BlendMode.srcIn),
                      ),
                    )),
                  ),
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: setColor(light: lightFillBackground, dark: darkFillBackground),
              borderRadius:
                  const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
            ),
            height: size.height * 0.7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 24, right: 24, top: 24),
                  child: Text(
                    title,
                    style: textTheme().titleMedium?.copyWith(
                        color: setColor(light: lightTextColor, dark: darkTextColor),
                        fontWeight: FontWeight.w800,
                        fontSize: 16.sp),
                  ),
                ),
                const SizedBox(height: 16),
                customListView(data, isViewAll: true)
              ],
            ),
          ),
        ],
      )),
    );
  }

  Widget customListViewTitle(String title, VoidCallback onTap, List<RecentlyViewedData> recentlyViewedList,BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 27, right: 27),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: textTheme().titleSmall?.copyWith(
                color: setColor(light: lightTextColor, dark: darkTextColor),
                fontWeight: FontWeight.w800,
                fontSize: 16.sp),
          ),
          if (recentlyViewedList.length > 3)
            InkWell(
              key: const ValueKey("recent_view_all"),
              onTap: onTap,
              child: Text(
                AppLocalizations.of(context)!.view_all,
                style: textTheme().bodySmall?.copyWith(
                    color: setColor(light: lightTitleColor, dark: darkTitleColor),
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp),
              ),
            ),
        ],
      ),
    );
  }

  Widget customListView(List<RecentlyViewedData> list, {required bool isViewAll}) {
    return isViewAll
        ? Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.only(left: 24, right: 24, bottom: 24, top: 5),
              itemCount: list.length,
              physics: BouncingScrollPhysics(),
              shrinkWrap: true,
              separatorBuilder: (context, index) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                return InkWell(
                  key: ValueKey("search_bottom_sheet_fund_details"),
                  onTap: () {
                    CustomNavigation.push(
                        FundDetailScreen(isLastScreen: false, appreciateId: list[index].appreciateId ?? ''));
                  },
                  child: Column(
                    children: [
                      MFSearchTile(
                          image: list[index].image ?? '',
                          title: list[index].name ?? '',
                          appreciateId: list[index].appreciateId ?? '',
                          subtitle: list[index].cmotsCategory ?? ''),
                      if (index == list.length - 1) const SizedBox(height: 16)
                    ],
                  ),
                );
              },
            ),
          )
        : ListView.separated(
            itemCount: list.length >= 3 ? 3 : list.length,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              return InkWell(
                key: ValueKey("search_bottom_sheet_fund_details"),
                onTap: () {
                  CustomNavigation.push(
                      FundDetailScreen(isLastScreen: false, appreciateId: list[index].appreciateId ?? ''));
                },
                child: Column(
                  children: [
                    MFSearchTile(
                        image: list[index].image ?? '',
                        title: list[index].name ?? '',
                        appreciateId: list[index].appreciateId ?? '',
                        subtitle: list[index].cmotsCategory ?? ''),
                    if (index == list.length - 1) const SizedBox(height: 16)
                  ],
                ),
              );
            },
          );
  }
}
