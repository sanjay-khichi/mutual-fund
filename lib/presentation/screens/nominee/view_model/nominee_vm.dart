import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mf_flutter/presentation/common/error_model.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view/screens/confirm_otp_page.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view_model/confirm_otp_vm.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/add_nominee_body.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/nominee_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/pre_filled_nominee_model.dart';
import 'package:mf_flutter/presentation/screens/nominee/model/relation_list_response.dart';
import 'package:mf_flutter/presentation/screens/nominee/service/nominee_get_sc.dart';
import 'package:mf_flutter/presentation/screens/nominee/views/screens/guardian_one.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/one_time_investment_page.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';

import '../../../common/snackbar/snackbar.dart';
import '../model/create_otp_nominee_resp.dart';
import '../views/screens/add_edit_nominee_three.dart';
import '../views/screens/nominee_list.dart';

enum AddUpdateEnum { add, update }

// enum OTPPageEnum { oneTimeNominee, onBoard, optOut, oneTimeDirect }

class NomineeListVM extends ChangeNotifier {
  bool isNomineeInvested = false;
  final addUpdateStatus = AddUpdateEnum.add;

  NomineeListModel nomineeMemberResp = NomineeListModel();
  PrefilledNominee prefilledNomineeResp = PrefilledNominee();

  NomineeListModel get getNomineeRelationMember => nomineeMemberResp;

  AddGetNomineeResponse addGetNomineeResponse = AddGetNomineeResponse();
  List<NomineeDetails> newNomineeDetailsList = [];
  List<NomineeDetails> baseNomineeDetailsList = [];
  List<String> disabledRelationId = [];
  bool isLoading = false;

  NomineeSC nomineeSC = NomineeSC();

  //add
  NomineeItemBody nomineeItemBody = NomineeItemBody();
  Nominees nomineeItem = Nominees();

  //one
  String selectedNomineeId = "";
  String selectedRelation = "";

  //two
  String selectedNomineeIdTwo = "";
  String selectedRelationTwo = "";

  //three
  String selectedNomineeIdThree = "";
  String selectedRelationThree = "";

  //one
  TextEditingController dobTextController = TextEditingController();
  TextEditingController nomineeNameController = TextEditingController();
  TextEditingController perControllerOne = TextEditingController(text: '100');

  //two
  TextEditingController dobTextTwoController = TextEditingController();
  TextEditingController nomineeNameTwoController = TextEditingController();
  TextEditingController perControllerTwo = TextEditingController();

  //three
  TextEditingController dobTextThreeController = TextEditingController();
  TextEditingController nomineeNameThreeController = TextEditingController();
  TextEditingController perControllerThree = TextEditingController();

  //one
  bool isErrorNominee = false;
  bool isErrorPer = false;
  bool isErrorDob = false;
  bool isErrorGuardian = false;
  bool isOpen = false;
  bool isOpenPer = false;
  bool isOpenDob = false;
  bool isFromEdit = false;
  bool isErrorRel = false;
  String dateForBackend = "";
  DateTime tempDate = DateTime.now();
  bool isErrorTotalAllocation = false;

  //two
  bool isErrorTwoNominee = false;
  bool isErrorTwoPer = false;
  bool isErrorTwoDob = false;
  bool isErrorGuardianTwo = false;
  bool isOpenTwo = false;
  bool isOpenPerTwo = false;
  bool isOpenDobTwo = false;
  bool isFromEditTwo = false;
  bool isErrorRelTwo = false;
  String dateForBackendTwo = "";
  DateTime tempDateTwo = DateTime.now();
  bool isErrorAllocationTwo = false;

  //three
  bool isErrorThreeNominee = false;
  bool isErrorThreePer = false;
  bool isErrorThreeDob = false;
  bool isErrorGuardianThree = false;
  bool isOpenThree = false;
  bool isOpenPerThree = false;
  bool isOpenDobThree = false;
  bool isFromEditThree = false;
  bool isErrorRelThree = false;
  String dateForBackendThree = "";
  DateTime tempDateThree = DateTime.now();
  bool isErrorAllocationThree = false;

  //relations
  int? selectedNominee;
  bool isExpandNominee = false;

  //relations two
  int? selectedNomineeTwo;
  bool isExpandNomineeTwo = false;

  //relations three
  int? selectedNomineeThree;
  bool isExpandNomineeThree = false;

