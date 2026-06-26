import 'package:flutter/cupertino.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/screens/bank_details/model/bank_list_response.dart';
import 'package:mf_flutter/presentation/screens/bank_details/service/bank_list_sc.dart';

class BankListVM extends ChangeNotifier{

  bool showError = false;
  BankListSC bankListSC = BankListSC();
  bool isPaymentInitiateLoader = false;
  BankListResponse bankListResponse = BankListResponse();

  BankListResponse get getBankListResponse => bankListResponse;
  set setBankListResponse(BankListResponse val){
    bankListResponse = val;
    notifyListeners();
  }

  String formatAccountNumber(String accountNumber) {
    // Remove any existing spaces
    accountNumber = accountNumber.replaceAll(' ', '');

    // Insert a space after every 4 characters
    String formatted = accountNumber.replaceAllMapped(RegExp(r".{1,4}"), (match) => "${match.group(0)} ");
    // Trim any trailing space
    return formatted.trim();
  }


  void showErrorBorder(bool val){
    showError = val;
    notifyListeners();
  }
  String selectedId = "";
  String get getSelectedId => selectedId;
   set setSelectedId(String val){
     selectedId = val;
     notifyListeners();
   }

  Future<void> getBankList()async{
    try{
      BankListResponse response = await bankListSC.getAllBankListApi();
      if(response.status == true){
        setBankListResponse = response;
      }
      else{
        commonSnackBar(response.message!);
      }
    }on Exception {
      setBankListResponse = BankListResponse();
    }
    notifyListeners();
  }

}