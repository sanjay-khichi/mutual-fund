/*
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';

class RelationWidget extends StatefulWidget {

  RelationWidget({super.key});

  @override
  State<RelationWidget> createState() => _RelationWidgetViewState();
}


class _RelationWidgetViewState extends State<RelationWidget> {
  late NomineeListVM nomineeVM;

  @override
  void initState() {
    nomineeVM = NomineeListVM();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        key: const ValueKey('relation_grid'),
        itemCount: (nomineeVM.updatedList.length > 3 && !nomineeVM.isExpandNominee) ? 4 : nomineeVM.updatedList.length,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        itemBuilder: (context, index) {

          bool isDisabledIndex =
          nomineeVM.disabledRelationId.contains(nomineeVM.updatedList[index].id) ? true : false;

          return GestureDetector(
            key: const ValueKey('select_relation'),
            onTap: isDisabledIndex
                ? null
                : () {
              setState(() {
                nomineeVM.isErrorRel = false;
               if (index == 3) {
                  if (nomineeVM.isExpandNominee) {
                    nomineeVM.selectedNominee = index;
                    nomineeVM.selectedNomineeId = nomineeVM.updatedList[index].id ?? "";
                    nomineeVM.selectedRelation = nomineeVM.updatedList[index].name ?? "";
                  } else {
                    nomineeVM.isExpandNominee = true;
                  }
                } else {
                  nomineeVM.selectedNominee = index;
                  nomineeVM.selectedNomineeId = nomineeVM.updatedList[index].id ?? "";
                  nomineeVM.selectedRelation = nomineeVM.updatedList[index].name ?? "";
                }
              });
            },
            child: Container(
              margin: const EdgeInsets.only(top: 10, bottom: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: (isDisabledIndex ||
                    (index == 3 && nomineeVM.updatedList.length > 3 && !nomineeVM.isExpandNominee)
                    ? setColor(light: lightCardColor, dark: darkCardColor)
                    : (nomineeVM.selectedNominee == index ||
                    ((nomineeVM.updatedList[index].name ?? "") == nomineeVM.selectedRelation)
                    ? setColor(light: lightTertiary, dark: darkTertiary)
                    : (index == 3 && nomineeVM.isExpandNominee)
                    ? (nomineeVM.isExpandNominee
                    ? setColor(
                    light: pureWhite, dark: darkFillBackground) // Replace with a valid color
                    : setColor(light: pureWhite, dark: darkFillBackground))
                    : setColor(light: pureWhite, dark: darkFillBackground))),
                border: Border.all(
                    color: ((nomineeVM.selectedNominee == index ||
                        ((nomineeVM.updatedList[index].name ?? "") == nomineeVM.selectedRelation))
                        ? setColor(light: lightPrimary, dark: darkPrimary)
                        : setColor(light: lightTertiary, dark: darkTertiary)),
                    width: 1),
              ),
              child: SizedBox(
                width: MediaQuery.of(context).size.width / 2.6,
                child: Center(
                  child: (index == 3 && nomineeVM.updatedList.length > 3 && !nomineeVM.isExpandNominee)
                      ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "view more",
                        style: textTheme().titleMedium,
                      ),
                      const SizedBox(width: 10),
                      Padding(
                        padding: const EdgeInsets.only(top: 5.0),
                        child: SvgPicture.asset(
                            Assets.packages_mf_flutter_icons_mutual_funds_down_arrow_svg,
                            colorFilter: ColorFilter.mode(
                                setColor(
                                    light: darkPrimaryDividerColor, dark: lightPrimaryDividerColor),
                                BlendMode.srcIn),
                            height: 5,
                            width: 8),
                      ),
                    ],
                  )
                      : Text(
                    nomineeVM.updatedList[index].name ?? "",
                    style: textTheme().titleMedium?.copyWith(
                        color: ((nomineeVM.selectedNominee == index ||
                            ((nomineeVM.updatedList[index].name ?? "") == nomineeVM.selectedRelation))
                            ? setColor(light: lightPrimary, dark: darkPrimary)
                            : setColor(light: lightTextColor, dark: darkTextColor))),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          );
        },
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 1, childAspectRatio: 2.9 / 1.3));
  }

}*/