  //guardian
  TextEditingController guardianNameControllerOne = TextEditingController();
  TextEditingController guardianPanControllerOne = TextEditingController();
  bool isOpenGuardianOne = false;
  bool isOpenPanGuardianOne = false;
  bool isErrorGuardianOne = false;
  bool isErrorPanGuardianOne = false;
  bool isExpandGuardianOne = false;
  bool isErrorRelGuardOne = false;
  int? selectedGuardianOne;

  String selectedRelGuardIdOne = "";
  String selectedRelGuardOne = "";
  String dateForBackendGuardianOne = "";
  DateTime tempDateGuardian = DateTime.now();

  bool isGuardianAddedOne = false;
  bool isGuardianAddedTwo = false;
  bool isGuardianAddedThree = false;

  List<TextEditingController> allocationPerControllers = [];
  int totalAllocation = 0;
  List<RelationshipList> updatedList = [];
  List<RelationshipList> selectedRelationList = [];
  bool isNomineeSkipped = false;

  set setNomineeRelationMember(NomineeListModel val) {
    nomineeMemberResp = val;
    updatedList = List.from(getNomineeRelationMember.data ?? []);
  }

  set setPreFilledNominee(PrefilledNominee val) {
    prefilledNomineeResp = val;
  }

  bool isFolioAssigned = false;

  Future getNominee(String mfId) async {
    try {
      AddGetNomineeResponse response = await nomineeSC.getNomineeListSC(mfId); //pass_mf_id
      if (response.status ?? false) {
        addGetNomineeResponse = response;
        newNomineeDetailsList = addGetNomineeResponse.data?.nomineeDetailsList ?? [];
        isFolioAssigned = addGetNomineeResponse.data?.mfId != null ? true : false;
        print("=====Check Nominee====");
        print(addGetNomineeResponse.data!.nomineeInvested!.reason);
        if (addGetNomineeResponse.data!.nomineeInvested!.nomineeAdded == true) {
          print("=====Check Nominee yes====");
          print(addGetNomineeResponse.data!.nomineeInvested!.reason);
          isNomineeInvested = true; // show invest cta if true
          notifyListeners();
        } else if (addGetNomineeResponse.data!.nomineeInvested!.nomineeAdded == false) {
          if (addGetNomineeResponse.data!.nomineeInvested!.reason == "opted out") {
            print("=====opted Nominee====");
            print(addGetNomineeResponse.data!.nomineeInvested!.reason);
            isNomineeInvested = true; // show invest cta if true
            print("isNomineeInvested");
            print(isNomineeInvested);
            notifyListeners();
          } else {
            print("=====False Nominee====");
            print(addGetNomineeResponse.data!.nomineeInvested!.reason);
            isNomineeInvested = false; // show invest cta if true
            notifyListeners();
          }
        }
        /*if (addGetNomineeResponse.data!.nomineeInvested!.reason.toString().trim() == "opted out" ||
            (addGetNomineeResponse.data!.nomineeInvested!.nomineeAdded! &&
                addGetNomineeResponse.data!.nomineeInvested!.reason == "")) {
          print(" print(addGetNomineeResponse.data!.nomineeInvested!.reason);");
          print(addGetNomineeResponse.data!.nomineeInvested!.reason);
          isNomineeInvested = true; // show invest cta if true
          notifyListeners();
        } else {
          isNomineeInvested = false; // show add nominee cta if false
          notifyListeners();
        }*/

        //notifyListeners();
      } else {
        addGetNomineeResponse = AddGetNomineeResponse(status: false, message: response.message);
        // commonSnackBar(response.message!);
      }
    } catch (e) {
      String errorMessage = "Unknown error";
      if (e is DioException) {
        errorMessage = e.response?.data['message'] ?? errorMessage;
        debugPrint('e.response ${e.response}');
      }
      addGetNomineeResponse = AddGetNomineeResponse(status: false, message: errorMessage);
    }
  }

  //api calls
  Future<void> fetchRelationsList() async {
    NomineeListModel response = await nomineeSC.relationsListGetSC();
    if (response.status ?? false) {
      setNomineeRelationMember = response;
      isLoading = false;
      notifyListeners();
    } else {
      commonSnackBar(somethingWentWrong);
    }
  }

  Future<void> preFilledNominee() async {
    PrefilledNominee response = await nomineeSC.preFilledNomineeGetSC();
    if (response.status ?? false) {
      setPreFilledNominee = response;
      notifyListeners();
    }
  }

