import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_elevated_button.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_data_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_overview_model.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/get_activity_data_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/one_time_redirect_params.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/redirect_data_global.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/view_model/one_time_vm.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/one_time_investment_page.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:provider/provider.dart';

class OneTimeButton extends StatelessWidget {
  final FundDetailOverviewModel fundDetailOverviewModel;
  final GetActivityDataResponse getActivityDataResponse;
  final FundDataResponse fundDataResponse;
  bool amcActive;

  OneTimeButton(
      {super.key,
        this.amcActive = false,
      required this.fundDetailOverviewModel,
      required this.getActivityDataResponse,
      required this.fundDataResponse});

  @override
  Widget build(BuildContext context) {
    print('amc status from button: $amcActive');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: CommonElevatedButton(
          text: 'one time',
          backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
          showBorder: false,
          borderColor: setColor(light: lightFillBackground, dark: darkFillBackground),
          textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
          onPressed: !amcActive ? null : () {
            final oneTimeVM = Provider.of<OneTimeVM>(context, listen: false);
            final nomineeListVM = Provider.of<NomineeListVM>(context, listen: false);
            debugPrint("===========fundDetailResponse.status ----- >=========");
            debugPrint('fundDetailResponse.status ----- > ${oneTimeVM.fundDetailResponse.status}');
            if (oneTimeVM.fundDetailResponse.status == true &&
                oneTimeVM.fundDetailResponse.data != null &&
                oneTimeVM.fundDetailResponse.data!.fundSchemeData!.isEmpty) {
              commonSnackBar('No data found for this scheme');
            } else {
              if (nomineeListVM.addGetNomineeResponse.status == false) {
                commonSnackBar(nomineeListVM.addGetNomineeResponse.message ?? '');
              } else {
                debugPrint('mf id ----- > ${getActivityDataResponse.data?.basicDetails?.id ?? ''}');
                RedirectOneTimeData().data = RedirectOneTimeParam(
                  data: OverviewData.fromJson(fundDetailOverviewModel.data!.toJson()),
                  appreciateId: fundDataResponse.data!.appreciateId,
                  name: fundDataResponse.data!.schemeName,
                  risk: fundDataResponse.data!.risk,
                  type: fundDataResponse.data!.type,
                  category: fundDataResponse.data!.cmotsCategory,
                  mfId: getActivityDataResponse.data?.basicDetails?.id ?? "",
                  index: 0,
                );
                CustomNavigation.push(OneTimeInvestmentPage(
                  data: fundDetailOverviewModel.data!,
                  appreciateId: fundDataResponse.data!.appreciateId!,
                  name: fundDataResponse.data!.schemeName!,
                  risk: fundDataResponse.data!.risk!,
                  type: fundDataResponse.data!.type!,
                  category: fundDataResponse.data!.cmotsCategory!,
                  mfId: getActivityDataResponse.data?.basicDetails?.id ?? "",
                  index: 0,
                ));
              }
            }
          }),
      /*Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CommonElevatedButton(
              text: 'one time',
              width: MediaQuery.of(context).size.width * 0.43,
              backgroundColor: setColor(
                  light: lightFillBackground, dark: darkFillBackground),
              showBorder: true,
              borderColor: setColor(light: lightPrimary, dark: darkPrimary),
              textColor: setColor(light: lightPrimary, dark: darkPrimary),
              onPressed: () {
                //OneTimeVM().getFundDetailsForMinMax(fundDataResponse.data!.appreciateId ?? "");
                debugPrint(
                    'mf id ----- > ${getActivityDataResponse.data?.basicDetails?.id ?? ''}');
                RedirectOneTimeData().data = RedirectOneTimeParam(
                  data: OverviewData.fromJson(
                      fundDetailOverviewModel.data!.toJson()),
                  appreciateId: fundDataResponse.data!.appreciateId,
                  name: fundDataResponse.data!.schemeName,
                  risk: fundDataResponse.data!.risk,
                  type: fundDataResponse.data!.type,
                  category: fundDataResponse.data!.cmotsCategory,
                  mfId: getActivityDataResponse.data?.basicDetails?.id ?? "",
                  index: 0,
                );
                CustomNavigation.push(OneTimeInvestmentPage(
                  data: fundDetailOverviewModel.data!,
                  appreciateId: fundDataResponse.data!.appreciateId!,
                  name: fundDataResponse.data!.schemeName!,
                  risk: fundDataResponse.data!.risk!,
                  type: fundDataResponse.data!.type!,
                  category: fundDataResponse.data!.cmotsCategory!,
                  mfId: getActivityDataResponse.data?.basicDetails?.id ?? "",
                  index: 0,
                ));
              }),
          CommonElevatedButton(
            text: 'start SIP',
            width: MediaQuery.of(context).size.width * 0.43,
            backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
            showBorder: true,
            borderColor:
                setColor(light: lightFillBackground, dark: darkFillBackground),
            textColor:
                setColor(light: lightFillBackground, dark: darkFillBackground),
            onPressed: () {
              debugPrint(
                  'mf id ----- > ${getActivityDataResponse.data?.basicDetails?.id ?? ''}');
              RedirectOneTimeData().data = RedirectOneTimeParam(
                data: OverviewData.fromJson(
                    fundDetailOverviewModel.data!.toJson()),
                appreciateId: fundDataResponse.data!.appreciateId,
                name: fundDataResponse.data!.schemeName,
                risk: fundDataResponse.data!.risk,
                type: fundDataResponse.data!.type,
                category: fundDataResponse.data!.cmotsCategory,
                mfId: getActivityDataResponse.data?.basicDetails?.id ?? "",
                index: 2,
              );
              CustomNavigation.push(OneTimeInvestmentPage(
                data: fundDetailOverviewModel.data!,
                appreciateId: fundDataResponse.data!.appreciateId!,
                name: fundDataResponse.data!.schemeName!,
                risk: fundDataResponse.data!.risk!,
                type: fundDataResponse.data!.type!,
                category: fundDataResponse.data!.cmotsCategory!,
                mfId: getActivityDataResponse.data?.basicDetails?.id ?? "",
                index: 2,
              ));
            },
          ),
        ],
      ),*/
    );
  }
}
