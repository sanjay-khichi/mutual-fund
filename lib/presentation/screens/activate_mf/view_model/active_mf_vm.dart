import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/model/activate_mf_model.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/model/mf_flag_model.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/service/activate_mf_sc.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/service/mf_flag_sc.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/capture_selfie_view.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/views/kyc_check_view.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/country_list_model.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/country_update_model.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/service/country_birth_sc.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/mf_method_channel_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/native_medium_vm.dart';
import 'package:mf_flutter/presentation/screens/no_internet_connection/view/no_internet_connection_view.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';

class ActiveMfVm extends ChangeNotifier {
  int isAadhar = 0;
  int get getAadhar => isAadhar;
  set setAadhar(int val) {
    isAadhar = val;
    notifyListeners();
  }

  MfFlagSC mfFlagSC = MfFlagSC();

  MFFlagModel mFFlag = MFFlagModel();
  MFFlagModel get getMFFlag => mFFlag;
  set setMFFlag(MFFlagModel val) {
    mFFlag = val;
    notifyListeners();
  }

  Future<void> fetchKycFlag() async {
    try {
      MFFlagModel response = await mfFlagSC.mfFlagSC();
      if (response.status == true) {
        /*print("---------fetchKycFlag----------");
        print(jsonEncode(response.data));*/
        setMFFlag = response;
      }
    } catch (e) {
      MFFlagModel response = MFFlagModel(status: false, message: e.toString());
      setMFFlag = response;
    }
  }

  ActivateMfSC activateMfSC = ActivateMfSC();
  ActivateMfModel activateMf = ActivateMfModel();
  ActivateMfModel get getActivateMf => activateMf;

  ActivateMfModel value = ActivateMfModel();
  ActivateMfModel get getValue => value;
  set setValue(ActivateMfModel val) {
    value = val;
    notifyListeners();
  }

  Future<void> fetchActivationStatus() async {
    try {
        setValue = await activateMfSC.activateMfSC();
      print("=======setValue=====");
      print(getValue.errorStatus?.errorCode);
      print(jsonEncode(getValue.data?.kycCheckResponse!.reason));
     // Future.delayed(
        //Duration(seconds: 15), () {
          fetchKycFlag();
          if (getValue.status == true) {
            if (getValue.data?.kycCheckResponse?.status == true) {
              kycStatusBottomSheet("verified");
             // kycStatusBottomSheet("underprocess");
            }
            else if (getValue.data!.mfFlags!.mfComponentFlags!.every((element) => element.status == true)){
              kycStatusBottomSheet("verified");
            }
            else {
              //deactivated
              if (getValue.data?.kycCheckResponse?.reason == "deactivated") {
                kycStatusBottomSheet("deactivated");
              } else if (getValue.data?.kycCheckResponse?.reason == "underprocess") {
                kycStatusBottomSheet("underprocess");
              } else if (getValue.data?.kycCheckResponse?.reason == "onhold") {
                activateMFStatusBottomSheet("onhold");
              } else if (getValue.data?.kycCheckResponse?.reason == "unknown") {
                activateMFStatusBottomSheet("unknown");
              } else if (getValue.data?.kycCheckResponse?.reason == "rejected") {
                activateMFStatusBottomSheet("rejected");
              } else if (getValue.data?.kycCheckResponse?.reason == "legacy") {
                activateMFStatusBottomSheet("legacy");
              } else if (getValue.data?.kycCheckResponse?.reason == "unavailable") {
                activateMFStatusBottomSheet("unavailable");
              } else {
                CustomNavigation.push(const CaptureSelfieView());
              }
            }
          } else {
            if (getValue.errorStatus?.errorCode == "10131") {
              MfMethodChannel().countryNativeNavigation();
            } else {
              print("------error------");
              commonSnackBar(getValue.message!);
            }
          }
       // },
     // );
    } catch (e) {
      //return ActivateMfModel(status: false);
    }
  }

    CheckKycProgress kycStatus() {
      bool checkAnyFalse;
      bool checkEveryTrue;
      bool checkKycTrue;

      if (getMFFlag.data != null) {
        //|| getMFFlag.data!.mfFlags!.mfComponentFlags!.where((element) => element.component !="related_party").isEmpty
        if (getMFFlag.data!.mfFlags!.mfComponentFlags!.isEmpty ||
            getMFFlag.data!.mfFlags!.mfComponentFlags!
                .where((element) => element.component != "related_party")
                .isEmpty) {
          return CheckKycProgress.showBanner;
        } else {
          checkAnyFalse = getMFFlag.data!.mfFlags!.mfComponentFlags!
              .where((element) => element.component != "kyc_check")
              .any((element) => element.status == false);
          checkKycTrue = getMFFlag.data!.mfFlags!.mfComponentFlags!
              .where((element) => element.component == "kyc_check")
              .any((element) => element.status == true);
          checkEveryTrue = getMFFlag.data!.mfFlags!.mfComponentFlags!
              .where((element) => element.component != "related_party")
              .every((element) => element.status == true);

          if (checkEveryTrue == true) {
            if (getMFFlag.data!.mfFlags!.mfComponentFlags!.any((element) =>
                element.component == "related_party" && element.status != true && element.reason == null)) {
              return CheckKycProgress.addNominee;
            }
            return CheckKycProgress.noBanner;
          } else if (checkKycTrue == true && checkAnyFalse == true) {
            return CheckKycProgress.accountCreationInProgress;
          } else if (checkKycTrue == false) {
            return CheckKycProgress.actionMapping;
          } else {
            return CheckKycProgress.showBanner;
          }
        }
      } else {
        return CheckKycProgress.showBanner;
      }
    }

