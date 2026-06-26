import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view_model/add_bank_account_vm.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReviewBankDetailScreen extends StatefulWidget {
  final String accountHoldersName;
  final String accountNumber;
  final String ifscCode;
  final bool payViaUPI;

  const ReviewBankDetailScreen({
    required this.accountHoldersName,
    required this.accountNumber,
    required this.ifscCode,
    super.key, required this.payViaUPI});

  @override
  State<ReviewBankDetailScreen> createState() => _ReviewBankDetailScreenState();
}

class _ReviewBankDetailScreenState extends State<ReviewBankDetailScreen> {
  late AddBankAccountVM addBankAccountVM;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    addBankAccountVM = Provider.of<AddBankAccountVM>(context, listen: false);

  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();

    addBankAccountVM.nameController.clear();
    addBankAccountVM.accountNumberController.clear();
    addBankAccountVM.ifscController.clear();

  }


  @override
  Widget build(BuildContext context) {
    return Consumer<AddBankAccountVM>(
    builder: (context, value, child) => Scaffold(
        body: reviewBank(),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 24.sp,vertical: 20.sp),
          child: CommonElevatedButton(
              key: const ValueKey('add_update_button'),
              showBorder: false,
              text: AppLocalizations.of(context)!.verify_bank,
              textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
              onPressed: () async{
                addBankAccountVM.verifyBank(value.getFetchBankDetailsResponse.data!.bankLogo!,widget.accountHoldersName,widget.accountNumber,widget.ifscCode,value.getFetchBankDetailsResponse.data!.bANK, "${value.getFetchBankDetailsResponse.data!.cITY},${value.getFetchBankDetailsResponse.data!.dISTRICT},${value.getFetchBankDetailsResponse.data!.sTATE}",widget.payViaUPI);
              },
              backgroundColor: buttonColor,
              borderRadius: 16),
        ),
      ),
    );
  }

  Widget reviewBank(){
    return Padding(
      padding: EdgeInsets.fromLTRB(24.sp,40.sp,24.sp,24.sp),
      child: Consumer<AddBankAccountVM>(
        builder: (context, value, child) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            commonBack(key: ValueKey("back_key"), isLastScreen: false),
            SizedBox(height: 20.sp,),
            Text(
              AppLocalizations.of(context)!.review_bank_details,
              style: textTheme().titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  fontSize: 28.0.sp,
                  height: 0,
                  color: setColor(light: lightTextColor, dark: darkTextColor)
              ),
            ),
            SizedBox(height: 4.sp,),
            Text(
              AppLocalizations.of(context)!.please_verify_your_details,
              style: textTheme().bodyLarge?.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 14.0.sp,
                  height: 0,
                  color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)
              ),
            ),
            SizedBox(height: 20.sp,),
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  color: setColor(light: lightFillBackground, dark: darkFillBackground),
                borderRadius: BorderRadius.circular(12.sp)
              ),
              child: Padding(
                padding:  EdgeInsets.symmetric(horizontal: 24.sp),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding:  EdgeInsets.only(top: 16.sp,bottom: 16.sp),
                      child: Row(
                        children: [
                          Container(
                            height: 32.sp,
                            width: 32.sp,
                            decoration: BoxDecoration(
                              color: setColor(light: lightCardColor, dark: darkCardColor),
                              borderRadius: BorderRadius.circular(8.sp),
                              border: Border.all(
                                  color: setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor),
                                  width: 0.52.sp),
                            ),
                            child: Padding(
                              padding:  EdgeInsets.all(5.sp),
                              child: value.getFetchBankDetailsResponse.data!.bankLogo != null && value.getFetchBankDetailsResponse.data!.bankLogo!.isNotEmpty
                                  ? Image.network(
                                value.getFetchBankDetailsResponse.data!.bankLogo!,
                                fit: BoxFit.cover,
                              )
                                  : Image.asset(
                                Assets.packages_mf_flutter_icons_one_time_bank_png,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(width: 12.sp,),
                          Text(value.getFetchBankDetailsResponse.data!.bANK ?? "",
                            style: textTheme().titleMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 16.0.sp,
                                height: 0,
                                color: setColor(light: lightTextColor, dark: darkTextColor)
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(height: 1.sp, color: setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor),),
                    Padding(
                      padding:  EdgeInsets.only(top: 16.sp,bottom: 16.sp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.account_holders_name,
                            style: textTheme().bodyMedium?.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14.0.sp,
                                height: 0,
                                color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)
                            ),
                          ),
                          SizedBox(height: 8.sp,),
                          Text(
                            widget.accountHoldersName,
                            style: textTheme().titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 14.0.sp,
                                height: 0,
                                color: setColor(light: lightTextColor, dark: darkTextColor)
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(height: 1.sp, color: setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor),),
                    Padding(
                      padding:  EdgeInsets.only(top: 16.sp,bottom: 16.sp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.account_number,
                            style: textTheme().bodyMedium?.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14.0.sp,
                                height: 0,
                                color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)
                            ),
                          ),
                          SizedBox(height: 8.sp,),
                          Text(
                            widget.accountNumber,
                            style: textTheme().titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 14.0.sp,
                                height: 0,
                                color: setColor(light: lightTextColor, dark: darkTextColor)
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(height: 1.sp, color: setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor),),
                    Padding(
                      padding:  EdgeInsets.only(top: 16.sp,bottom: 16.sp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.ifsc_code,
                            style: textTheme().bodyMedium?.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14.0.sp,
                                height: 0,
                                color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)
                            ),
                          ),
                          SizedBox(height: 8.sp,),
                          Text(
                            widget.ifscCode,
                            style: textTheme().titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 14.0.sp,
                                height: 0,
                                color: setColor(light: lightTextColor, dark: darkTextColor)
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(height: 1.sp, color: setColor(light: lightPrimaryDividerColor, dark: darkPrimaryDividerColor),),
                    Padding(
                      padding:  EdgeInsets.only(top: 16.sp,bottom: 16.sp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.branch,
                            style: textTheme().bodyMedium?.copyWith(
                                fontWeight: FontWeight.w400,
                                fontSize: 14.0.sp,
                                height: 0,
                                color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)
                            ),
                          ),
                          SizedBox(height: 8.sp,),
                          Text(
                            value.getFetchBankDetailsResponse.data!.bRANCH ?? "",
                            style: textTheme().titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 14.0.sp,
                                height: 0,
                                color: setColor(light: lightTextColor, dark: darkTextColor)
                            ),
                          ),
                        ],
                      ),
                    ),

                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );

  }
}