  Future<void> optOut() async {
    CreateOtpNomineeResp response = await nomineeSC.createOTPSC();
    if (response.status ?? false) {
      CustomNavigation.push(ConfirmOTPPage(
          index: 0,
          requestId: response.data?.requestId,
          pageEnum: OTPPageEnum.optOut,
          mobileNo: response.data?.mobileNumber));
    } else {
      commonSnackBar(
        response.message ?? somethingWentWrong,
        showAction: false,
      );
    }
  }

  OTPPageEnum? _currentFlow;

  OTPPageEnum? get currentFlow => _currentFlow;

  set currentFlowSet(OTPPageEnum isFrom) {
    _currentFlow = isFrom;
  }

  Future<void> addNominee() async {
    NomineeItemBody items = NomineeItemBody();
    items.nominees?.clear();
    List<Nominees> nominees = [];
    for (int i = 0; i < newNomineeDetailsList.length; i++) {
      Nominees nomineeItem = Nominees();
      nomineeItem.name = newNomineeDetailsList[i].name;
      nomineeItem.action = "add";
      nomineeItem.dateOfBirth = newNomineeDetailsList[i].dateOfBirth;
      nomineeItem.relationship = newNomineeDetailsList[i].relationship;
      nomineeItem.relationshipId = newNomineeDetailsList[i].relationshipId;
      nomineeItem.allocationPercentage = int.parse(allocationPerControllers[i].text);
      if (isGuardianAddedOne || isGuardianAddedTwo || isGuardianAddedThree) {
        nomineeItem.guardianName = newNomineeDetailsList[i].guardianName;
        nomineeItem.guardianRelation = newNomineeDetailsList[i].guardianRelationship;
        nomineeItem.guardianRelationshipId = newNomineeDetailsList[i].guardianRelationshipId;
        nomineeItem.guardianPan = newNomineeDetailsList[i].guardianPan;
      }
      nominees.add(nomineeItem);
    }

    items.requestId = "";
    items.nominees = nominees;

    CreateOtpNomineeResp response = await nomineeSC.createOTPSC();
    if (response.status ?? false) {
      CustomNavigation.push(ConfirmOTPPage(
          index: 0,
          nomineeItemBody: items,
          requestId: response.data?.requestId,
          pageEnum: currentFlow,
          mobileNo: response.data?.mobileNumber));
    } else {
      commonSnackBar(
        response.message ?? "Something went wrong.",
        showAction: false,
      );
    }
    isGuardianAddedOne = false;
  }

  //UI update functions
  void uiForEdit(AddUpdateEnum action, int indexNominee, List<NomineeDetails> list) {
    if (action == AddUpdateEnum.update && indexNominee != -1) {
      if (indexNominee == 0) {
        isFromEdit = true;
        nomineeNameController.text = list[indexNominee].name ?? "";
        dobTextController.text = list[indexNominee].dateOfBirth ?? "";
        perControllerOne.text = list[indexNominee].allocationPercentage.toString();
        int index = updatedList.indexWhere((item) => item.name == (list[indexNominee].relationship ?? ""));
        selectedNominee = index;
        dateForBackend = list[indexNominee].dateOfBirth ?? "";
      } else if (indexNominee == 1) {
        isFromEditTwo = true;
        nomineeNameTwoController.text = list[indexNominee].name ?? "";
        dobTextTwoController.text = list[indexNominee].dateOfBirth ?? "";
        perControllerTwo.text = list[indexNominee].allocationPercentage.toString();
        int index = updatedList.indexWhere((item) => item.name == (list[indexNominee].relationship ?? ""));
        selectedNomineeTwo = index;
        dateForBackendTwo = list[indexNominee].dateOfBirth ?? "";
      } else if (indexNominee == 2) {
        isFromEditThree = true;
        nomineeNameThreeController.text = list[indexNominee].name ?? "";
        dobTextThreeController.text = list[indexNominee].dateOfBirth ?? "";
        perControllerThree.text = list[indexNominee].allocationPercentage.toString();
        int index = updatedList.indexWhere((item) => item.name == (list[indexNominee].relationship ?? ""));
        selectedNomineeThree = index;
        dateForBackendThree = list[indexNominee].dateOfBirth ?? "";
      }
    }
  }

