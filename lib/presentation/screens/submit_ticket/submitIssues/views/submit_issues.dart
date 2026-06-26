import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/buttons.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/loader.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/widget/hint_inside_form_field.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/viewModels/submit_issues_vm.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/views/widgets/submit_issue_rectangular_grid.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/views/widgets/submit_issues_field_state.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class SubmitIssues extends StatefulWidget {
  bool isLastScreen;
  SubmitIssues({required this.isLastScreen});

  @override
  State<SubmitIssues> createState() => _SubmitIssuesState();
}

class _SubmitIssuesState extends State<SubmitIssues> {
  final subjectTextController = TextEditingController();
  final messageTextController = TextEditingController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final supportTicketVm = Provider.of<SubmitIssuesVm>(context, listen: false);
      supportTicketVm.setValidateMessage(false);
      supportTicketVm
          .setValidateMessageContainerColor(setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor));
      supportTicketVm.setValidateSubject(false);
      supportTicketVm
          .setValidateSubjectContainerColor(setColor(light: lightBorderMuteColor, dark: darkTitleColor));
      await supportTicketVm.getIssueTypeListMethod();
      await supportTicketVm.getIssueInfo();
      SubmitIssuesGridState.setContainerIndex(supportTicketVm, null);
    });
    initCall();
    super.initState();
  }

  @override
  void dispose() {
    subjectTextController.dispose();
    messageTextController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SubmitIssuesVm>(builder: (context, submitIssueVm, _) {
      return Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: backgroundColor,
        body: submitIssueVm.getLoader
            ? const Loading()
            : SafeArea(
                child: Stack(
                  children: [
                    Positioned(
                        top: 0,
                        right: 0,
                        child: Image.asset(
                            Assets.packages_mf_flutter_icons_mutual_funds_submit_issues_topright_bg_png)),
                    Positioned(
                      top: 0,
                      left: 0,
                      child: Padding(
                        padding:  EdgeInsets.only(left: 20.sp, top: 16.sp, bottom: 16.sp),
                        child: commonBack(key: ValueKey("back_key"), isLastScreen: widget.isLastScreen),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 24.sp,right: 24.sp,top: 40.sp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 16.sp),
                          Text(submitIssue,
                              style: textTheme().titleLarge?.copyWith(
                                    color: setColor(light: lightTextColor, dark: lightWarningTextColor),
                                    height: 0,
                                    fontSize: 28.sp,
                                    fontWeight: FontWeight.w800,
                                  )),
                          SizedBox(height: 8.sp),
                          Expanded(
                            child: SingleChildScrollView(
                              //physics: const AlwaysScrollableScrollPhysics(),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(submitIssueMessage,
                                      textAlign: TextAlign.start,
                                      style: textTheme().bodyLarge?.copyWith(
                                            color:
                                                setColor(light: lightTextColor, dark: lightWarningTextColor),
                                            fontSize: 14.sp,
                                            height: 0,
                                            fontWeight: FontWeight.w400,
                                          )),
                                  SizedBox(height: 20.sp),
                                  Text(selectIssueType,
                                      textAlign: TextAlign.start,
                                      style: textTheme().titleMedium?.copyWith(
                                            color:
                                                setColor(light: lightTextColor, dark: lightWarningTextColor),
                                            height: 0,
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w500,
                                          )),
                                   SizedBox(height: 12.sp),
                                  if (submitIssueVm.supportListView.isNotEmpty)
                                    SubmitIssueRectangularGrid(
                                      supportTicketVm: submitIssueVm,
                                      list: submitIssueVm.supportListView,
                                    ),
                                  const SizedBox(height: 16),
                                  subjectTextContainer(submitIssueVm, subjectTextController),
                                  const SizedBox(height: 16),
                                  yourMessageTextContainer(submitIssueVm, messageTextController),

                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 16.sp),
                          cupertinoButton(

                              title: 'Submit',
                              onPressed: () {
                                validateSubmitIssue(submitIssueVm);
                              }),
                           SizedBox(height: 20.sp),
                          callUsAtSupport(submitIssueVm),
                           SizedBox(height: 20.sp),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
      );
    });
  }

  Widget subjectTextContainer(SubmitIssuesVm supportTicketVm, TextEditingController subjectTextController) {
    return FocusScope(
        child: Focus(
            onFocusChange: (focus) => setState(() {
                  if (supportTicketVm.isOpenSub == true) {
                    Future.delayed(const Duration(milliseconds: 800), () {
                      setState(() {
                        supportTicketVm.isOpenSub = false;
                      });
                    });
                  } else {
                    supportTicketVm.isOpenSub = true;
                  }
                }),
            child: HintInsideTextField(
                key: const ValueKey("sub_issue"),
                title: subject,
                controller: subjectTextController,
                isError: supportTicketVm.isValidationSubject(subjectTextController),
                isOpen: supportTicketVm.isOpenSub,
                showValidation: supportTicketVm.isErrorSub,
                inputType: TextInputType.text,
                callback: (val) {
                  setState(() {
                    if (val.isEmpty || val.trim().isEmpty) {
                      supportTicketVm.setValidateSubject(true);
                      supportTicketVm.setValidateSubjectContainerColor(
                          setColor(light: lightWarningTextColor, dark: darkWarningTextColor));
                      //bool false
                      supportTicketVm.isErrorSub = true;
                      return;
                    } else {
                      supportTicketVm.setValidateSubject(false);
                      supportTicketVm.setValidateSubjectContainerColor(
                          setColor(light: lightTitleColor, dark: darkTitleColor));
                      supportTicketVm.isErrorSub = false;
                    }
                    return ;
                  });
                })));
  }

  Widget yourMessageTextContainer(
      SubmitIssuesVm supportTicketVm, TextEditingController messageTextController) {
    return FocusScope(
        child: Focus(
            onFocusChange: (focus) => setState(() {
                  if (supportTicketVm.isOpenMsg == true) {
                    Future.delayed(const Duration(milliseconds: 800), () {
                      setState(() {
                        supportTicketVm.isOpenMsg = false;
                      });
                    });
                  } else {
                    supportTicketVm.isOpenMsg = true;
                  }
                }),
            child: HintInsideTextField(
                key: const ValueKey("msg_issue"),
                title: yourMessage,
                controller: messageTextController,
                isError: supportTicketVm.isValidationMsg(messageTextController),
                isOpen: supportTicketVm.isOpenMsg,
                showValidation: supportTicketVm.isErrorMsg,
                inputType: TextInputType.text,
                callback: (val) {
                  setState(() {
                    if (val.isEmpty || val.trim().isEmpty) {
                      supportTicketVm.setValidateMessage(true);
                      supportTicketVm.setValidateMessageContainerColor(
                          setColor(light: lightWarningTextColor, dark: darkWarningTextColor));
                      supportTicketVm.isErrorMsg = true;
                    } else {
                      supportTicketVm.setValidateMessage(false);
                      supportTicketVm.setValidateMessageContainerColor(
                          setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor));
                      supportTicketVm.isErrorMsg = false;
                    }
                    return ;
                  });
                })));
  }

  Widget callUsAtSupport(SubmitIssuesVm submitIssueVm) {
    return InkWell(
      onTap: () => _makePhoneCall("70393 25849"),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(callUsAt,
              textAlign: TextAlign.start,
              style: textTheme().bodyMedium?.copyWith(
                    color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  )),
          Text(submitIssueVm.dataInfo?.phone ?? "",
              textAlign: TextAlign.start,
              style: textTheme().titleMedium?.copyWith(
                    color: setColor(light: lightTitleColor, dark: darkTitleColor),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  )),
        ],
      ),
    );
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    // ignore: deprecated_member_use
    await launch(launchUri.toString());
  }

  void initCall() async {
    //get all the data from view model

    // await supportTicketVm.populateList();
  }

  void validateSubmitIssue(SubmitIssuesVm submitIssueVm) async {
    if (subjectTextController.text.isEmpty) {
      submitIssueVm.setValidateSubject(true);
      submitIssueVm.setValidateSubjectContainerColor(
          setColor(light: lightWarningTextColor, dark: darkWarningTextColor));
      submitIssueVm.isErrorSub = true;
    } else {
      submitIssueVm.setValidateMessage(false);
      submitIssueVm.setValidateMessageContainerColor(setColor(light: lightTitleColor, dark: darkTitleColor));
      submitIssueVm.isErrorSub = false;
    }
    if (messageTextController.text.isEmpty) {
      submitIssueVm.setValidateMessage(true);
      submitIssueVm.setValidateMessageContainerColor(
          setColor(light: lightWarningTextColor, dark: darkWarningTextColor));
      submitIssueVm.isErrorMsg = true;
    } else {
      submitIssueVm.setValidateMessage(false);
      submitIssueVm.setValidateMessageContainerColor(setColor(light: lightTitleColor, dark: darkTitleColor));
      submitIssueVm.isErrorMsg = false;
    }
    if (subjectTextController.text.isNotEmpty &&
        messageTextController.text.isNotEmpty &&
        submitIssueVm.getSupportTicketIndex != null) {
      var name = submitIssueVm.supportList[submitIssueVm.getSupportTicketIndex!];
      var issueId = submitIssueVm.supportListDataMap[name];
      print('issueId is $issueId name is $name');
      await submitIssueVm.submitSupportTicket(
          issueId, subjectTextController.text.toString(), messageTextController.text.toString());
      //Provider.of<SupportTicketVm>(context, listen: false).getTicketListMethod({});
    } else if (submitIssueVm.getSupportTicketIndex == null) {
      commonSnackBar('Please Select Issues');
    } else {}
  }
}
