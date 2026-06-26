import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:crop_image/crop_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/buttons.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/capture_selfie_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/captured_sign_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/signature_pad_view.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../mixpanel.dart';
class CaptureSignatureView extends StatefulWidget {
  CaptureSignatureView({super.key});

  @override
  State<CaptureSignatureView> createState() => _CaptureSignatureViewState();
}

class _CaptureSignatureViewState extends State<CaptureSignatureView> {
  CropController controller = CropController();
  @override
  void initState() {
    // TODO: implement initState
    controller = CropController(defaultCrop: const Rect.fromLTRB(0.1, 0.3, 0.6, 0.9));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false,
        onPopInvoked: (didPop) {
          if (didPop) {
            return;
          }
          backAlert(context);
        },
        child: Scaffold(
          appBar: AppBar(
              elevation: 0,
              leading: Padding(
                padding: const EdgeInsets.only(left: 20, top: 15, bottom: 15),
                child: InkWell(
                  key: ValueKey("back_key"),
                  onTap: () {
                    Navigator.maybePop(NavigationService.navigatorKey.currentState!.context);
                  },
                  child: Image.asset(
                    height: 24,
                    width: 24,
                    Assets.packages_mf_flutter_icons_mutual_funds_back_button_png,
                    color: setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                  ),
                ),
              )),
          body: SingleChildScrollView(child: Padding(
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
                      color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
                ),
                const SizedBox(
                  height: 32,
                ),
                Center(
                  child: InkWell(
                    key: ValueKey("showBottomSheet"),
                    onTap: () {
                      _showBottomSheet();
                      MixPanel.mixpanelTrack('submit doc', true, 'Signature pad view', extraData: {
                        "click_on": "upload signature"
                      });
                    },
                    child: DottedBorder(
                      color: setColor(light: lightInActiveColor, dark: darkInActiveColor),
                      dashPattern: const [10],
                      padding: const EdgeInsets.all(25),
                      child: SizedBox(
                        width: MediaQuery.sizeOf(context).width,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 5, right: 5, bottom: 25, top: 25),
                          child: Column(
                            children: [
                              Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Image.asset(
                                    Assets.packages_mf_flutter_icons_ckyc_sign_png,
                                  ),
                                  Positioned(
                                    bottom: -10,
                                    right: -15,
                                    child: Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: setColor(
                                                light: lightFillBackground, dark: darkFillBackground)),
                                        child: SvgPicture.asset(
                                            Assets.packages_mf_flutter_icons_activate_mf_upload_svg)),
                                  )
                                ],
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Text(
                                AppLocalizations.of(context)!.upload_signature,
                                style: textTheme().bodySmall?.copyWith(
                                  fontSize: 14,
                                  fontStyle: FontStyle.normal,
                                  fontWeight: FontWeight.w500,
                                  fontFeatures: [
                                    FontFeature.disable('clig'),
                                    FontFeature.disable('liga'),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                InkWell(
                    key: ValueKey("signature"),
                    onTap: () {
                      CustomNavigation.push(const SignaturePad());
                      MixPanel.mixpanelTrack('submit doc', true, 'Capture signature view', extraData: {
                        "click_on": "draw signature"
                      });
                    },
                    child: Center(
                        child: Text(
                          AppLocalizations.of(context)!.or_draw_signature,
                          style: textTheme().bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              fontStyle: FontStyle.normal,
                              fontFeatures: [
                                FontFeature.disable('clig'),
                                FontFeature.disable('liga'),
                              ],
                              color: setColor(light: lightTitleColor, dark: lightTitleColor)),
                        ))),
                const SizedBox(
                  height: 30,
                ),
              ],
            ),
          ),),
          bottomNavigationBar: IntrinsicHeight(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.only(left: 15, right: 15, top: 25, bottom: 15),
              decoration: BoxDecoration(
                  borderRadius:
                      const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
                  color: setColor(light: lightFillBackground, dark: darkFillBackground)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                            color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
                            shape: BoxShape.circle),
                        child: Icon(
                          Icons.check_rounded,
                          size: 15,
                          color: setColor(light: lightFillBackground, dark: darkFillBackground),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                          child: Text(
                            AppLocalizations.of(context)!.upload_signature_desc,
                        style: textTheme().bodyLarge?.copyWith(
                          fontSize: 12,
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w400,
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
                  SizedBox(
                    width: double.infinity,
                    child: tradeButton(
                        onPressed: () {
                          CustomNavigation.push(const SignaturePad());
                          MixPanel.mixpanelTrack('click proceed', true, 'Capture signature view', extraData: {
                            "proceed_to": "draw signature"
                          });
                        },
                        title: AppLocalizations.of(context)!.proceed,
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
        ));
  }

  void _getFromGallery() async {
    CustomNavigation.pop();
    XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1800,
      maxHeight: 1800,
    );

    if (pickedFile != null) {
      if (pickedFile.path.endsWith('.jpg') || pickedFile.path.endsWith('.png')) {
        _cropImage(pickedFile);
      } else {
        commonSnackBar("Please choose correct image");
      }
    }
  }

  /// Get from Camera
  void _getFromCamera() async {
    CustomNavigation.pop();
    XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
      maxWidth: 1800,
      maxHeight: 1800,
    );
    if (pickedFile != null) {
      _cropImage(pickedFile);
    }
  }

  void _showBottomSheet() {
    showModalBottomSheet<void>(
        context: NavigationService.navigatorKey.currentState!.context,
        builder: (BuildContext context) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                key: ValueKey("gallery_tap"),
                title:  Text(AppLocalizations.of(context)!.gallery),
                leading: const Icon(Icons.image),
                onTap: () async {
                  _getFromGallery();
                },
              ),
              ListTile(
                title:  Text(AppLocalizations.of(context)!.camera),
                leading: const Icon(Icons.camera),
                onTap: () async {
                  _getFromCamera();
                },
              )
            ],
          );
        });
  }

