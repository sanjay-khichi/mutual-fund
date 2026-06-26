import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/mixpanel.dart';
import 'package:mf_flutter/presentation/common/common_app_bar.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view_model/confirm_otp_vm.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_overview_model.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/widget/common_date_picker.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/widget/opt_out_text.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/widget/why_nominee_added.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/redirect_data_global.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/one_time_investment_page.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/nominee_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/relation_list_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/widget/hint_inside_form_field.dart';
import 'add_edit_nominee_three.dart';
import 'add_edit_nominee_two.dart';
import 'guardian_one.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/screens/nominee_list.dart';

class AddUpdateNomineeScreenOne extends StatefulWidget {
  final AddUpdateEnum action;
  final List<NomineeDetails> list;
  final NomineeUpdateCallback onUpdate;
  final List<RelationshipList>? relationList;
  final int? indexNominee;
  bool isOnBoarding;

   AddUpdateNomineeScreenOne({
    super.key,
    required this.action,
    required this.list,
    required this.onUpdate,
    this.indexNominee,
    this.relationList,
    required this.isOnBoarding
  });

  @override
  State<AddUpdateNomineeScreenOne> createState() => _AddUpdateNomineeScreenOneState();
}

class _AddUpdateNomineeScreenOneState extends State<AddUpdateNomineeScreenOne> {
  final nomineeVM =
      Provider.of<NomineeListVM>(NavigationService.navigatorKey.currentState!.context, listen: false);

  //late NomineeListVM nomineeVM;
  FocusNode nomineeNameNode = FocusNode();
  @override
  void initState() {

    if(widget.isOnBoarding == true){
      nomineeVM.currentFlowSet = OTPPageEnum.onBoard;
    }
    nomineeVM.isLoading = true;
    fetchData();
    super.initState();
  }

  Future<void> fetchData() async {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (widget.action != AddUpdateEnum.update) {
        await nomineeVM.preFilledNominee();
        widget.relationList ?? await nomineeVM.fetchRelationsList();
        nomineeVM.prefillNomineeData();
        await Future.delayed(const Duration(seconds: 2));
      } else {

        nomineeVM.uiForEdit(widget.action, widget.indexNominee ?? -1, widget.list);
      }
      if (mounted) {
        setState(() {
          nomineeVM.isLoading = false;
        });
      }
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    if (widget.action == AddUpdateEnum.add) {
      // nomineeVM.nomineeNameController.clear();
      // nomineeVM.dobTextController.clear();
      nomineeVM.selectedNominee = -1;
      nomineeVM.selectedNomineeId = "";
      nomineeVM.selectedRelation = "";
      nomineeVM.isErrorGuardian = false;
      nomineeVM.isExpandNominee = false;
      nomineeVM.isErrorTotalAllocation = false;
      nomineeVM.baseNomineeDetailsList.clear();
      nomineeVM.disabledRelationId.clear();
      nomineeVM.allocationPerControllers.clear();
      nomineeNameNode.dispose();
    }
    super.dispose();
  }

