class FilterModel {
  String? category;
  int? index;
  List<CategoryItems>? categoryItems;

  FilterModel({this.category, this.categoryItems, this.index});

  FilterModel.fromJson(Map<String, dynamic> json) {
    category = json['Category'];
    index = json['Index'];
    if (json['categoryItems'] != null) {
      categoryItems = <CategoryItems>[];
      json['categoryItems'].forEach((v) {
        categoryItems!.add(CategoryItems.fromJson(v));
      });
    }
  }
}

class CategoryItems {
  String? title;
  String? value;
  String? categoryType;
  bool? isSubList;
  List<SubList>? subList;
  bool? isCustomDate;
  CustomDateRange? customDateRange;

  CategoryItems(
      {this.title,
      this.value,
      this.categoryType,
      this.isSubList,
      this.subList,
      this.isCustomDate,
      this.customDateRange});

  CategoryItems.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    value = json['value'];
    categoryType = json['categoryType'];
    isSubList = json['isSubList'];
    if (json['subList'] != null) {
      subList = <SubList>[];
      json['subList'].forEach((v) {
        subList!.add(SubList.fromJson(v));
      });
    }
    isCustomDate = json['isCustomDate'];
    customDateRange =
        json['customDateRange'] != null ? CustomDateRange.fromJson(json['customDateRange']) : null;
  }
}

class SubList {
  String? subItemTitle;

  SubList({this.subItemTitle});

  SubList.fromJson(Map<String, dynamic> json) {
    subItemTitle = json['subItemTitle'];
  }
}

class CustomDateRange {
  String? from;
  String? to;

  CustomDateRange({this.from, this.to});

  CustomDateRange.fromJson(Map<String, dynamic> json) {
    from = json['from'];
    to = json['to'];
  }
}
