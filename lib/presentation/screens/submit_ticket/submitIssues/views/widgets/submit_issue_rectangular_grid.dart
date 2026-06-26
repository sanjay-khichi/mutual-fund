import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/viewModels/submit_issues_vm.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/views/widgets/custom_container.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/views/widgets/submit_issues_field_state.dart';

class SubmitIssueRectangularGrid extends StatefulWidget {
  final SubmitIssuesVm supportTicketVm;
  final List<String> list;

  const SubmitIssueRectangularGrid(
      {super.key, required this.supportTicketVm, required this.list});

  @override
  State<SubmitIssueRectangularGrid> createState() =>
      _SubmitIssueRectangularGridState();
}

class _SubmitIssueRectangularGridState
    extends State<SubmitIssueRectangularGrid> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(0),
      itemCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        if (index == (3)) {
          return GestureDetector(
            key: ValueKey("submit_3rd_option"),
            onTap: () {
              commonMutualFundsBottomSheet(
                context,
                showTitle: false,
                child: RectangularGridsInBottomSheet(
                  supportTicketVm: widget.supportTicketVm,
                ),
                cornerRadius: 16.0.sp,
                bgColor: setColor(light: lightCardColor, dark: darkCardColor),
              );
            },
            child: CustomContainer(
              borderColor: lightBlue,
              containerColor: backgroundColor,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(viewmore,
                      textAlign: TextAlign.center,
                      style: textTheme().titleMedium?.copyWith(
                          color: setColor(
                              light: lightTextColor, dark: darkTextColor),
                          fontSize: 16.sp,
                          height: 0,
                          fontWeight: FontWeight.w500)),
                  const SizedBox(width: 10),
                  Image.asset(Assets
                      .packages_mf_flutter_icons_mutual_funds_arrow_down_png)
                ],
              ),
            ),
          );
        } else {
          return GestureDetector(
            key: ValueKey("submit_1st_option"),
            onTap: () {
              SubmitIssuesGridState.setContainerIndex(
                  widget.supportTicketVm, index);
            },
            child: CustomContainer(
                borderColor: getBorderColor(index),
                containerColor: getContainerBackgroundColor(index),
                child: Center(
                  child: Text(widget.list[index],
                      textAlign: TextAlign.center,
                      style: textTheme().titleMedium?.copyWith(
                          color: getTextColor(index),
                          height: 0,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500)),
                )),
          );
        }
      },
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 250,
          childAspectRatio: 2.5,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10),
    );
  }

  Color getContainerBackgroundColor(int index) {
    if (widget.supportTicketVm.getSupportTicketIndex != null &&
        index == widget.supportTicketVm.getSupportTicketIndex) {
      return setColor(
          light: lightBorderMuteBackground, dark: darkBorderMuteBackground);
    } else {
      return SubmitIssuesGridState.getContainerColor(
          widget.supportTicketVm, index);
    }
  }

  Color getTextColor(int index) {
    if (widget.supportTicketVm.getSupportTicketIndex != null &&
        index == widget.supportTicketVm.getSupportTicketIndex) {
      return setColor(light: lightTitleColor, dark: darkTitleColor);
    } else {
      return SubmitIssuesGridState.getTextColor(widget.supportTicketVm, index);
    }
  }

  Color getBorderColor(int index) {
    if (widget.supportTicketVm.getSupportTicketIndex != null &&
        index == widget.supportTicketVm.getSupportTicketIndex) {
      return setColor(light: lightTitleColor, dark: darkTitleColor);
    } else {
      return SubmitIssuesGridState.getBorderColor(
          widget.supportTicketVm, index);
    }
  }
}

class RectangularGridsInBottomSheet extends StatefulWidget {
  final SubmitIssuesVm supportTicketVm;

  const RectangularGridsInBottomSheet({
    super.key,
    required this.supportTicketVm,
  });

  @override
  State<RectangularGridsInBottomSheet> createState() =>
      _RectangularGridsInBottomSheetState();
}

class _RectangularGridsInBottomSheetState
    extends State<RectangularGridsInBottomSheet> {
  TextEditingController searchController = TextEditingController();
  List<String> filteredList = [];
  bool showClearButton = false;
  String? content;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void clearSearch() {
    setState(() {
      searchController.clear();
      showClearButton = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return SizedBox(
      height: mediaQuery.size.height * 0.75,
      child: Padding(
        padding: EdgeInsets.only(left: 24.sp, right: 24.sp),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //heading
            SizedBox(height: 14.sp),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 8),
              child: Text(selectIssueType,
                  style: textTheme().titleLarge?.copyWith(
                      color:
                          setColor(light: lightTextColor, dark: darkTextColor),
                      fontSize: 21.sp,
                      height: 0,
                      fontWeight: FontWeight.w800)),
            ),
            Padding(
              padding: EdgeInsets.only(top: 20.sp),
              child: TextField(
                controller: searchController,
                cursorColor: setColor(
                    light: lightInActiveColor, dark: darkInActiveColor),
                onChanged: (val) {},
                decoration: InputDecoration(
                    fillColor: setColor(
                        light: lightFillBackground, dark: darkFillBackground),
                    filled: true,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none),
                    hintText: search,
                    hintStyle: textTheme().bodyMedium?.copyWith(
                        color: setColor(
                            light: lightInActiveColor, dark: darkInActiveColor),
                        fontSize: 12.sp,
                        height: 0,
                        fontWeight: FontWeight.w400),
                    prefixIcon: Container(
                      padding: const EdgeInsets.all(15),
                      width: 18,
                      child: Image.asset(
                          Assets.packages_mf_flutter_icons_search_png),
                    )),
              ),
            ),
            SizedBox(height: 20.sp),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(0),
                itemCount: widget.supportTicketVm.supportList.length,
                shrinkWrap: true,
                physics: const AlwaysScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  content = filteredList.isNotEmpty
                      ? filteredList[index]
                      : widget.supportTicketVm.supportList[index];
                  final searchresult = content
                      .toString()
                      .toUpperCase()
                      .contains(searchController.text.toString().toUpperCase());
                  if (searchresult) {
                    return GestureDetector(
                      key: ValueKey("issue_type"),
                      onTap: () {
                        onOptionClicked(index);
                      },
                      child: CustomContainer(
                        padding: EdgeInsets.symmetric(vertical: 16.sp),
                        margin: EdgeInsets.symmetric(vertical: 5),
                        borderColor: SubmitIssuesGridState.getBorderColor(
                          widget.supportTicketVm,
                          index,
                        ),
                        containerColor: SubmitIssuesGridState.getContainerColor(
                          widget.supportTicketVm,
                          index,
                        ),
                        child: Text(
                          content!,
                          textAlign: TextAlign.center,
                          style: textTheme().titleMedium?.copyWith(
                              color: SubmitIssuesGridState.getTextColor(
                                widget.supportTicketVm,
                                index,
                              ),
                              fontSize: 16.sp,
                              height: 0,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                    );
                  } else {
                    return SizedBox();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onOptionClicked(int index) {
    SubmitIssuesGridState.setContainerIndex(widget.supportTicketVm, index);

    if (index <= 2) {
      SubmitIssuesGridState.setContainerIndex(widget.supportTicketVm, index);
    } else if (index > 2) {
      SubmitIssuesGridState.setContainerIndex(widget.supportTicketVm, index);
      SubmitIssuesGridState.setContainerIndex(widget.supportTicketVm, 2);
      SubmitIssuesGridState.setToSecondIndex(widget.supportTicketVm, index);
    }

    Navigator.pop(context);
  }
}
