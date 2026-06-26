import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/screens/search/view_model/search_view_model.dart';

import '../../../../assets.dart';
import '../../../common/bottom_sheet_widget.dart';
import '../../../common/common_elevated_button.dart';
import '../../../common/common_radio.dart';
import '../../../common/custom_checkbox.dart';
import '../../../common/snackbar/snackbar.dart';
import '../../../common/strings.dart';
import '../../../common/text.dart';
import '../../../common/themes.dart';
import '../model/search_filter_response.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CustomListViewTitle extends StatelessWidget {
  const CustomListViewTitle({
    super.key,
    required this.title,
    required this.onTap,
    required this.context,
    required this.value,
    required this.length,
    required this.type,
  });
  final String title;
  final VoidCallback onTap;
  final BuildContext context;
  final SearchFilterVM value;
  final String length;
  final String type;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 27, right: 21),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text("${AppLocalizations.of(context)!.mutual_funds}($length)",
                  style: textTheme().titleMedium?.copyWith(
                      color: setColor(light: lightTextColor, dark: darkTextColor),
                      fontSize: 14.0.sp,
                      fontWeight: FontWeight.w800)),
              const Spacer(),
              if ((value.searchFilterResponse.data != null) &&
                  value.searchFilterResponse.data!.indexWhere((element) =>
                          element.title!.toLowerCase().contains("category") && element.items!.isNotEmpty) !=
                      -1)
                InkWell(
                  key: ValueKey("search_filter"),
                  onTap: () {
                    if (value.searchFilterResponse.data != null) {
                      value.setCurrentLeftIndex = value.searchFilterResponse.data!
                          .indexWhere((element) => element.title!.toLowerCase().contains("category"));
                      debugPrint('value.setCurrentLeftIndex ${value.getCurrentFilterIndex.toString()}');
                      commonFilter(context, value, type);
                    }
                  },
                  child: Row(
                    children: [
                      Text(
                          value.getMultipleValue.isNotEmpty
                              ? "${AppLocalizations.of(context)!.filter} (${value.getMultipleValue.length})"
                              : AppLocalizations.of(context)!.filter,
                          style: textTheme().titleMedium?.copyWith(
                              color: value.getMultipleValue.isNotEmpty
                                  ? setColor(light: lightPrimary, dark: darkPrimary)
                                  : setColor(light: lightCaptionTextColor, dark: darkCaptionTextColor),
                              fontSize: 14.0.sp,
                              fontWeight: FontWeight.w400)),
                      const SizedBox(width: 5),
                      SvgPicture.asset(Assets.packages_mf_flutter_icons_mutual_funds_filter_svg,
                          colorFilter: ColorFilter.mode(
                              setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                              BlendMode.srcIn))
                    ],
                  ),
                ),
              const SizedBox(width: 12),
              InkWell(
                key: ValueKey("search_sort"),
                onTap: () {
                  if (value.searchFilterResponse.data != null) {
                    commonFilter(context, value, type);
                    value.setCurrentLeftIndex = value.searchFilterResponse.data!
                        .indexWhere((element) => element.title!.toLowerCase().contains("sort"));
                  }
                },
                child: Row(
                  children: [
                    Text(AppLocalizations.of(context)!.sort,
                        style: textTheme().titleMedium?.copyWith(
                            color: setColor(light: lightCaptionTextColor, dark: darkCaptionTextColor),
                            fontSize: 14.0.sp,
                            fontWeight: FontWeight.w400)),
                    const SizedBox(width: 5),
                    SvgPicture.asset(Assets.packages_mf_flutter_icons_mutual_funds_filter_svg,
                        colorFilter: ColorFilter.mode(
                            setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                            BlendMode.srcIn))
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  void commonFilter(BuildContext context, SearchFilterVM value, String type) {
    commonMutualFundsBottomSheet(
      showTitle: false,
      context,
      bgColor: setColor(light: lightFillBackground, dark: darkFillBackground),
      padding: EdgeInsets.zero,
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height - 150,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: StatefulBuilder(builder: (context, setState) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 24, right: 24, top: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("${AppLocalizations.of(context)!.filter} - ${AppLocalizations.of(context)!.sort}",
                          style: textTheme().titleMedium?.copyWith(
                              fontSize: 14.0.sp,
                              color: setColor(light: lightTextColor, dark: darkTextColor),
                              fontWeight: FontWeight.bold)),
                      InkWell(
                        key: ValueKey("clear_all"),
                        onTap: () {
                          value.clearAll();
                          setState(() {});
                        },
                        child: Text(
                          AppLocalizations.of(context)!.clear_all,
                          style: textTheme().bodySmall?.copyWith(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: setColor(light: lightPrimary, dark: darkPrimary)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                    height: 1,
                    color: setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor)),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width / 3.3,
                        child: ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          itemCount: value.searchFilterResponse.data?.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              key: const ValueKey("parent_category"),
                              onTap: () {
                                value.setCurrentLeftIndex = index;
                                setState(() {});
                              },
                              child: Stack(
                                alignment: Alignment.centerLeft,
                                children: [
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.only(left: 22, top: 24, bottom: 24),
                                    decoration: BoxDecoration(
                                        color: value.getCurrentFilterIndex == index
                                            ? setColor(light: lightTertiary, dark: darkTertiary)
                                            : setColor(light: lightFillBackground, dark: darkFillBackground)),
                                    child: Text(
                                      value.searchFilterResponse.data?[index].title ?? "",
                                      style: textTheme().titleMedium?.copyWith(
                                          fontSize: 14.0.sp,
                                          color: value.getCurrentFilterIndex == index
                                              ? setColor(light: lightPrimary, dark: darkPrimary)
                                              : setColor(light: lightInActiveColor, dark: darkInActiveColor),
                                          fontWeight: value.getCurrentFilterIndex == index
                                              ? FontWeight.w800
                                              : FontWeight.w500),
                                    ),
                                  ),
                                  if (value.getCurrentFilterIndex == index)
                                    Positioned(
                                        left: 0.5,
                                        child: Container(
                                            height: 30,
                                            width: 2,
                                            color: setColor(light: lightPrimary, dark: darkPrimary)))
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      Container(
                          width: 1,
                          color: setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor)),
                      Flexible(
                          child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: (value.searchFilterResponse.data?.isNotEmpty ?? false) &&
                                (value.getCurrentFilterIndex >= 0 &&
                                    value.getCurrentFilterIndex < value.searchFilterResponse.data!.length)
                            ? value.searchFilterResponse.data![value.getCurrentFilterIndex].items?.length ?? 0
                            : 0,
                        itemBuilder: (context, index) {
                          FilterItems? item =
                              value.searchFilterResponse.data![value.getCurrentFilterIndex].items?[index];
                          return Container(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              children: [
                                if (value.searchFilterResponse.data![value.getCurrentFilterIndex].type ==
                                    "multi") ...[
                                  InkWell(
                                    key: const ValueKey("search_multi_option"),
                                    onTap: () {
                                      value.returnMultipleValue(index);
                                      setState(() {});
                                    },
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            item?.title ?? '',
                                            style: textTheme().titleMedium?.copyWith(
                                                fontSize: 14.0.sp,
                                                color: value.getMultipleValue.contains(item?.id ?? '')
                                                    ? setColor(light: lightPrimary, dark: darkPrimary)
                                                    : setColor(light: lightBodyColor, dark: darkBodyColor),
                                                fontWeight: value.getMultipleValue.contains(item?.id ?? '')
                                                    ? FontWeight.w800
                                                    : FontWeight.w500),
                                          ),
                                        ),
                                        IgnorePointer(
                                          child: CustomCheckBox(
                                            borderWidth:
                                                value.getMultipleValue.contains(item?.id ?? '') ? 2 : 1.5,
                                            checkBoxSize:
                                                value.getMultipleValue.contains(item?.id ?? '') ? 14 : 12,
                                            borderColor: value.getMultipleValue.contains(item?.id ?? '')
                                                ? buttonColor
                                                : hintInfotextColorLight,
                                            checkedIconColor: value.getMultipleValue.contains(item?.id ?? '')
                                                ? buttonColor
                                                : pureWhite,
                                            value: value.getMultipleValue.contains(item?.id ?? ''),
                                            onChanged: (check) {
                                              if (check) {
                                                value.setFilterCount = value.filterCount + 1;
                                              } else {
                                                value.setFilterCount = value.filterCount - 1;
                                              }
                                            },
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ] else if (value
                                        .searchFilterResponse.data![value.getCurrentFilterIndex].type ==
                                    "single") ...[
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      InkWell(
                                        key: const ValueKey("search_single_option"),
                                        onTap: () {
                                          value.returnValue(index);
                                          value.isSelected(
                                              item.title!,
                                              value.searchFilterResponse.data![value.getCurrentFilterIndex]
                                                  .title!);
                                          setState(() {});
                                        },
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Flexible(
                                              child: Text(
                                                item!.title!,
                                                style: textTheme().titleMedium?.copyWith(
                                                    fontSize: 14.0.sp,
                                                    color: value.isSelected(
                                                            item.title!,
                                                            value.searchFilterResponse
                                                                .data![value.getCurrentFilterIndex].title!)
                                                        ? setColor(light: lightPrimary, dark: darkPrimary)
                                                        : setColor(
                                                            light: lightBodyColor, dark: darkBodyColor),
                                                    fontWeight: value.isSelected(
                                                            item.title!,
                                                            value.searchFilterResponse
                                                                .data![value.getCurrentFilterIndex].title!)
                                                        ? FontWeight.w800
                                                        : FontWeight.w500),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(10.0),
                                              child: IgnorePointer(
                                                child: CommonRadioWidget(
                                                  title: "",
                                                  currentValue: value.isSelected(
                                                      item.title!,
                                                      value.searchFilterResponse
                                                          .data![value.getCurrentFilterIndex].title!),
                                                  value: true,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (value.isSelected(
                                              item.title!,
                                              value.searchFilterResponse.data![value.getCurrentFilterIndex]
                                                  .title!) &&
                                          item.title?.toLowerCase() == 'returns high to low')
                                        Text(AppLocalizations.of(context)!.period,
                                            style: textTheme().bodyMedium?.copyWith(
                                                fontSize: 14.0.sp,
                                                color: setColor(light: lightBodyColor, dark: darkBodyColor))),
                                      if (item.isSubList == true &&
                                          value.isSelected(
                                              item.title!,
                                              value.searchFilterResponse.data![value.getCurrentFilterIndex]
                                                  .title!)) ...[
                                        const SizedBox(height: 10),
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            children: List.generate(
                                                item.subList!.length,
                                                (i) => Padding(
                                                      padding: const EdgeInsets.only(right: 10),
                                                      child: InkWell(
                                                        key: ValueKey("search_single_sublist_option"),
                                                        onTap: () {
                                                          value.subListValue(
                                                              item.subList![i].subItemTitle!,
                                                              item.subList![i].id!,
                                                              item.subList![i].sortOrder!);
                                                          setState(() {});
                                                        },
                                                        child: Container(
                                                          padding: const EdgeInsets.only(
                                                              left: 15, right: 15, top: 5, bottom: 5),
                                                          decoration: BoxDecoration(
                                                              color: value.getPeriod ==
                                                                      item.subList![i].subItemTitle
                                                                  ? setColor(
                                                                      light: lightTertiary,
                                                                      dark: darkTertiary)
                                                                  : setColor(
                                                                      light: lightFillBackground,
                                                                      dark: darkFillBackground),
                                                              border: Border.all(
                                                                  color: value.getPeriod ==
                                                                          item.subList![i].subItemTitle
                                                                      ? setColor(
                                                                          light: lightPrimary,
                                                                          dark: darkPrimary)
                                                                      : setColor(
                                                                          light: lightTertiary,
                                                                          dark: darkTertiary)),
                                                              borderRadius: BorderRadius.circular(15)),
                                                          child: MyText(
                                                            title: item.subList![i].subItemTitle!,
                                                            fontWeight: FontWeight.bold,
                                                            color: value.getPeriod ==
                                                                    item.subList![i].subItemTitle
                                                                ? setColor(
                                                                    light: lightPrimary, dark: darkPrimary)
                                                                : setColor(
                                                                    light: lightTextColor,
                                                                    dark: darkTextColor),
                                                          ),
                                                        ),
                                                      ),
                                                    )),
                                          ),
                                        )
                                      ]
                                    ],
                                  )
                                ] else
                                  ...[],
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.only(left: 10, right: 20),
                            child: Container(
                                height: 1,
                                color:
                                    setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor)),
                          );
                        },
                      )),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 10),
                  child: CommonElevatedButton(
                      text: AppLocalizations.of(context)!.apply,
                      onPressed: () {
                        if (value.getMultipleValue.isEmpty && value.getSelectedFilterList.isEmpty) {
                          value.clearAll();
                          commonSnackBar(AppLocalizations.of(context)!.please_select_a_filter_to_apply);
                          // Navigator.pop(context);
                        } else {
                          value.filterApply(context, type);
                        }
                      },
                      borderRadius: 16,
                      showBorder: false,
                      textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                      backgroundColor: setColor(light: lightTitleColor, dark: darkTitleColor)),
                )
              ],
            );
          }),
        ),
      ),
    );
  }
}
