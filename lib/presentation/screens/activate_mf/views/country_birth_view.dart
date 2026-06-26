import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/buttons.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/view_model/active_mf_vm.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/view_model/country_birth_vm.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../mixpanel.dart';

class CountryBirthView extends StatefulWidget {
  const CountryBirthView({super.key});

  @override
  State<CountryBirthView> createState() => _CountryBirthViewState();
}

class _CountryBirthViewState extends State<CountryBirthView> {
  final searchController = TextEditingController();

  int countryStatus = 0;

  @override
  void initState() {
    // TODO: implement initState
    Provider.of<CountryBirthVm>(context, listen: false).refreshCountryData();
    Provider.of<ActiveMfVm>(context, listen: false).fetchCountryBirth();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Scaffold(
        appBar: AppBar(
          elevation: 0,
          leading: Padding(
            padding: const EdgeInsets.only(left: 20, top: 15, bottom: 15),
            child: commonBack(key: ValueKey("back_key"), isLastScreen: true),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 24.0.sp,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.country_of_birth,
                style: textTheme().displayMedium?.copyWith(
                  height: 0.sp,
                  fontSize: 28.sp,
                  fontStyle: FontStyle.normal,
                  fontWeight: FontWeight.w800,
                  // Adjust line height using `height` property if necessary
                  fontFeatures: [
                    FontFeature.disable('clig'),
                    FontFeature.disable('liga'),
                  ],
                ),
              ),
              SizedBox(
                height: 4.sp,
              ),
              Text(
                AppLocalizations.of(context)!.please_select_country,
                style: textTheme().bodyLarge?.copyWith(
                    height: 0,
                    fontSize: 14.sp,
                    fontStyle: FontStyle.normal,
                    fontFeatures: [
                      FontFeature.disable('clig'),
                      FontFeature.disable('liga'),
                    ],
                    fontWeight: FontWeight.w400,
                    color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
              ),
              SizedBox(
                height: 32.sp,
              ),
              InkWell(
                key: ValueKey("country_sheet"),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: setColor(light: lightFillBackground, dark: darkFillBackground),
                    builder: (BuildContext context) {
                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          ConstrainedBox(
                            constraints:
                                BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.85.sp),
                            child: Container(
                                decoration: ShapeDecoration(
                                  color: setColor(light: lightCardColor, dark: darkCardColor),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(16.sp),
                                      topRight: Radius.circular(16.sp),
                                    ),
                                  ),
                                ),
                                padding: EdgeInsets.only(top: 24.sp, left: 24.sp, right: 24.sp),
                                child: countryList()),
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
                                      child: SvgPicture.asset(
                                          Assets.packages_mf_flutter_icons_mutual_funds_close_svg,
                                          colorFilter: ColorFilter.mode(
                                              setColor(light: darkFillBackground, dark: lightFillBackground),
                                              BlendMode.srcIn),
                                          height: 8.sp,
                                          width: 8.sp)),
                                ),
                              ))
                        ],
                      );
                    },
                  );
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 16.sp),
                  decoration: ShapeDecoration(
                    color: setColor(light: lightFillBackground, dark: darkFillBackground),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                          width: 1.sp,
                          color: countryStatus == 0
                              ? setColor(light: lightBorderMuteColor, dark: lightBorderMuteColor)
                              : setColor(light: lightWarningTextColor, dark: darkWarningTextColor)),
                      borderRadius: BorderRadius.circular(16.sp),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.country_of_birth,
                            style: textTheme().bodyMedium?.copyWith(
                              fontSize: 14.sp,
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.w400,
                              height: 0.sp,
                              // Adjust line height using `height` property if necessary
                              fontFeatures: [
                                FontFeature.disable('clig'),
                                FontFeature.disable('liga'),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 8.sp,
                          ),
                          Consumer<CountryBirthVm>(
                            builder: (context, value, child) {
                              return Text(
                                value.getCountryIndex.name!,
                                style: textTheme().titleMedium?.copyWith(
                                  fontSize: 16.sp,
                                  fontStyle: FontStyle.normal,
                                  fontWeight: FontWeight.w500,
                                  height: 0,
                                  fontFeatures: [
                                    FontFeature.disable('clig'),
                                    FontFeature.disable('liga'),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                      Icon(
                        Icons.keyboard_arrow_down,
                        size: 26.sp,
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: IntrinsicHeight(
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.only(left: 24.sp, right: 24.sp, bottom: 20.sp),
            child: SizedBox(
              width: double.infinity,
              child: tradeButton(
                  onPressed: () {
                    final country = Provider.of<CountryBirthVm>(context, listen: false);
                    Provider.of<ActiveMfVm>(context, listen: false)
                        .updateCountryBirth(country.getCountryIndex.name!);
                    // if (country.getCountryIndex.name != AppLocalizations.of(context)?.select_country) {
                    //   setState(() {
                    //     countryStatus = 0;
                    //   });
                    //   Provider.of<ActiveMfVm>(context, listen: false).updateCountryBirth(country.getCountryIndex.name!);
                    // } else {
                    //   setState(() {
                    //     countryStatus = 1;
                    //   });
                    // }
                  },
                  title: AppLocalizations.of(context)!.proceed,
                  borderColor: setColor(light: lightPrimary, dark: darkPrimary),
                  buttonColor: setColor(light: lightPrimary, dark: darkPrimary),
                  textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                  padding: const EdgeInsets.all(0)),
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        //body: ,
      ),
    );
  }

  Widget countryList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 20.sp),
          child: Text(
            AppLocalizations.of(context)!.select_country,
            style: textTheme().titleMedium?.copyWith(
                color: setColor(light: lightTextColor, dark: darkTextColor),
                fontWeight: FontWeight.w800,
                height: 0.sp,
                fontSize: 21.sp),
          ),
        ),
        searchBar(),
        SizedBox(
          height: 20.sp,
        ),
        Expanded(
          child: countryData(),
        ),
      ],
    );
  }

  Widget searchBar() {
    return Consumer<ActiveMfVm>(
      builder: (context, value, child) {
        return TextFormField(
          key: const ValueKey("search_text_field"),
          controller: searchController,
          cursorColor: setColor(light: lightInActiveColor, dark: darkInActiveColor),
          onTap: () {
            MixPanel.mixpanelTrack('country of birth', true, 'country birth view');
          },
          onChanged: (val) {
            value.filterResult(val);
          },
          onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
          decoration: InputDecoration(
            fillColor: setColor(light: lightFillBackground, dark: darkFillBackground),
            filled: true,
            enabledBorder:
                OutlineInputBorder(borderRadius: BorderRadius.circular(16.sp), borderSide: BorderSide.none),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.sp),
                borderSide: BorderSide(color: setColor(light: lightPrimary, dark: darkPrimary), width: 1.sp)),
            border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(16.sp), borderSide: BorderSide.none),
            hintText: AppLocalizations.of(context)!.search,
            hintStyle: textTheme().bodyMedium?.copyWith(
                color: setColor(light: lightInActiveColor, dark: darkInActiveColor),
                fontWeight: FontWeight.w400,
                fontSize: 12.sp),
            prefixIcon: Container(
                padding: EdgeInsets.all(15.sp),
                width: 16.sp,
                child: Image.asset(Assets.packages_mf_flutter_icons_search_png,
                    color: setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor))),
            suffixIcon: searchController.text.isEmpty
                ? const SizedBox.shrink()
                : IconButton(
                    key: ValueKey("clear_button"),
                    icon: SvgPicture.asset(
                      Assets.packages_mf_flutter_icons_mutual_funds_close_svg,
                      colorFilter: ColorFilter.mode(
                          setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                          BlendMode.srcIn),
                    ),
                    onPressed: () {
                      searchController.text = '';
                      Provider.of<ActiveMfVm>(context, listen: false).fetchCountryBirth();
                    },
                  ),
          ),
        );
      },
    );
  }

  Widget countryData() {
    //ActiveMfVm
    return Consumer<ActiveMfVm>(
      builder: (context, parent, child) {
        return CommonResponse(
          responseData: parent.getFilterCountryList,
          child: ListView.separated(
            separatorBuilder: (context, index) => SizedBox(
              height: 12.sp,
            ),
            shrinkWrap: true,
            itemCount: isNotEmptyCondition(parent.getFilterCountryList.data)
                ? parent.getFilterCountryList.data!.length
                : 0,
            padding: EdgeInsets.only(bottom: 12.sp),
            itemBuilder: (context, index) {
              return Consumer<CountryBirthVm>(
                builder: (context, value, child) {
                  return InkWell(
                    key: ValueKey("country_list"),
                    onTap: () {
                      value.setCountryIndex = parent.getFilterCountryList.data![index];
                      CustomNavigation.pop();
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.sp),
                          border: Border.all(
                              color: value.getCountryIndex.id == parent.getFilterCountryList.data![index].id
                                  ? setColor(light: lightPrimary, dark: darkPrimary)
                                  : setColor(light: lightTertiary, dark: darkTertiary)),
                          color: value.getCountryIndex.id == parent.getFilterCountryList.data![index].id
                              ? setColor(light: lightTertiary, dark: darkTertiary)
                              : setColor(light: lightFillBackground, dark: darkFillBackground)),
                      padding: EdgeInsets.only(top: 16.sp, bottom: 16.sp),
                      child: Center(
                          child: Text(
                        parent.getFilterCountryList.data![index].name!,
                        style: textTheme().titleMedium?.copyWith(
                            height: 0,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: value.getCountryIndex.id == parent.getFilterCountryList.data![index].id
                                ? setColor(light: lightPrimary, dark: darkPrimary)
                                : setColor(light: lightTextColor, dark: darkTextColor)),
                      )),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
