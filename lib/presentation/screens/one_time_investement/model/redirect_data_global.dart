import 'one_time_redirect_params.dart';

class RedirectOneTimeData {
  static final RedirectOneTimeData _instance = RedirectOneTimeData._internal();
  RedirectOneTimeData._internal();
  factory RedirectOneTimeData() {
    return _instance;
  }
  RedirectOneTimeParam data = RedirectOneTimeParam();
}
