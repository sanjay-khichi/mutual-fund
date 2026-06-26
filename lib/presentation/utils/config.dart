// ignore: constant_identifier_names
enum Flavor { DEV, PROD, UAT }

class Config {
  static Flavor appFlavor = Flavor.UAT;

  static String get baseAaiUrl {
    switch (appFlavor) {
      case Flavor.DEV:
        return 'http://13.235.156.97:5004/';
      case Flavor.PROD:
        return 'http://13.235.156.97';

      case Flavor.UAT:
        return 'https://appreciate-app-instruments.pacewisdom.in/';
      default:
        return 'http://13.235.156.97:5004/';
    }
  }

  static String get baseAruUrl {
    switch (appFlavor) {
      case Flavor.DEV:
        return 'http://13.235.156.97:5014/';
      case Flavor.PROD:
        return 'http://13.235.156.97:5014/';

      case Flavor.UAT:
        return 'https://appreciate-rkd-user-app.pacewisdom.in/';
      default:
        return 'http://13.235.156.97:5014/';
    }
  }

  static String get baseAusUrl {
    switch (appFlavor) {
      case Flavor.DEV:
        return 'https://appreciate-user-services-dev.pacewisdom.in/';
      case Flavor.PROD:
        return 'https://appreciate-user-services-dev.pacewisdom.in/';

      case Flavor.UAT:
        return 'https://appreciate-user-services.pacewisdom.in/';
      default:
        return 'https://appreciate-user-services-dev.pacewisdom.in/';
    }
  }

  static String get baseAmfUrl {
    switch (appFlavor) {
      case Flavor.DEV:
        return 'https://appreciate-mutual-funds-api-dev.pacewisdom.in/';
      case Flavor.PROD:
        return 'https://appreciate-mutual-funds-api-dev.pacewisdom.in/';

      case Flavor.UAT:
        return 'https://appreciate-mutual-funds.pacewisdom.in/';
      default:
        return 'https://appreciate-mutual-funds-api-dev.pacewisdom.in/';
    }
  }

  static String get baseAomUrl {
    switch (appFlavor) {
      case Flavor.DEV:
        return 'https://appreciate-order-management-dev.pacewisdom.in/';
      case Flavor.PROD:
        return 'https://appreciate-order-management-dev.pacewisdom.in/';

      case Flavor.UAT:
        return 'https://appreciate-order-management.pacewisdom.in/';
      default:
        return 'https://appreciate-order-management-dev.pacewisdom.in/';
    }
  }

  static String get basePaymentUrl {
    switch (appFlavor) {
      case Flavor.DEV:
        return 'http://13.235.156.97:5006/';
      case Flavor.PROD:
        return 'http://13.235.156.97:5006/';
      case Flavor.UAT:
        return 'https://appreciate-order-management.pacewisdom.in/';
      default:
        return 'http://13.235.156.97:5006/';
    }
  }

  static String get baseNomineeUrl {
    switch (appFlavor) {
      case Flavor.DEV:
        return 'https://appreciate-mutual-funds-api-dev.pacewisdom.in/';
      case Flavor.PROD:
        return 'https://appreciate-mutual-funds-api-dev.pacewisdom.in/';
      case Flavor.UAT:
        return 'https://appreciate-mutual-funds.pacewisdom.in/';
      default:
        return 'https://appreciate-mutual-funds-api-dev.pacewisdom.in/';
    }
  }

  static String get baseAOTPmUrl {
    switch (appFlavor) {
      case Flavor.DEV:
        return 'https://appreciate-otp-module-dev.pacewisdom.in/';
      case Flavor.PROD:
        return 'https://appreciate-otp-module-dev.pacewisdom.in/';

      case Flavor.UAT:
        return 'https://appreciate-otp-module.pacewisdom.in/';
      default:
        return 'https://appreciate-otp-module-dev.pacewisdom.in/';
    }
  }

  static String get baseSifiUrl {

    switch (appFlavor) {
      case Flavor.DEV:
        return 'https://appreciate-sifi-dev.pacewisdom.in';
      case Flavor.PROD:
        return 'https://appreciate-sifi-dev.pacewisdom.in';

      case Flavor.UAT:
        return 'https://appreciate-sifi.pacewisdom.in';
      default:
        return 'https://appreciate-sifi.pacewisdom.in';
    }
  }
}
