import 'package:mf_flutter/presentation/screens/activate_mf/view_model/active_mf_vm.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/view_model/country_birth_vm.dart';
import 'package:mf_flutter/presentation/screens/activate_mf/view_model/upload_documents_vm.dart';
import 'package:mf_flutter/presentation/screens/all_transactions_mf/view_model/mutual_fund_list_vm.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view_model/add_bank_account_vm.dart';
import 'package:mf_flutter/presentation/screens/bank_details/view_model/bank_list_vm.dart';
import 'package:mf_flutter/presentation/screens/confirm_otp/view_model/confirm_otp_vm.dart';
import 'package:mf_flutter/presentation/screens/fund_detail/view_model/fund_detail_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/investment_calculator_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/mutual_fund_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/native_medium_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/popular_funds_vm.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/watch_list_vm.dart';
import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/view_model/one_time_vm.dart';
import 'package:mf_flutter/presentation/screens/one_time_investement/view_model/submitted_detail_vm.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view_model/order_filter_vm.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view_model/porfolio_vm.dart';
import 'package:mf_flutter/presentation/screens/portfolio/view_model/portfolio_detail_vm.dart';
import 'package:mf_flutter/presentation/screens/search/view_model/search_view_model.dart';
import 'package:mf_flutter/presentation/screens/submit_ticket/submitIssues/viewModels/submit_issues_vm.dart';
import 'package:provider/provider.dart';

final providers = [
  ChangeNotifierProvider<MutualFundsVM>(create: (context) => MutualFundsVM()),
  ChangeNotifierProvider<NativeMedium>(create: (context) => NativeMedium()),
  ChangeNotifierProvider<PopularFundsVM>(create: (context) => PopularFundsVM()),
  ChangeNotifierProvider<WatchListVM>(create: (context) => WatchListVM()),
  ChangeNotifierProvider<SearchFilterVM>(create: (context) => SearchFilterVM()),
  ChangeNotifierProvider<InvestmentCalculatorVM>(create: (context) => InvestmentCalculatorVM()),
  ChangeNotifierProvider<NomineeListVM>(create: (context) => NomineeListVM()),
  ChangeNotifierProvider<ConfirmOtpVM>(create: (context) => ConfirmOtpVM()),
  ChangeNotifierProvider<ActiveMfVm>(create: (context) => ActiveMfVm()),
  ChangeNotifierProvider<OneTimeVM>(create: (context) => OneTimeVM()),
  ChangeNotifierProvider<CountryBirthVm>(create: (context) => CountryBirthVm()),
  ChangeNotifierProvider<UploadDocumentVM>(create: (context) => UploadDocumentVM()),
  ChangeNotifierProvider<CountryBirthVm>(create: (context) => CountryBirthVm()),
  ChangeNotifierProvider<SubmittedPaymentVM>(create: (context) => SubmittedPaymentVM()),
  ChangeNotifierProvider<OrderFilterVM>(create: (context) => OrderFilterVM()),
  ChangeNotifierProvider<PortfolioProvider>(create: (context) => PortfolioProvider()),
  ChangeNotifierProvider<SubmitIssuesVm>(create: (context) => SubmitIssuesVm()),
  ChangeNotifierProvider<AllTransactionListVM>(create: (context) => AllTransactionListVM()),
  ChangeNotifierProvider<FundDetailVM>(create: (context) => FundDetailVM()),
  ChangeNotifierProvider<BankListVM>(create: (context) => BankListVM()),
  ChangeNotifierProvider<AddBankAccountVM>(create: (context) => AddBankAccountVM()),
  ChangeNotifierProvider<PortfolioDetailVM>(create: (context) => PortfolioDetailVM()),
];
