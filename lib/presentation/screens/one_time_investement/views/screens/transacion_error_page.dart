import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/mf_method_channel_vm.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TransactionErrorPage extends StatefulWidget {
  final String title, msg;

  const TransactionErrorPage({super.key, required this.title, required this.msg});

  @override
  State<TransactionErrorPage> createState() => _TransactionErrorPageState();
}

class _TransactionErrorPageState extends State<TransactionErrorPage> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Image.asset(Assets.packages_mf_flutter_icons_mutual_funds_failed_payment_png),
              const SizedBox(height: 100),
              Text(widget.title,
                  textAlign: TextAlign.center,
                  style: textTheme().titleLarge?.copyWith(
                      color: setColor(light: lightTextColor, dark: darkTextColor),
                      fontWeight: FontWeight.w800,
                      fontSize: 28)),
              const SizedBox(height: 15),
              Text(widget.msg,
                  textAlign: TextAlign.center,
                  style: textTheme().bodySmall?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor))),
              const SizedBox(height: 20),
              InkWell(
                  onTap: () {
                    commonKycBack(key: ValueKey("back_key"), isLastScreen: true);
                  },
                  child: Container(
                      height: kToolbarHeight,
                      decoration: BoxDecoration(
                          color: setColor(light: lightTitleColor, dark: darkTitleColor),
                          borderRadius: BorderRadius.circular(22)),
                      width: MediaQuery.sizeOf(context).width,
                      child: Center(
                          child: Text(
                              AppLocalizations.of(context)!.go_to_dashboard,
                              style: textTheme().titleMedium?.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: setColor(light: lightFillBackground, dark: darkFillCTA)))))),
              const SizedBox(height: 20),
              RichText(
                text: TextSpan(
                  text: AppLocalizations.of(context)!.have_issue,
                  style: textTheme().bodyMedium?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                  children: <TextSpan>[
                    TextSpan(
                        text: AppLocalizations.of(context)!.submit_ticket,
                        style: textTheme().bodyMedium?.copyWith(
                            color: setColor(light: lightTitleColor, dark: darkTitleColor),
                            fontSize: 14,
                            fontWeight: FontWeight.w400),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            CustomNavigation.pop();
                            MfMethodChannel().submitIssues(false);
                          }
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