  void _cropImage(XFile? pickedFile) async {
    //CustomNavigation.push(CapturedSignatureView(imagePath: croppedFile!.path,isMemory: false,));
    CustomNavigation.push(CropKYCImage(
      imagePath: pickedFile!.path,
    ));
  }
}

class CropKYCImage extends StatefulWidget {
  CropKYCImage({super.key, required this.imagePath});
  String imagePath;

  @override
  State<CropKYCImage> createState() => _CropKYCImageState();
}

class _CropKYCImageState extends State<CropKYCImage> {
  CropController controller = CropController();
  bool loading = false;

  @override
  void initState() {
    super.initState();
    controller = CropController(defaultCrop: const Rect.fromLTRB(0.1, 0.3, 0.9, 0.6),aspectRatio: 1.0,);
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return SafeArea(
        top: true,
        child: Column(
          children: [
            Expanded(
              child: SizedBox(
                height: MediaQuery.sizeOf(context).height,
                width: MediaQuery.sizeOf(context).width,
                child: CropImage(
                    alwaysMove: true,
                    controller: controller,
                    paddingSize: 5.0,
                    image: Image.file(File(widget.imagePath))),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: mediaQuery.size.width * 0.04),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    child: Image.asset(Assets.packages_mf_flutter_icons_ckyc_delete_png),
                    onTap: () async {
                      CustomNavigation.pop();
                    },
                  ),
                  SizedBox(width: mediaQuery.size.width * 0.01),
                  GestureDetector(
                      onTap: () {
                        rotateRight();
                      },
                      child: Image.asset(Assets.packages_mf_flutter_icons_ckyc_rotate_png))
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 24, right: 24, bottom: 24),
              child: cupertinoButton(
                  key: ValueKey("crop"),
                  title: AppLocalizations.of(context)!.save,
                  onPressed: () async {
                    setState(() {
                      loading = true;
                    });
                    //get cropped Image

                    final Image croppedImage = await controller.croppedImage();
                    imageToUint8List(croppedImage.image);
                    CustomNavigation.pop();
                    CustomNavigation.push(CapturedSignatureView(
                      imageMemory: await imageToUint8List(croppedImage.image),
                      isMemory: true,
                    ));
                    //setState(() {
                    loading = false;
                    // });
                  }),
            ),
          ],
        ));
  }

  Future<Uint8List?> imageToUint8List(ImageProvider imageProvider) async {
    Completer<Uint8List> completer = Completer();

    final ImageStream stream = imageProvider.resolve(ImageConfiguration.empty);
    stream.addListener(ImageStreamListener((ImageInfo imageInfo, _) async {
      final ByteData? byteData = await imageInfo.image.toByteData(format: ImageByteFormat.png);
      if (byteData != null) {
        completer.complete(Uint8List.fromList(byteData.buffer.asUint8List()));
      } else {
        completer.completeError('');
      }
    }, onError: (dynamic exception, StackTrace? stackTrace) {
      completer.completeError('');
    }));

    try {
      return await completer.future;
    } catch (e) {
      return null;
    }
  }

  Future<void> rotateRight() async => controller.rotateRight();
}
