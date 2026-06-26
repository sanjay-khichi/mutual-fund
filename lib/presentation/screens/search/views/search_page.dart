import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/search/view_model/search_view_model.dart';
import 'package:mf_flutter/presentation/screens/search/views/initial_search_page.dart';
import 'package:mf_flutter/presentation/screens/search/views/on_searching_screen.dart';
import 'package:mf_flutter/presentation/screens/search/views/sector_funds_list.dart';
import 'package:mf_flutter/presentation/screens/search/widgets/searchbar_widget.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatefulWidget {
  final String type;
  final String title;
  final String subTitle;
  final bool isSearchBar;
  final String icon;

  const SearchPage(
      {super.key,
      required this.type,
      required this.title,
      required this.subTitle,
      required this.isSearchBar,
      required this.icon});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late SearchFilterVM mfSearchVM;

  @override
  void initState() {
    mfSearchVM = SearchFilterVM();
    if (widget.type.isEmpty) {
      mfSearchVM.recentlyViewData(
          mfSearchVM.pageRecently.toString(), mfSearchVM.pageCountRecently.toString());
      mfSearchVM.sectorUrl = "&sectors=${widget.type}";
      mfSearchVM.getFundData(1, widget.type);
    } else {
      mfSearchVM.sectorUrl = "&category=${widget.type}";
      mfSearchVM.getFundData(1, widget.type);
    }
    mfSearchVM.getFilterData(widget.type);
    if (widget.isSearchBar == false) {
      mfSearchVM.nativeSearch();
    }
    super.initState();
    debugPrint("------SearchPage-------");
  }

  @override
  void dispose() {
    mfSearchVM.subject.close();
    debugPrint("------SearchPage  dispose-------");
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return ChangeNotifierProvider<SearchFilterVM>(
      create: (_) => mfSearchVM,
      builder: (context, child) => Consumer<SearchFilterVM>(
        builder: (context, value, child) => Scaffold(
          resizeToAvoidBottomInset: false,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.type.isNotEmpty) ...[
                if (value.getPopularFundsList.data != null)
                  SectorFundList(
                    value: value,
                  ),
              ] else ...[
                if (widget.isSearchBar != false) SearchBarUi(subTitle: widget.subTitle, value: value),
              ],
              (value.isInitialSearchPage)
                  ? InitialSearchScreen(
                      type: widget.type,
                      value: value,
                      title: widget.title,
                      mfSearchVM: mfSearchVM,
                    )
                  : value.isLoading
                      ? Expanded(
                          child: Center(
                            child: CircularProgressIndicator.adaptive(
                              backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
                            ),
                          ),
                        )
                      : OnSearchScreen(
                          value: value,
                          type: widget.type,
                          title: widget.title,
                          mfSearchVM: mfSearchVM,
                          isSearchBar: widget.isSearchBar,
                        )
            ],
          ),
        ),
      ),
    );
  }
}
