import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/viewModels/submit_issues_vm.dart';

class SubmitIssuesGridState {
  static List<String> getNameList(
    SubmitIssuesVm supportTicketVm,
  ) {
    return supportTicketVm.getSupportList();
  }

  static Color getContainerColor(SubmitIssuesVm supportTicketVm, int index) {
    return (supportTicketVm.getSupportTicketIndex == index)
        ? setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor)
        : setColor(light: lightFillBackground, dark: darkFillBackground);
  }

  static Color getTextColor(SubmitIssuesVm supportTicketVm, int index) {
    return (supportTicketVm.getSupportTicketIndex == index)
        ? setColor(light: lightPrimary, dark: darkPrimary)
        : setColor(light: lightTextColor, dark: darkTextColor);
  }

  static Color getBorderColor(SubmitIssuesVm supportTicketVm, int index) {
    return (supportTicketVm.getSupportTicketIndex == index)
        ? setColor(light: lightPrimary, dark: darkPrimary)
        : setColor(light: lightBorderMuteColor, dark: darkBorderMuteColor);
  }

  static void setContainerIndex(SubmitIssuesVm supportTicketVm, int? index) {
    supportTicketVm.setSupportTicketIndex(index);
  }

  static void setToSecondIndex(SubmitIssuesVm supportTicketVm, int index) {
    if (supportTicketVm.supportList.length >= 3) {
      supportTicketVm.addToSecondPlace(index, supportTicketVm.supportListView, supportTicketVm.supportList);
    } else {
      supportTicketVm.addToHighlightList(index, supportTicketVm.supportListView, supportTicketVm.supportList);
    }
  }
}