  CountryBirthSC countryBirthSC = CountryBirthSC();

  CountryListModel countryList = CountryListModel();
  CountryListModel get getCountryList => countryList;
  CountryListModel filterCountryList = CountryListModel();
  CountryListModel get getFilterCountryList => filterCountryList;

  set setCountryList(CountryListModel val) {
    countryList = val;
    filterCountryList = val;
    notifyListeners();
  }

  void filterResult(String val) {
    if (val.isEmpty) {
      fetchCountryBirth();
      filterCountryList.data = getCountryList.data;
      notifyListeners();
    } else {
      dynamic tempList = getCountryList.data;
      filterCountryList.data = tempList
          .where((element) =>
              element.name != null && element.name.toString().toLowerCase().contains(val.toLowerCase()))
          .toList();
      notifyListeners();
    }
  }

  Future<void> fetchCountryBirth() async {
    try {
      setCountryList = await countryBirthSC.countryBirthSC();
    } catch (e) {
      setCountryList = CountryListModel(status: false);
      rethrow;
    }
  }

  CountryUpdateResponseModel countryUpdateResponse = CountryUpdateResponseModel();

  Future<void> updateCountryBirth(String country) async {
    try {
      CountryUpdateResponseModel response = await countryBirthSC.updateCountryBirthSC(country);
      if (response.status == true) {
        fetchKycFlag();
        commonKycBack(key: ValueKey("back_key"), isLastScreen: true);
      } else {
        commonSnackBar(response.message!.replaceAll("[", "").replaceAll("]", ""));
      }
    } catch (e) {
      rethrow;
    }
  }

// Test Cases
  void getMfBanner() {
    mFFlag.data?.mfFlags?.mfComponentFlags?.clear();
    notifyListeners();
    notifyListeners();
    //fetchKycFlag();
  }

  void getNomineeBanner() {
    mFFlag.data!.mfFlags!.mfComponentFlags!
        .where((element) => element.component != "related_party")
        .every((element) => element.status = true);
    mFFlag.data!.mfFlags!.mfComponentFlags!
        .where((element) => element.component == "related_party")
        .first
        .status = false;
    mFFlag.data!.mfFlags!.mfComponentFlags!
        .where((element) => element.component == "related_party")
        .first
        .reason = null;
    notifyListeners();
  }

  void getAccountCreationInProgress() {
    mFFlag.data!.mfFlags!.mfComponentFlags!
        .where((element) => element.component != "kyc_check")
        .any((element) => element.status = false);
    mFFlag.data!.mfFlags!.mfComponentFlags!
        .where((element) => element.component == "kyc_check")
        .any((element) => element.status = true);
    notifyListeners();
  }

  void getActionReasonMapping() {
    mFFlag.data!.mfFlags!.mfComponentFlags!
        .where((element) => element.component == "kyc_check")
        .any((element) => element.status == false);
    notifyListeners();
    fetchKycFlag();
  }

  void getActionReasonMappingAccountCreationInProgress() {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.mfComponentFlags!
        .where((element) => element.component == "kyc_check")
        .first
        .reason = "underprocess";
    notifyListeners();
    fetchKycFlag();
  }

  void getActionReasonMappingDeactivated() {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.mfComponentFlags!
        .where((element) => element.component == "kyc_check")
        .first
        .reason = "deactivated";
    notifyListeners();
    fetchKycFlag();
  }

  void getActionReasonMappingKYCStatusNull() {
    getActionReasonMapping();
    notifyListeners();
    mFFlag.data!.mfFlags!.kycRequest?.status = null;
    notifyListeners();
    mFFlag.data!.mfFlags!.fpKycFlags!.first.status = "true";
    notifyListeners();
    mFFlag.data!.mfFlags!.fpKycFlags!.last.status = "false";
    notifyListeners();
    fetchKycFlag();
  }

  void getActionReasonMappingKYCStatusNotNullOnHold(tester) async {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.kycRequest?.status = null;
    notifyListeners();
    var mfComponentFlags =
        mFFlag.data!.mfFlags!.mfComponentFlags!.where((element) => element.component == "kyc_check").first;
    mfComponentFlags.reason = "onhold";
    notifyListeners();
  }