  bool addFirstNominee(AddUpdateEnum action, BuildContext context, NomineeUpdateCallback onUpdate,
      bool fromAdd, List<RelationshipList> relationList) {
    if (selectedNominee == -1 || selectedNominee == null) {
      isErrorRel = true;
      return false;
    } else if (nomineeNameController.text == "") {
      isErrorNominee = true;
      return false;
    } else if (dobTextController.text == "") {
      isErrorDob = true;
      return false;
    } else if (baseNomineeDetailsList.length > 1 && perControllerOne.text == '') {
      isErrorPer = true;
      return false;
    } else if (baseNomineeDetailsList.length > 1 && perControllerOne.text == '0') {
      isErrorPer = true;
      return false;
    } else if (isGuardianAddedOne == false && isUnder18(DateTime.parse(dateForBackend))) {
      isErrorGuardian = true;
      CustomNavigation.push(GuardianScreenOne(
          action: AddUpdateEnum.add,
          indexNominee: 0,
          indexRelation: selectedNominee ?? 0,
          relationList: getNomineeRelationMember.data ?? [],
          nomineeDetailsList: baseNomineeDetailsList,
          onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
            baseNomineeDetailsList = updatedNomineeDetailsList ?? baseNomineeDetailsList;
          }));
      return false;
    }

    NomineeDetails nomineeDetails = NomineeDetails();
    nomineeDetails.name = nomineeNameController.text;
    nomineeDetails.dateOfBirth = dateForBackend;
    nomineeDetails.relationshipId = selectedNomineeId;
    nomineeDetails.relationship = selectedRelation;
    nomineeDetails.id = nomineeDetails.id ?? "";
    nomineeDetails.allocationPercentage = int.tryParse(perControllerOne.text);

    if (isGuardianAddedOne) {
      nomineeDetails.guardianName = guardianNameControllerOne.text;
      nomineeDetails.guardianRelationship = selectedRelGuardOne;
      nomineeDetails.guardianRelationshipId = selectedRelGuardIdOne;
      nomineeDetails.guardianPan = guardianPanControllerOne.text;
    }

    //relation manage
    if (selectedNominee! >= 0 && selectedNominee! < updatedList.length) {
      if (selectedRelationList.isEmpty) {
        selectedRelationList.add(updatedList[selectedNominee!]);
        updatedList[selectedNominee!].isDisabled = true;
      } else {
        int previousSelectedIndex = updatedList.indexWhere((item) => item.id == selectedRelationList[0].id);
        if (previousSelectedIndex != -1) {
          updatedList[previousSelectedIndex].isDisabled = false;
        }
        selectedRelationList[0] = updatedList[selectedNominee!];
        updatedList[selectedNominee!].isDisabled = true;
      }
      RelationshipList selectedNomineeItem = updatedList.removeAt(selectedNominee!);
      updatedList.add(selectedNomineeItem);
    }

    if (action == AddUpdateEnum.update || getListLength() >= 1) {
      nomineeDetails.id = newNomineeDetailsList[0].id ?? "";
      newNomineeDetailsList[0] = nomineeDetails;
      allocationPerControllers[0].text = perControllerOne.text;
    } else {
      nomineeDetails.action = "add";
      nomineeDetails.isAdded = true;
      if (!newNomineeDetailsList.contains(nomineeDetails)) {
        perControllerOne.text = '100';
        allocationPerControllers.add(perControllerOne);
        newNomineeDetailsList.add(nomineeDetails);
      }
      guardianNameControllerOne.text = "";
      selectedRelGuardOne = "";
      selectedGuardianOne = -1;
      selectedRelGuardIdOne = "";
      guardianPanControllerOne.text = "";
    }

