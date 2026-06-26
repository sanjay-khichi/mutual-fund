import 'package:mf_flutter/presentation/common/common_error_status_model.dart';
class FetchBankDetailsResponse {
  String? message;
  bool? status;
  String? type;
  ErrorStatus? errorStatus;
  Data? data;

  FetchBankDetailsResponse(
      {this.message, this.status, this.type, this.errorStatus, this.data});

  FetchBankDetailsResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    type = json['type'];
    errorStatus = json['error_status'] != null
        ?  ErrorStatus.fromJson(json['error_status'])
        : null;
    data = json['data'] != null ?  Data.fromJson(json['data']) : null;
  }

}



class Data {
  String? bANK;
  String? iFSC;
  String? mICR;
  String? bRANCH;
  String? aDDRESS;
  String? sTATE;
  String? cONTACT;
  bool? uPI;
  bool? rTGS;
  String? cITY;
  String? cENTRE;
  String? dISTRICT;
  bool? nEFT;
  bool? iMPS;
  String? sWIFT;
  String? iSO3166;
  String? bankLogo;

  Data(
      {this.bANK,
        this.iFSC,
        this.mICR,
        this.bRANCH,
        this.aDDRESS,
        this.sTATE,
        this.cONTACT,
        this.uPI,
        this.rTGS,
        this.cITY,
        this.cENTRE,
        this.dISTRICT,
        this.nEFT,
        this.iMPS,
        this.sWIFT,
        this.iSO3166,
        this.bankLogo});

  Data.fromJson(Map<String, dynamic> json) {
    bANK = json['BANK'];
    iFSC = json['IFSC'];
    mICR = json['MICR'];
    bRANCH = json['BRANCH'];
    aDDRESS = json['ADDRESS'];
    sTATE = json['STATE'];
    cONTACT = json['CONTACT'];
    uPI = json['UPI'];
    rTGS = json['RTGS'];
    cITY = json['CITY'];
    cENTRE = json['CENTRE'];
    dISTRICT = json['DISTRICT'];
    nEFT = json['NEFT'];
    iMPS = json['IMPS'];
    sWIFT = json['SWIFT'];
    iSO3166 = json['ISO3166'];
    bankLogo = json['bank_logo'];
  }

}

