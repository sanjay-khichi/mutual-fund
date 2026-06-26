import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

class UpiAppSelection {
  final BuildContext contextBottomSheet;

  UpiAppSelection({required this.contextBottomSheet});

  void show() {
    showModalBottomSheet(
      context: contextBottomSheet,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return _UpiAppsBottomSheetContent(contextBottomSheet: contextBottomSheet);
      },
    ).then((value) {});
  }
}

class _UpiAppsBottomSheetContent extends StatefulWidget {
  final BuildContext contextBottomSheet;

  const _UpiAppsBottomSheetContent({required this.contextBottomSheet});

  @override
  __UpiAppsBottomSheetContent createState() => __UpiAppsBottomSheetContent();
}

class __UpiAppsBottomSheetContent extends State<_UpiAppsBottomSheetContent> {
  int selectedApp = -1;

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(builder: (BuildContext context, StateSetter myState) {
      return Padding(
        padding: MediaQuery.of(context).viewInsets,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            ConstrainedBox(
                constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.7),
                child: Container(
                    decoration: BoxDecoration(
                        color: setColor(light: lightScaffoldBackground, dark: darkScaffoldBackground),
                        borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(30), topLeft: Radius.circular(30))),
                    padding: const EdgeInsets.only(top: 16),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 14, right: 14, top: 10, bottom: 10),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(
                          selectUpiApp,
                          style: textTheme()
                              .titleLarge
                              ?.copyWith(color: setColor(light: lightTextColor, dark: darkTextColor)),
                        ),
                        const SizedBox(height: 10),
                        ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: 3,
                            shrinkWrap: true,
                            itemBuilder: (context, newIndex) => InkWell(
                                  onTap: () {
                                    myState(() {
                                      selectedApp = newIndex;
                                    });
                                  },
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(10.0),
                                        margin: const EdgeInsets.only(top: 10.0),
                                        decoration: BoxDecoration(
                                            color: selectedApp == newIndex
                                                ? setColor(
                                                    light: lightBorderMuteBackground,
                                                    dark: darkBorderMuteBackground)
                                                : setColor(light: pureWhite, dark: purplyblue),
                                            borderRadius: const BorderRadius.all(
                                              Radius.circular(16),
                                            ),
                                            border: Border.all(
                                                width: 2,
                                                color: selectedApp == newIndex
                                                    ? setColor(dark: lightTitleColor, light: darkTitleColor)
                                                    : setColor(
                                                        dark: darkBorderMuteColor,
                                                        light: lightBorderMuteColor))),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "Google pay",
                                              style: textTheme().titleSmall?.copyWith(
                                                  color:
                                                      setColor(light: lightTextColor, dark: darkTextColor)),
                                            ),
                                            Container(
                                                padding: const EdgeInsets.all(12.0),
                                                decoration: BoxDecoration(
                                                    color: setColor(light: pureWhite, dark: purplyblue),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: setColor(
                                                            light: greyColorLight.withOpacity(0.1),
                                                            dark: greyColorLight.withOpacity(0.1)),
                                                        spreadRadius: 5,
                                                        blurRadius: 7,
                                                        offset:
                                                            const Offset(0, 3), // changes position of shadow
                                                      ),
                                                    ],
                                                    borderRadius: const BorderRadius.all(
                                                      Radius.circular(16),
                                                    )),
                                                child: SvgPicture.asset(
                                                    Assets.packages_mf_flutter_icons_mutual_funds_gpay_svg)),
                                          ],
                                        ),
                                      ),
                                      if (selectedApp == newIndex)
                                        Padding(
                                          padding: const EdgeInsets.only(top: 8.0, left: 8.0),
                                          child: Text(
                                            'Make sure to select YES Bank xxxx 4239 account on your Google Pay App',
                                            style: textTheme().titleSmall?.copyWith(
                                                color: setColor(light: lightTextColor, dark: darkTextColor)),
                                          ),
                                        ),
                                    ],
                                  ),
                                )),
                      ]),
                    ))),
            Positioned(
                bottom: 8,
                right: 10,
                left: 10,
                child: InkWell(
                  onTap: () {},
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
                    child: Container(
                      height: 55,
                      decoration: BoxDecoration(
                          color: setColor(light: lightTitleColor, dark: darkTitleColor),
                          borderRadius: BorderRadius.circular(16)),
                      width: MediaQuery.sizeOf(context).width,
                      child: Center(
                          child: Text(
                        'open app',
                        style: textTheme()
                            .titleMedium
                            ?.copyWith(color: setColor(light: lightFillBackground, dark: darkFillBackground)),
                      )),
                    ),
                  ),
                )),
            Positioned(
                top: -40,
                right: 10,
                child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                        width: 30.0,
                        height: 30.0,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle, color: setColor(light: pureWhite, dark: blackColor)),
                        child: Icon(Icons.close_rounded,
                            color: setColor(light: purplyblue, dark: purpleBlueDark), size: 20.0))))
          ],
        ),
      );
    });
  }
}
