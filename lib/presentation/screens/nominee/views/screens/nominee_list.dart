import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mf_flutter/mixpanel.dart';
import 'package:mf_flutter/presentation/common/common_app_bar.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view_model/confirm_otp_vm.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/relation_list_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/screens/add_edit_nominee_two.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/widget/opt_out_text.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/widget/share_allocation_works.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/widget/why_nominee_added.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_dot.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/nominee_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';
import 'add_edit_nominee_one.dart';
import 'add_edit_nominee_three.dart';

typedef NomineeUpdateCallback = void Function(List<NomineeDetails>? updatedNomineeDetailsList);

class NomineeListScreen extends StatefulWidget {
  final List<RelationshipList>? relationList;

  NomineeListScreen(this.relationList, {super.key});

  @override
  State<NomineeListScreen> createState() => _NomineeListScreenState();
}

class _NomineeListScreenState extends State<NomineeListScreen> {
  final nomineeVM =
      Provider.of<NomineeListVM>(NavigationService.navigatorKey.currentState!.context, listen: false);
  late bool isLoading;

  @override
  void initState() {
    nomineeVM.baseNomineeDetailsList = nomineeVM.newNomineeDetailsList;
    for (NomineeDetails nominee in nomineeVM.baseNomineeDetailsList) {
      print("-----------");
      print("name item: ${nominee.name}");
      print("name item: ${nominee.guardianName}");
      print("name relationship: ${nominee.relationship}");
      print("name guardianPan: ${nominee.guardianPan}");
      print("name guardianRelationshipId: ${nominee.guardianRelationshipId}");
      print("-----------");
    }
    super.initState();
    isLoading = true;
    Timer(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    });
  }

  void navigationLogic(int index) {
    {
      switch (index) {
        case 1:
          {
            CustomNavigation.pushNamed(
              AddUpdateNomineeScreenOne(
                isOnBoarding: nomineeVM.currentFlow == OTPPageEnum.onBoard?true:false,
                indexNominee: 0,
                action: AddUpdateEnum.update,
                list: nomineeVM.newNomineeDetailsList,
                relationList: widget.relationList,
                onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
                  setState(
                    () {
                      nomineeVM.baseNomineeDetailsList =
                          updatedNomineeDetailsList ?? nomineeVM.baseNomineeDetailsList;
                    },
                  );
                },
              ),
            );
          }
        case 2:
          {
            CustomNavigation.pushNamed(
              AddUpdateNomineeScreenTwo(
                indexNominee: 1,
                action: AddUpdateEnum.update,
                list: nomineeVM.newNomineeDetailsList,
                relationList: widget.relationList,
                onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
                  setState(
                    () {
                      nomineeVM.baseNomineeDetailsList =
                          updatedNomineeDetailsList ?? nomineeVM.baseNomineeDetailsList;
                    },
                  );
                },
              ),
            );
          }
        case 3:
          {
            CustomNavigation.pushNamed(
              AddUpdateNomineeScreenThree(
                indexNominee: 2,
                action: AddUpdateEnum.update,
                list: nomineeVM.newNomineeDetailsList,
                relationList: widget.relationList,
                onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
                  setState(
                    () {
                      nomineeVM.baseNomineeDetailsList =
                          updatedNomineeDetailsList ?? nomineeVM.baseNomineeDetailsList;
                    },
                  );
                },
              ),
            );
          }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (pop) {
        if (pop) {
          return;
        }
        navigationLogic(nomineeVM.baseNomineeDetailsList.length);
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: commonAppBar(
            context: context,
            onTap: () {
              navigationLogic(nomineeVM.baseNomineeDetailsList.length);
            }),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton:
            (nomineeVM.newNomineeDetailsList.length == 1 || nomineeVM.newNomineeDetailsList.length == 2)
                ? Padding(
                    padding: const EdgeInsets.only(left: 24.0, right: 24.0),
                    child: bottomCTAWidget(),
                  )
                : const SizedBox(),
        body: Consumer<NomineeListVM>(builder: (context, value, child) {
          return Padding(
            padding: const EdgeInsets.only(left: 24.0, right: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: SizedBox(
                      height: MediaQuery.sizeOf(context).height,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            nomineeDetailsheading,
                            style: TextStyle(
                                color: setColor(light: lightTextColor, dark: lightWarningTextColor),
                                fontSize: 28.sp,
                                fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(ndhintList,
                                  style: TextStyle(
                                      color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                      fontSize: 14.sp)),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(ndhintList2,
                                      style: TextStyle(
                                          color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                          fontSize: 14.sp)),
                                  const SizedBox(width: 5),
                                  InkWell(
                                    key: const ValueKey("why_add_nominee"),
                                    onTap: () {
                                      whyNomineeBottomSheet(context);
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 5.0),
                                      child: Image.asset(
                                        Assets.packages_mf_flutter_icons_mutual_funds_info_png,
                                        height: 18,
                                        width: 18,
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                          const SizedBox(height: 10),
                          SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                isLoading
                                    ? shimmerNomineeItemWidget(context)
                                    : nomineeListWidget(nomineeVM.baseNomineeDetailsList, nomineeVM, setState)
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          if (nomineeVM.baseNomineeDetailsList.length == 1 ||
                              nomineeVM.baseNomineeDetailsList.length == 2)
                            InkWell(
                              key: ValueKey("add_another_nominee"),
                              onTap: () {
                                if (nomineeVM.baseNomineeDetailsList.length == 1) {
                                  CustomNavigation.pushNamed(AddUpdateNomineeScreenTwo(
                                      action: AddUpdateEnum.add,
                                      list: nomineeVM.newNomineeDetailsList,
                                      relationList: widget.relationList,
                                      onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
                                        setState(() {
                                          nomineeVM.baseNomineeDetailsList =
                                              updatedNomineeDetailsList ?? nomineeVM.baseNomineeDetailsList;
                                        });
                                      }));
                                } else if (nomineeVM.baseNomineeDetailsList.length == 2) {
                                  CustomNavigation.pushNamed(
                                    AddUpdateNomineeScreenThree(
                                      action: AddUpdateEnum.add,
                                      list: nomineeVM.newNomineeDetailsList,
                                      relationList: widget.relationList,
                                      onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
                                        setState(
                                          () {
                                            nomineeVM.baseNomineeDetailsList =
                                                updatedNomineeDetailsList ?? nomineeVM.baseNomineeDetailsList;
                                          },
                                        );
                                      },
                                    ),
                                  );
                                }
                              },
                              child: Row(
                                children: [
                                  const SizedBox(width: 5),
                                  SvgPicture.asset(Assets.packages_mf_flutter_icons_mutual_funds_add_svg,
                                      width: 16,
                                      height: 16,
                                      colorFilter: ColorFilter.mode(
                                          setColor(light: lightTitleColor, dark: darkTitleColor),
                                          BlendMode.srcIn)),
                                  const SizedBox(width: 6),
                                  Text(
                                    addNominee,
                                    style: textTheme().titleMedium?.copyWith(
                                        color: setColor(light: lightTitleColor, dark: darkTitleColor),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            ),
                          if (nomineeVM.isErrorTotalAllocation) ...[
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                const SizedBox(width: 6),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Ensure the total sums up to 100%",
                                      key: const ValueKey('allocation_validation_text'),
                                      style: textTheme().bodyLarge?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14.sp,
                                            color: setColor(
                                                light: lightWarningTextColor, dark: darkWarningTextColor),
                                          ),
                                    ),
                                    Row(
                                      children: [
                                        Text(shareAllocationTitle,
                                            style: textTheme().titleSmall?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 14.sp,
                                                color: setColor(
                                                    light: lightBodyTextColor, dark: darkBodyTextColor))),
                                        const SizedBox(width: 10),
                                        InkWell(
                                          key: const ValueKey("share_allocation_work"),
                                          onTap: () {
                                            shareAllocationWorksBottomSheet(context);
                                          },
                                          child: Image.asset(
                                            Assets.packages_mf_flutter_icons_mutual_funds_info_png,
                                            height: 18,
                                            width: 18,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                          if (nomineeVM.newNomineeDetailsList.length == 3)
                            SizedBox(
                              height: nomineeVM.isErrorTotalAllocation ? 20.sp : 55.sp,
                            ),
                          Expanded(
                              child: (nomineeVM.newNomineeDetailsList.length == 3)
                                  ? bottomCTAWidget()
                                  : const SizedBox()),
                          //if (nomineeVM.newNomineeDetailsList.length == 3) bottomCTAWidget()
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget nomineeListWidget(List<NomineeDetails> nomineeList, NomineeListVM nomineeVM, StateSetter setState) {
    return Container(
      padding: const EdgeInsets.all(10.0).add(EdgeInsets.symmetric(vertical: 15)),
      margin: const EdgeInsets.only(top: 10.0),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: setColor(light: pureWhite, dark:  darkFillBackground),
          border: Border.all(color: actionBackgroundColor)),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: nomineeList.length,
        itemBuilder: (context, index) => Column(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width / 1,
              child: nomineeItemWidget(nomineeList[index], context, nomineeVM, index, nomineeList, setState),
            ),
          ],
        ),
      ),
    );
  }

  Widget nomineeItemWidget(NomineeDetails nominee, BuildContext context, NomineeListVM nomineeVM, int index,
      List<NomineeDetails> nomineeList, StateSetter setState) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: (index == 0) ? 0.0 : 5),
                  child: Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: 40.sp,
                        child: SvgPicture.asset(Assets.packages_mf_flutter_icons_mutual_funds_profile_svg,
                            colorFilter: ColorFilter.mode(
                              setColor(light: lightTextColor, dark: darkTextColor),
                              BlendMode.srcIn,
                            ),
                            height: 30,
                            width: 30),
                      ),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: 205.w,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              nominee.name ?? "",
                              style: textTheme().titleSmall?.copyWith(
                                  color: setColor(light: lightTextColor, dark: darkTextColor),
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16.sp),
                            ),
                            Row(
                              children: [
                                Text(
                                  nominee.relationship ?? "",
                                  style: textTheme().titleSmall?.copyWith(
                                        color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14.sp,
                                      ),
                                ),
                                Dot(
                                  dotSize: 20,
                                  dotColor: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                ),
                                Text(
                                  nominee.dateOfBirth != null
                                      ? calculateAge(nominee.dateOfBirth!).toString()
                                      : "",
                                  style: textTheme().titleSmall?.copyWith(
                                      color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14.sp),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        key: ValueKey('edit_nominee$index'),
                        onTap: () {
                          if (index == 0) {
                            CustomNavigation.pushNamed(
                              AddUpdateNomineeScreenOne(
                                isOnBoarding: nomineeVM.currentFlow == OTPPageEnum.onBoard?true:false,
                                indexNominee: 0,
                                action: AddUpdateEnum.update,
                                list: nomineeVM.newNomineeDetailsList,
                                relationList: widget.relationList,
                                onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
                                  setState(
                                    () {
                                      nomineeVM.baseNomineeDetailsList =
                                          updatedNomineeDetailsList ?? nomineeVM.baseNomineeDetailsList;
                                    },
                                  );
                                },
                              ),
                            );
                          } else if (index == 1) {
                            CustomNavigation.pushNamed(
                              AddUpdateNomineeScreenTwo(
                                indexNominee: 1,
                                action: AddUpdateEnum.update,
                                list: nomineeVM.newNomineeDetailsList,
                                relationList: widget.relationList,
                                onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
                                  setState(
                                    () {
                                      nomineeVM.baseNomineeDetailsList =
                                          updatedNomineeDetailsList ?? nomineeVM.baseNomineeDetailsList;
                                    },
                                  );
                                },
                              ),
                            );
                          } else if (index == 2) {
                            CustomNavigation.pushNamed(
                              AddUpdateNomineeScreenThree(
                                indexNominee: 2,
                                action: AddUpdateEnum.update,
                                list: nomineeVM.newNomineeDetailsList,
                                relationList: widget.relationList,
                                onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
                                  setState(
                                    () {
                                      nomineeVM.baseNomineeDetailsList =
                                          updatedNomineeDetailsList ?? nomineeVM.baseNomineeDetailsList;
                                    },
                                  );
                                },
                              ),
                            );
                          }
                        },
                        child: SizedBox(
                          width: 30.sp,
                          child: Text("edit",
                              style: textTheme()
                                  .titleSmall
                                  ?.copyWith(fontSize: 14.sp, fontWeight: FontWeight.w500)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        if (nomineeList.length == 1)
          SizedBox(
            height: 9,
          ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (nomineeList.length == 1) ...[
              Row(
                children: [
                  SizedBox(
                    width: 50.sp,
                  ),
                  Text("$allocationPercentage ",
                      style: textTheme().titleSmall?.copyWith(
                          color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp)),
                  Text(
                    " ${nomineeList[index].allocationPercentage}%",
                    style: textTheme().titleSmall?.copyWith(
                        color: setColor(light: lightTextColor, dark: darkTextColor),
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp),
                  ),
                ],
              ),
            ] else ...[
              Container(
                width: 150.sp,
                margin: EdgeInsets.only(left: 10.sp),
                padding: EdgeInsets.only(bottom: 6.sp),
                child: Text("$allocationPercentage  ",
                    style: textTheme().titleSmall?.copyWith(
                        color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp)),
              )
            ],
            const Spacer(),
            if (nomineeList.length != 1)
              Padding(
                padding: EdgeInsets.only(right: 12.sp),
                child: IntrinsicWidth(
                    child: SizedBox(
                  height: 40,
                  child: TextFormField(
                    key: ValueKey('allocation$index'),
                    keyboardType: TextInputType.number,
                    controller: nomineeVM.allocationPerControllers[index],
                    style: textTheme().titleMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: setColor(light: lightTextColor, dark: darkTextColor),
                        fontSize: 14.sp),
                    onTapOutside: (event) => FocusScope.of(context).unfocus(),
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        gapPadding: 0,
                        borderSide: BorderSide(
                          color: nomineeVM.isErrorTotalAllocation
                              ? setColor(light: lightWarningTextColor, dark: darkWarningTextColor)
                              : setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor),
                          width: 1.0, // Border width
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      border: OutlineInputBorder(
                        gapPadding: 0,
                        borderSide: BorderSide(
                          color: nomineeVM.isErrorTotalAllocation
                              ? setColor(light: lightWarningTextColor, dark: darkWarningTextColor)
                              : setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor),
                          // Focused border color (#181636)
                          width: 1.0, // Border width
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      disabledBorder: OutlineInputBorder(
                        gapPadding: 0,
                        borderSide: BorderSide(
                          color: nomineeVM.isErrorTotalAllocation
                              ? setColor(light: lightWarningTextColor, dark: darkWarningTextColor)
                              : setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor),
                          // Focused border color (#181636)
                          width: 1.0, // Border width
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        gapPadding: 0,
                        borderSide: BorderSide(
                          color: nomineeVM.isErrorTotalAllocation
                              ? setColor(light: lightWarningTextColor, dark: darkWarningTextColor)
                              : setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor),
                          // Focused border color (#181636)
                          width: 1.0, // Border width
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      contentPadding: const EdgeInsets.only(left: 12, right: 12, top: 8, bottom: 8),
                      errorBorder: OutlineInputBorder(
                        gapPadding: 0,
                        borderSide: BorderSide(
                          color: nomineeVM.isErrorTotalAllocation
                              ? setColor(light: lightWarningTextColor, dark: darkWarningTextColor)
                              : setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor),
                          // Focused border color (#181636)
                          width: 1.0, // Border width
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        gapPadding: 0,
                        borderSide: BorderSide(
                          color: nomineeVM.isErrorTotalAllocation
                              ? setColor(light: lightWarningTextColor, dark: darkWarningTextColor)
                              : setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor),
                          // Focused border color (#181636)
                          width: 1.0, // Border width
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      errorMaxLines: 1,
                      suffix: Text(
                        "%",
                        style: TextStyle(
                          color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                        ),
                      ),
                      errorStyle: const TextStyle(height: 0.0),
                    ),
                    onChanged: (val) {
                      if (mounted) {
                        if (val.isNotEmpty) {
                          nomineeVM.newNomineeDetailsList[index].allocationPercentage = int.parse(val);
                          nomineeVM.totalAllocation =
                              nomineeVM.calculateTotalAllocation(nomineeVM.allocationPerControllers);
                          if (nomineeVM.totalAllocation == 100) {
                            nomineeVM.isErrorTotalAllocation = false;
                          } else {
                            nomineeVM.isErrorTotalAllocation = true;
                          }
                          setState(() {});
                        }
                      }
                    },
                    textAlign: TextAlign.end,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  ),
                )),
              ),
          ],
        ),
        // SizedBox(height: 5,),
        nomineeList.length != index + 1
            ? Padding(
                padding: const EdgeInsets.only(top: 15.0),
                child: Divider(
                  color: setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor),
                  thickness: 1,
                  indent: 10,
                  endIndent: 10,
                ),
              )
            : const SizedBox()
      ],
    );
  }

  Widget shimmerNomineeItemWidget(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!, // You can customize the base and highlight colors
      highlightColor: Colors.grey[100]!,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    height: 30,
                    width: 30,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 10),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 20,
                        width: 150,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 5),
                    ],
                  ),
                ],
              ),
              Container(
                height: 20,
                width: 40,
                color: Colors.white,
              ),
            ],
          ),
          const SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.only(left: 35.0),
            child: Row(
              children: [
                Container(
                  height: 14,
                  width: 150,
                  color: Colors.white,
                ),
                const SizedBox(width: 5),
              ],
            ),
          ),
          const SizedBox(width: 20),
        ],
      ),
    );
  }

  Widget bottomCTAWidget() {
    return Column(
      mainAxisAlignment:
          (nomineeVM.newNomineeDetailsList.length == 1 || nomineeVM.newNomineeDetailsList.length == 2)
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
      children: [
        Row(
          children: [
            Image.asset(
              Assets.packages_mf_flutter_icons_mutual_funds_announce_png,
              height: 32.sp,
              width: 32.sp,
            ),
            const SizedBox(width: 5),
            Expanded(
              child: RichText(
                  text: TextSpan(
                      text: note,
                      style: textTheme().bodyLarge!.copyWith(fontWeight: FontWeight.w500, fontSize: 14.sp),
                      children: [
                    TextSpan(
                      text: instructionNomineeList,
                      style: textTheme().bodyLarge!.copyWith(fontWeight: FontWeight.w400, fontSize: 14.sp),
                    )
                  ])),
            )
          ],
        ),
        const SizedBox(height: 15),
        CommonElevatedButton(
          textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
          key: const ValueKey('verify_otp'),
          text: verifyOtp,
          onPressed: () {
            MixPanel.mixpanelTrack('Nominee OTP out', true, 'Nominee Details screen');
            MixPanel.mixpanelTrack('Get OTP', true, 'Nominee Details screen');
            print(nomineeVM.currentFlow.toString());
            if (nomineeVM.newNomineeDetailsList.length == 1) {
              nomineeVM.addNominee();
            } else {
              nomineeVM.totalAllocation =
                  nomineeVM.calculateTotalAllocation(nomineeVM.allocationPerControllers);
              if (nomineeVM.totalAllocation == 100) {
                setState(() {
                  nomineeVM.isErrorTotalAllocation = false;
                });
                print(nomineeVM.baseNomineeDetailsList[0].guardianName);
                nomineeVM.addNominee();
              } else {
                setState(() {
                  nomineeVM.isErrorTotalAllocation = true;
                });
              }
            }
          },
          backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
          borderRadius: 16,
          showBorder: false,
        ),
        const SizedBox(height: 14),
        OptOutText(nomineeVM),
      ],
    );
  }
}
