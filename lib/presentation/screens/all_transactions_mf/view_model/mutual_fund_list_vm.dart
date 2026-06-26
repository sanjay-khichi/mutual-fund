import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/all_transactions_mf/model/all_transaction_list_response.dart';
import 'package:mf_flutter/presentation/screens/all_transactions_mf/model/mutual_fund_list.dart';
import 'package:mf_flutter/presentation/screens/all_transactions_mf/service/all_transaction_sc.dart';

class AllTransactionListVM extends ChangeNotifier{

  AllTransactionSC allTransactionSC = AllTransactionSC();

  MyMutualFundResponse myMutualFundResponse = MyMutualFundResponse();

  MyMutualFundResponse get listOfMyMutualFundResponse => myMutualFundResponse;

  set setNextMyMutualFundList(MyMutualFundResponse val) {
    if (val.data != null) {
      for (var element in val.data!.mutualFundList!) {
        myMutualFundResponse.data!.mutualFundList!.add(element);
      }
    }
    notifyListeners();
  }


  List<String> orderStatusId = [];
  DateTime? fromDate;
  DateTime? toDate;

  AllTransactionListResponse allTransactionList = AllTransactionListResponse();
  AllTransactionListResponse get getAllTransactionList =>allTransactionList;
  set setAllTransactionListResponse(AllTransactionListResponse val){
    allTransactionList = val;
    notifyListeners();
  }

  set setNextPageAllTransactionListResponse(AllTransactionListResponse val){
    allTransactionList.message = val.message;
    allTransactionList.type = val.type;
    allTransactionList.status = val.status;
    allTransactionList.errorStatus = val.errorStatus;
    allTransactionList.data!.pageCount = val.data!.pageCount;
    allTransactionList.data!.nextPagingKey = val.data!.nextPagingKey;
    allTransactionList.data!.totalRecords = val.data!.totalRecords;
    val.data!.orderList?.forEach((element) {
      allTransactionList.data!.orderList!.add(element);
    });
    notifyListeners();
  }

  int page =1;
  int pageSize = 10;
  Future<void> getAllTransactionHistoryInvestmentData() async {
    page = 1;
    final requestData = {
      "product": ["mutual_fund"],
      "timezone": "Asia/Kolkata",
      "filters": {
        "transaction_type": type,
        "order_status": orderStatusId,
        "date": {"from": fromDate?.toUtc().toIso8601String(), "to": toDate?.toUtc().toIso8601String()},
      },
      "record_orientation": "flat",
      "page": 1,
      "page_size": 10
    };
    try {
      AllTransactionListResponse response =
      await allTransactionSC.getOrderListDataApi(requestData: requestData);
      if (response.status == true) {
        setAllTransactionListResponse = response;
      } else {
      }
    } on Exception {
      setAllTransactionListResponse = AllTransactionListResponse();
    }
    notifyListeners();
  }

  List<String> type = [];
  Future<void> onLoadingData() async{

    final requestData = {
      "product": ["mutual_fund"],
      "timezone": "Asia/Kolkata",
      "filters": {
        "transaction_type": type,
        "order_status": orderStatusId,
        "date": {"from": fromDate?.toUtc().toIso8601String(), "to": toDate?.toUtc().toIso8601String()},
      },
      "record_orientation": "flat",
      "page": page,
      "page_size": 10,
       "next_paging_key": {"offset": getAllTransactionList.data?.nextPagingKey==null?0:getAllTransactionList.data?.nextPagingKey["offset"]},
    };
    try {

      if(getAllTransactionList.data?.nextPagingKey !=null){
        AllTransactionListResponse response = await allTransactionSC.getOrderListDataApi(requestData: requestData);
        if (response.status == true) {
          setNextPageAllTransactionListResponse = response;
        }
      }

    } on Exception {
      setNextPageAllTransactionListResponse = AllTransactionListResponse();
    }
    notifyListeners();
  }


  



}