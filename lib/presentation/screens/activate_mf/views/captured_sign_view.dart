// ignore_for_file: must_be_immutable

import 'dart:io';
import 'dart:ui';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/buttons.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/view_model/upload_documents_vm.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/capture_selfie_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/redirected_to_dl_view.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/native_medium_vm.dart';
import 'package:mf_flutter/presentation/screens/no_internet_connection/view/no_internet_connection_view.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:provider/provider.dart';

import 'signature_pad_view.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CapturedSignatureView extends StatefulWidget {
  CapturedSignatureView(
      {super.key, this.imagePath, this.imageMemory, this.isMemory});
  final String? imagePath;
  Uint8List? imageMemory;
  bool? isMemory;

  @override
  State<CapturedSignatureView> createState() => _CapturedSignatureViewState();
}

class _CapturedSignatureViewState extends State<CapturedSignatureView> {
  var uploadDocumentVM = Provider.of<UploadDocumentVM>(
      NavigationService.navigatorKey.currentState!.context,
      listen: false);
  @override
  void initState() {
    // TODO: implement initState
    uploadDocumentVM.isValidSignature = 0;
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
            if (value.getIsValidSignature != 1) {
              CustomNavigation.pop();
            } else {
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
                      if (value.getIsValidSignature != 1) {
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
                      }else{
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
                  // child: commonBack(key: ValueKey("back_key"), isLastScreen: false),
                ),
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
                          AppLocalizations.of(context)!.upload_signature,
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
                          AppLocalizations.of(context)!.upload_signature_sub_title,
                          style: textTheme().bodyMedium?.copyWith(
                              fontSize: 14,
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.w400,
                              fontFeatures: [
                                FontFeature.disable('clig'),
                                FontFeature.disable('liga'),
                              ],
                              color: setColor(
                                  light: lightBodyTextColor,
                                  dark: darkBodyTextColor)),
                        ),
                        const SizedBox(
                          height: 32,
                        ),
                        Center(
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              DottedBorder(
                                color: value.getIsValidSignature == 2
                                    ? setColor(
                                        light: lightWarningTextColor,
                                        dark: darkWarningTextColor)
                                    : setColor(
                                        light: lightInActiveColor,
                                        dark: darkInActiveColor),
                                dashPattern: const [10],
                                //  padding:const EdgeInsets.all(25),
                                child: SizedBox(
                                  width: MediaQuery.sizeOf(context).width,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 20, right: 20, top: 20, bottom: 20),
                                    child: widget.isMemory == true
                                        ? Image.memory(
                                            widget.imageMemory!,
                                          )
                                        : Image.file(
                                            File(widget.imagePath!),
                                            fit: BoxFit.fill,
                                            width: 100,
                                            height: 150,
                                          ),
                                  ),
                                ),
                              ),
                              if (value.getIsValidSignature == 0)
                                Positioned(
                                  top: -15,
                                  right: -10,
                                  child: InkWell(
                                    onTap: () {
                                      CustomNavigation.pop();
                                    },
                                    child: Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: setColor(
                                                light: lightFillBackground,
                                                dark: darkFillBackground)),
                                        child: SvgPicture.asset(Assets
                                            .packages_mf_flutter_icons_ckyc_delete_svg)),
                                  ),
                                )
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                        if (value.getIsValidSignature != 1) ...[
                          InkWell(
                              onTap: () {
                                CustomNavigation.pop();
                                CustomNavigation.push(const SignaturePad());
                              },
                              child: Center(
                                  child: Text(
                                AppLocalizations.of(context)!.or_draw_signature,
                                style: textTheme().bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: setColor(
                                        light: lightTitleColor,
                                        dark: lightTitleColor)),
                              ))),
                        ]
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
                  padding: const EdgeInsets.only(
                      left: 15, right: 15, top: 25, bottom: 15),
                  decoration: value.getIsValidSignature != 0
                      ? BoxDecoration(
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16)),
                          color: setColor(
                              light: lightFillBackground,
                              dark: darkFillBackground))
                      : null,
                  child: Column(
                    children: [
                      if (value.getIsValidSignature == 2) ...[
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                  color: setColor(
                                      light: lightWarningTextColor,
                                      dark: lightWarningTextColor),
                                  shape: BoxShape.circle),
                              child: Icon(
                                Icons.remove,
                                size: 15,
                                color: setColor(
                                    light: lightFillBackground,
                                    dark: darkFillBackground),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                                child: Text(AppLocalizations.of(context)!
                                    .upload_signature_desc)),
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
                              print(value.getIsValidSignature);
                              var connectivityResult = await Connectivity().checkConnectivity();
                              if (connectivityResult != ConnectivityResult.none) {
                                if (value.getIsValidSignature == 0) {
                                  value.uploadSignature(
                                      isMemory: widget.isMemory!,
                                      memory: widget.imageMemory,
                                      path: widget.imagePath);
                                }
                                else if (value.getIsValidSignature == 1) {
                                  CustomNavigation.push(RedirectedToDlView(
                                    title: AppLocalizations.of(context)!
                                        .redirecting_to_digilocker,
                                    subTitle: AppLocalizations.of(context)!
                                        .redirecting_to_digilocker_sub_title,
                                    isKychCheck: false,
                                  ));
                                }
                                else {
                                  CustomNavigation.pop();
                                }
                              } else{
                                CustomNavigation.pushNamed(NoInternetConnectionPage());
                              }

                            },
                            title: value.getIsValidSignature == 0
                                ? AppLocalizations.of(context)!.proceed
                                : value.getIsValidSignature == 1
                                    ? AppLocalizations.of(context)!.next
                                    : AppLocalizations.of(context)!.re_upload,
                            borderColor: setColor(
                                light: lightPrimary, dark: darkPrimary),
                            buttonColor: setColor(
                                light: lightPrimary, dark: darkPrimary),
                            textColor: setColor(
                                light: lightFillBackground,
                                dark: darkFillCTA),
                            padding: const EdgeInsets.all(15)),
                      ),
                    ],
                  ),
                ),
              ),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerDocked,
            ),
          ),
        );
      },
    );
  }
}
