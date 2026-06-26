import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/presentation/common/common_app_bar.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view_model/confirm_otp_vm.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_overview_model.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/widget/common_date_picker.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/widget/opt_out_text.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/widget/share_allocation_works.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/widget/why_nominee_added.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/redirect_data_global.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/one_time_investment_page.dart';
import 'package:provider/provider.dart';
import '../../../../../assets.dart';
import '../../../../common/colors.dart';
import '../../../../common/common_elevated_button.dart';
import '../../../../common/strings.dart';
import '../../../../common/themes.dart';
import '../../../../utils/navigation.dart';
import '../../../../utils/navigation_service.dart';
import '../../../../utils/utils.dart';
import '../../model/nominee_response.dart';
import '../../model/relation_list_response.dart';
import '../../view_model/nominee_vm.dart';
import '../widget/hint_inside_form_field.dart';
import 'add_edit_nominee_one.dart';
import 'guardian_one.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/screens/nominee_list.dart';

class AddUpdateNomineeScreenTwo extends StatefulWidget {
  final AddUpdateEnum action;
  final List<NomineeDetails> list;
  final List<RelationshipList>? relationList;
  final NomineeUpdateCallback onUpdate;
  final int? indexNominee;

  const AddUpdateNomineeScreenTwo(
      {super.key,
      required this.action,
      required this.list,
      required this.onUpdate,
      this.indexNominee,
      this.relationList});

  @override
  State<AddUpdateNomineeScreenTwo> createState() => _AddUpdateNomineeScreenTwoState();
}

