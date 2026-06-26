import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/error_model.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/models/issue_list_response_model.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/models/submit_issue_info.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/services/submit_issue_api_services.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';

class SubmitIssuesVm extends ChangeNotifier {
  bool _loading = true;

  bool get getLoader => _loading;
  List filteredList = [];
  SubmitIssuesApiServices apiServices = SubmitIssuesApiServices();

  bool isOpenSub = false;
  bool isErrorSub = false;

  bool isOpenMsg = false;
  bool isErrorMsg = false;
  InfoData? dataInfo;





  void setLoader(bool loading) {
    _loading = loading;
    notifyListeners();
  }

  int? _supportTicketIndex;

  int? get getSupportTicketIndex => _supportTicketIndex;

  void setSupportTicketIndex(int? index) {
    _supportTicketIndex = index;
    notifyListeners();
  }



  void addToSecondPlace(int index, List<String> viewList, List<String> originalList) {
    viewList[2] = originalList[index];
    final origtemplost = originalList[index];
    originalList.removeAt(index);
    originalList.insert(2, origtemplost);
    notifyListeners();
  }

  void addToHighlightList(int index, List<String> viewList, List<String> originalList) {
    viewList.add(originalList[index]);
    notifyListeners();
  }

  //list to show items in address details - only 4 of length
  List<String> supportListView = [];
  Map<String, dynamic> supportListViewDataMap = {};

  //list to show items in address details - original length
  List<String> supportList = [];
  Map<String, dynamic> supportListDataMap = {};

  dynamic setSupportList(List<String> list) {
    supportList = list;
    notifyListeners();
  }

  List<String> getSupportList() {
    return supportList;
  }

  Future populateList() async {
    supportList.clear();
    supportList.add('General question ');
    supportList.add('Technical issue');
    supportList.add('Other issue');
    supportList.add('Request account statement');
    supportList.add('Request trade confirmation');
    supportList.add('Inquire about cash deposit');
    supportList.add('Help in transacting');
    supportListView.clear();
    supportListView.add('General question ');
    supportListView.add('Technical issue');
    supportListView.add('Other issue');

    setLoader(false);

    setSupportList(supportList);
  }

  // Validate Text Controllers and color
  bool _validateSubject = false;

  bool get validateSubject => _validateSubject;

  void setValidateSubject(bool validate) {
    _validateSubject = validate;
    notifyListeners();
  }

  Color _validateSubjectContainerColor = lightBlue;

  Color get getValidateSubjectContainerColor => _validateSubjectContainerColor;

  void setValidateSubjectContainerColor(Color color) {
    _validateSubjectContainerColor = color;
    notifyListeners();
  }

  bool _validateMessage = false;

  bool get validateMessage => _validateMessage;

  void setValidateMessage(bool validate) {
    _validateMessage = validate;
    notifyListeners();
  }

  Color _validateMessageContainerColor = lightBlue;

  Color get getValidateMessageContainerColor => _validateMessageContainerColor;

  void setValidateMessageContainerColor(Color color) {
    _validateMessageContainerColor = color;
    notifyListeners();
  }

  // Submit Issue List Api
  bool _issueTypeListLoading = false;

  bool get getLoading => _issueTypeListLoading;

  void setLoading(bool loading) {
    _issueTypeListLoading = loading;
    notifyListeners();
  }

  IssueTypesResponseModel _issueTypesResponseModel = IssueTypesResponseModel();

  void setIssueTypeModel(IssueTypesResponseModel model) {
    _issueTypesResponseModel = model;
    notifyListeners();
  }

  IssueTypesResponseModel getIssueTypeModel() {
    return _issueTypesResponseModel;
  }

  Future getIssueTypeListMethod() async {
    setLoader(true);
    final issueList = apiServices.getSubmitIssueList();

    final responses = await Future.wait([issueList]);
    // // Handle  response
    final issueListResponse = responses[0];
    if (issueListResponse.status ?? false) {
      supportListView = [];
      supportListViewDataMap = {};
      supportList = [];
      supportListDataMap = {};
      final supportListData = issueListResponse;
      List<dynamic> data = supportListData.data!;
      for (var i = 0; i < data.length; i++) {
        var item = data[i];
        String name = item.name;
        supportList.add(name);
        supportListDataMap[item.name] = item.id;
        print('supportListViewDataMap is $supportListViewDataMap');
        if (i < 3) {
          supportListView.add(name);
          supportListViewDataMap[item.name] = item.id;
        }
      }
      setLoader(false);
    } else if (!(issueListResponse.status ?? false)) {
      setLoader(false);
      commonSnackBar(somethingWentWrong);
      //Get.back();
    }
  }

  Future getIssueInfo() async {
    setLoader(true);
    final issueList = apiServices.getSupportInfo();
    final responses = await Future.wait([issueList]);
    // // Handle  response
    final infoResponse = responses[0];
    if (infoResponse.status ?? false) {
      dataInfo = infoResponse.data ?? InfoData();
      setLoader(false);
    } else if (!(infoResponse.status ?? false)) {
      setLoader(false);
      commonSnackBar(somethingWentWrong);
    }
  }

  //Submit Support Ticket Api
  bool _submitSupprtTicketLoading = false;

  bool get getSubmitSupprtTicketLoading => _submitSupprtTicketLoading;

  void setSubmitSupprtTicketLoading(bool loading) {
    _submitSupprtTicketLoading = loading;
    notifyListeners();
  }

  Future<dynamic> submitSupportTicket(
    String issueTypeId,
    String subject,
    String description,
  ) async {
    setSubmitSupprtTicketLoading(true);
    final response = await apiServices.createSupportTicket({
      "issue_type_id": issueTypeId,
      "subject": subject,
      "description": description,
    });
    if (response.status != null) {
      if(response.status == true){
        commonSnackBar('Ticket Created Successfully');
      }
      CustomNavigation.pop();
    } else if (response.status == null || response.status == false) {
      setSubmitSupprtTicketLoading(false);
      commonSnackBar(somethingWentWrong);
      print('response failure is $response.errorResponse');
    }
    setSubmitSupprtTicketLoading(false);
  }

  ErrorModel isValidationSubject(TextEditingController subjectTextController) {
    if (isErrorSub == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(subjectTextController.text)) {
      return ErrorModel(isError: true, message: subjectErrorText);
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }

  ErrorModel isValidationMsg(TextEditingController msgTextController) {
    if (isErrorMsg == false) {
      return ErrorModel(isError: false, message: "");
    } else if (!isNotEmptyCondition(msgTextController.text)) {
      return ErrorModel(isError: true, message: messageErrorText);
    } else {
      return ErrorModel(isError: false, message: "");
    }
  }
}
