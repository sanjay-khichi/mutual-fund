import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mf_flutter/presentation/common/common_app_bar.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/widget/opt_out_text.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../assets.dart';
import '../../../../common/colors.dart';
import '../../../../common/common_elevated_button.dart';
import '../../../../common/strings.dart';
import '../../../../common/themes.dart';
import '../../../../utils/navigation_service.dart';
import '../../model/nominee_response.dart';
import '../../model/relation_list_response.dart';
import '../../view_model/nominee_vm.dart';
import '../widget/hint_inside_form_field.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/screens/nominee_list.dart';

class GuardianScreenOne extends StatefulWidget {
  final AddUpdateEnum action;
  final int? indexNominee;
  final int indexRelation;
  final NomineeUpdateCallback onUpdate;
  final List<NomineeDetails>? nomineeDetailsList;
  final List<RelationshipList>? relationList;

  const GuardianScreenOne(
      {super.key,
      required this.action,
      required this.onUpdate,
      required this.indexRelation,
      this.indexNominee,
      required this.nomineeDetailsList,
      required this.relationList});

  @override
  State<GuardianScreenOne> createState() => _GuardianScreenOneState();
}

class _GuardianScreenOneState extends State<GuardianScreenOne> {
  final nomineeVM =
      Provider.of<NomineeListVM>(NavigationService.navigatorKey.currentState!.context, listen: false);
  late bool isLoading;

