import 'package:flutter/cupertino.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/model/country_list_model.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
class CountryBirthVm extends ChangeNotifier {
  Data countryIndex = Data(name: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)!.current_country);
  Data get getCountryIndex => countryIndex;
  set setCountryIndex(Data val) {
    countryIndex = val;
    notifyListeners();
  }

  void refreshCountryData() {
    countryIndex = Data(name: AppLocalizations.of(NavigationService.navigatorKey.currentContext!)!.current_country);
  }
}