    //onUpdate(newNomineeDetailsList);
    if (fromAdd) {
      return true;
    } else {
      if (action == AddUpdateEnum.update) {
        CustomNavigation.pushNamed(NomineeListScreen(relationList));
      } else {
        CustomNavigation.push(NomineeListScreen(relationList));
      }
    }
    return false;
  }

  bool addSecondNominee(AddUpdateEnum action, BuildContext context, NomineeUpdateCallback onUpdate,
      bool fromAdd, List<RelationshipList> relationList) {
    FocusScope.of(context).unfocus();
    if (selectedNomineeTwo == -1 || selectedNomineeTwo == null) {
      isErrorRelTwo = true;
      return false;
    } else if (nomineeNameTwoController.text == "") {
      isErrorTwoNominee = true;
      return false;
    } else if (dobTextTwoController.text == "") {
      isErrorTwoDob = true;
      return false;
    } else if (perControllerTwo.text == "") {
      isErrorTwoPer = true;
      return false;
    } else if (perControllerTwo.text == "0") {
      isErrorTwoPer = true;
      return false;
    } else if (isGuardianAddedTwo == false && isUnder18(DateTime.parse(dateForBackendTwo))) {
      isErrorGuardianTwo = true;
      CustomNavigation.push(GuardianScreenOne(
          action: AddUpdateEnum.add,
          indexNominee: 1,
          indexRelation: selectedNomineeTwo ?? 0,
          relationList: getNomineeRelationMember.data ?? [],
          nomineeDetailsList: baseNomineeDetailsList,
          onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
            baseNomineeDetailsList = updatedNomineeDetailsList ?? baseNomineeDetailsList;
          }));
      return false;
    }

    NomineeDetails nomineeDetails = NomineeDetails();
    nomineeDetails.name = nomineeNameTwoController.text;
    nomineeDetails.dateOfBirth = dateForBackendTwo;
    nomineeDetails.relationshipId = selectedNomineeIdTwo;
    nomineeDetails.relationship = selectedRelationTwo;
    nomineeDetails.id = nomineeDetails.id ?? "";
    nomineeDetails.allocationPercentage = int.parse(perControllerTwo.text);

    if (isGuardianAddedTwo) {
      nomineeDetails.guardianName = guardianNameControllerOne.text;
      nomineeDetails.guardianRelationship = selectedRelGuardOne;
      nomineeDetails.guardianRelationshipId = selectedRelGuardIdOne;
      nomineeDetails.guardianPan = guardianPanControllerOne.text;
    }

    if (selectedNomineeTwo! >= 0 && selectedNomineeTwo! < updatedList.length) {
      if (selectedRelationList.length == 1) {
        selectedRelationList.add(updatedList[selectedNomineeTwo!]);
        updatedList[selectedNomineeTwo!].isDisabled = true;
      } else {
        int previousSelectedIndex = updatedList.indexWhere((item) => item.id == selectedRelationList[1].id);
        if (previousSelectedIndex != -1) {
          updatedList[previousSelectedIndex].isDisabled = false;
        }
        selectedRelationList[1] = updatedList[selectedNomineeTwo!];
        updatedList[selectedNomineeTwo!].isDisabled = true;
      }
      RelationshipList selectedNomineeItem = updatedList.removeAt(selectedNomineeTwo!);
      updatedList.add(selectedNomineeItem);
    }

    if (action == AddUpdateEnum.update || newNomineeDetailsList.length >= 2) {
      nomineeDetails.id = newNomineeDetailsList[1].id ?? "";
      newNomineeDetailsList[1] = nomineeDetails;
      allocationPerControllers[1].text = perControllerTwo.text;
    } else {
      nomineeDetails.action = "add";
      nomineeDetails.isAdded = true;
      if (!newNomineeDetailsList.contains(nomineeDetails)) {
        if (allocationPerControllers.length == 2) {
          allocationPerControllers[1].text = perControllerTwo.text;
        } else {
          TextEditingController newController = TextEditingController();
          newController.text = perControllerTwo.text;
          allocationPerControllers.add(newController);
        }
        newNomineeDetailsList.add(nomineeDetails);
      }
    }
    //onUpdate(newNomineeDetailsList);
    guardianNameControllerOne.text = "";
    selectedRelGuardOne = "";
    selectedGuardianOne = -1;
    selectedRelGuardIdOne = "";
    guardianPanControllerOne.text = "";

    if (fromAdd) {
      CustomNavigation.pushNamed(
        AddUpdateNomineeScreenThree(
          action: AddUpdateEnum.add,
          list: newNomineeDetailsList,
          relationList: relationList,
          onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
            baseNomineeDetailsList = updatedNomineeDetailsList ?? baseNomineeDetailsList;
          },
        ),
      );
    } else {
      if (action == AddUpdateEnum.update) {
        CustomNavigation.pushNamed(NomineeListScreen(relationList));
      } else {
        CustomNavigation.push(NomineeListScreen(relationList));
      }
    }
    return false;
  }

  bool addThirdNominee(AddUpdateEnum action, BuildContext context, NomineeUpdateCallback onUpdate,
      List<RelationshipList> relationList) {
    FocusScope.of(context).unfocus();
    if (selectedNomineeThree == -1 || selectedNomineeThree == null) {
      isErrorRelThree = true;
      return false;
    } else if (nomineeNameThreeController.text == "") {
      isErrorThreeNominee = true;
      return false;
    } else if (dobTextThreeController.text == "") {
      isErrorThreeDob = true;
      return false;
    } else if (perControllerThree.text == "") {
      isErrorThreePer = true;
      return false;
    } else if (perControllerThree.text == "0") {
      isErrorThreePer = true;
      return false;
    } else if (isGuardianAddedThree == false && isUnder18(DateTime.parse(dateForBackendThree))) {
      isErrorGuardianThree = true;
      CustomNavigation.push(GuardianScreenOne(
          action: AddUpdateEnum.add,
          indexNominee: 2,
          indexRelation: selectedNomineeThree ?? 0,
          relationList: getNomineeRelationMember.data ?? [],
          nomineeDetailsList: baseNomineeDetailsList,
          onUpdate: (List<NomineeDetails>? updatedNomineeDetailsList) {
            baseNomineeDetailsList = updatedNomineeDetailsList ?? baseNomineeDetailsList;
          }));
      return false;
    }

    NomineeDetails nomineeDetails = NomineeDetails();
    nomineeDetails.name = nomineeNameThreeController.text;
    nomineeDetails.dateOfBirth = dateForBackendThree;
    nomineeDetails.relationshipId = selectedNomineeIdThree;
    nomineeDetails.relationship = selectedRelationThree;
    nomineeDetails.id = nomineeDetails.id ?? "";
    nomineeDetails.allocationPercentage = int.parse(perControllerThree.text);

    if (isGuardianAddedThree) {
      nomineeDetails.guardianName = guardianNameControllerOne.text;
      nomineeDetails.guardianRelationship = selectedRelGuardOne;
      nomineeDetails.guardianRelationshipId = selectedRelGuardIdOne;
      nomineeDetails.guardianPan = guardianPanControllerOne.text;
    }

    if (selectedNomineeThree! >= 0 && selectedNomineeThree! < updatedList.length) {
      if (selectedRelationList.length == 2) {
        selectedRelationList.add(updatedList[selectedNomineeThree!]);
        updatedList[selectedNomineeThree!].isDisabled = true;
      } else {
        int previousSelectedIndex = updatedList.indexWhere((item) => item.id == selectedRelationList[2].id);
        if (previousSelectedIndex != -1) {
          updatedList[previousSelectedIndex].isDisabled = false;
        }
        selectedRelationList[2] = updatedList[selectedNomineeThree!];
        updatedList[selectedNomineeThree!].isDisabled = true;
      }
      RelationshipList selectedNomineeItem = updatedList.removeAt(selectedNomineeThree!);
      updatedList.add(selectedNomineeItem);
    }

    if (action == AddUpdateEnum.update || newNomineeDetailsList.length >= 3) {
      nomineeDetails.id = newNomineeDetailsList[2].id ?? "";
      newNomineeDetailsList[2] = nomineeDetails;
      allocationPerControllers[2].text = perControllerThree.text;
    } else {
      nomineeDetails.action = "add";
      nomineeDetails.isAdded = true;
      if (!newNomineeDetailsList.contains(nomineeDetails)) {
        if (allocationPerControllers.length == 3) {
          allocationPerControllers[2].text = perControllerThree.text;
        } else {
          TextEditingController newController = TextEditingController();
          newController.text = perControllerThree.text;
          allocationPerControllers.add(newController);
        }
        newNomineeDetailsList.add(nomineeDetails);
      }
    }

    //onUpdate(newNomineeDetailsList);
    guardianNameControllerOne.text = "";
    selectedRelGuardOne = "";
    selectedGuardianOne = -1;
    selectedRelGuardIdOne = "";
    guardianPanControllerOne.text = "";

    if (action == AddUpdateEnum.update) {
      CustomNavigation.pushNamed(NomineeListScreen(relationList));
    } else {
      CustomNavigation.push(NomineeListScreen(relationList));
    }
    return false;
  }

  // Function to calculate the total allocation
  int calculateTotalAllocation(List<TextEditingController> controllers) {
    int total = 0;
    for (TextEditingController controller in controllers) {
      try {
        total += int.parse(controller.text);
      } catch (e) {
        /*if (kDebugMode) {
          debugPrint(e.toString());
        }*/
      }
    }
    return total;
  }

  ErrorModel isValidationGuardianOne() {
    if (isErrorGuardianOne == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(guardianNameControllerOne.text)) {
      return ErrorModel(isError: true, message: guardianNameError);
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }

  ErrorModel isValidationGuardianPanOne() {
    if (!validatePanNumber(guardianPanControllerOne.text)) {
      return ErrorModel(isError: true, message: 'Please Enter a Valid Pan Number');
    }

    if (isErrorPanGuardianOne == false) {
      if (guardianPanControllerOne.text.isEmpty ||
          guardianPanControllerOne.text.length < 8 ||
          !validatePanNumber(guardianPanControllerOne.text)) {
        return ErrorModel(isError: true, message: 'Please Enter a Valid Pan Number');
      } else {
        return ErrorModel(isError: false, message: '');
      }
    }

    return ErrorModel(isError: false, message: 'Please Enter a Valid Pan Number');
  }

  ErrorModel isValidationNomineeOne() {
    if (isErrorNominee == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(nomineeNameController.text)) {
      return ErrorModel(isError: true, message: fullNameError);
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }

  ErrorModel isValidationNomineeTwo() {
    if (isErrorTwoNominee == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(nomineeNameTwoController.text)) {
      return ErrorModel(isError: true, message: fullNameError);
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }

  ErrorModel isValidationNomineeThree() {
    if (isErrorThreeNominee == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(nomineeNameThreeController.text)) {
      return ErrorModel(isError: true, message: fullNameError);
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }

  ErrorModel isValidationPerTwo() {
    if (isErrorTwoPer == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(perControllerTwo.text)) {
      return ErrorModel(isError: true, message: allocationPerError);
    } else if (perControllerTwo.text == "0") {
      return ErrorModel(isError: true, message: allocationPerProperError);
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }

  ErrorModel isValidationPerOne() {
    if (isErrorPer == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(perControllerOne.text)) {
      return ErrorModel(isError: true, message: allocationPerError);
    } else if (perControllerOne.text == "0") {
      return ErrorModel(isError: true, message: allocationPerProperError);
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }

  ErrorModel isValidationPerThree() {
    if (isErrorThreePer == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(perControllerThree.text)) {
      return ErrorModel(isError: true, message: allocationPerError);
    } else if (perControllerThree.text == "0") {
      return ErrorModel(isError: true, message: allocationPerProperError);
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }

  ErrorModel isValidationDob() {
    if (isErrorDob == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(dobTextController.text)) {
      return ErrorModel(isError: true, message: dobError);
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }

  ErrorModel isValidationDobTwo() {
    if (isErrorTwoDob == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(dobTextTwoController.text)) {
      return ErrorModel(isError: true, message: dobError);
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }

  ErrorModel isValidationDobThree() {
    if (isErrorThreeDob == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(dobTextThreeController.text)) {
      return ErrorModel(isError: true, message: dobError);
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }

  bool isPanValid() {
    return !validatePanNumber(guardianPanControllerOne.text);
  }

  bool validatePanNumber(String panNumber) {
    RegExp panRegex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');
    return panRegex.hasMatch(panNumber);
  }

  void prefillNomineeData() {
    isNomineeSkipped = prefilledNomineeResp.data?.nomineeDetails?.skipNominee ?? false;
    if (!isNomineeSkipped) {
      nomineeNameController.text = prefilledNomineeResp.data?.nomineeDetails?.nomineeName ?? "";
      try {
        DateTime inputDate = DateTime.parse(prefilledNomineeResp.data?.nomineeDetails?.nomineeDob ?? "");
        String outputDateString = DateFormat('dd-MM-yyyy').format(inputDate);
        dobTextController.text = outputDateString;
      } catch (e) {
        rethrow;
      }
      int index = getNomineeRelationMember.data!.indexWhere(
          (item) => item.name == (prefilledNomineeResp.data?.nomineeDetails?.relation?.relationText));
      selectedNominee = index;
      selectedNomineeId = getNomineeRelationMember.data![index].id ?? "";
      selectedRelation = getNomineeRelationMember.data![index].name ?? "";
      dateForBackend = prefilledNomineeResp.data?.nomineeDetails?.nomineeDob ?? "";
    }
  }

  void getIsNomineeInvested() {
    isNomineeInvested = true;
    notifyListeners();
  }

  int getListLength() {
    return newNomineeDetailsList.length;
  }
}
