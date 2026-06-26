import 'package:flutter/cupertino.dart';
import 'package:mf_flutter/presentation/common/error_model.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/redirected_to_dl_view.dart';
import 'package:mf_flutter/presentation/screens/bank_details/model/fetch_bank_details_response.dart';
import 'package:mf_flutter/presentation/screens/bank_details/model/verify_bank_response.dart';
import 'package:mf_flutter/presentation/screens/bank_details/service/add_bank_details_sc.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view/screens/failed_screen.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view/screens/review_bank_details.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view/screens/success_screen.dart';
import 'package:mf_flutter/presentation/utils/loader.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AddBankAccountVM extends ChangeNotifier {
  TextEditingController nameController = TextEditingController();
  TextEditingController accountNumberController = TextEditingController();
  TextEditingController ifscController = TextEditingController();
  AddBankDetailsSC addBankDetailsSC = AddBankDetailsSC();

  FetchBankDetailsResponse fetchBankDetailsResponse =
      FetchBankDetailsResponse();

  FetchBankDetailsResponse get getFetchBankDetailsResponse =>
      fetchBankDetailsResponse;
  set setFetchBankDetailsResponse(FetchBankDetailsResponse val) {
    fetchBankDetailsResponse = val;
    notifyListeners();
  }

  VerifyBankResponse verifyBankResponse = VerifyBankResponse();

  VerifyBankResponse get getVerifyBankResponse => verifyBankResponse;
  set setVerifyBankResponse(VerifyBankResponse val){
    verifyBankResponse = val;
    notifyListeners();
  }

  bool isOpenName = false;
  bool isOpenAccountNumber = false;
  bool isOpenIfsc = false;
  bool isErrorName = false;
  bool isErrorAccountNumber = false;
  bool isErrorIfsc = false;

  bool isNumeric(String str) {
    return RegExp(r'^[0-9]+$').hasMatch(str);
  }

  bool isValidIFSC(String ifsc) {
    return RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$').hasMatch(ifsc);
  }

  bool hasNoSpecialChars(String text) {
    return RegExp(r'^[a-zA-Z0-9\s]+$').hasMatch(text);
  }

  ErrorModel isValidationName() {
    if (isErrorName == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(nameController.text) || nameController.text.length > 35 || !hasNoSpecialChars(nameController.text)) {
      return ErrorModel(
          isError: true,
          message:validAccountHoldersName);
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }

  ErrorModel isValidationAccountNumber() {
    if (isErrorAccountNumber == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(accountNumberController.text) || accountNumberController.text.length < 11 || accountNumberController.text.length > 16) {
      return ErrorModel(
          isError: true,
          message: validAccountNumber);
    } else if (!isNumeric(accountNumberController.text)) {
      return ErrorModel(
          isError: true,
          message: validAccountNumber);
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }

  ErrorModel isValidationIFSC() {
    if (isErrorIfsc == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(ifscController.text)) {
      return ErrorModel(
          isError: true,
          message:validIFSC);
    } else if (!isValidIFSC(ifscController.text)) {
      return ErrorModel(
          isError: true,
          message:validIFSC);
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }

  void validateDetails(bool payViaUPI) {
    isErrorName = false;
    isErrorAccountNumber = false;
    isErrorIfsc = false;

    // Validate name
    if (nameController.text == "" || nameController.text.length > 35 || !hasNoSpecialChars(nameController.text)) {
      isErrorName = true;
    }

    // Validate account number
    if (accountNumberController.text == "" || accountNumberController.text.length < 11 || accountNumberController.text.length > 16) {
      isErrorAccountNumber = true;
    }

    // Validate IFSC code
    if (ifscController.text == "" || ifscController.text.length != 11 || !isValidIFSC(ifscController.text)) {
      isErrorIfsc = true;
    }

    // If no errors, proceed with adding bank
    if (!isErrorName && !isErrorAccountNumber && !isErrorIfsc) {
      addBank(ifscController.text,payViaUPI);
    }

    notifyListeners();
  }

  void clearController(){
    nameController.clear();
    accountNumberController.clear();
    ifscController.clear();
  }


  void addBank(String ifscCode,bool payViaUPI) async {
    try {
      showLoader();
      FetchBankDetailsResponse response =
          await addBankDetailsSC.getFetchBankDetails(ifscCode);
      if (response.status == true) {
        closeLoader();
        setFetchBankDetailsResponse = response;
        CustomNavigation.push(ReviewBankDetailScreen(accountHoldersName: nameController.text,accountNumber: accountNumberController.text,ifscCode: ifscController.text,payViaUPI: payViaUPI,)).then((value) => {
          clearController()
        });
      } else {
        commonSnackBar(validIFSC);
        closeLoader();
      }
    } on Exception {
      setFetchBankDetailsResponse = FetchBankDetailsResponse();
    }
    notifyListeners();
  }



  void verifyBank(String bankLogo,String? accountHoldersName, String? accountNumber, String? ifscCode, String? bankName, String? branchDetails,bool payViaUPI)async{
    try{
      Map<String, dynamic>data = {
        "account_holder_name":accountHoldersName,
        "account_number": accountNumber,
        "ifsc_code": ifscCode,
        "bank_name":bankName,
        "branch_details":branchDetails,
        "bank_logo":bankLogo
      };
      print(data);
      CustomNavigation.push(RedirectedToDlView(isKychCheck: true,title: verifyBankAccount,subTitle: verifyBankAccountSubTitle,isBankAccountCheck: 1,));
      VerifyBankResponse response = await addBankDetailsSC.getVerifyBankDetails(data);
      print(response);
      if (response.status == true) {
        setVerifyBankResponse = response;
        CustomNavigation.pop();
        CustomNavigation.push(SuccessScreen(bankLogo: response.data!.bankLogo!, bankName: response.data!.bankName!, bankAccountNumber: response.data!.accountNumber!,payViaUPI: payViaUPI,));
      } else {
        CustomNavigation.pop();
        CustomNavigation.push(FailedScreen(/*bankLogo: response.data!.bankLogo!, bankName: response.data!.bankName!, bankAccountNumber: response.data!.accountNumber!*/));
      }
    }on Exception {
      setVerifyBankResponse = VerifyBankResponse();
    }
    notifyListeners();
  }

}
