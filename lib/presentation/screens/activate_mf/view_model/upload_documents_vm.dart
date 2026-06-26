import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/model/digilocker_model.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/model/digilocker_response_model.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/model/esign_response_model.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/model/esign_response_status_model.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/service/activate_mf_sc.dart';
import 'package:dio/dio.dart' as dio_upload;
import 'package:http_parser/http_parser.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/kyc_submitted_page.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/mf_method_channel_vm.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';

class UploadDocumentVM extends ChangeNotifier {
  ActivateMfSC activateMfSC = ActivateMfSC();
  int isValidSelfie = 0;
  int get getIsValidSelfie => isValidSelfie;
  set setIsValidSelfie(int val) {
    isValidSelfie = val;
    notifyListeners();
  }

  int isValidSignature = 0;
  int get getIsValidSignature => isValidSignature;
  set setIsValidSignature(int val) {
    isValidSignature = val;
    notifyListeners();
  }

  Future<void> uploadSelfie(String path) async {
    String extensionName = path.split('.').last;
    String imageName = path.split('/').last;
    dio_upload.FormData formData;

    formData = dio_upload.FormData.fromMap({
      "screen_type": "photo",
      "component_id": "a0786c47-c4be-4de8-81f8-c837c7d509c0",
      "document": "photo_upload",
      "document_image": await MultipartFile.fromFile(
        path,
        filename: imageName,
        contentType: MediaType('image', extensionName),
      ),
    });

    var response = await activateMfSC.uploadSelfieSC(formData);
    if (response["status"] == true) {
      commonSnackBar(
        "Your selfie has been submitted successfully",
        showAction: false,
      );
      setIsValidSelfie = 1;
    } else {
      setIsValidSelfie = 2;
    }
  }

  Future<void> uploadSignature({
    required bool isMemory,
    String? path,
    Uint8List? memory,
  }) async {
    dio_upload.FormData formData;
    // if(isMemory == true){

    formData = dio_upload.FormData.fromMap({
      "screen_type": "signature",
      "component_id": "c2af2651-2ffc-4144-a5ee-cd8d3b9b7153",
      "document": "signature_upload",
      "document_image": MultipartFile.fromBytes(memory!.toList(),
          filename: "signature.png", contentType: MediaType('image', 'png')),
    });
    // }
    /*else{
      String extensionName = path!.split('.').last;

      String imageName = path.split('/').last;
      formData = dio_upload.FormData.fromMap({
        "screen_type": "signature",
        "component_id": "c2af2651-2ffc-4144-a5ee-cd8d3b9b7153",
        "document": "signature_upload",
        "document_image": await MultipartFile.fromFile(
          path,
          filename: imageName,
          contentType: MediaType('image', extensionName),
        ),
      });
    }*/

    var response = await activateMfSC.uploadSignatureSC(formData);
    if (response["status"] == true) {
      commonSnackBar(
        "Your signature has been submitted successfully",
        showAction: false,
      );
      setIsValidSignature = 1;
    } else {
      setIsValidSignature = 2;
    }
  }

  Future<void> digiLockerRoute(bool isFirstScreen) async {
    DigiLockerUrlModel response = await activateMfSC.digilockerUrlSC();
    if (isFirstScreen != true) {
      CustomNavigation.pop();
    }
    if (response.status == true) {

      MfMethodChannel().digiLockerNativeNavigation(isFirstScreen, response.data!.redirectUrl!);
      // CustomNavigation.push(DigiLockerView(url: response.data!.redirectUrl,));
    } else {
      commonSnackBar(response.message!);
    }
  }

  Future<void> digiLockerStatus({required String identityDocument}) async {
    DigilockerStatusResponseModel response = await activateMfSC.digilockerStatusSC(identityDocument: identityDocument);

    if (response.data?.status == "successful") {
      eSignRoute(kycRequestId: response.data!.kycRequestId!);
    } else {
      commonKycBack(key: ValueKey("back_key"), isLastScreen: true);
      commonSnackBar(response.data?.reason);
    }
  }

  Future<void> eSignStatus({required String esignId}) async {
    ESignStatusResponseModel response = await activateMfSC.eSignStatusSC(esign: esignId);

    if (response.data?.status == "successful") {
      //commonKycBack(key: ValueKey("back_key"),isLastScreen: true);
      CustomNavigation.push(KycSubmittedPage());
    } else {
      CustomNavigation.pop();
      commonSnackBar(response.message!);
    }
  }

  Future<void> eSignRoute({required String kycRequestId, bool isFirstScreen = false}) async {
    try {
      ESignUrlModel response = await activateMfSC.eSignUrlSC(kycRequestId: kycRequestId);

      if (response.status == true) {
        if (isFirstScreen != true) {
          CustomNavigation.pop();
        }
        MfMethodChannel().eSignNativeNavigation(isFirstScreen, response.data!.redirectUrl!);
      } else {
        commonSnackBar(response.message!);
      }
    } catch (e) {
      rethrow;
    }
  }
}
