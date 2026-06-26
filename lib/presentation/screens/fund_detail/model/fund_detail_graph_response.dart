import 'package:mf_flutter/presentation/common/common_error_status_model.dart';

class FundDetailGraphResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  FundDetailGraphResponse({this.message, this.status, this.type, this.errorStatus, this.data});

  FundDetailGraphResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null ? ErrorStatus.fromJson(json['error_status']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}



class Data {
  BenchmarkName? benchmarkName;
  List<GraphData>? graphData;

  Data({this.benchmarkName, this.graphData});

  Data.fromJson(Map<String, dynamic> json) {
    benchmarkName = json['benchmark_name'] != null ? BenchmarkName.fromJson(json['benchmark_name']) : null;
    if (json['graph_data'] != null && json['graph_data'] is List) {
      graphData = <GraphData>[];
      json['graph_data'].forEach((v) {
        graphData!.add(GraphData.fromJson(v));
      });
    }
  }
}

class BenchmarkName {
  String? unit;
  String? value;

  BenchmarkName({this.unit, this.value});

  BenchmarkName.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}

class GraphData {
  BenchmarkName? navdate;
  Navrs? navrs;

  GraphData({this.navdate, this.navrs});

  GraphData.fromJson(Map<String, dynamic> json) {
    navdate = json['Navdate'] != null ? BenchmarkName.fromJson(json['Navdate']) : null;
    navrs = json['Navrs'] != null ? Navrs.fromJson(json['Navrs']) : null;
  }
}

class Navrs {
  String? unit;
  double? value;

  Navrs({this.unit, this.value});

  Navrs.fromJson(Map<String, dynamic> json) {
    unit = json['unit'];
    value = json['value'];
  }
}
