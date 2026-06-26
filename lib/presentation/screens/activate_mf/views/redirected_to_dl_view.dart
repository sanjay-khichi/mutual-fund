import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

import 'package:mf_flutter/presentation/screens/activate_mf/view_model/upload_documents_vm.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view/screens/failed_screen.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view/screens/success_screen.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view_model/add_bank_account_vm.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:provider/provider.dart';

class RedirectedToDlView extends StatefulWidget {
  const  RedirectedToDlView(
      {super.key, required this.title, required this.subTitle, required this.isKychCheck, this.isBankAccountCheck = 0});
  final String title;
  final String subTitle;
  final bool isKychCheck;
  final int isBankAccountCheck;
  @override
  State<RedirectedToDlView> createState() => _RedirectedToDlViewState();
}

class _RedirectedToDlViewState extends State<RedirectedToDlView> {
  final uploadDocumentVM = Provider.of<UploadDocumentVM>(NavigationService.navigatorKey.currentState!.context, listen: false);
  final addBankAccountVM = Provider.of<AddBankAccountVM>(NavigationService.navigatorKey.currentState!.context, listen: false);
  @override
  void initState() {
    if (widget.isKychCheck == false) {
      uploadDocumentVM.digiLockerRoute(false);
    }




    //kycCheckVM.fetchKycCheck();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {},
      child: Scaffold(
        backgroundColor: setColor(light: lightFillBackground, dark: darkFillBackground),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(Assets.packages_mf_flutter_icons_lottie_loader_coin_appreciate_json,
                fit: BoxFit.fill, width: MediaQuery.sizeOf(context).width),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Text(widget.title,
                  textAlign: TextAlign.center,
                  style: textTheme().headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(
              height: 12,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 30, right: 30),
              child: Text(
                textAlign: TextAlign.center,
                widget.subTitle,
                style: textTheme()
                    .bodySmall
                    ?.copyWith(color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor),fontSize: 14,fontWeight: FontWeight.w400),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
