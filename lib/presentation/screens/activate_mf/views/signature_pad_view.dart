import 'dart:developer';
import 'dart:typed_data';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/buttons.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/captured_sign_view.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:signature/signature.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../mixpanel.dart';

class SignaturePad extends StatefulWidget {
  const SignaturePad({super.key});

  @override
  State<SignaturePad> createState() => _SignaturePadState();
}

class _SignaturePadState extends State<SignaturePad> {
  // initialize the signature controller
  final SignatureController _controller = SignatureController(
    penStrokeWidth: 1,
    penColor: setColor(light: darkFillBackground, dark: lightFillBackground),
    exportBackgroundColor: Colors.transparent,
    exportPenColor: setColor(light: darkFillBackground, dark: lightFillBackground),
    onDrawStart: () => log('onDrawStart called!'),
    onDrawEnd: () => log('onDrawEnd called!'),
  );

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => log('Value changed'));
  }

  @override
  void dispose() {
    // IMPORTANT to dispose of the controller
    _controller.dispose();
    super.dispose();
  }

  Future<void> exportImage(BuildContext context) async {
    if (_controller.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(
          key: Key('snackbarPNG'),
          content: Text( AppLocalizations.of(context)!.please_sign),
        ),
      );
      return;
    }

    final Uint8List? data = await _controller.toPngBytes(
        height: 500 < _controller.defaultHeight! ? _controller.defaultHeight : 500, width: 1000);
    if (data == null) {
      return;
    }

    if (!mounted) return;
    CustomNavigation.pop();
    await CustomNavigation.push(CapturedSignatureView(imageMemory: data, isMemory: true));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Scaffold(
        appBar: AppBar(
          elevation: 0,
          title: Text(
            AppLocalizations.of(context)!.draw_signature,
            style: textTheme().titleMedium?.copyWith(
                fontSize: 16,
                fontStyle: FontStyle.normal,
                fontWeight: FontWeight.w500,
                fontFeatures: [
                  FontFeature.disable('clig'),
                  FontFeature.disable('liga'),
                ],
                color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),
          ),
          centerTitle: true,
          leading: Padding(
            padding: const EdgeInsets.only(left: 20, top: 15, bottom: 15),
            child: commonBack(key: ValueKey("back_key"), isLastScreen: false),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(top: 15, bottom: 15),
              child: InkWell(
                key: ValueKey("clear"),
                onTap: () {
                  _controller.clear();
                },
                child: Container(
                  padding: const EdgeInsets.only(left: 20, top: 0, bottom: 0, right: 20),
                  clipBehavior: Clip.antiAlias,
                  decoration: ShapeDecoration(
                    color: setColor(light: lightFillBackground, dark: darkFillBackground),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(width: 1, color: setColor(light: lightPrimary, dark: darkPrimary)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  /*decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: setColor(light: lightPrimary, dark: darkPrimary))
                ),*/
                  child: Center(
                      child: Text(
                        AppLocalizations.of(context)!.clear,
                    style: textTheme().bodyMedium?.copyWith(
                        fontSize: 12,
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.w400,
                        fontFeatures: [
                          FontFeature.disable('clig'),
                          FontFeature.disable('liga'),
                        ],
                        color: setColor(light: lightPrimary, dark: darkPrimary)),
                  )),
                ),
              ),
            ),
            const SizedBox(
              width: 10,
            )
          ],
        ),
        body: Signature(
          key: const Key('signature'),
          controller: _controller,
          height: MediaQuery.sizeOf(context).height,
          backgroundColor: setColor(light: lightScaffoldBackground, dark: darkScaffoldBackground),
        ),
        floatingActionButton: IntrinsicHeight(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
            child: SizedBox(
              width: double.infinity,
              child: tradeButton(
                  onPressed: () {
                    exportImage(context);
                  },
                  title: AppLocalizations.of(context)!.save,
                  borderColor: setColor(light: lightPrimary, dark: darkPrimary),
                  buttonColor: setColor(light: lightPrimary, dark: darkPrimary),
                  textColor: setColor(light: lightFillBackground, dark: darkFillCTA),
                  padding: const EdgeInsets.all(15)),
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      ),
    );
  }
}
