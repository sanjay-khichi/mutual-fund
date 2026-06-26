import 'dart:io';
import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/views/fund_detail_screen.dart';
import 'package:mf_flutter/presentation/screens/search/view_model/search_view_model.dart';
import 'package:mf_flutter/presentation/screens/search/widgets/common_card.dart';
import 'package:mf_flutter/presentation/screens/search/widgets/search_appbar.dart';
import 'package:mf_flutter/presentation/screens/search/widgets/search_tile.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';

import '../widgets/custom_listview_tile.dart';

class OnSearchScreen extends StatelessWidget {
  const OnSearchScreen(
      {super.key,
      required this.value,
      required this.isSearchBar,
      required this.title,
      required this.type,
      required this.mfSearchVM});
  final SearchFilterVM value;
  final bool isSearchBar;
  final String title;
  final String type;
  final SearchFilterVM mfSearchVM;
  @override
  Widget build(BuildContext context) {
    if (value.commonSearchList.isEmpty) {
      return Expanded(
        child: NoDataText(),
      );
    } else {
      return Expanded(
          child: Column(
        //controller: value.scrollController,
        children: [
          if (isSearchBar == true) ...[
            CustomListViewTitle(
              title: title != '' ? title : 'Mutual Funds',
              onTap: () {},
              context: context,
              value: value,
              length: type.isNotEmpty
                  ? value.globalSearchResponse.data!.hits!.listOfHits!.length.toString()
                  : value.commonSearchList.length.toString(),
              type: type,
            ),
          ] else ...[
            const SizedBox(
              height: 10,
            )
          ],
          Expanded(
              child: SingleChildScrollView(
            child: ListView.separated(
              itemCount: type.isNotEmpty
                  ? value.globalSearchResponse.data!.hits!.listOfHits!.length
                  : value.commonSearchList.length,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              padding: const EdgeInsets.only(left: 24, right: 24, bottom: 16),
              separatorBuilder: (context, index) => SizedBox(height: type.isNotEmpty ? 16 : 16),
              itemBuilder: (context, index) {
                return type.isNotEmpty
                    ? CommonCard(
                        data: type.isNotEmpty
                            ? value.globalSearchResponse.data!.hits!.listOfHits![index]
                            : value.commonSearchList[index],
                        onTap: () {
                          var item = type.isNotEmpty
                              ? value.globalSearchResponse.data!.hits!.listOfHits![index]
                              : value.commonSearchList[index];
                          CustomNavigation.push(FundDetailScreen(
                                  isLastScreen: false, appreciateId: item.sSource?.appreciateId ?? ''))
                              .then((value) {
                            mfSearchVM.recentlyViewData(
                                mfSearchVM.pageRecently.toString(), mfSearchVM.pageCountRecently.toString());
                          });
                        })
                    : Column(
                        children: [
                          InkWell(
                            key: const ValueKey("common_card"),
                            onTap: () {
                              if (Platform.isAndroid) {
                                CustomNavigation.push(FundDetailScreen(
                                        isLastScreen: false,
                                        appreciateId:
                                            value.commonSearchList[index].sSource?.appreciateId ?? ''))
                                    .then((value) {
                                  mfSearchVM.recentlyViewData(mfSearchVM.pageRecently.toString(),
                                      mfSearchVM.pageCountRecently.toString());
                                });
                              } else {
                                CustomNavigation.push(FundDetailScreen(
                                        isLastScreen: false,
                                        appreciateId:
                                            value.commonSearchList[index].sSource?.appreciateId ?? ''))
                                    .then((value) {
                                  mfSearchVM.recentlyViewData(mfSearchVM.pageRecently.toString(),
                                      mfSearchVM.pageCountRecently.toString());
                                });
                              }
                            },
                            child: MFSearchTile(
                                title: value.commonSearchList[index].sSource?.name ?? '',
                                subtitle: value.commonSearchList[index].sSource?.cmotsCategory ?? '',
                                image: value.commonSearchList[index].sSource?.image ?? '',
                                appreciateId: value.commonSearchList[index].sSource?.appreciateId ?? ''),
                          ),
                          if (index == value.commonSearchList.length - 1) const SizedBox(height: 16)
                        ],
                      );
              },
            ),
          ))
        ],
      ));
    }
  }
}