  @override
  void initState() {
    super.initState();
    isLoading = true;
    nomineeVM.guardianNameControllerOne.text = "";
    nomineeVM.guardianPanControllerOne.text = "";
    nomineeVM.selectedGuardianOne = -1;
    nomineeVM.selectedRelGuardIdOne = "";
    nomineeVM.selectedRelGuardOne = "";
    nomineeVM.isExpandGuardianOne = false;
    if (widget.action == AddUpdateEnum.update) {
      print("==============guardian===========");
      print(widget.indexNominee);
      print(nomineeVM.getNomineeRelationMember.data);
      widget.nomineeDetailsList?.forEach((element) {});
      nomineeVM.guardianNameControllerOne.text =
          widget.nomineeDetailsList?[widget.indexNominee ?? 0].guardianName ?? "";
      nomineeVM.selectedRelGuardOne =
          widget.nomineeDetailsList?[widget.indexNominee ?? 0].guardianRelationship ?? "";
      nomineeVM.selectedRelGuardIdOne =
          widget.nomineeDetailsList?[widget.indexNominee ?? 0].guardianRelationshipId ?? "";
      nomineeVM.guardianPanControllerOne.text =
          widget.nomineeDetailsList?[widget.indexNominee ?? 0].guardianPan ?? "";
      int index = nomineeVM.getNomineeRelationMember.data!.indexWhere((item) =>
          item.name == (widget.nomineeDetailsList?[widget.indexNominee ?? 0].guardianRelationship ?? ""));
      nomineeVM.selectedGuardianOne = index;
      nomineeVM.isErrorGuardianOne = false;
      nomineeVM.isErrorPanGuardianOne = false;
      nomineeVM.isErrorRelGuardOne = false;
    }
    Timer(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (didPop) {
        /*nomineeVM.guardianNameControllerOne.text = "";
        nomineeVM.guardianPanControllerOne.text = "";
        nomineeVM.selectedGuardianOne = -1;
        nomineeVM.selectedRelGuardIdOne = "";
        nomineeVM.selectedRelGuardOne = "";
        nomineeVM.isExpandGuardianOne = false;*/
        return;
      },
      child: Scaffold(
        appBar: commonAppBar(
            context: context,
            onTap: () {
              /* nomineeVM.guardianNameControllerOne.text = "";
              nomineeVM.guardianPanControllerOne.text = "";
              nomineeVM.selectedGuardianOne = -1;
              nomineeVM.selectedRelGuardIdOne = "";
              nomineeVM.selectedRelGuardOne = "";
              nomineeVM.isExpandGuardianOne = false;*/
              Navigator.pop(context);
            }),
        resizeToAvoidBottomInset: true,
        body: Consumer<NomineeListVM>(builder: (context, value, child) {
          return Padding(
            padding: const EdgeInsets.only(left: 24, right: 24),
            child: SingleChildScrollView(
              key: ValueKey("nominee_scroll"),
              child: SizedBox(
                width: double.infinity,
                //height: nomineeVM.isExpandGuardianOne ? MediaQuery.of(context).size.height + 500 :  MediaQuery.of(context).size.height - 100,
                child: Column(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          guardianHeading,
                          style: textTheme().titleLarge?.copyWith(
                                color: setColor(light: lightTextColor, dark: darkTextColor),
                                fontSize: 28.sp,
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          guardiansubHeading,
                          style: textTheme().bodyLarge?.copyWith(
                                color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0,
                              ),
                          textAlign: TextAlign.left,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          relationGuardian,
                          style: textTheme().titleMedium?.copyWith(
                                color: setColor(light: lightTextColor, dark: darkTextColor),
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0,
                              ),
                          textAlign: TextAlign.left,
                        ),
                        if (nomineeVM.isErrorRelGuardOne)
                          Text('Please select relation with nominee',
                              style: textTheme().bodyMedium?.copyWith(
                                  color:
                                      setColor(light: lightWarningTextColor, dark: lightWarningTextColor))),
                        const SizedBox(height: 10),
                        isLoading
                            ? shimmerRelationWidget(context)
                            : relationGuardianWidget(context, setState, widget.relationList ?? [], nomineeVM),
                        const SizedBox(height: 10),
                        FocusScope(
                          child: Focus(
                            onFocusChange: (focus) => setState(() {
                              if (nomineeVM.isOpenGuardianOne == true) {
                                Future.delayed(const Duration(milliseconds: 800), () {
                                  setState(() {
                                    nomineeVM.isOpenGuardianOne = false;
                                  });
                                });
                              } else {
                                nomineeVM.isOpenGuardianOne = true;
                              }
                            }),
                            child: HintInsideTextField(
                              key: const ValueKey("guardian_name"),
                              title: guardianNameLabel,
                              controller: nomineeVM.guardianNameControllerOne,
                              isError: nomineeVM.isValidationGuardianOne(),
                              isOpen: nomineeVM.isOpenGuardianOne,
                              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s\-]'))],
                              showValidation: nomineeVM.isErrorGuardianOne,
                              inputType: TextInputType.text,
                              callback: (value) {
                                setState(
                                  () {
                                    if (value.isEmpty) {
                                      nomineeVM.isErrorGuardianOne = true;
                                    } else {
                                      nomineeVM.isErrorGuardianOne = false;
                                    }
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        FocusScope(
                          child: Focus(
                            onFocusChange: (focus) => setState(() {
                              if (nomineeVM.isOpenPanGuardianOne == true) {
                                Future.delayed(const Duration(milliseconds: 800), () {
                                  setState(() {
                                    nomineeVM.isOpenPanGuardianOne = false;
                                  });
                                });
                              } else {
                                nomineeVM.isOpenPanGuardianOne = true;
                              }
                            }),
                            child: HintInsideTextField(
                              key: const ValueKey("guardian_pan"),
                              title: panNumber,
                              controller: nomineeVM.guardianPanControllerOne,
                              isError: nomineeVM.isValidationGuardianPanOne(),
                              isOpen: nomineeVM.isOpenPanGuardianOne,
                              maxLength: 10,
                              isCapsOn: true,
                              inputFormatters: [
                              //  FilteringTextInputFormatter.allow(RegExp(r'[A-Z]')),
                              ],
                              showValidation: nomineeVM.isErrorPanGuardianOne,
                              inputType: TextInputType.text,
                              callback: (value) {
                                setState(
                                  () {
                                    nomineeVM.isErrorPanGuardianOne =
                                        nomineeVM.isValidationGuardianPanOne().isError!;
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: nomineeVM.isErrorPanGuardianOne ? 55.sp : 60.sp,
                    ),
                    bottomWidget()
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // FocusNode guardianNode = FocusNode(), panNode = FocusNode();

  Widget shimmerRelationWidget(BuildContext context) {
    return GridView.builder(
      key: const ValueKey('relation_grid'),
      itemCount: 4,
      // Fixed count for shimmer effect
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            padding: const EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 10),
            margin: const EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.white,
              border: Border.all(
                color: Colors.grey[300]!,
              ),
            ),
            child: SizedBox(
              width: MediaQuery.of(context).size.width / 2.6,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Loading",
                      style: textTheme().titleMedium?.copyWith(color: Colors.grey[500]),
                    ),
                    const SizedBox(width: 10),
                    Padding(
                      padding: const EdgeInsets.only(top: 5.0),
                      child: SvgPicture.asset(
                        Assets.packages_mf_flutter_icons_mutual_funds_down_arrow_svg,
                        colorFilter: ColorFilter.mode(
                          setColor(
                            light: darkPrimaryDividerColor,
                            dark: lightPrimaryDividerColor,
                          ),
                          BlendMode.srcIn,
                        ),
                        height: 8,
                        width: 5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 1,
        childAspectRatio: 2.9 / 1.3,
      ),
    );
  }

  Widget relationGuardianWidget(BuildContext context, StateSetter myState,
      List<RelationshipList> relationshipList, NomineeListVM nomineeVM) {
    List<RelationshipList> updatedList = [];
    updatedList = List.from(relationshipList);
    // int lastIndex = updatedList.length - 1;
    // if (widget.indexRelation >= 0 && widget.indexRelation < lastIndex) {
    //   RelationshipList temp = updatedList[widget.indexRelation];
    //   updatedList[widget.indexRelation] = updatedList[lastIndex];
    //   updatedList[lastIndex] = temp;
    // }

    return GridView.builder(
      key: const ValueKey('relation_grid_guardian'),
      itemCount: (updatedList.length > 3 && !nomineeVM.isExpandGuardianOne) ? 4 : updatedList.length,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        // bool isDisabledIndex = (index == updatedList.length - 1);
        return GestureDetector(
          key: const ValueKey('select_relation_guardian'),
          onTap: () {
            myState(() {
              nomineeVM.isErrorRelGuardOne = false;
              if (index == 3) {
                if (nomineeVM.isExpandGuardianOne) {
                  nomineeVM.selectedGuardianOne = index;
                  nomineeVM.selectedRelGuardIdOne = updatedList[index].id ?? "";
                  nomineeVM.selectedRelGuardOne = updatedList[index].name ?? "";
                } else {
                  nomineeVM.isExpandGuardianOne = true;
                }
              } else {
                nomineeVM.selectedGuardianOne = index;
                nomineeVM.selectedRelGuardIdOne = updatedList[index].id ?? "";
                nomineeVM.selectedRelGuardOne = updatedList[index].name ?? "";
              }
            });
          },
          child: Container(
            margin: const EdgeInsets.only(top: 10, bottom: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: ((index == 3 && updatedList.length > 3 && !nomineeVM.isExpandGuardianOne)
                  ? setColor(light: lightCardColor, dark: darkCardColor)
                  : (nomineeVM.selectedGuardianOne == index ||
                          ((updatedList[index].name ?? "") == nomineeVM.selectedRelGuardOne)
                      ? setColor(light: lightTertiary, dark: darkTertiary)
                      : (index == 3 && nomineeVM.isExpandGuardianOne)
                          ? (nomineeVM.isExpandGuardianOne
                              ? setColor(
                                  light: lightFillBackground,
                                  dark: darkFillBackground) // Replace with a valid color
                              : setColor(light: lightFillBackground, dark: darkFillBackground))
                          : setColor(light: lightFillBackground, dark: darkFillBackground))),
              border: Border.all(
                color: ((nomineeVM.selectedGuardianOne == index ||
                        ((updatedList[index].name ?? "") == nomineeVM.selectedRelGuardOne))
                    ? setColor(light: lightPrimary, dark: darkPrimary)
                    : setColor(light: lightTertiary, dark: darkTertiary)),
              ),
            ),
            child: SizedBox(
              width: MediaQuery.of(context).size.width / 2.6,
              child: Center(
                child: (index == 3 && updatedList.length > 3 && !nomineeVM.isExpandGuardianOne)
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "view more",
                            style: textTheme().titleMedium?.copyWith(
                                  color: setColor(light: lightTextColor, dark: darkTextColor),
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                          const SizedBox(width: 10),
                          Padding(
                            padding: const EdgeInsets.only(top: 5.0),
                            child: SvgPicture.asset(
                                Assets.packages_mf_flutter_icons_mutual_funds_down_arrow_svg,
                                colorFilter: ColorFilter.mode(
                                    setColor(light: darkPrimaryDividerColor, dark: lightPrimaryDividerColor),
                                    BlendMode.srcIn),
                                height: 8,
                                width: 5),
                          ),
                        ],
                      )
                    : Text(
                        updatedList[index].name ?? "",
                        style: textTheme().titleMedium?.copyWith(
                            color: ((nomineeVM.selectedGuardianOne == index ||
                                    ((updatedList[index].name ?? "") == nomineeVM.selectedRelGuardOne))
                                ? setColor(light: lightPrimary, dark: darkPrimary)
                                : setColor(light: lightTextColor, dark: darkTextColor)),
                            fontWeight: FontWeight.w500,
                            fontSize: 16.sp),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                      ),
              ),
            ),
          ),
        );
      },
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 1, childAspectRatio: 2.9 / 1.3),
    );
  }

  Widget bottomWidget() {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10, top: 35),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CommonElevatedButton(
            key: const ValueKey('proceed'),
            text: proceed,
            textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
            onPressed: () {
              setState(() {
                if (nomineeVM.selectedGuardianOne == null || nomineeVM.selectedGuardianOne == -1) {
                  nomineeVM.isErrorRelGuardOne = true;
                  return;
                } else if (nomineeVM.guardianNameControllerOne.text == "") {
                  nomineeVM.isErrorGuardianOne = true;
                  return;
                } else if (nomineeVM.guardianPanControllerOne.text == "") {
                  nomineeVM.isErrorPanGuardianOne = true;
                  return;
                } else {
                  if (widget.indexNominee == 0) {
                    nomineeVM.isGuardianAddedOne = true;
                  } else if (widget.indexNominee == 1) {
                    nomineeVM.isGuardianAddedTwo = true;
                  } else if (widget.indexNominee == 2) {
                    nomineeVM.isGuardianAddedThree = true;
                  }
                  Navigator.pop(context);
                }
              });
            },
            backgroundColor: buttonColor,
            borderRadius: 16,
          ),
          const SizedBox(height: 20),
          OptOutText(nomineeVM),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
