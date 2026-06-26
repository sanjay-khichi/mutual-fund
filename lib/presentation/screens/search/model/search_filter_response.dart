import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class SearchFilterResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  List<SearchFilterData>? data;

  SearchFilterResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  SearchFilterResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    if (json['data'] != null) {
      data = <SearchFilterData>[];
      json['data'].forEach((v) {
        data!.add(SearchFilterData.fromJson(v));
      });
    }
  }
}



class SearchFilterData {
  String? title;
  int? index;
  String? type;
  String? searchType;
  List<FilterItems>? items;

  SearchFilterData({this.title, this.index, this.type, this.searchType, this.items});

  SearchFilterData.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    index = json['index'];
    type = json['type'];
    searchType = json['search_type'];
    if (json['items'] != null) {
      items = <FilterItems>[];
      json['items'].forEach((v) {
        items!.add(FilterItems.fromJson(v));
      });
    }
  }
}

class FilterItems {
  String? title;
  String? id;
  bool? isSubList;
  String? sortOrder;
  List<SubList>? subList;

  FilterItems({this.title, this.id, this.isSubList, this.subList,this.sortOrder});

  FilterItems.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    id = json['id'];
    isSubList = json['isSubList'];
    sortOrder = json['sort_order'];
    if (json['subList'] != null) {
      subList = <SubList>[];
      json['subList'].forEach((v) {
        subList!.add(SubList.fromJson(v));
      });
    }
  }
}

class SubList {
  String? subItemTitle;
  String? id;
  String? sortOrder;

  SubList({this.subItemTitle, this.id, this.sortOrder});

  SubList.fromJson(Map<String, dynamic> json) {
    subItemTitle = json['subItemTitle'];
    id = json['id'];
    sortOrder = json['sort_order'];
  }
}
