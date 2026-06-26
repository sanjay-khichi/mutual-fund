import 'dart:ui';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/camera_captured_view.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CameraView extends StatefulWidget {
  const CameraView({super.key});

  @override
  State<CameraView> createState() => _CameraViewState();
}

class _CameraViewState extends State<CameraView> {
  CameraController? _controller;

  bool _isFlashOn = false;

  bool _hasCameraPermission = true;
  @override
  void initState() {
    super.initState();
    initCamera();
  }

  void initCamera() {
    availableCameras().then((cameras) {
      if (cameras.isNotEmpty) {
        _controller = CameraController(
            cameras.firstWhere((camera) => camera.lensDirection == CameraLensDirection.front),
            ResolutionPreset.medium,
            enableAudio: false);
        _controller?.initialize().then((_) {
          if (!mounted) {
            return;
          }
          setState(() {});
        }).catchError((e) {
          if (mounted) {
            setState(() {
              _hasCameraPermission = false;
            });
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                alignment: Alignment.topRight,
                scale: 0.8,
                image: AssetImage(Assets.packages_mf_flutter_icons_ckyc_camera_bg_png))),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 50),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              commonBack(key: ValueKey("back_key"), isLastScreen: false),
              const SizedBox(
                height: 20,
              ),
              Text(
                AppLocalizations.of(context)!.take_selfie,
                style: textTheme().titleLarge?.copyWith(
                  fontSize: 18,
                  fontStyle: FontStyle.normal,
                  fontWeight: FontWeight.w800,
                  fontFeatures: [
                    FontFeature.disable('clig'),
                    FontFeature.disable('liga'),
                  ],
                ),
              ),
              const SizedBox(height: 8,),
              Text(
                AppLocalizations.of(context)!.take_selfie_sub_title,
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
                height: 60,
              ),
              _controller == null
                  ? const SizedBox()
                  : _hasCameraPermission
                      ? cameraView()
                      : InkWell(
                          key: ValueKey("camera_permission"),
                          onTap: () {
                            _openCameraPermissions();
                          },
                          child: Center(
                            child: Container(
                              width: 200,
                              height: 200,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 4.0),
                              ),
                              child: const ClipOval(
                                child: Center(child: Text("tap to open camera")),
                              ),
                            ),
                          ))
            ],
          ),
        ),
      ),
      floatingActionButton: InkWell(
        key: ValueKey("capture_selfie"),
        onTap: _takePicture,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 50),
          child: Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
                border: Border.all(color: setColor(light: lightPrimary, dark: darkPrimary), width: 2),
                shape: BoxShape.circle),
            padding: const EdgeInsets.all(2),
            child: Container(
              decoration: BoxDecoration(
                  color: setColor(light: lightPrimary, dark: darkPrimary), shape: BoxShape.circle),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget cameraView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(left: 23.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 200,
              height: 200,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: CameraPreview(_controller!),
              ),
            ),
            const SizedBox(height: 20),
            InkWell(
              key: ValueKey("capture_tourch"),
              onTap: _toggleFlash,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: setColor(light: lightFillBackground, dark: darkFillBackground)),
                child: SvgPicture.asset(
                  Assets.packages_mf_flutter_icons_ckyc_flash_svg,
                  color: _isFlashOn == true ? setColor(light: warningColor, dark: darkPrimary) : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _toggleFlash() {
    // Implement flash toggle logic here.
    if (_controller != null && _controller!.value.isInitialized) {
      final newFlashMode = _isFlashOn ? FlashMode.off : FlashMode.torch;
      _controller!.setFlashMode(newFlashMode);
      setState(() {
        _isFlashOn = !_isFlashOn;
      });
    }
  }

  void _takePicture() async {
    if (_controller!.value.isInitialized) {
      final XFile picture = await _controller!.takePicture();

      CustomNavigation.push(CameraCapturedView(
        imagePath: picture.path,
      ));
    }
  }

  void _openCameraPermissions() async {
    var status = await Permission.camera.status;

    if (status.isGranted) {
      setState(() {
        _hasCameraPermission = true;
      });
      // Camera permission has already been granted. You can open the camera.
    } else if (status.isDenied) {
      // Camera permission has been denied, and the user has not selected "Don't ask again."
      // Request camera permission again.
      //openAppSettings();
      status = await Permission.camera.request();

      if (status.isGranted) {
        setState(() {
          _hasCameraPermission = true;
          initCamera();
        });
      } else {
        // Permission denied again, you may want to handle this case accordingly.
        // For example, you can show a message to the user or open app settings.
      }
    } else if (status.isPermanentlyDenied) {
      // Camera permission has been permanently denied, and the user has selected "Don't ask again."
      // You can open the app settings to let the user manually enable the camera permission.
      openAppSettings().then((value) {});
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
}