  void _navigate() {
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
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (bool didPop) {
        if (didPop) {
          return;
        }
        _navigate();
      },
      child: Scaffold(
        appBar: commonAppBar(
            isLastScreen: true,
            context: context,
            onTap: () {
              _navigate();
            }),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        body: Consumer<NomineeListVM>(
          builder: (context, value, child) {
            return Padding(
              padding: const EdgeInsets.only(left: 24, right: 24),
              child: SingleChildScrollView(
                key: const ValueKey('nominee_scroll'),
                child: SizedBox(
                  width: double.infinity,
                  //height: nomineeVM.isExpandNominee ? MediaQuery.of(context).size.height + 500 :  MediaQuery.of(context).size.height,
                  child: nomineeVM.isLoading
                      ? shimmer()
                      : Column(
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(nomineeVM.isFromEdit ? editNomineeHeading : nomineeDetailsheading,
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
                                              color: setColor(
                                                  light: lightBodyTextColor, dark: darkBodyTextColor),
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14.sp,
                                            )),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Text(ndhintList2,
                                            style: TextStyle(
                                                color: setColor(
                                                    light: lightBodyTextColor, dark: darkBodyTextColor),
                                                fontSize: 16)),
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
                                      fontWeight: FontWeight.w500),
                                ),
                                if (nomineeVM.isErrorRel)
                                  Text('Please select relation with nominee',
                                      style: textTheme().bodyMedium?.copyWith(
                                          color: setColor(
                                              light: lightWarningTextColor, dark: lightWarningTextColor))),
                                const SizedBox(height: 10),
                                nomineeVM.isLoading
                                    ? shimmerRelationWidget(context)
                                    : relationWidget(
                                        context, nomineeVM.getNomineeRelationMember.data ?? [], nomineeVM),
                                const SizedBox(height: 10),
                                FocusScope(
                                  child: Focus(
                                    onFocusChange: (focus) {
                                      if (mounted) {
                                        setState(() {
                                          if (nomineeVM.isOpen == true) {
                                            Future.delayed(const Duration(milliseconds: 800), () {
                                              if (mounted) {
                                                setState(() {
                                                  nomineeVM.isOpen = false;
                                                });
                                              }
                                            });
                                          } else {
                                            nomineeVM.isOpen = true;
                                          }
                                        });
                                      }
                                    },
                                    child: HintInsideTextField(
                                      key: const ValueKey("nominee_name"),
                                      title: nomineeName,
                                      focusNode: nomineeNameNode,
                                      controller: nomineeVM.nomineeNameController,
                                      isError: nomineeVM.isValidationNomineeOne(),
                                      isOpen: nomineeVM.isOpen,
                                      showValidation: nomineeVM.isErrorNominee,
                                      inputType: TextInputType.text,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s\-]'))
                                      ],
                                      callback: (value) {
                                        if (mounted) {
                                          setState(() {
                                            if (value.isEmpty) {
                                              nomineeVM.isErrorNominee = true;
                                            } else {
                                              nomineeVM.isErrorNominee = false;
                                            }
                                          });
                                        }
                                      },
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                InkWell(
                                  key: const ValueKey('dob_text_field'),
                                  onTap: () {
                                    if (!Platform.isIOS) {
                                      showDatePicker(
                                          builder: (context, child) {
                                            return Theme(
                                              data: Theme.of(context).copyWith(
                                                colorScheme: ColorScheme.light(
                                                  primary: setColor(
                                                      light: lightPrimary,
                                                      dark: darkPrimary), // header background color
                                                ),
                                              ),
                                              child: child!,
                                            );
                                          },
                                          context: context,
                                          initialDate: DateTime.now(),
                                          firstDate: DateTime(1850),
                                          lastDate: DateTime.now())
                                          .then(
                                            (date) {
                                          if (date != null) {
                                            nomineeVM.dobTextController.text =
                                                DateFormat("dd-MM-yyyy").format(date.toLocal());
                                            nomineeVM.dateForBackend =
                                                DateFormat("yyyy-MM-dd").format(date.toLocal());
                                            if (isUnder18(date)) {
                                              CustomNavigation.push(
                                                GuardianScreenOne(
                                                  action: widget.action,
                                                  indexNominee: 0,
                                                  indexRelation: nomineeVM.selectedNominee ?? 0,
                                                  relationList: nomineeVM.getNomineeRelationMember.data ?? [],
                                                  nomineeDetailsList: nomineeVM.baseNomineeDetailsList,
                                                  onUpdate:
                                                      (List<NomineeDetails>? updatedNomineeDetailsList) {
                                                    setState(
                                                          () {
                                                        nomineeVM.baseNomineeDetailsList =
                                                            updatedNomineeDetailsList ??
                                                                nomineeVM.baseNomineeDetailsList;
                                                      },
                                                    );
                                                  },
                                                ),
                                              );
                                            }
                                          }
                                        },
                                      );
                                    }
                                  },

                                  child: Stack(children: [
                                    HintInsideTextField(
                                      title: "Date of Birth",
                                      key: const ValueKey('dob'),
                                      controller: nomineeVM.dobTextController,
                                      isError: nomineeVM.isValidationDob(),
                                      maxLength: 10,
                                      inputType: TextInputType.number,
                                      isEnable: false,
                                      isOpen: nomineeVM.isOpenDob,
                                      showValidation: nomineeVM.isErrorDob,
                                      callback: (value) {
                                        if (mounted) {
                                          setState(() {
                                            if (nomineeVM.dobTextController.text != "") {
                                              nomineeVM.isErrorDob = false;
                                            } else {
                                              nomineeVM.isErrorDob = true;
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
                                              setColor(
                                                  light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                                              BlendMode.srcIn)),
                                    ),
                                  ]),
                                ),
                                if (nomineeVM.baseNomineeDetailsList.length > 1) ...[
                                  const SizedBox(height: 10),
                                  FocusScope(
                                    child: Focus(
                                      onFocusChange: (focus) {
                                        if (mounted) {
                                          setState(() {
                                            if (nomineeVM.isOpenPer == true) {
                                              Future.delayed(const Duration(milliseconds: 800), () {
                                                if (mounted) {
                                                  setState(() {
                                                    nomineeVM.isOpenPer = false;
                                                  });
                                                }
                                              });
                                            } else {
                                              nomineeVM.isOpenPer = true;
                                            }
                                          });
                                        }
                                      },
                                      child: HintInsideTextField(
                                        key: const ValueKey('allocation_per'),
                                        title: "Share Allocation",
                                        maxLength: 3,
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
                                        hint: "eg. 40%",
                                        controller: nomineeVM.perControllerOne,
                                        isError: nomineeVM.isValidationPerOne(),
                                        inputType: TextInputType.number,
                                        isOpen: nomineeVM.isOpenPer,
                                        showValidation: nomineeVM.isErrorPer,
                                        callback: (value) {
                                          nomineeVM.isErrorPer = true;
                                          if (value.isEmpty) {
                                            nomineeVM.isErrorPer = true;
                                          } else {
                                            nomineeVM.isErrorPer = false;
                                          }
                                          if (mounted) {
                                            setState(() {});
                                          }
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 12),
                                if (nomineeVM.baseNomineeDetailsList.length < 3) ...[
                                  InkWell(
                                    onTap: () {
                                      bool isSuccess = nomineeVM.addFirstNominee(
                                          widget.action,
                                          context,
                                          widget.onUpdate,
                                          true,
                                          nomineeVM.getNomineeRelationMember.data ?? []);
                                      if (isSuccess) {
                                        if (getLength(nomineeVM.baseNomineeDetailsList) < 1) {
                                          CustomNavigation.push(
                                            AddUpdateNomineeScreenTwo(
                                              action: AddUpdateEnum.add,
                                              list: nomineeVM.newNomineeDetailsList,
                                              relationList: nomineeVM.getNomineeRelationMember.data ?? [],
                                              onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
                                                if (mounted) {
                                                  setState(() {
                                                    nomineeVM.baseNomineeDetailsList =
                                                        updatedNomineeDetailsList ??
                                                            nomineeVM.baseNomineeDetailsList;
                                                  });
                                                }
                                              },
                                            ),
                                          );
                                        } else {
                                          CustomNavigation.pushNamed(
                                            AddUpdateNomineeScreenThree(
                                              action: AddUpdateEnum.add,
                                              list: nomineeVM.newNomineeDetailsList,
                                              relationList: nomineeVM.getNomineeRelationMember.data ?? [],
                                              onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
                                                if (mounted) {
                                                  setState(() {
                                                    nomineeVM.baseNomineeDetailsList =
                                                        updatedNomineeDetailsList ??
                                                            nomineeVM.baseNomineeDetailsList;
                                                  });
                                                }
                                              },
                                            ),
                                          );
                                        }
                                      }
                                    },
                                    child: Row(
                                      key: const ValueKey('add_another_nominee'),
                                      children: [
                                        SizedBox(
                                          width: 10,
                                        ),
                                        SvgPicture.asset(
                                            Assets.packages_mf_flutter_icons_mutual_funds_add_svg,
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
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14.sp),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                ],
                              ],
                            ),
                            SizedBox(
                              height: nomineeVM.baseNomineeDetailsList.length > 1 ? 40.sp : 85.sp,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                                  child: CommonElevatedButton(
                                      key: const ValueKey('add_update_button'),
                                      text: proceed,
                                      textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                                      onPressed: () {
                                        if (mounted) {
                                          setState(() {
                                            nomineeVM.addFirstNominee(widget.action, context, widget.onUpdate,
                                                false, nomineeVM.getNomineeRelationMember.data ?? []);
                                          });
                                        }
                                      },
                                      backgroundColor: buttonColor,
                                      borderRadius: 16),
                                ),
                                SizedBox(height: nomineeVM.baseNomineeDetailsList.length > 1 ? 15 : 20),
                                Center(
                                  key: const ValueKey('opt_out_text'),
                                  child: OptOutText(nomineeVM),
                                ),
                                const SizedBox(height: 20),
                              ],
                            )
                          ],
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget shimmerRelationWidget(BuildContext context) {
    return GridView.builder(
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
                    const SizedBox(
                      width: 10,
                    ),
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
                        width: 8,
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

  Widget relationWidget(
      BuildContext context, List<RelationshipList> relationshipList, NomineeListVM nomineeVM) {
    return GridView.builder(
        key: const ValueKey('relation_grid'),
        itemCount: (relationshipList.length > 3 && !nomineeVM.isExpandNominee) ? 4 : relationshipList.length,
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
                        nomineeVM.isErrorRel = false;
                        if (index == 3) {
                          if (nomineeVM.isExpandNominee) {
                            nomineeVM.selectedNominee = index;
                            nomineeVM.selectedNomineeId = nomineeVM.updatedList[index].id ?? "";
                            nomineeVM.selectedRelation = nomineeVM.updatedList[index].name ?? "";
                          } else {
                            nomineeVM.isExpandNominee = true;
                          }
                        } else {
                          MixPanel.mixpanelTrack('Nominee Relation', true, 'Nominee Details screen');
                          nomineeVM.selectedNominee = index;
                          nomineeVM.selectedNomineeId = nomineeVM.updatedList[index].id ?? "";
                          nomineeVM.selectedRelation = nomineeVM.updatedList[index].name ?? "";
                        }
                      });
                    }
                  },
            child: Container(
              margin: const EdgeInsets.only(top: 10, bottom: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: ((nomineeVM.updatedList[index].isDisabled == true) ||
                        (index == 3 && nomineeVM.updatedList.length > 3 && !nomineeVM.isExpandNominee)
                    ? setColor(light: lightCardColor, dark: darkCardColor)
                    : (nomineeVM.selectedNominee == index &&
                            ((nomineeVM.updatedList[index].name ?? "") == nomineeVM.selectedRelation)
                        ? setColor(light: lightTertiary, dark: darkTertiary)
                        : (index == 3 && nomineeVM.isExpandNominee)
                            ? (nomineeVM.isExpandNominee
                                ? setColor(
                                    light: pureWhite, dark: darkFillBackground) // Replace with a valid color
                                : setColor(light: pureWhite, dark: darkFillBackground))
                            : setColor(light: pureWhite, dark: darkFillBackground))),
                border: Border.all(
                    color: ((nomineeVM.selectedNominee == index &&
                            ((nomineeVM.updatedList[index].name ?? "") == nomineeVM.selectedRelation))
                        ? setColor(light: lightPrimary, dark: darkPrimary)
                        : setColor(light: lightTertiary, dark: darkTertiary)),
                    width: 1),
              ),
              child: SizedBox(
                width: MediaQuery.of(context).size.width / 2.6,
                child: Center(
                  child: (index == 3 && nomineeVM.updatedList.length > 3 && !nomineeVM.isExpandNominee)
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "view more",
                              style: textTheme().titleMedium?.copyWith(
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
                                      setColor(
                                          light: darkPrimaryDividerColor, dark: lightPrimaryDividerColor),
                                      BlendMode.srcIn),
                                  height: 5,
                                  width: 8),
                            ),
                          ],
                        )
                      : Text(
                          nomineeVM.updatedList[index].name ?? "",
                          style: textTheme().titleMedium?.copyWith(
                                color: ((nomineeVM.selectedNominee == index &&
                                        ((nomineeVM.updatedList[index].name ?? "") ==
                                            nomineeVM.selectedRelation))
                                    ? setColor(light: lightPrimary, dark: darkPrimary)
                                    : setColor(light: lightTextColor, dark: darkTextColor)),
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                              ),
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
            crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 1, childAspectRatio: 2.9 / 1.3));
  }

  Widget shimmer() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            width: 200,
            height: 40,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                width: MediaQuery.sizeOf(context).width - 50,
                height: 60,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            width: MediaQuery.sizeOf(context).width - 150,
            height: 20,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        shimmerRelationWidget(context),
        const SizedBox(height: 10),
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: HintInsideTextField(
            title: '',
            // Use an empty string or customize as needed
            controller: TextEditingController(),
            isOpen: false,
            // Customize based on your shimmer requirements
            showValidation: false,
            // Customize based on your shimmer requirements
            inputType: TextInputType.text,
            maxLength: 10,
          ),
        ),
        const SizedBox(height: 10),
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: HintInsideTextField(
            title: '',
            // Use an empty string or customize as needed
            controller: TextEditingController(),
            isOpen: false,
            // Customize based on your shimmer requirements
            showValidation: false,
            // Customize based on your shimmer requirements
            inputType: TextInputType.text,
            maxLength: 10,
          ),
        ),
        const SizedBox(height: 20),
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: CommonElevatedButton(
            key: const ValueKey('add_update_button'),

            text: '',
            backgroundColor: buttonColor,
            // Replace with your shimmer background color
            borderRadius: 16, onPressed: () {},
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  int getLength(List<NomineeDetails> baseNomineeDetailsList) {
    return nomineeVM.baseNomineeDetailsList.length;
  }
}
