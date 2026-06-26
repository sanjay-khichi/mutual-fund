import 'dart:io';
import 'dart:ui';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/mixpanel.dart';
import 'package:mf_flutter/presentation/common/buttons.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/view_model/upload_documents_vm.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/capture_selfie_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/capture_signature_view.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/native_medium_vm.dart';
import 'package:mf_flutter/presentation/screens/no_internet_connection/view/no_internet_connection_view.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CameraCapturedView extends StatefulWidget {
  const  CameraCapturedView({super.key, this.imagePath});
  final String? imagePath;
  @override
  State<CameraCapturedView> createState() => _CameraCapturedViewState();
}

class _CameraCapturedViewState extends State<CameraCapturedView> {
  var uploadDocumentVM =
      Provider.of<UploadDocumentVM>(NavigationService.navigatorKey.currentState!.context, listen: false);
  @override
  void initState() {
    // TODO: implement initState
    uploadDocumentVM.isValidSelfie = 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UploadDocumentVM>(
      builder: (context, value, child) {

        return PopScope(
          canPop: false,
          onPopInvoked: (didPop) {
            if (didPop) {
              return;
            }
            if (value.getIsValidSelfie != 1){
              CustomNavigation.pop();
            }
            else{
              backAlert(context);
            }

          },
          child: Scaffold(
            body: Scaffold(
              appBar: AppBar(
                elevation: 0,
                leading: Padding(
                  padding: const EdgeInsets.only(left: 20, top: 15, bottom: 15),
                  child: InkWell(
                    key: ValueKey("back_key"),
                    onTap: () {
                      if (value.getIsValidSelfie != 1) {
                        if (Platform.isAndroid) {
                          if (kReleaseMode) {
                            NativeMedium().popLastScreen(isLastScreen: false);
                          } else {
                            Navigator.maybePop(NavigationService
                                .navigatorKey.currentState!.context);
                            //  Scaffold.of(NavigationService.navigatorKey.currentState!.context).openDrawer;
                            // CustomNavigation.pop();
                          }
                        } else {
                          Navigator.maybePop(NavigationService
                              .navigatorKey.currentState!.context);
                        }
                      }else
                      {
                        backAlert(context);
                      }
                    },
                    child: Image.asset(
                      height: 24,
                      width: 24,
                      Assets
                          .packages_mf_flutter_icons_mutual_funds_back_button_png,
                      color: setColor(
                          light: lightPrimaryIconColor,
                          dark: darkPrimaryIconColor),
                    ),
                  ),
                ),
                // leading: InkWell(onTap: ()=>CustomNavigation.pop(),child: Image.asset(Assets.packages_mf_flutter_icons_mutual_funds_back_button_png,color: setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),)),
              ),
              body: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.take_selfie,
                          style: textTheme().displaySmall?.copyWith(
                            fontSize: 28,
                            fontStyle: FontStyle.normal,
                            fontWeight: FontWeight.w800,
                            fontFeatures: [
                              FontFeature.disable('clig'),
                              FontFeature.disable('liga'),
                            ],
                          ),
                        ),
                        Text(
                          AppLocalizations.of(context)!.upload_picture,
                          style: textTheme().bodyMedium?.copyWith(
                              fontSize: 14,
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.w400,
                              fontFeatures: [
                                FontFeature.disable('clig'),
                                FontFeature.disable('liga'),
                              ],
                              color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                        ),
                        const SizedBox(
                          height: 32,
                        ),
                        Center(
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              DottedBorder(
                                color: value.getIsValidSelfie == 2
                                    ? setColor(light: lightWarningTextColor, dark: darkWarningTextColor)
                                    : setColor(light: lightInActiveColor, dark: darkInActiveColor),
                                dashPattern: const [10],
                                //  padding:const EdgeInsets.all(25),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.sizeOf(context).width,
                                    ),
                                    Container(
                                      width: MediaQuery.sizeOf(context).width / 1.7,
                                      height: MediaQuery.sizeOf(context).width / 2,
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 16, bottom: 16),
                                        child: Image.file(File(widget.imagePath!), fit: BoxFit.fill),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              if (value.getIsValidSelfie == 0)
                                Positioned(
                                  top: -15,
                                  right: -10,
                                  child: InkWell(
                                    key: ValueKey("cancel_selfie"),
                                    onTap: () {
                                      CustomNavigation.pop();
                                    },
                                    child: Container(
                                      height:33,
                                        width:33,
                                        padding: const EdgeInsets.all(6),
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: setColor(light: lightFillBackground, dark: darkFillBackground)),
                                        child: SvgPicture.asset(Assets.packages_mf_flutter_icons_ckyc_delete_svg,
                                            colorFilter: ColorFilter.mode(Color(0xffEA3636), BlendMode.srcIn)
                                        //colorFilter: ColorFilter.mode(Colors.yellow, BlendMode.srcIn)
                                        )),
                                  ),
                                )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                      top: 60,
                      right: 10,
                      child: GestureDetector(
                    onTap: (){
                      CustomNavigation.pop();
                    },
                    child: Container(
                      height: 70,
                      width: 70,
                      color: Colors.transparent,
                    ),
                  ))
                ],
              ),
              floatingActionButton: IntrinsicHeight(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(left: 24, right: 24, top: 16, bottom: 20),
                  decoration: value.getIsValidSelfie != 0
                      ? BoxDecoration(
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16), topRight: Radius.circular(16)),
                          color: setColor(light: lightFillBackground, dark: darkFillCTA))
                      : null,
                  child: Column(
                    children: [
                      if (value.getIsValidSelfie == 2) ...[
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                  color: setColor(light: lightWarningTextColor, dark: lightWarningTextColor),
                                  shape: BoxShape.circle),
                              child: Icon(
                                Icons.remove,
                                size: 15,
                                color: setColor(light: lightFillBackground, dark: darkFillBackground),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                                child: Text(
                                  AppLocalizations.of(context)!.selfie_screen_desc,
                              style: textTheme().bodyLarge?.copyWith(
                                fontSize: 12.sp,
                                fontStyle: FontStyle.normal,
                                fontWeight: FontWeight.w400,
                                color: setColor(light: lightBodyColor, dark: darkBodyColor),
                                fontFeatures: [
                                  FontFeature.disable('clig'),
                                  FontFeature.disable('liga'),
                                ],
                              ),
                            )),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                      ],
                      SizedBox(
                        width: double.infinity,
                        child: tradeButton(
                            onPressed: () async{
                              var connectivityResult = await Connectivity().checkConnectivity();
                              if (connectivityResult != ConnectivityResult.none) {
                                if (value.getIsValidSelfie == 0) {
                                  uploadDocumentVM.uploadSelfie(widget.imagePath!);
                                }
                                else if (value.getIsValidSelfie == 1) {
                                  CustomNavigation.push(CaptureSignatureView());
                                }
                                else {
                                  CustomNavigation.pop();
                                  MixPanel.mixpanelTrack('retry upload', true, 'camera capture view', extraData: {
                                    "click_on": "re upload selfie"
                                  });
                                }
                              }
                              else{
                                CustomNavigation.pushNamed(NoInternetConnectionPage());
                              }
                            },
                            title: value.getIsValidSelfie == 0
                                ?  AppLocalizations.of(context)!.proceed
                                : value.getIsValidSelfie == 1
                                    ? AppLocalizations.of(context)!.next
                                    : AppLocalizations.of(context)!.re_upload,
                            borderColor: setColor(light: lightPrimary, dark: darkPrimary),
                            buttonColor: setColor(light: lightPrimary, dark: darkPrimary),
                            textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                            padding: const EdgeInsets.all(15)),
                      ),
                    ],
                  ),
                ),
              ),
              floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
            ),
          ),
        );
      },
    );
  }
}
