class VerificationIdTypes {
  static const idCard = 'ID Card';
  static const passport = 'Passport';
  static const passportVisaPermit = 'Passport + Visa / Residence Permit';
  static const driversLicense = "Driver's License";

  static const options = <String>[
    idCard,
    passport,
    passportVisaPermit,
    driversLicense,
  ];

  static const _legacyIdCard = 'Identity Card / National ID';
  static const _legacyDriverLicense = 'Driver License';
  static const _legacyResidentPermit = 'Resident Permit';

  static String normalize(String? idType) {
    switch (idType?.trim()) {
      case idCard:
      case _legacyIdCard:
        return idCard;
      case passport:
        return passport;
      case passportVisaPermit:
      case _legacyResidentPermit:
        return passportVisaPermit;
      case driversLicense:
      case _legacyDriverLicense:
        return driversLicense;
      default:
        return '';
    }
  }

  static bool isPassport(String? idType) => normalize(idType) == passport;

  static bool allowsNoExpiry(String? idType) => normalize(idType) == idCard;

  static String toTevauCode(String? idType) {
    // Tevau identityCardType: 1 = ID Card, 2 = Passport,
    // 3 = Passport + Non-Tourist Visa / Non-Chinese Residence Permit,
    // 4 = Driver's License.
    switch (normalize(idType)) {
      case passport:
        return '2';
      case passportVisaPermit:
        return '3';
      case driversLicense:
        return '4';
      case idCard:
      default:
        return '1';
    }
  }
}
