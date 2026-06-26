import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/main.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/views/submit_issues.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';

class WithdrawErrorPage extends StatefulWidget {
  final String title, msg;

  const WithdrawErrorPage({super.key, required this.title, required this.msg});

  @override
  State<WithdrawErrorPage> createState() => _TransactionErrorPageState();
}

class _TransactionErrorPageState extends State<WithdrawErrorPage> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
       // CustomNavigation.pushAndRemoveUntil(NavigationScreen(navigate: {"navigate": 0}));
        return;
      },
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Image.asset(Assets.packages_mf_flutter_icons_no_internet_connection_png,width: 165.sp,height: 187.sp,),
               SizedBox(height: 40.sp),
              Text(widget.title,
                  textAlign: TextAlign.center,
                  style: textTheme().titleLarge?.copyWith(
                      color: setColor(light: lightTextColor, dark: darkTextColor),
                      fontWeight: FontWeight.w800,
                      fontSize: 28.sp)),
              SizedBox(height: 12.sp),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 2.0),
                child: Text(widget.msg,
                    textAlign: TextAlign.center,
                    style: textTheme().bodySmall?.copyWith(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
              ),
               SizedBox(height: 20.sp),
              CommonElevatedButton(
                backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
                textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                borderRadius: 16,
                showBorder: false,
                text: goToDash,
                onPressed: () {
                  commonKycBack(key: ValueKey("back_key"), isLastScreen: true);
                  // CustomNavigation.pushAndRemoveUntil(NavigationScreen(navigate: {"navigate": 0}));
                },
              ),
               SizedBox(height: 20.sp),
              RichText(
                text: TextSpan(
                  text:  supportHintText,
                  style: textTheme().bodyMedium?.copyWith(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                  children: <TextSpan>[
                    TextSpan(
                        text: submitTicket,
                        recognizer: TapGestureRecognizer()..onTap = () {
                          // CustomNavigation.push(const SubmitIssues());
                        },
                        style: textTheme().bodyMedium?.copyWith(
                            color: setColor(light: lightTitleColor, dark: darkTitleColor),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400)),
                  ],
                ),
              ),
              SizedBox(height: 1.sp),
            ],
          ),
        ),
        /*floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              CommonElevatedButton(
                backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
                textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                borderRadius: 16,
                showBorder: false,
                text: goToDash,
                onPressed: () {
                  commonKycBack(key: ValueKey("back_key"), isLastScreen: true);
                  // CustomNavigation.pushAndRemoveUntil(NavigationScreen(navigate: {"navigate": 0}));
                },
              ),
              const SizedBox(height: 20),
              RichText(
                text: TextSpan(
                  text:  supportHintText,
                  style: textTheme().bodyMedium?.copyWith(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                  children: <TextSpan>[
                    TextSpan(
                        text: submitTicket,
                        recognizer: TapGestureRecognizer()..onTap = () {
                          // CustomNavigation.push(const SubmitIssues());
                        },
                        style: textTheme().bodyMedium?.copyWith(
                            color: setColor(light: lightTitleColor, dark: darkTitleColor),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400)),
                  ],
                ),
              ),
            ],
          ),
        ),*/
      ),
    );
  }
}
