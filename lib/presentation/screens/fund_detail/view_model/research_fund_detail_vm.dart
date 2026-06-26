import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/advanced_ratio_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_detail_research_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/fund_holding_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/instruments_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/research_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/model/sector_response.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/service/fund_detail_research_service.dart';

class ResearchFundDetailVM extends ChangeNotifier {
  FundDetailResearchSC fundDetailResearchSC = FundDetailResearchSC();
  FundDetailResearchResponse fundDetailResearchResponse = FundDetailResearchResponse();
  FundHoldingResponse debtFundHoldingResponse = FundHoldingResponse();
  FundHoldingResponse equityFundHoldingResponse = FundHoldingResponse();
  SectorResponse sectorResponse = SectorResponse();
  InstrumentsResponse instrumentsResponse = InstrumentsResponse();
  AdvanceRatioResponse advanceRatioResponse = AdvanceRatioResponse();
  ResearchResponse researchResponse = ResearchResponse();
  bool _isLoading = false;

  bool get isLoading => _isLoading;
  bool isInstrumentsLoading = false;
  bool isSectorLoading = false;
  bool _disposed = false;
  bool isExpandedAssetAllocation = true;
  bool isExpandedAdvanceRations = true;
  bool isExpandedExitLoadAndTax = true;
  int selectedTab = 0;

  Future<void> fetchResearchData({required String companyId, required String companyIdType}) async {
    try {
      ResearchResponse response =
          await fundDetailResearchSC.researchApi(companyIdType: companyIdType, companyId: companyId);
      if (response.status == true) {
        researchResponse = response;
      } else {}
    } catch (e) {
      researchResponse = ResearchResponse(status: false, message: e.toString());
    }
    notifyListeners();
  }

  Future<FundDetailResearchResponse> fetchFundDetailResearchData(
      {required String companyId, required String companyIdType}) async {
    try {
      FundDetailResearchResponse response = await fundDetailResearchSC.fundDetailResearchApi(
          companyIdType: companyIdType, companyId: companyId);
      if (response.status == true) {
        fundDetailResearchResponse = response;
        double equityValue = fundDetailResearchResponse.data?.equity?.value.toDouble();
        double debtValue = fundDetailResearchResponse.data?.debt?.value.toDouble();
        selectedTab = (equityValue > debtValue)
            ? 0
            : (equityValue < debtValue)
                ? 1
                : 0;
      }
    } catch (e) {
      debugPrint('going to catch');
      fundDetailResearchResponse = FundDetailResearchResponse(status: false, message: e.toString());
    }
    notifyListeners();
    return fundDetailResearchResponse;
  }

  Future<FundHoldingResponse> fetchFundHoldingData(
      {required String companyId, required String companyIdType, required String assetType}) async {
    _isLoading = true;
    notifyListeners();
    try {
      FundHoldingResponse response = await fundDetailResearchSC.fundHoldingApi(
          companyIdType: companyIdType, companyId: companyId, assetType: assetType);
      if (response.status == true) {
        if (assetType == 'equity') {
          equityFundHoldingResponse = response;
        } else {
          debtFundHoldingResponse = response;
        }
        _isLoading = false;
      } else {
        _isLoading = false;
      }
      notifyListeners();
    } catch (e) {
      _isLoading = false;
    }
    return assetType == 'equity' ? equityFundHoldingResponse : debtFundHoldingResponse;
  }

  Future<SectorResponse> fetchSectorDetailData(
      {required String companyId, required String companyIdType}) async {
    try {
      isSectorLoading = true;
      notifyListeners();
      SectorResponse response =
          await fundDetailResearchSC.sectorDetailApi(companyIdType: companyIdType, companyId: companyId);
      if (response.status == true) {
        sectorResponse = response;
      }
      isSectorLoading = false;
    } catch (e) {
      isSectorLoading = false;
    }
    notifyListeners();
    return sectorResponse;
  }

  Future<InstrumentsResponse> fetchInstrumentData(
      {required String companyId, required String companyIdType}) async {
    try {
      isInstrumentsLoading = true;
      notifyListeners();
      InstrumentsResponse response =
          await fundDetailResearchSC.debtInstrumentsApi(companyIdType: companyIdType, companyId: companyId);
      if (response.status == true) {
        instrumentsResponse = response;
      }
      isInstrumentsLoading = false;
    } catch (e) {
      isInstrumentsLoading = false;
    }
    notifyListeners();
    return instrumentsResponse;
  }

  Future<void> fetchAdvancedRatioData({required String companyId, required String companyIdType}) async {
    AdvanceRatioResponse response =
        await fundDetailResearchSC.advancedRatioApi(companyIdType: companyIdType, companyId: companyId);
    if (response.status == true) {
      advanceRatioResponse = response;
    } else {}
    notifyListeners();
  }

  void updateExpansionAssetAllocation() {
    isExpandedAssetAllocation = !isExpandedAssetAllocation;
    notifyListeners();
  }

  void updateTabValue(int val) {
    selectedTab = val;
    notifyListeners();
  }

  void expansionAdvanceRations() {
    isExpandedAdvanceRations = !isExpandedAdvanceRations;
    notifyListeners();
  }

  void updateExpansionExitLoadAndTax() {
    isExpandedExitLoadAndTax = !isExpandedExitLoadAndTax;
    notifyListeners();
  }

  bool isShowViewAllFundHold() {
    if (selectedTab == 0) {
      if (equityFundHoldingResponse.data != null) {
        return true;
      } else {
        return false;
      }
    } else {
      if (debtFundHoldingResponse.data != null) {
        return true;
      } else {
        return false;
      }
    }
  }

  FundData? fundHoldData() {
    if (selectedTab == 0) {
      return researchResponse.data?.equity?.fundData;
    } else {
      return researchResponse.data?.debt?.fundData;
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  @override
  void notifyListeners() {
    if (!_disposed) {
      super.notifyListeners();
    }
  }
}
