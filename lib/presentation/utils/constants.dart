import 'config.dart';

final kToday = DateTime.now();
final kFirstDay = DateTime(kToday.year - 5, kToday.month, kToday.day);
final kLastDay = DateTime(kToday.year + 5, kToday.month, kToday.day);

const String y1 = '1Y';
const String y3 = '3Y';
const String y5 = '5Y';
const String m6 = '6M';
const String m3 = '3M';
const String m1 = "1M";

const String failed_const = 'failed';
const String completed = 'completed';
const String pending = 'pending';

class Constants {
  static String baseAaiUrl = Config.baseAaiUrl;
  static String baseAruUrl = Config.baseAruUrl;
  static String baseNomineeMFUrl = Config.baseAmfUrl;
  static String baseAusUrl = Config.baseAusUrl;
  static String baseAmfUrl = Config.baseAmfUrl;
  static String baseAOTPmUrl = Config.baseAOTPmUrl;
  static String baseAomUrl = Config.baseAomUrl;
  static String basePaymentUrl = Config.basePaymentUrl;
  static String baseNomineeUrl = Config.baseNomineeUrl;
  static String baseSifiUrl = Config.baseSifiUrl;
  static String paymentStatusUrl = "${basePaymentUrl}payment/get_billdesk_payment_status/";
}
