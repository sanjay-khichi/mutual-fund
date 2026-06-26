// To parse this JSON data, do
//
//     final issueTypesResponseModel = issueTypesResponseModelFromJson(jsonString);

import 'dart:convert';

IssueTypesResponseModel issueTypesResponseModelFromJson(String str) => IssueTypesResponseModel.fromJson(json.decode(str));

String issueTypesResponseModelToJson(IssueTypesResponseModel data) => json.encode(data.toJson());

class IssueTypesResponseModel {
    List<Datum>? data;
    bool? status;
    int? totalPageCount;
    int? pageNumber;
    int? currentPageCount;

    IssueTypesResponseModel({
        this.data,
        this.status,
        this.totalPageCount,
        this.pageNumber,
        this.currentPageCount,
    });

    factory IssueTypesResponseModel.fromJson(Map<String, dynamic> json) => IssueTypesResponseModel(
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
        status: json["status"],
        totalPageCount: json["total_page_count"],
        pageNumber: json["page_number"],
        currentPageCount: json["current_page_count"],
    );

    Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data!.map((x) => x.toJson())),
        "status": status,
        "total_page_count": totalPageCount,
        "page_number": pageNumber,
        "current_page_count": currentPageCount,
    };
}

class Datum {
    String id;
    String? name;
    dynamic tag;
    dynamic description;
    String? freshdeskType;

    Datum({
        required this.id,
        this.name,
        this.tag,
        this.description,
        this.freshdeskType,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        tag: json["tag"],
        description: json["description"],
        freshdeskType: json["freshdesk_type"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "tag": tag,
        "description": description,
        "freshdesk_type": freshdeskType,
    };
}
