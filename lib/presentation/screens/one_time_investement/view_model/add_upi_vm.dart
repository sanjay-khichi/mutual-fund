import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/digilocker_web_view.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/payment_initiate_response.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/payment_request_model.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/payment_status_callback_model.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/status_callback_response.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/vpa_list_response.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/model/vpa_validate_response.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/service/add_upi_sc.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/fp_payment_web_view.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';

class AddUpiVm extends ChangeNotifier {
  AddUpiSC addUpiSC = AddUpiSC();
  VpaListResponse vpaListResponse = VpaListResponse();
  VpaValidateResponse vpaValidateResponse = VpaValidateResponse();
  PaymentInitiateResponse paymentInitiateResponse = PaymentInitiateResponse();
  StatusCallBackResponse statusCallBackResponse = StatusCallBackResponse();
  bool showError = false;
  bool container1 = false;
  bool container2 = false;
  bool isListItemSelected = false;
  int selectedIndex = -1;
  bool isVpaValidatedLoader = false;
  bool isPaymentInitiateLoader = false;

  void showErrorBorder(bool value) {
    showError = value;
    notifyListeners();
  }
  Future<void> fetchVpaList() async {
    try {
      VpaListResponse response = await addUpiSC.getVpaList();
      if (response.status == true) {
        if (response.data!.isNotEmpty) {
          vpaListResponse = response;
          selectedIndex = -1;
          isListItemSelected = true;
        } else {
          VpaListResponse response = VpaListResponse(status: false, message: "No VPA found");
          vpaListResponse = response;
        }
      }
    } catch (e) {
      VpaListResponse response = VpaListResponse(status: false, message: e.toString());
      vpaListResponse = response;
    }
    notifyListeners();
  }

  Future<VpaValidateResponse> validateVpa(String value) async {
    try {
      isVpaValidatedLoader = true;
      notifyListeners();
      VpaValidateResponse response = await addUpiSC.validateVpaApi(requestData: {"vpa_address": value});
      vpaValidateResponse = response;
      isVpaValidatedLoader = false;
      if (response.status ?? false) {
        fetchVpaList();
      } else {
        debugPrint('enter else part');
      }
    } catch (e) {
      String errorMessage = "Unknown error";
      if (e is DioException) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
        debugPrint('e.response ${e.response}');
      }
      vpaValidateResponse = VpaValidateResponse(status: false, message: errorMessage);
      debugPrint('enter catch part $e');
      isVpaValidatedLoader = false;
    }
    notifyListeners();
    return vpaValidateResponse;
  }



  void updateContainer1(bool value) {
    container1 = value;
    if (value) {
      selectedIndex = -1;
      isListItemSelected = false;
      showError = false;
    }
    notifyListeners();
  }

  void updateListItem(bool value, int index) {
    isListItemSelected = value;
    selectedIndex = index;
    notifyListeners();
  }

  Future<PaymentInitiateResponse> paymentInitiate(
      {required String orderId, required String upiId, required String paymentRequestType}) async {
    try {
      isPaymentInitiateLoader = true;
      notifyListeners();
      PaymentInitiateResponse response = await addUpiSC.paymentInitiateApi(requestData: {
        "product": "mutual_fund",
        "order_id": orderId,
        "payment_request_type": paymentRequestType,
        "vpa": upiId
      });
      paymentInitiateResponse = response;
      isPaymentInitiateLoader = false;
    } catch (e) {
      paymentInitiateResponse = PaymentInitiateResponse(status: false, message: e.toString());
      isPaymentInitiateLoader = false;
    }
    notifyListeners();
    return paymentInitiateResponse;
  }

  Future<StatusCallBackResponse> statusCallbackApi({required String orderId}) async {
    try {
      StatusCallBackResponse response = await addUpiSC.statusCallBackApi(requestData: {"order_id": orderId});
      statusCallBackResponse = response;
    } catch (e) {
      statusCallBackResponse = StatusCallBackResponse(status: false, message: e.toString());
    }
    notifyListeners();
    return statusCallBackResponse;
  }




  Future<String> upiIntentDecodedUrl(String encodedUrl) async {
    debugPrint("upiUrl encoded: $encodedUrl");
    Codec<String, String> stringToBase64 = utf8.fuse(base64);
    String decodedValue = stringToBase64.decode(encodedUrl);
    debugPrint("upiUrl decoded: $decodedValue");
    return decodedValue;
  }


  //TODO need to implement in UI
  PaymentRequestModel _paymentUrl = PaymentRequestModel();
  PaymentRequestModel get getPaymentUrl => _paymentUrl;
  set setPaymentUrl(PaymentRequestModel val){
    _paymentUrl = val;
    notifyListeners();
  }

  Future<void> fetchPaymentRequest(String orderId,String bankId)async{

    try{
      isPaymentInitiateLoader = true;
      PaymentRequestModel response =  await addUpiSC.paymentRequest(orderId: orderId, bankId: bankId);
      setPaymentUrl = response;
      if(response.status !=true){
        commonSnackBar(response.message!);
      }else{
        CustomNavigation.push(FpPaymentView(url:response.data?.tokenUrl!,orderId: response.data?.paymentId!,));
      }
      isPaymentInitiateLoader = false;
    }on DioException catch(e){
      PaymentRequestModel response =  PaymentRequestModel(status: false,message: e.message);
      setPaymentUrl = response;
      isPaymentInitiateLoader = false;


    }

  }

  PaymentStatusCallBackModel _paymentStatus = PaymentStatusCallBackModel();
  PaymentStatusCallBackModel get getPaymentStatus => _paymentStatus;
  set setPaymentStatus(PaymentStatusCallBackModel val){
    _paymentStatus = val;
    notifyListeners();
  }

  Future<PaymentStatusCallBackModel> fetchPaymentStatusCallbackApi({required String orderId}) async {
    try {
      PaymentStatusCallBackModel response = await addUpiSC.paymentStatusCallBackApi(orderId: orderId);
      return response;
     // setPaymentStatus = response;
    } catch (e) {

      throw PaymentStatusCallBackModel(status: false, message: e.toString());
    }
  }
}