class _AddUpdateNomineeScreenTwoState extends State<AddUpdateNomineeScreenTwo> {
  final nomineeVM =
      Provider.of<NomineeListVM>(NavigationService.navigatorKey.currentState!.context, listen: false);
  late bool isLoading;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        nomineeVM.uiForEdit(widget.action, widget.indexNominee ?? -1, widget.list);
      }
    });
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

  @override
  void dispose() {
    // TODO: implement dispose
    if (widget.action == AddUpdateEnum.add) {
      nomineeVM.nomineeNameTwoController.clear();
      nomineeVM.perControllerTwo.clear();
      nomineeVM.dobTextTwoController.clear();
      nomineeVM.selectedNomineeTwo = -1;
      nomineeVM.selectedNomineeIdTwo = "";
      nomineeVM.selectedRelationTwo = "";
      nomineeVM.isErrorGuardianTwo = false;
      nomineeVM.isExpandNomineeTwo = false;
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
          isLastScreen: false,
          context: context,
          onTap: () {
            if (widget.action == AddUpdateEnum.update) {
              CustomNavigation.pushAndRemoveUntil(OneTimeInvestmentPage(
                data: RedirectOneTimeData().data.data ?? OverviewData(),
                appreciateId: RedirectOneTimeData().data.appreciateId ?? '',
                name: RedirectOneTimeData().data.name ?? '',
                risk: RedirectOneTimeData().data.risk ?? '',
                type: RedirectOneTimeData().data.type ?? '',
                category: RedirectOneTimeData().data.category ?? '',
                mfId: RedirectOneTimeData().data.mfId ?? "",
                isFromSuccess: true,
                index: 0,
              ));
            } else {
              CustomNavigation.pushNamed(
                AddUpdateNomineeScreenOne(
                  isOnBoarding: nomineeVM.currentFlow == OTPPageEnum.onBoard?true:false,
                  indexNominee: 0,
                  action: AddUpdateEnum.update,
                  list: nomineeVM.newNomineeDetailsList,
                  relationList: widget.relationList,
                  onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
                    if (mounted) {
                      setState(
                        () {
                          nomineeVM.baseNomineeDetailsList =
                              updatedNomineeDetailsList ?? nomineeVM.baseNomineeDetailsList;
                        },
                      );
                    }
                  },
                ),
              );
            }
          }),
      body: Consumer<NomineeListVM>(
        builder: (context, value, child) {
          return Padding(
            padding: const EdgeInsets.only(left: 24, right: 24),
            child: SingleChildScrollView(
              key: const ValueKey('nominee_scroll'),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(nomineeVM.isFromEditTwo ? editNomineeHeading : nomineeDetailsheading,
                            style: textTheme().titleLarge?.copyWith(
                                color: setColor(light: lightTextColor, dark: lightWarningTextColor),
                                fontSize: 28.sp,
                                fontWeight: FontWeight.w800)),
                        const SizedBox(height: 5),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(ndhintList,
                                style: textTheme().bodyMedium?.copyWith(
                                    color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                    fontWeight: FontWeight.w400,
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
                        const SizedBox(height: 20),
                        Text(
                          relation,
                          style: textTheme().titleMedium?.copyWith(
                                color: setColor(light: lightTextColor, dark: darkTextColor),
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        if (nomineeVM.isErrorRelTwo)
                          Text(
                            'Please select relation with nominee',
                            style: textTheme().bodyMedium?.copyWith(
                                  color: setColor(light: lightWarningTextColor, dark: lightWarningTextColor),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        const SizedBox(height: 10),
                        relationWidget(context, widget.relationList ?? [], nomineeVM),
                        const SizedBox(height: 10),
                        FocusScope(
                          child: Focus(
                            onFocusChange: (focus) {
                              if (mounted) {
                                setState(() {
                                  if (nomineeVM.isOpenTwo == true) {
                                    Future.delayed(const Duration(milliseconds: 800), () {
                                      if (mounted){
                                        setState(() {
                                          nomineeVM.isOpenTwo = false;
                                        });
                                      }

                                    });
                                  } else {
                                    nomineeVM.isOpenTwo = true;
                                  }
                                });
                              }
                            },
                            child: HintInsideTextField(
                              key: const ValueKey("nominee_name"),
                              title: nomineeName,
                              controller: nomineeVM.nomineeNameTwoController,
                              isError: nomineeVM.isValidationNomineeTwo(),
                              isOpen: nomineeVM.isOpenTwo,
                              showValidation: nomineeVM.isErrorTwoNominee,
                              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s\-]'))],
                              inputType: TextInputType.text,
                              callback: (value) {
                                if (mounted) {
                                  setState(() {
                                    if (value.isEmpty) {
                                      nomineeVM.isErrorTwoNominee = true;
                                    } else {
                                      nomineeVM.isErrorTwoNominee = false;
                                    }
                                  });
                                }
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        FocusScope(
                          child: Focus(
                            onFocusChange: (focus) {
                              if (mounted) {
                                setState(() {
                                  if (nomineeVM.isOpenDobTwo == true) {
                                    Future.delayed(const Duration(milliseconds: 800), () {
                                      if (mounted){
                                        setState(() {
                                          nomineeVM.isOpenDobTwo = false;
                                        });
                                      }

                                    });
                                  } else {
                                    nomineeVM.isOpenDobTwo = true;
                                  }
                                });
                              }
                            },
                            child: InkWell(
                              onTap: () {
                                commonDatePicker(context,(DateTime date){
                                  nomineeVM.dobTextTwoController.text =
                                      DateFormat("dd-MM-yyyy").format(date.toLocal());
                                  nomineeVM.dateForBackendTwo =
                                      DateFormat("yyyy-MM-dd").format(date.toLocal());
                                  if (isUnder18(date)) {
                                    CustomNavigation.push(
                                      GuardianScreenOne(
                                        action: AddUpdateEnum.add,
                                        indexNominee: 1,
                                        indexRelation: nomineeVM.selectedNomineeTwo ?? 0,
                                        relationList: widget.relationList,
                                        nomineeDetailsList: nomineeVM.baseNomineeDetailsList,
                                        onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
                                          if (mounted) {
                                            setState(
                                                  () {
                                                nomineeVM.baseNomineeDetailsList =
                                                    updatedNomineeDetailsList ??
                                                        nomineeVM.baseNomineeDetailsList;
                                              },
                                            );
                                          }
                                        },
                                      ),
                                    );
                                  }
                                                                });

                              },
                              child: Stack(children: [
                                HintInsideTextField(
                                  key: const ValueKey('dob_text_field'),
                                  title: "Date of Birth",
                                  controller: nomineeVM.dobTextTwoController,
                                  isError: nomineeVM.isValidationDobTwo(),
                                  maxLength: 10,
                                  inputType: TextInputType.number,
                                  isEnable: false,
                                  isShowSuffix: true,
                                  isOpen: nomineeVM.isOpenDobTwo,
                                  showValidation: nomineeVM.isErrorTwoDob,
                                  callback: (value) {
                                    if (mounted) {
                                      setState(() {
                                        if (nomineeVM.dobTextTwoController.text != "") {
                                          nomineeVM.isErrorTwoDob = false;
                                        } else {
                                          nomineeVM.isErrorTwoDob = true;
                                        }
                                      });
                                    }
                                  },
                                ),
                                Positioned(
                                  right: 25.0,
                                  bottom: 35,
                                  child: SvgPicture.asset(
                                      Assets.packages_mf_flutter_icons_mutual_funds_calendar_svg,
                                      colorFilter: ColorFilter.mode(
                                          setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                                          BlendMode.srcIn)),
                                ),
                              ]),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        FocusScope(
                          child: Focus(
                            onFocusChange: (focus) {
                              if (mounted) {
                                setState(() {
                                  if (nomineeVM.isOpenPerTwo == true) {
                                    Future.delayed(const Duration(milliseconds: 800), () {
                                      if (mounted){
                                        setState(() {
                                          nomineeVM.isOpenPerTwo = false;
                                        });
                                      }

                                    });
                                  } else {
                                    nomineeVM.isOpenPerTwo = true;
                                  }
                                });
                              }
                            },
                            child: HintInsideTextField(
                              key: const ValueKey('allocation_per'),
                              title: "Share Allocation",
                              maxLength: 3,
                              hint: "eg. 40%",
                              allowDigitsOnly: true,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                TextInputFormatter.withFunction((oldValue, newValue) {
                                  if (newValue.text.isEmpty) {
                                    return newValue;
                                  }
                                  final intVal = int.tryParse(newValue.text);
                                  return intVal != null && intVal <= 100 ? newValue : oldValue;
                                }),
                              ],
                              controller: nomineeVM.perControllerTwo,
                              isError: nomineeVM.isValidationPerTwo(),
                              inputType: TextInputType.number,
                              isOpen: nomineeVM.isOpenPerTwo,
                              showValidation: nomineeVM.isErrorTwoPer,
                              callback: (value) {
                                if (mounted) {
                                  setState(() {
                                    nomineeVM.isErrorTwoPer = true;
                                    if (value.isEmpty) {
                                      nomineeVM.isErrorTwoPer = true;
                                    } else {
                                      nomineeVM.isErrorTwoPer = false;
                                    }
                                  });
                                }
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const SizedBox(
                              width: 10,
                            ),
                            Text(shareAllocationTitle,
                                style: textTheme().titleSmall?.copyWith(
                                    color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14.sp)),
                            const SizedBox(width: 6),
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
                        const SizedBox(height: 10),
                        InkWell(
                          key: const ValueKey('add_another_nominee'),
                          onTap: () {
                            nomineeVM.addSecondNominee(
                                widget.action, context, widget.onUpdate, true, widget.relationList ?? []);
                          },
                          child: Row(
                            children: [
                              const SizedBox(
                                width: 10,
                              ),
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
                                    fontSize: 14.sp),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CommonElevatedButton(
                            textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                            key: const ValueKey('proceed'),
                            text: proceed,
                            onPressed: () {
                              FocusScope.of(context).unfocus();
                              if (mounted) {
                                setState(() {
                                  nomineeVM.addSecondNominee(widget.action, context, widget.onUpdate, false,
                                      widget.relationList ?? []);
                                });
                              }
                            },
                            backgroundColor: buttonColor,
                            borderRadius: 16),
                        const SizedBox(height: 20),
                        Center(
                          key: const ValueKey('opt_out_text'),
                          child: OptOutText(nomineeVM),
                        ),
                        const SizedBox(height: 25),
                      ],
                    )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget relationWidget(
      BuildContext context, List<RelationshipList> relationshipList, NomineeListVM nomineeVM) {
    return GridView.builder(
      key: const ValueKey('relation_grid'),
      itemCount: (relationshipList.length > 3 && !nomineeVM.isExpandNomineeTwo) ? 4 : relationshipList.length,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return GestureDetector(
          key: const ValueKey('select_relation'),
          onTap: (nomineeVM.updatedList[index].isDisabled == true)
              ? null
              : () {
                  if (mounted) {
                    setState(() {
                      nomineeVM.isErrorRelTwo = false;
                      if (index == 3) {
                        if (nomineeVM.isExpandNomineeTwo) {
                          nomineeVM.selectedNomineeTwo = index;
                          nomineeVM.selectedNomineeIdTwo = nomineeVM.updatedList[index].id ?? "";
                          nomineeVM.selectedRelationTwo = nomineeVM.updatedList[index].name ?? "";
                        } else {
                          nomineeVM.isExpandNomineeTwo = true;
                        }
                      } else {
                        nomineeVM.selectedNomineeTwo = index;
                        nomineeVM.selectedNomineeIdTwo = nomineeVM.updatedList[index].id ?? "";
                        nomineeVM.selectedRelationTwo = nomineeVM.updatedList[index].name ?? "";
                      }
                    });
                  }
                },
          child: Container(
            margin: const EdgeInsets.only(top: 10, bottom: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: ((nomineeVM.updatedList[index].isDisabled == true) ||
                      (index == 3 && nomineeVM.updatedList.length > 3 && !nomineeVM.isExpandNomineeTwo)
                  ? setColor(light: lightCardColor, dark: darkCardColor)
                  : (nomineeVM.selectedNomineeTwo == index &&
                          ((nomineeVM.updatedList[index].name ?? "") == nomineeVM.selectedRelationTwo)
                      ? setColor(light: lightTertiary, dark: darkTertiary)
                      : (index == 3 && nomineeVM.isExpandNomineeTwo)
                          ? (nomineeVM.isExpandNomineeTwo
                              ? setColor(
                                  light: lightFillBackground,
                                  dark: darkFillBackground) // Replace with a valid color
                              : setColor(light: lightFillBackground, dark: darkFillBackground))
                          : setColor(light: lightFillBackground, dark: darkFillBackground))),
              border: Border.all(
                  color: ((nomineeVM.selectedNomineeTwo == index &&
                          ((nomineeVM.updatedList[index].name ?? "") == nomineeVM.selectedRelationTwo))
                      ? setColor(light: lightPrimary, dark: darkPrimary)
                      : setColor(light: lightTertiary, dark: darkTertiary)),
                  width: 1),
            ),
            child: SizedBox(
              width: MediaQuery.of(context).size.width / 2.6,
              child: Center(
                child: (index == 3 && nomineeVM.updatedList.length > 3 && !nomineeVM.isExpandNomineeTwo)
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "view more",
                            style: textTheme()
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w500, fontSize: 16.sp),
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
                        nomineeVM.updatedList[index].name ?? "",
                        style: textTheme().titleMedium?.copyWith(
                              color: ((nomineeVM.selectedNomineeTwo == index &&
                                      ((nomineeVM.updatedList[index].name ?? "") ==
                                          nomineeVM.selectedRelationTwo))
                                  ? setColor(light: lightPrimary, dark: darkPrimary)
                                  : setColor(light: lightTextColor, dark: darkTextColor)),
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                            ),
                        maxLines: 1,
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
}