  void getActionReasonMappingKYCStatusNotNullLegacy(tester) async {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.kycRequest?.status = null;
    notifyListeners();
    var mfComponentFlags =
        mFFlag.data!.mfFlags!.mfComponentFlags!.where((element) => element.component == "kyc_check").first;
    mfComponentFlags.reason = "legacy";
    notifyListeners();
  }

  void getActionReasonMappingKYCStatusNotNullUnknown(tester) async {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.kycRequest?.status = null;
    notifyListeners();
    var mfComponentFlags =
        mFFlag.data!.mfFlags!.mfComponentFlags!.where((element) => element.component == "kyc_check").first;
    mfComponentFlags.reason = "unknown";
    notifyListeners();
  }

  void getActionReasonMappingKYCStatusNotNullRejected(tester) async {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.kycRequest?.status = null;
    notifyListeners();
    var mfComponentFlags =
        mFFlag.data!.mfFlags!.mfComponentFlags!.where((element) => element.component == "kyc_check").first;
    mfComponentFlags.reason = "rejected";
    notifyListeners();
  }

  void getActionReasonMappingKYCStatusNotNull(tester) async {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.kycRequest?.status = null;
    notifyListeners();
    var mfComponentFlags =
        mFFlag.data!.mfFlags!.mfComponentFlags!.where((element) => element.component == "kyc_check").first;
    mfComponentFlags.reason = "f";
    notifyListeners();
  }

  void getActionReasonMappingKYCStatusNotNullESignRequired(tester) async {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.kycRequest?.status = "esign_required";
    notifyListeners();
  }

  void getActionReasonMappingKYCStatusNotNullPending(tester) async {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.kycRequest?.status = "pending";
    notifyListeners();
  }

  void getActionReasonMappingKYCStatusNotNullExpired(tester) async {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.kycRequest?.status = "expired";
    notifyListeners();
  }

  void getActionReasonMappingKYCStatusNotNullSubmitted(tester) async {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.kycRequest?.status = "submitted";
    notifyListeners();
  }

  void getActionReasonMappingKYCStatusNotNullSuccessful(tester) async {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.kycRequest?.status = "successful";
    notifyListeners();
  }

  void getActionReasonMappingKYCStatusNotNullReject(tester) async {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.kycRequest?.status = "rejected";
    notifyListeners();
  }

  void getActionReasonMappingKYCStatusNotNullKycRejected(tester) async {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.kycRequest?.status = "kyc_rejected";
    notifyListeners();
  }

  void getActionReasonMappingKYCStatusNotNullKycOnhold(tester) async {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.kycRequest?.status = "kyc_onhold";
    notifyListeners();
  }

  void getActionReasonMappingKYCStatusNotNullKycUnknown(tester) async {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.kycRequest?.status = "kyc_unknown";
    notifyListeners();
  }

  void getActionReasonMappingKYCStatusNotNullKycDeactivated(tester) async {
    getActionReasonMapping();
    mFFlag.data!.mfFlags!.kycRequest?.status = "kyc_deactivated";
    notifyListeners();
  }

  void getActivateStatusUnderProcess() {
    //underprocess
    value.status = true;
    notifyListeners();
    value.data?.kycCheckResponse?.status = true;
    notifyListeners();
  }

  void getActivateStatusUnderDeactivated() {
    //underprocess
    value.status = true;
    notifyListeners();
    value.data?.kycCheckResponse?.status = false;
    value.data?.kycCheckResponse?.reason = "deactivated";
    notifyListeners();
  }

  void getActivateStatusUnderOnHold() {
    //underprocess
    value.status = true;
    notifyListeners();
    value.data?.kycCheckResponse?.status = false;
    value.data?.kycCheckResponse?.reason = "onhold";
    notifyListeners();
  }

  void getActivateStatusUnderRejected() {
    print("=======getActivateStatusUnderRejected=====");
    //underprocess
    value.status = true;
    notifyListeners();
    value.data?.kycCheckResponse?.status = false;
    value.data?.kycCheckResponse?.reason = "rejected";
    notifyListeners();
  }

  void getActivateStatusUnderUnknown() {
    //underprocess
    value.status = true;
    notifyListeners();
    value.data?.kycCheckResponse?.status = false;
    value.data?.kycCheckResponse?.reason = "unknown";
    notifyListeners();
  }

  void getActivateStatusUnderLegacy() {
    //underprocess
    value.status = true;
    notifyListeners();
    value.data?.kycCheckResponse?.status = false;
    value.data?.kycCheckResponse?.reason = "legacy";
    notifyListeners();
  }

  void getActivateCountryBirth() {
    //underprocess

    value.status = false;
    notifyListeners();
    value.errorStatus?.errorCode = "10098";
    notifyListeners();
  }
}

enum CheckKycProgress {
  kycUnknown,
  showBanner,
  noBanner,
  accountCreationInProgress,
  actionMapping,
  addNominee
}
