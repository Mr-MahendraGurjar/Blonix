///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsHi with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsHi({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.hi,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <hi>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsHi _root = this; // ignore: unused_field

	@override 
	TranslationsHi $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsHi(meta: meta ?? this.$meta);

	// Translations
	@override late final _TranslationsWelcomeHi welcome = _TranslationsWelcomeHi._(_root);
	@override late final _TranslationsOnboardingHi onboarding = _TranslationsOnboardingHi._(_root);
	@override late final _TranslationsButtonsHi buttons = _TranslationsButtonsHi._(_root);
	@override late final _TranslationsAuthHi auth = _TranslationsAuthHi._(_root);
	@override late final _TranslationsDashboardHi dashboard = _TranslationsDashboardHi._(_root);
	@override late final _TranslationsEarnHi earn = _TranslationsEarnHi._(_root);
	@override late final _TranslationsProfileHi profile = _TranslationsProfileHi._(_root);
	@override late final _TranslationsVerificationHi verification = _TranslationsVerificationHi._(_root);
	@override late final _TranslationsCardDetailHi card_detail = _TranslationsCardDetailHi._(_root);
	@override late final _TranslationsCardSettingsHi card_settings = _TranslationsCardSettingsHi._(_root);
	@override late final _TranslationsLimitsHi limits = _TranslationsLimitsHi._(_root);
	@override late final _TranslationsCloseCardHi close_card = _TranslationsCloseCardHi._(_root);
	@override late final _TranslationsChangeCardNameHi change_card_name = _TranslationsChangeCardNameHi._(_root);
	@override late final _TranslationsBindCardHi bind_card = _TranslationsBindCardHi._(_root);
	@override late final _TranslationsSecurityHi security = _TranslationsSecurityHi._(_root);
	@override late final _TranslationsCreatePasskeyHi create_passkey = _TranslationsCreatePasskeyHi._(_root);
	@override late final _TranslationsCardsHi cards = _TranslationsCardsHi._(_root);
	@override late final _TranslationsBottomNavHi bottom_nav = _TranslationsBottomNavHi._(_root);
	@override late final _TranslationsHubHi hub = _TranslationsHubHi._(_root);
	@override late final _TranslationsSuccessScreenHi success_screen = _TranslationsSuccessScreenHi._(_root);
	@override late final _TranslationsBenefitsHi benefits = _TranslationsBenefitsHi._(_root);
	@override late final _TranslationsApplyCardHi apply_card = _TranslationsApplyCardHi._(_root);
	@override late final _TranslationsCommonHi common = _TranslationsCommonHi._(_root);
	@override late final _TranslationsDepositHi deposit = _TranslationsDepositHi._(_root);
	@override late final _TranslationsSendHi send = _TranslationsSendHi._(_root);
	@override late final _TranslationsReferralHi referral = _TranslationsReferralHi._(_root);
}

// Path: welcome
class _TranslationsWelcomeHi implements TranslationsWelcomeEn {
	_TranslationsWelcomeHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonix में आपका स्वागत है';
}

// Path: onboarding
class _TranslationsOnboardingHi implements TranslationsOnboardingEn {
	_TranslationsOnboardingHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsOnboardingPage1Hi page1 = _TranslationsOnboardingPage1Hi._(_root);
	@override late final _TranslationsOnboardingPage2Hi page2 = _TranslationsOnboardingPage2Hi._(_root);
	@override late final _TranslationsOnboardingPage3Hi page3 = _TranslationsOnboardingPage3Hi._(_root);
}

// Path: buttons
class _TranslationsButtonsHi implements TranslationsButtonsEn {
	_TranslationsButtonsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get get_started => 'शुरू करें';
	@override String get login => 'लॉग इन';
	@override String get continue_action => 'जारी रखें';
	@override String get sign_up => 'साइन अप';
	@override String get register => 'रजिस्टर';
	@override String get send => 'भेजें';
	@override String get deposit => 'जमा';
	@override String get scan => 'स्कैन';
	@override String get earn => 'कमाएं';
	@override String get more => 'अधिक';
	@override String get apply_now => 'अभी आवेदन करें';
	@override String get go_referral => 'रेफरल पर जाएं';
	@override String get cancel => 'रद्द करें';
	@override String get logout => 'लॉग आउट';
	@override String get withdraw => 'निकालें';
}

// Path: auth
class _TranslationsAuthHi implements TranslationsAuthEn {
	_TranslationsAuthHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsAuthSignInHi sign_in = _TranslationsAuthSignInHi._(_root);
	@override late final _TranslationsAuthSignUpHi sign_up = _TranslationsAuthSignUpHi._(_root);
	@override late final _TranslationsAuthLogoutDialogHi logout_dialog = _TranslationsAuthLogoutDialogHi._(_root);
	@override late final _TranslationsAuthBiometricHi biometric = _TranslationsAuthBiometricHi._(_root);
	@override late final _TranslationsAuthForgotPasswordHi forgot_password = _TranslationsAuthForgotPasswordHi._(_root);
	@override late final _TranslationsAuthOtpHi otp = _TranslationsAuthOtpHi._(_root);
	@override late final _TranslationsAuthResetPasswordHi reset_password = _TranslationsAuthResetPasswordHi._(_root);
	@override late final _TranslationsAuthMpinHi mpin = _TranslationsAuthMpinHi._(_root);
	@override late final _TranslationsAuthEnterMpinHi enter_mpin = _TranslationsAuthEnterMpinHi._(_root);
	@override late final _TranslationsAuthForgotMpinHi forgot_mpin = _TranslationsAuthForgotMpinHi._(_root);
	@override late final _TranslationsAuthPhoneLoginHi phone_login = _TranslationsAuthPhoneLoginHi._(_root);
}

// Path: dashboard
class _TranslationsDashboardHi implements TranslationsDashboardEn {
	_TranslationsDashboardHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'मेरा डैशबोर्ड';
	@override String get total_balance => 'कुल शेष';
	@override String get transaction_history => 'लेनदेन इतिहास';
	@override String get monthly => 'मासिक';
	@override late final _TranslationsDashboardApplyCardHi apply_card = _TranslationsDashboardApplyCardHi._(_root);
	@override late final _TranslationsDashboardPhysicalCardHi physical_card = _TranslationsDashboardPhysicalCardHi._(_root);
	@override late final _TranslationsDashboardTeamUpHi team_up = _TranslationsDashboardTeamUpHi._(_root);
	@override late final _TranslationsDashboardDepositHi deposit = _TranslationsDashboardDepositHi._(_root);
	@override late final _TranslationsDashboardSendHi send = _TranslationsDashboardSendHi._(_root);
}

// Path: earn
class _TranslationsEarnHi implements TranslationsEarnEn {
	_TranslationsEarnHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsEarnWithdrawHi withdraw = _TranslationsEarnWithdrawHi._(_root);
}

// Path: profile
class _TranslationsProfileHi implements TranslationsProfileEn {
	_TranslationsProfileHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रोफ़ाइल';
	@override String get loading => 'लोड हो रहा है...';
	@override late final _TranslationsProfileReferralHi referral = _TranslationsProfileReferralHi._(_root);
	@override late final _TranslationsProfileSecurityHi security = _TranslationsProfileSecurityHi._(_root);
	@override late final _TranslationsProfilePaymentHi payment = _TranslationsProfilePaymentHi._(_root);
	@override late final _TranslationsProfileGeneralHi general = _TranslationsProfileGeneralHi._(_root);
	@override late final _TranslationsProfileActionHi action = _TranslationsProfileActionHi._(_root);
	@override String get change_email => 'ईमेल बदलें';
	@override String get new_email_address => 'नया ईमेल पता';
	@override String get enter_new_email => 'नया ईमेल दर्ज करें';
	@override String get otp_code => 'ओटीपी कोड';
	@override String get send_otp => 'ओटीपी भेजें';
	@override String get verify_update => 'सत्यापित करें और अपडेट करें';
	@override String get uid => 'यूआईडी';
	@override String get set_nickname => 'उपनाम सेट करें';
	@override String get enter_nickname => 'उपनाम दर्ज करें';
	@override String get identity_verification => 'पहचान सत्यापन';
	@override String get account_verification => 'खाता सत्यापन';
	@override String get save => 'सहेजें';
	@override String get delete_account => 'खाता हटाएं';
	@override String get profile => 'प्रोफ़ाइल';
	@override String get no_nickname => 'कोई उपनाम नहीं';
	@override String get uid_label => 'UID :';
	@override String get uid_copied => 'UID क्लिपबोर्ड पर कॉपी किया गया';
}

// Path: verification
class _TranslationsVerificationHi implements TranslationsVerificationEn {
	_TranslationsVerificationHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'खाता सत्यापन';
	@override late final _TranslationsVerificationIntroHi intro = _TranslationsVerificationIntroHi._(_root);
	@override late final _TranslationsVerificationFormHi form = _TranslationsVerificationFormHi._(_root);
	@override late final _TranslationsVerificationScanHi scan = _TranslationsVerificationScanHi._(_root);
	@override late final _TranslationsVerificationStepsHi steps = _TranslationsVerificationStepsHi._(_root);
}

// Path: card_detail
class _TranslationsCardDetailHi implements TranslationsCardDetailEn {
	_TranslationsCardDetailHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get expiry_date => 'समाप्ति तिथि';
	@override String get card_holder => 'कार्ड धारक';
	@override String get cvv_code => 'सीवीवी कोड';
	@override String get virtual_card => 'वर्चुअल कार्ड';
	@override String get physical_card => 'भौतिक कार्ड';
}

// Path: card_settings
class _TranslationsCardSettingsHi implements TranslationsCardSettingsEn {
	_TranslationsCardSettingsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'सेटिंग्स';
	@override String get virtual_card => 'वर्चुअल कार्ड';
	@override String get physical_card => 'भौतिक कार्ड';
	@override String get card_number_cvv => 'कार्ड नंबर और सीवीवी';
	@override String get pin_atm => 'पिन / एटीएम निकासी पासवर्ड';
	@override String get freeze_card => 'कार्ड फ्रीज करें';
	@override String get limit => 'सीमा';
	@override String get change_card_name => 'कार्ड का नाम बदलें';
	@override String get close_card => 'कार्ड बंद करें';
}

// Path: limits
class _TranslationsLimitsHi implements TranslationsLimitsEn {
	_TranslationsLimitsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'सीमाएं';
	@override String get non_atm => 'गैर-एटीएम लेनदेन';
	@override String get per_transaction => 'प्रति लेनदेन सीमा';
	@override String get daily => 'दैनिक सीमा';
	@override String get monthly => 'मासिक सीमा';
	@override String get yearly_limit => 'वार्षिक सीमा';
	@override String get failed_to_load => 'सीमाएं लोड करने में विफल';
}

// Path: close_card
class _TranslationsCloseCardHi implements TranslationsCloseCardEn {
	_TranslationsCloseCardHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => ' अपना कार्ड बंद करें';
	@override String get attention => 'ध्यान दें:';
	@override String get point_1 => '1. कार्ड बंद करने का कार्य अपरिवर्तनीय है';
	@override String get point_2 => '2. कार्ड बंद करने के लिए 2 USD का हैंडलिंग शुल्क लिया जाएगा';
	@override String get point_3 => '3. कृपया ध्यान दें कि कार्ड बंद करने से पहले, शुल्क का भुगतान करने के लिए कार्ड शेष 2 USD रखा जाना चाहिए, अन्यथा कार्ड बंद नहीं हो पाएगा';
	@override String get confirm => 'पुष्टि करें';
	@override String get closed_successfully => 'कार्ड सफलतापूर्वक बंद कर दिया गया';
}

// Path: change_card_name
class _TranslationsChangeCardNameHi implements TranslationsChangeCardNameEn {
	_TranslationsChangeCardNameHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'कार्ड का नाम बदलें';
	@override String get description => 'आप इस कार्ड का नाम संपादित कर सकते हैं, कृपया नीचे दर्ज करें';
	@override String get label => 'कार्ड का नाम';
	@override String get confirm => 'पुष्टि करें';
	@override String get cancel => 'रद्द करें';
}

// Path: bind_card
class _TranslationsBindCardHi implements TranslationsBindCardEn {
	_TranslationsBindCardHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अपना कार्ड बाइंड करें';
	@override String get activation_code => 'सक्रियण कोड';
	@override String get activation_code_hint => 'कृपया दर्ज करें';
	@override String get last_four_digits => 'कार्ड के अंतिम चार अंक';
	@override String get last_four_digits_hint => 'कृपया दर्ज करें';
	@override String get attention => 'ध्यान दें';
	@override late final _TranslationsBindCardPointsHi points = _TranslationsBindCardPointsHi._(_root);
	@override String get next => 'अगला';
	@override String get confirm_title => 'कार्ड बाइंड करने की पुष्टि करें';
	@override String get card_details => 'कार्ड विवरण';
	@override String get card_number => 'कार्ड नंबर';
	@override String get contact_info => 'संपर्क जानकारी';
	@override String get verify_info => 'कृपया सुनिश्चित करें कि सभी जानकारी सही है। कार्ड को सफलतापूर्वक बाइंड करने के बाद, आपकी जानकारी इस कार्ड से लिंक हो जाएगी।';
	@override String get bind_btn => 'कार्ड बाइंड करें';
	@override String get bound_success => 'कार्ड सफलतापूर्वक बाइंड और सक्रिय हो गया!';
	@override String get failed_card_id => 'कार्ड ID पुनर्प्राप्त करने में विफल';
	@override String get dont_go_back => 'कृपया अपने कार्ड प्रक्रिया तक वापस न जाएं';
	@override String get exact_4_digits => 'ठीक 4 अंक होने चाहिए';
	@override String get billing_req => 'बिलिंग पता आवश्यक है';
}

// Path: security
class _TranslationsSecurityHi implements TranslationsSecurityEn {
	_TranslationsSecurityHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'सुरक्षा';
	@override late final _TranslationsSecuritySecurityLevelHi security_level = _TranslationsSecuritySecurityLevelHi._(_root);
	@override late final _TranslationsSecurityAuthenticationMethodsHi authentication_methods = _TranslationsSecurityAuthenticationMethodsHi._(_root);
	@override late final _TranslationsSecurityPhoneAuthenticationHi phone_authentication = _TranslationsSecurityPhoneAuthenticationHi._(_root);
	@override late final _TranslationsSecurityAdvancedSecurityHi advanced_security = _TranslationsSecurityAdvancedSecurityHi._(_root);
	@override late final _TranslationsSecurityAccountManagementHi account_management = _TranslationsSecurityAccountManagementHi._(_root);
}

// Path: create_passkey
class _TranslationsCreatePasskeyHi implements TranslationsCreatePasskeyEn {
	_TranslationsCreatePasskeyHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'पासकी बनाएं';
	@override String get no_password_title => 'कोई पासवर्ड या सत्यापन कोड आवश्यक नहीं';
	@override String get no_password_subtitle => 'केवल अपने चेहरे की पहचान या फिंगरप्रिंट के साथ अपने खाते तक पहुंचें।';
	@override String get more_secure_title => 'पासवर्ड से अधिक सुरक्षित';
	@override String get more_secure_subtitle => 'अपने डिवाइस के आधार पर संपत्ति की सुरक्षा सुनिश्चित करें';
	@override String get cross_device_title => 'क्रॉस-डिवाइस उपयोग';
	@override String get cross_device_subtitle => 'अपने सिंक किए गए डिवाइस पर उसी पासकी का उपयोग करें।';
	@override String get add_new_passkey => 'नई पासकी जोड़ें';
}

// Path: cards
class _TranslationsCardsHi implements TranslationsCardsEn {
	_TranslationsCardsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'कार्ड';
	@override String get virtual_card => 'वर्चुअल कार्ड';
	@override String get physical_card => 'भौतिक कार्ड';
	@override String get card_balance => 'कार्ड शेष';
	@override String get no_transactions => 'अभी तक कोई लेनदेन नहीं';
	@override String get load_more => 'और लोड करें';
	@override String get transaction_history => 'लेनदेन इतिहास';
	@override String get yearly => 'वार्षिक';
	@override late final _TranslationsCardsActionsHi actions = _TranslationsCardsActionsHi._(_root);
	@override late final _TranslationsCardsTopUpHi top_up = _TranslationsCardsTopUpHi._(_root);
	@override late final _TranslationsCardsDetailsHi details = _TranslationsCardsDetailsHi._(_root);
	@override late final _TranslationsCardsDaysHi days = _TranslationsCardsDaysHi._(_root);
	@override late final _TranslationsCardsMonthsHi months = _TranslationsCardsMonthsHi._(_root);
	@override late final _TranslationsCardsTransactionStatusHi transaction_status = _TranslationsCardsTransactionStatusHi._(_root);
	@override late final _TranslationsCardsCardPinHi card_pin = _TranslationsCardsCardPinHi._(_root);
	@override late final _TranslationsCardsTransactionDetailHi transaction_detail = _TranslationsCardsTransactionDetailHi._(_root);
	@override late final _TranslationsCardsCardActionsHi card_actions = _TranslationsCardsCardActionsHi._(_root);
}

// Path: bottom_nav
class _TranslationsBottomNavHi implements TranslationsBottomNavEn {
	_TranslationsBottomNavHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get home => 'होम';
	@override String get card => 'कार्ड';
	@override String get benefits => 'लाभ';
	@override String get hub => 'हब';
}

// Path: hub
class _TranslationsHubHi implements TranslationsHubEn {
	_TranslationsHubHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsHubCategoriesHi categories = _TranslationsHubCategoriesHi._(_root);
	@override late final _TranslationsHubItemsHi items = _TranslationsHubItemsHi._(_root);
	@override String get coming_soon => 'जल्द ही आ रहा है';
	@override String get got_it => 'समझ गया';
	@override String get working_hard => 'हम जल्द ही इस सुविधा को आपके लिए लाने के लिए कड़ी मेहनत कर रहे हैं। अपडेट के लिए बने रहें!';
}

// Path: success_screen
class _TranslationsSuccessScreenHi implements TranslationsSuccessScreenEn {
	_TranslationsSuccessScreenHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get payment_to => 'भुगतान करने के लिए';
	@override String get amount => 'राशि';
	@override String get transition_info => 'संक्रमण जानकारी';
	@override String get view_details => 'अपने संक्रमण विवरण देखें';
	@override String get back_home => 'होम पर वापस जाएं';
}

// Path: benefits
class _TranslationsBenefitsHi implements TranslationsBenefitsEn {
	_TranslationsBenefitsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'लाभ';
	@override String get send_amount => 'राशि भेजें';
	@override String get share_qr => 'QR कोड साझा करें';
	@override String get hot_picks => 'हॉट पिक्स';
	@override String get refer_earn => 'रेफर करें\nऔर कमाएं';
	@override String get commission => '40% तक\nकमीशन!';
	@override String get total_earned => 'कुल कमाई (USDT)';
	@override String get friends_referred => 'रेफर किए गए दोस्त';
	@override String get exclusive_offers => 'विशेष ऑफर';
	@override String get limited_sale => 'सीमित बिक्री \n30% छूट';
	@override String get lets_invite => 'चलो आमंत्रित करें';
	@override String get referral_challenge => 'रेफरल\nचैलेंज';
	@override String get limited_offer => 'सीमित ऑफर';
	@override String get use_p2p => 'P2P का उपयोग करें';
	@override String get get_free => 'मुफ्त प्राप्त करें';
	@override String get card => 'कार्ड';
	@override String get p2p_desc => 'हमारा Blonix कार्ड मुफ्त में पाने के लिए\nसीमित समय का ऑफर!';
	@override String get last_period => 'अंतिम अवधि: 25 - 12 - 2025';
}

// Path: apply_card
class _TranslationsApplyCardHi implements TranslationsApplyCardEn {
	_TranslationsApplyCardHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'कार्ड आवेदन आदेश';
	@override String get in_progress => 'प्रगति में';
	@override String get in_progress_desc => 'आपका आवेदन प्रक्रिया में है, आपको जल्द ही एक अपडेट मिलेगा';
	@override String get back_home => 'होम पर वापस जाएं';
	@override String get success => 'आवेदन सफल';
	@override String get success_desc => 'आपका आवेदन सफलतापूर्वक पूर्ण हो गया है,\nआप अपने BLONIX कार्ड का उपयोग शुरू कर सकते हैं';
	@override String get view_card => 'कार्ड देखें';
	@override String get billing_address => 'बिलिंग पता';
	@override String get postal_address => 'डाक पता';
	@override String get country_region => 'देश या क्षेत्र';
	@override String get search => 'खोजें';
	@override String get start_typing => 'खोजने के लिए टाइप करना शुरू करें';
	@override String get title_label => 'शीर्षक';
	@override String get first_name => 'पहला नाम';
	@override String get last_name => 'अंतिम नाम';
	@override String get city => 'शहर (अंग्रेजी)';
	@override String get province => 'प्रांत/राज्य';
	@override String get email => 'ईमेल';
	@override String get required => 'आवश्यक';
	@override String get invalid_email => 'अमान्य ईमेल';
	@override String get address_label => 'पता (अंग्रेजी)';
	@override String get postal_code => 'पोस्टल कोड';
	@override String get phone_number => 'फ़ोन नंबर';
	@override String get continue_btn => 'जारी रखें';
	@override String get pay => 'भुगतान करें';
	@override String get type => 'प्रकार';
	@override String get virtual_card => 'वर्चुअल कार्ड';
	@override String get physical_card => 'भौतिक कार्ड';
	@override String get subtotal => 'उप-योग';
	@override String get promo_code => 'प्रोमो कोड';
	@override String get enter_promo => 'प्रोमो कोड दर्ज करें';
	@override String get discount => 'छूट';
	@override String get total => 'कुल';
	@override String get add_billing_err => 'कृपया बिलिंग पता जोड़ें';
	@override String get add_postal_err => 'कृपया डाक पता जोड़ें';
	@override String get success_msg => 'कार्ड आवेदन सफलतापूर्वक जमा किया गया';
	@override String get add_billing_address => 'कृपया बिलिंग पता जोड़ें';
	@override String get add_postal_address => 'कृपया डाक पता जोड़ें';
	@override String get auth_token_missing => 'प्रमाणीकरण टोकन गायब है';
	@override String get user_email_missing => 'उपयोगकर्ता ईमेल गायब है। कृपया प्रोफ़ाइल अपडेट करें या बिलिंग पते में दर्ज करें।';
	@override String get something_went_wrong => 'कुछ गलत हो गया';
}

// Path: common
class _TranslationsCommonHi implements TranslationsCommonEn {
	_TranslationsCommonHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get retry => 'पुनः प्रयास करें';
	@override String get unknown => 'अज्ञात';
	@override String get copied_to_clipboard => 'क्लिपबोर्ड पर कॉपी किया गया';
	@override String get error => 'त्रुटि';
	@override String get ok => 'ठीक है';
	@override String get gallery => 'गैलरी';
	@override String get camera => 'कैमरा';
	@override String get share => 'साझा करें';
	@override String get save => 'सहेजें';
	@override String get more => 'अधिक';
	@override String get failed_to_pick_image => 'छवि चुनने में विफल';
	@override String get email_not_found => 'ईमेल नहीं मिला';
	@override String get email_session_lost => 'ईमेल सत्र खो गया';
	@override String get please_enter_email => 'कृपया अपना ईमेल दर्ज करें';
	@override String get error_prefix => 'त्रुटि';
	@override String get image_saved_to_gallery => 'छवि गैलरी में सहेजी गई';
	@override String get failed_to_save_image => 'छवि सहेजने में विफल';
	@override String get passwords_do_not_match => 'पासवर्ड मेल नहीं खाते';
	@override String get session_expired => 'सत्र समाप्त हो गया';
	@override String get nickname_cannot_be_empty => 'उपनाम खाली नहीं हो सकता';
	@override String get approved => 'अनुमोदित';
	@override String get new_password_length => 'नया पासवर्ड कम से कम 6 वर्णों का होना चाहिए';
}

// Path: deposit
class _TranslationsDepositHi implements TranslationsDepositEn {
	_TranslationsDepositHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get deposit_usd => 'USD जमा करें';
	@override String get select_method => 'एक विधि चुनें';
	@override String get deposited_note => 'जमा किया गया USD निकासी के लिए उपलब्ध नहीं है';
	@override String get on_chain_deposit => 'ऑन-चेन जमा';
	@override String get binance_pay => 'Binance Pay';
	@override String get network => 'नेटवर्क';
	@override String get share => 'साझा करें';
	@override String get select_network => 'नेटवर्क चुनें';
	@override String get fee => 'शुल्क';
	@override String get est_arrival => 'अनुमानित आगमन';
	@override String get address => 'पता';
	@override String get address_copied => 'पता क्लिपबोर्ड पर कॉपी किया गया';
	@override String get minimum_deposit => 'न्यूनतम जमा';
	@override String get contract_address => 'अनुबंध पता';
	@override String get send_only_network => 'केवल {network} संपत्ति इस पते पर भेजें। अन्य संपत्ति भेजने से स्थायी नुकसान हो सकता है।';
}

// Path: send
class _TranslationsSendHi implements TranslationsSendEn {
	_TranslationsSendHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get scan_qr_code => 'QR कोड स्कैन करें';
	@override String get scan_qr_to_transfer => 'स्थानांतरित करने के लिए QR कोड स्कैन करें';
	@override String get receive => 'प्राप्त करें';
	@override String get gallery => 'गैलरी';
	@override String get select_country => 'देश चुनें';
	@override String get bank_account => 'बैंक खाता';
	@override String get country_region => 'देश/क्षेत्र';
	@override String get next => 'अगला';
	@override String get set_amount => 'राशि निर्धारित करें';
	@override String get continue_action => 'जारी रखें';
	@override String get share_qr_code => 'QR कोड साझा करें';
	@override String get scan_to_pay => 'भुगतान करने के लिए Blonix ऐप से स्कैन करें';
	@override String get receive_crypto_wallet => 'अपने वॉलेट में Blonix उपयोगकर्ताओं से क्रिप्टो प्राप्त करें';
	@override String get receive_crypto_pay => 'भुगतान करने के लिए Blonix ऐप से क्रिप्टो प्राप्त करें';
	@override String get edit_amount => 'राशि संपादित करें';
	@override String get add_recipient => 'प्राप्तकर्ता जोड़ें';
	@override String get recipient_name => 'प्राप्तकर्ता का नाम';
	@override String get enter_name => 'नाम दर्ज करें';
	@override String get bank_name => 'बैंक का नाम';
	@override String get enter_bank_name => 'बैंक का नाम दर्ज करें';
	@override String get swift_code => 'SWIFT कोड';
	@override String get enter_swift_code => 'SWIFT कोड दर्ज करें';
	@override String get account_number => 'खाता संख्या';
	@override String get enter_account_number => 'खाता संख्या दर्ज करें';
	@override late final _TranslationsSendShareLabelsHi share_labels = _TranslationsSendShareLabelsHi._(_root);
	@override String get qr_default_title => 'BLONIX';
	@override String get qr_default_subtitle => 'सहेजें';
	@override String get payment_qr_code_subject => 'BLONIX भुगतान QR कोड';
	@override String get pay_me_via_blonix => 'BLONIX के माध्यम से मुझे {amount} {tokenSymbol} भुगतान करें';
}

// Path: referral
class _TranslationsReferralHi implements TranslationsReferralEn {
	_TranslationsReferralHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get invite_friends => 'दोस्तों को आमंत्रित करें';
	@override String get invite_now => 'अभी आमंत्रित करें';
	@override String get how_to_refer => 'कैसे रेफर करें';
	@override String get refer_earn_up_to => 'रेफर करें और कमाएं \nतक ';
	@override String get commission_label => 'कमीशन';
	@override String get share_referral_link => 'अपना रेफरल लिंक साझा करें और USDT पुरस्कार कमाना शुरू करें';
	@override String get claim => 'दावा करें';
	@override String get ready_to_claim => 'दावा करने के लिए तैयार';
	@override String get referral_code => 'रेफरल कोड';
	@override String get referral_link => 'रेफरल लिंक';
	@override String get referral_rules => 'रेफरल नियम';
	@override late final _TranslationsReferralRulesHi rules = _TranslationsReferralRulesHi._(_root);
}

// Path: onboarding.page1
class _TranslationsOnboardingPage1Hi implements TranslationsOnboardingPage1En {
	_TranslationsOnboardingPage1Hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'तेज़ और आसान क्रिप्टो\nभुगतान समाधान।';
	@override String get description => 'डिजिटल बैंकों के माध्यम से\nखर्च के तरीके और वित्तीय प्रबंधन';
}

// Path: onboarding.page2
class _TranslationsOnboardingPage2Hi implements TranslationsOnboardingPage2En {
	_TranslationsOnboardingPage2Hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'सुरक्षित लेनदेन\nआपकी उंगलियों पर';
	@override String get description => 'डिजिटल बैंकों के माध्यम से\nखर्च के तरीके और वित्तीय प्रबंधन';
}

// Path: onboarding.page3
class _TranslationsOnboardingPage3Hi implements TranslationsOnboardingPage3En {
	_TranslationsOnboardingPage3Hi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अपने क्रिप्टो पोर्टफोलियो\nको आसानी से प्रबंधित करें';
	@override String get description => 'डिजिटल बैंकों के माध्यम से\nखर्च के तरीके और वित्तीय प्रबंधन';
}

// Path: auth.sign_in
class _TranslationsAuthSignInHi implements TranslationsAuthSignInEn {
	_TranslationsAuthSignInHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अपने खाते में साइन इन करें';
	@override String get subtitle => 'लॉग इन करने के लिए अपना ईमेल और पासवर्ड दर्ज करें';
	@override String get email_hint => 'mailali@gmail.com';
	@override String get email_label => 'ईमेल';
	@override String get password_hint => '***********';
	@override String get password_label => 'पासवर्ड';
	@override String get forgot_password => 'पासवर्ड भूल गए?';
	@override String get no_account => 'खाता नहीं है?  ';
	@override String get or_login_with => 'या इसके साथ लॉग इन करें';
	@override String get google_title => 'Google';
	@override String get phone_title => 'फ़ोन नंबर';
	@override late final _TranslationsAuthSignInValidatorsHi validators = _TranslationsAuthSignInValidatorsHi._(_root);
}

// Path: auth.sign_up
class _TranslationsAuthSignUpHi implements TranslationsAuthSignUpEn {
	_TranslationsAuthSignUpHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'साइन अप';
	@override String get subtitle => 'जारी रखने के लिए एक खाता बनाएँ!';
	@override String get repeat_password_hint => '***********';
	@override String get repeat_password_label => 'पासवर्ड दोहराएं';
	@override String get already_account => 'क्या आपके पास पहले से एक खाता है? ';
	@override String get any_referral => 'कोई रेफरल? ';
	@override String get apply_code => 'कोड लागू करें';
	@override late final _TranslationsAuthSignUpReferalHi referal = _TranslationsAuthSignUpReferalHi._(_root);
	@override String get or_sign_up_with => 'या इसके साथ साइन अप करें';
	@override late final _TranslationsAuthSignUpValidatorsHi validators = _TranslationsAuthSignUpValidatorsHi._(_root);
}

// Path: auth.logout_dialog
class _TranslationsAuthLogoutDialogHi implements TranslationsAuthLogoutDialogEn {
	_TranslationsAuthLogoutDialogHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'लॉग आउट';
	@override String get content => 'क्या आप वाकई लॉग आउट करना चाहते हैं?';
}

// Path: auth.biometric
class _TranslationsAuthBiometricHi implements TranslationsAuthBiometricEn {
	_TranslationsAuthBiometricHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonix अनलॉक करें';
	@override String subtitle({required Object biometricType}) => 'अपने खाते तक पहुँचने के लिए ${biometricType} का उपयोग करें';
	@override late final _TranslationsAuthBiometricTypesHi types = _TranslationsAuthBiometricTypesHi._(_root);
	@override String get error_auth => 'प्रमाणीकरण विफल। कृपया पुन: प्रयास करें।';
	@override String get error_generic => 'एक त्रुटि हुई। कृपया पुन: प्रयास करें।';
	@override String get try_again => 'पुनः प्रयास करें';
}

// Path: auth.forgot_password
class _TranslationsAuthForgotPasswordHi implements TranslationsAuthForgotPasswordEn {
	_TranslationsAuthForgotPasswordHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'पासवर्ड भूल गए';
	@override String get subtitle => 'पासवर्ड रीसेट के लिए ओटीपी प्राप्त करने के लिए अपना ईमेल दर्ज करें';
	@override String get send_otp => 'ओटीपी भेजें';
}

// Path: auth.otp
class _TranslationsAuthOtpHi implements TranslationsAuthOtpEn {
	_TranslationsAuthOtpHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'सत्यापन';
	@override String get subtitle => 'हमने आपके ईमेल पर सत्यापन कोड भेज दिया है';
	@override String get validator => 'कृपया एक मान्य 6-अंकीय कोड दर्ज करें';
	@override String get error_missing_password => 'पंजीकरण के लिए पासवर्ड गायब है';
}

// Path: auth.reset_password
class _TranslationsAuthResetPasswordHi implements TranslationsAuthResetPasswordEn {
	_TranslationsAuthResetPasswordHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'पासवर्ड रीसेट करें';
	@override String get subtitle => 'नया पासवर्ड दर्ज करें और लॉग इन करें';
	@override String get new_password_label => 'नया पासवर्ड';
	@override String get confirm_password_label => '*नए पासवर्ड की पुष्टि करें';
	@override String get change_button => 'पासवर्ड बदलें';
	@override late final _TranslationsAuthResetPasswordValidatorsHi validators = _TranslationsAuthResetPasswordValidatorsHi._(_root);
}

// Path: auth.mpin
class _TranslationsAuthMpinHi implements TranslationsAuthMpinEn {
	_TranslationsAuthMpinHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Set mPIN';
	@override String get optional => '(Optional)';
	@override String get description => 'Set you security pin for account authentication & security';
	@override String get enter_new_pin => 'Enter the New Pin';
	@override String get re_enter_pin => 'Re-Enter Pin';
	@override String get set_pin => 'Set Pin';
	@override String get skip => 'Skip';
	@override String get pin_required => 'Please enter a 4-digit PIN';
	@override String get pin_mismatch => 'PINs do not match';
}

// Path: auth.enter_mpin
class _TranslationsAuthEnterMpinHi implements TranslationsAuthEnterMpinEn {
	_TranslationsAuthEnterMpinHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enter mPin';
	@override String get subtitle => 'Enter mPin to get into the app';
	@override String get enter_mpin_label => 'Enter mPin';
	@override String get forgot_mpin => 'Forgot mPin?';
	@override String get pin_required => 'Please enter your 4-digit PIN';
	@override String get invalid_pin => 'Invalid PIN. Please try again.';
}

// Path: auth.forgot_mpin
class _TranslationsAuthForgotMpinHi implements TranslationsAuthForgotMpinEn {
	_TranslationsAuthForgotMpinHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Forgot mPin';
	@override String get subtitle => 'Reset your security PIN using OTP verification';
	@override String get send_otp => 'Send OTP';
	@override String get send_otp_description => 'We\'ll send an OTP to your registered email to reset your PIN';
	@override String get reset_pin => 'Reset Pin';
}

// Path: auth.phone_login
class _TranslationsAuthPhoneLoginHi implements TranslationsAuthPhoneLoginEn {
	_TranslationsAuthPhoneLoginHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Log In via Phone Number';
	@override String get subtitle => 'Enter your phone number to log in to your account';
	@override String get phone_label => 'Phone Number';
	@override String get phone_hint => 'Enter phone number';
	@override String get send_otp => 'Send OTP';
	@override String get no_account => 'Don\'t have an account? ';
	@override String get otp_subtitle => 'We\'ve sent you the verification code on your phone';
	@override late final _TranslationsAuthPhoneLoginValidatorsHi validators = _TranslationsAuthPhoneLoginValidatorsHi._(_root);
}

// Path: dashboard.apply_card
class _TranslationsDashboardApplyCardHi implements TranslationsDashboardApplyCardEn {
	_TranslationsDashboardApplyCardHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get apply_for => 'आवेदन करें';
	@override String get card_today => 'कार्ड आज ही!';
	@override String get subtitle => 'आज ही अपनी क्रिप्टो खर्च यात्रा शुरू करें';
	@override String get title => 'कार्ड चुनें';
	@override late final _TranslationsDashboardApplyCardVirtualCardHi virtual_card = _TranslationsDashboardApplyCardVirtualCardHi._(_root);
	@override late final _TranslationsDashboardApplyCardPhysicalCardHi physical_card = _TranslationsDashboardApplyCardPhysicalCardHi._(_root);
	@override String get apply_button => 'कार्ड आवेदन • ';
	@override String get price => '10 USD';
	@override late final _TranslationsDashboardApplyCardErrorsHi errors = _TranslationsDashboardApplyCardErrorsHi._(_root);
}

// Path: dashboard.physical_card
class _TranslationsDashboardPhysicalCardHi implements TranslationsDashboardPhysicalCardEn {
	_TranslationsDashboardPhysicalCardHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अपना भौतिक कार्ड अभी प्राप्त करें!';
	@override String get subtitle => 'हमारे पास आपके चुनने के लिए 20+ कार्ड हैं। अभी अपना कार्ड चुनें!';
}

// Path: dashboard.team_up
class _TranslationsDashboardTeamUpHi implements TranslationsDashboardTeamUpEn {
	_TranslationsDashboardTeamUpHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get deal => 'टीम डील';
	@override String get title => 'टीम बनाएं\n30% छूट';
	@override String get subtitle => 'अपने दोस्तों के साथ जुड़ें और साथ में छूट का आनंद लें';
}

// Path: dashboard.deposit
class _TranslationsDashboardDepositHi implements TranslationsDashboardDepositEn {
	_TranslationsDashboardDepositHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'जमा';
	@override String get amount_label => 'जमा राशि';
	@override String get enter_amount => 'राशि दर्ज करें';
	@override String get min_max_limit => '0.01 USD - 50000 USD';
	@override String get button => 'पैसे भेजें';
	@override String get get_code => 'कोड प्राप्त करें';
	@override String get code_subtitle => 'जमा करने के लिए क्यूआर कोड स्कैन करें';
	@override String get copy_address => 'पता कॉपी करें';
	@override String get save_image => 'छवि सहेजें';
	@override String get deposit_code_title => 'जमा कोड';
	@override String get enter_code_label => 'जमा कोड दर्ज करें';
	@override String get code_hint => 'कोड';
	@override String get coming_soon => 'जल्द ही आ रहा है';
	@override late final _TranslationsDashboardDepositSelectCurrencyHi select_currency = _TranslationsDashboardDepositSelectCurrencyHi._(_root);
}

// Path: dashboard.send
class _TranslationsDashboardSendHi implements TranslationsDashboardSendEn {
	_TranslationsDashboardSendHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonix उपयोगकर्ता को भेजा गया';
	@override String get new_recipient => 'नया प्राप्तकर्ता';
	@override String get recent_recipient => 'हाल का प्राप्तकर्ता';
	@override String get no_data => 'कोई डेटा नहीं';
	@override String get next => 'अगला';
	@override String get receive => 'प्राप्त करें';
	@override late final _TranslationsDashboardSendTransferAmountHi transfer_amount = _TranslationsDashboardSendTransferAmountHi._(_root);
	@override String get recipient => 'प्राप्तकर्ता';
	@override String get success_title => 'सफलतापूर्वक भेजा गया';
	@override late final _TranslationsDashboardSendSendToBlonixUserHi send_to_blonix_user = _TranslationsDashboardSendSendToBlonixUserHi._(_root);
	@override late final _TranslationsDashboardSendPayoutHi payout = _TranslationsDashboardSendPayoutHi._(_root);
	@override String get add_recipient => 'प्राप्तकर्ता जोड़ें';
	@override String get recipient_name => 'प्राप्तकर्ता का नाम';
	@override String get enter_name => 'नाम दर्ज करें';
	@override String get bank_name => 'बैंक का नाम';
	@override String get enter_bank_name => 'बैंक का नाम दर्ज करें';
	@override String get swift_code => 'SWIFT कोड';
	@override String get enter_swift_code => 'SWIFT कोड दर्ज करें';
	@override String get account_number => 'खाता संख्या';
	@override String get enter_account_number => 'खाता संख्या दर्ज करें';
}

// Path: earn.withdraw
class _TranslationsEarnWithdrawHi implements TranslationsEarnWithdrawEn {
	_TranslationsEarnWithdrawHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'निकालें';
	@override String get enter_amount => 'राशि दर्ज करें';
	@override String get select_network => 'नेटवर्क चुनें';
	@override String get success_title => 'निकासी सफल';
	@override String get success_subtitle => 'आपका निकासी अनुरोध सफलतापूर्वक संसाधित किया गया है।';
	@override late final _TranslationsEarnWithdrawOnChainHi on_chain = _TranslationsEarnWithdrawOnChainHi._(_root);
	@override late final _TranslationsEarnWithdrawFiatHi fiat = _TranslationsEarnWithdrawFiatHi._(_root);
}

// Path: profile.referral
class _TranslationsProfileReferralHi implements TranslationsProfileReferralEn {
	_TranslationsProfileReferralHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'रेफरल';
	@override String get subtitle => 'रेफर करें और 40% तक कमीशन कमाएं।';
}

// Path: profile.security
class _TranslationsProfileSecurityHi implements TranslationsProfileSecurityEn {
	_TranslationsProfileSecurityHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get header => 'सुरक्षा सेटिंग्स';
	@override String get title => 'सुरक्षा';
	@override String get status => 'मध्यम';
	@override String get app_lock_desc => 'ऐप लॉक बायोमेट्रिक अनलॉकिंग और जेस्चर पासवर्ड का समर्थन करता है। हम आपके द्वारा सक्षम किए गए अनलॉकिंग विधि का उपयोग आपकी अनुमतियों को सत्यापित करने के लिए करेंगे।';
}

// Path: profile.payment
class _TranslationsProfilePaymentHi implements TranslationsProfilePaymentEn {
	_TranslationsProfilePaymentHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get header => 'भुगतान सेटिंग्स';
	@override String get priority => 'भुगतान प्राथमिकता';
	@override String get account_priority => 'खाता प्राथमिकता';
	@override String get low_balance => 'कम शेष चेतावनी';
}

// Path: profile.general
class _TranslationsProfileGeneralHi implements TranslationsProfileGeneralEn {
	_TranslationsProfileGeneralHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get header => 'सामान्य';
	@override String get settings => 'सेटिंग्स';
	@override String get language => 'भाषा';
	@override String get support => 'सहायता केंद्र';
	@override String get community => 'समुदाय';
	@override String get share => 'साझा करें';
	@override String get about => 'हमारे बारे में';
	@override String get terms_and_conditions => 'नियम और शर्तें';
	@override String get privacy_policy => 'गोपनीयता नीति';
}

// Path: profile.action
class _TranslationsProfileActionHi implements TranslationsProfileActionEn {
	_TranslationsProfileActionHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get logout => 'लॉग आउट';
}

// Path: verification.intro
class _TranslationsVerificationIntroHi implements TranslationsVerificationIntroEn {
	_TranslationsVerificationIntroHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'आईडी, फेस स्कैन,\nदस्तावेज़ सत्यापन\nके लिए तैयार हो जाओ';
	@override String get id_scan_title => 'आईडी स्कैन';
	@override String get id_scan_desc => 'कृपया एक स्पष्ट और पूरी छवि कैप्चर करें';
	@override String get face_scan_title => 'फेस स्कैन';
	@override String get face_scan_desc => 'सुनिश्चित करें कि आपकी सेल्फी आपकी आईडी फोटो से स्पष्ट रूप से मेल खाती है';
	@override String get button => 'सत्यापन शुरू करें';
}

// Path: verification.form
class _TranslationsVerificationFormHi implements TranslationsVerificationFormEn {
	_TranslationsVerificationFormHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'आईडी स्कैन करें';
	@override String get subtitle => 'कृपया निम्नलिखित विवरण दर्ज करें';
	@override String get first_name => 'पहला नाम';
	@override String get last_name => 'अंतिम नाम';
	@override String get dob => 'जन्म तिथि';
	@override String get nationality => 'राष्ट्रीयता';
	@override String get id_type => 'आईडी प्रकार';
	@override String get id_number => 'आईडी नंबर';
	@override String get address => 'पता';
	@override String get city => 'शहर';
	@override String get country => 'देश';
	@override String get post_code => 'पोस्टल कोड';
	@override late final _TranslationsVerificationFormHintHi hint = _TranslationsVerificationFormHintHi._(_root);
	@override String get button => 'जारी रखें';
}

// Path: verification.scan
class _TranslationsVerificationScanHi implements TranslationsVerificationScanEn {
	_TranslationsVerificationScanHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title_id => 'आईडी स्कैन करें';
	@override String get desc_id => 'कृपया एक स्पष्ट और पूरी छवि कैप्चर करें';
	@override String get title_face => 'फेस स्कैन';
	@override String get desc_face => 'सुनिश्चित करें कि आपकी सेल्फी आपकी आईडी फोटो से स्पष्ट रूप से मेल खाती है';
	@override String get step_front => 'सामने की ओर';
	@override String get step_back => 'पीछे की ओर';
	@override String get upload_hint => 'अपनी आईडी की एक स्पष्ट सामने की तस्वीर अपलोड करें';
	@override String get confirm => 'क्या आप छवि के साथ जारी रखना चाहेंगे?';
	@override String get capture_image => 'छवि कैप्चर करें';
	@override String get capture_face => 'चेहरा कैप्चर करें';
	@override String get take_again => 'फिर से लें';
	@override String get continue_action => 'जारी रखें';
	@override String get upload_id_back => 'कृपया ID का पिछला चित्र अपलोड करें';
	@override String get upload_id_front => 'कृपया ID का सामने का चित्र अपलोड करें';
}

// Path: verification.steps
class _TranslationsVerificationStepsHi implements TranslationsVerificationStepsEn {
	_TranslationsVerificationStepsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get follow_steps => 'अपने खाते को सत्यापित करने के लिए चरणों का पालन करें';
	@override String get personal_information => 'व्यक्तिगत जानकारी';
	@override String get kContinue => 'जारी रखें';
	@override String get start_over => 'शुरू से शुरू करें';
	@override String get go_to_home => 'होम पर जाएं';
	@override String get liveness_check => 'लाइवनेस जांच';
	@override String get follow_instructions => 'कृपया स्क्रीन पर दिए गए निर्देशों का पालन करें।';
	@override String get camera => 'कैमरा';
	@override String get gallery => 'गैलरी';
	@override String get coming_soon => 'जल्द ही आ रहा है';
	@override String get step_coming_soon => 'चरण {currentStep} जल्द आ रहा है';
	@override String get verified => 'सत्यापित';
	@override String get in_progress => 'प्रगति में';
	@override String get rejected => 'अस्वीकृत';
	@override String get verified_success => 'आपकी पहचान सफलतापूर्वक सत्यापित हो गई है।';
	@override String get verification_under_process => 'सत्यापन प्रक्रिया में है, हम जल्द ही आपको सूचित करेंगे';
	@override String get verification_rejected => 'आपका सत्यापन अस्वीकृत कर दिया गया। सहायता के लिए कृपया सहायता से संपर्क करें।';
	@override String get facial_recognition => 'चेहरा पहचान';
	@override String get continue_action => 'जारी रखें';
	@override String get kyc_submitted_successfully => 'KYC सफलतापूर्वक जमा किया गया';
}

// Path: bind_card.points
class _TranslationsBindCardPointsHi implements TranslationsBindCardPointsEn {
	_TranslationsBindCardPointsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get p1 => '1. कार्ड बाइंड करने के बाद, यह अपने आप सक्रिय हो जाएगा। कृपया अपर्याप्त शेष राशि और जोखिम नियंत्रण ट्रिगर के कारण लेनदेन की विफलता से बचने के लिए उपयोग करने से पहले टॉप अप करें।';
	@override String get p2 => '2. कृपया सुनिश्चित करें कि जानकारी सही है। कार्ड सफलतापूर्वक जोड़ने के बाद, आपकी सत्यापन जानकारी इस कार्ड से बाइंड हो जाएगी।';
	@override String get p3 => '3. सक्रियण कोड पैकेजिंग पर है। कृपया सक्रियण से पहले पैकेजिंग को फेंके नहीं!';
}

// Path: security.security_level
class _TranslationsSecuritySecurityLevelHi implements TranslationsSecuritySecurityLevelEn {
	_TranslationsSecuritySecurityLevelHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'सुरक्षा स्तर';
	@override String get subtitle => 'अपने खाते की सुरक्षा बढ़ाएं';
}

// Path: security.authentication_methods
class _TranslationsSecurityAuthenticationMethodsHi implements TranslationsSecurityAuthenticationMethodsEn {
	_TranslationsSecurityAuthenticationMethodsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रमाणीकरण विधियाँ';
	@override String get passkey => 'पासकी';
	@override String get google_authenticator => 'Google Authenticator';
	@override String get email => 'ईमेल';
	@override String get phone => 'फ़ोन';
}

// Path: security.phone_authentication
class _TranslationsSecurityPhoneAuthenticationHi implements TranslationsSecurityPhoneAuthenticationEn {
	_TranslationsSecurityPhoneAuthenticationHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get add_phone_number => 'फ़ोन नंबर जोड़ें';
	@override String get change_phone_number => 'फ़ोन नंबर बदलें';
	@override String get no_phone_number => 'कोई फ़ोन नंबर नहीं जोड़ा गया';
	@override String get phone_number_label => 'फ़ोन नंबर';
	@override String get phone_number_hint => 'फ़ोन नंबर दर्ज करें';
	@override String get phone_required => 'कृपया अपना फ़ोन नंबर दर्ज करें';
	@override String get phone_invalid => 'कृपया एक वैध फ़ोन नंबर दर्ज करें';
	@override String get verify_update => 'सत्यापित करें और अपडेट करें';
}

// Path: security.advanced_security
class _TranslationsSecurityAdvancedSecurityHi implements TranslationsSecurityAdvancedSecurityEn {
	_TranslationsSecurityAdvancedSecurityHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'उन्नत सुरक्षा';
	@override String get devices => 'उपकरण';
	@override String get change_password => 'पासवर्ड बदलें';
	@override String get change_password_security_warning => 'अतिरिक्त सुरक्षा के लिए, निकासी और आंतरिक स्थानांतरण अक्षम कर दिया जाएगा और 24 घंटे के लिए 1000 USD लेनदेन सीमा निर्धारित की जाएगी।';
	@override String get old_password => 'पुराना पासवर्ड';
	@override String get new_password => 'नया पासवर्ड';
	@override String get new_password_confirmed => 'नया पासवर्ड पुष्टि';
	@override String get old_password_required => 'पासवर्ड आवश्यक है';
	@override String get new_password_required => 'पासवर्ड आवश्यक है';
	@override String get confirm_password_required => 'पासवर्ड की पुष्टि करें आवश्यक है';
	@override String get password_min_length => 'पासवर्ड कम से कम 6 अक्षर का होना चाहिए';
	@override String get passwords_do_not_match => 'पासवर्ड मेल नहीं खाते';
	@override String get please_fill_all_fields => 'कृपया सभी फ़ील्ड भरें';
	@override String get app_lock => 'ऐप लॉक';
	@override String get card_privacy_control => 'कार्ड गोपनीयता नियंत्रण';
	@override String get device => 'डिवाइस';
	@override String get no_devices_found => 'कोई डिवाइस नहीं मिला';
	@override String get device_warning => 'यदि आपको कोई असामान्य गतिविधि दिखाई देती है, तो खाता सुरक्षा सुनिश्चित करने के लिए तुरंत अपना पासवर्ड अपडेट करें। अपडेट करने के बाद, आप सभी डिवाइस से लॉग आउट हो जाएंगे।';
	@override String get remove_device_confirm => 'क्या आप वाकई इस डिवाइस को हटाना चाहते हैं? यह कार्रवाई पूर्ववत नहीं की जा सकती।';
	@override String get remove_device => 'डिवाइस हटाएं';
	@override String get removing => 'हटा रहे हैं...';
	@override String get remove => 'हटाएं';
	@override String get logout_from_all_devices => 'सभी डिवाइस से लॉग आउट करें';
	@override String get app_lock_desc => 'ऐप लॉक बायोमेट्रिक अनलॉकिंग और जेस्चर पासवर्ड का समर्थन करता है। हम आपके द्वारा सक्षम किए गए अनलॉकिंग विधि का उपयोग आपकी अनुमतियों को सत्यापित करने के लिए करेंगे।';
	@override String get logout_all_devices_confirm => 'This will log you out from all devices except the current one. You will need to log in again on those devices. Are you sure?';
}

// Path: security.account_management
class _TranslationsSecurityAccountManagementHi implements TranslationsSecurityAccountManagementEn {
	_TranslationsSecurityAccountManagementHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'खाता प्रबंधन';
	@override String get account_enabled => 'खाता सक्षम';
	@override String get delete_account => 'खाता हटाएं';
}

// Path: cards.actions
class _TranslationsCardsActionsHi implements TranslationsCardsActionsEn {
	_TranslationsCardsActionsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get top_up => 'टॉप-अप';
	@override String get view => 'देखें';
	@override String get settings => 'सेटिंग्स';
	@override String get new_card => 'नया कार्ड';
}

// Path: cards.top_up
class _TranslationsCardsTopUpHi implements TranslationsCardsTopUpEn {
	_TranslationsCardsTopUpHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'टॉप-अप';
	@override String get amount_label => 'टॉप-अप राशि';
	@override String get min_amount => 'न्यूनतम 10 USD';
	@override String get fees => 'शुल्क';
	@override String get received_amount => 'प्राप्त राशि';
	@override String get confirm => 'पुष्टि करें';
	@override String get max => 'अधिकतम';
	@override String get success => 'जमा सफल';
	@override String get error_generic => 'कुछ गलत हो गया';
}

// Path: cards.details
class _TranslationsCardsDetailsHi implements TranslationsCardsDetailsEn {
	_TranslationsCardsDetailsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'कार्ड विवरण';
	@override String get security_info_title => 'सुरक्षा जानकारी';
	@override String get security_info_desc => 'ये विवरण सुरक्षित रूप से प्राप्त किए गए हैं और केवल तब तक दिखाई देते हैं जब तक आप इस स्क्रीन को छोड़ नहीं देते।';
	@override String get copy_number => 'कार्ड नंबर';
	@override String get copy_expiry => 'समाप्ति तिथि';
	@override String get copy_cvv => 'CVV कोड';
	@override String copied_success({required Object label}) => '${label} क्लिपबोर्ड पर कॉपी किया गया';
}

// Path: cards.days
class _TranslationsCardsDaysHi implements TranslationsCardsDaysEn {
	_TranslationsCardsDaysHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get monday => 'सोमवार';
	@override String get tuesday => 'मंगलवार';
	@override String get wednesday => 'बुधवार';
	@override String get thursday => 'गुरुवार';
	@override String get friday => 'शुक्रवार';
	@override String get saturday => 'शनिवार';
	@override String get sunday => 'रविवार';
}

// Path: cards.months
class _TranslationsCardsMonthsHi implements TranslationsCardsMonthsEn {
	_TranslationsCardsMonthsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get jan => 'जन';
	@override String get feb => 'फर';
	@override String get mar => 'मार';
	@override String get apr => 'अप्रै';
	@override String get may => 'मई';
	@override String get jun => 'जून';
	@override String get jul => 'जुल';
	@override String get aug => 'अग';
	@override String get sep => 'सितं';
	@override String get oct => 'अक्टू';
	@override String get nov => 'नवं';
	@override String get dec => 'दिसं';
}

// Path: cards.transaction_status
class _TranslationsCardsTransactionStatusHi implements TranslationsCardsTransactionStatusEn {
	_TranslationsCardsTransactionStatusHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get authorization => 'अधिकृत';
	@override String get completed => 'पूर्ण';
	@override String get refunded => 'वापस किया गया';
	@override String get failed => 'असफल';
}

// Path: cards.card_pin
class _TranslationsCardsCardPinHi implements TranslationsCardsCardPinEn {
	_TranslationsCardsCardPinHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'कार्ड पिन';
	@override String get error_loading => 'पिन लोड करने में त्रुटि';
	@override String get attention => 'ध्यान';
	@override String get pin_required => 'एटीएम निकासी या ऑफलाइन लेनदेन के लिए पिन आवश्यक है।';
	@override String get do_not_share => 'अपनी कार्ड सुरक्षा की सुरक्षा के लिए, अपना पिन दूसरों के साथ साझा न करें।';
	@override String get change_limit => 'पिन कोड हर 6 महीने में केवल एक बार बदला जा सकता है।';
	@override String get change_pin => 'पिन बदलें';
}

// Path: cards.transaction_detail
class _TranslationsCardsTransactionDetailHi implements TranslationsCardsTransactionDetailEn {
	_TranslationsCardsTransactionDetailHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'लेनदेन विवरण';
	@override String get no_details => 'कोई लेनदेन विवरण उपलब्ध नहीं है';
	@override String get retry => 'पुनः प्रयास करें';
	@override String get session_expired => 'सत्र समाप्त हो गया';
	@override String get payment_account => 'भुगतान खाता';
	@override String get payment_method => 'भुगतान विधि';
	@override String get credit_account => 'क्रेडिट खाता';
	@override String get transaction_events => 'लेनदेन इवेंट्स';
	@override String get date => 'तारीख';
	@override String get card_number => 'कार्ड नंबर';
	@override String get mcc => 'MCC';
	@override String get eating_place => 'खाने की जगह';
	@override String get type => 'प्रकार';
	@override String get channel => 'चैनल';
	@override String get merchant_country => 'व्यापारी देश';
	@override String get transaction_id => 'लेनदेन ID';
	@override String get principal => 'मूलधन';
	@override String get reversal => 'उत्क्रमण';
	@override String get refund => 'वापसी';
}

// Path: cards.card_actions
class _TranslationsCardsCardActionsHi implements TranslationsCardsCardActionsEn {
	_TranslationsCardsCardActionsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get apply_physical => 'भौतिक कार्ड के लिए आवेदन करें';
	@override String get apply_physical_subtitle => 'अपने भौतिक कार्ड को ऑनलाइन चिह्नित करें\nएटीएम निकासी और पीओएस लेनदेन का समर्थन करता है';
	@override String get apply_virtual => 'वर्चुअल कार्ड के लिए आवेदन करें';
	@override String get apply_virtual_subtitle => 'वर्चुअल कार्ड के लिए ऑनलाइन आवेदन करें';
	@override String get bind_physical => 'भौतिक कार्ड बाइंड करें';
	@override String get bind_physical_subtitle => 'ऑफलाइन एजेंट से प्राप्त कार्ड को\nसक्रिय करें';
}

// Path: hub.categories
class _TranslationsHubCategoriesHi implements TranslationsHubCategoriesEn {
	_TranslationsHubCategoriesHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get popular => 'लोकप्रिय';
	@override String get card => 'कार्ड';
	@override String get transaction => 'लेनदेन';
	@override String get support => 'सहायता';
}

// Path: hub.items
class _TranslationsHubItemsHi implements TranslationsHubItemsEn {
	_TranslationsHubItemsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get p2p => 'P2P';
	@override String get referral => 'रेफरल';
	@override String get gift => 'उपहार';
	@override String get vouchers => 'वाउचर';
	@override String get credit => 'क्रेडिट';
	@override String get withdraw => 'निकासी';
	@override String get apply => 'आवेदन करें';
	@override String get priority => 'प्राथमिकता';
	@override String get deposit => 'जमा';
	@override String get earn => 'कमाएं';
	@override String get send => 'भेजें';
	@override String get receive => 'प्राप्त करें';
	@override String get scan => 'स्कैन करें';
	@override String get convert => 'कन्वर्ट करें';
	@override String get alert => 'अलर्ट';
	@override String get help => 'मदद';
	@override String get community => 'समुदाय';
	@override String get chat => 'चैट';
}

// Path: send.share_labels
class _TranslationsSendShareLabelsHi implements TranslationsSendShareLabelsEn {
	_TranslationsSendShareLabelsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get save => 'सहेजें';
	@override String get x => 'X';
	@override String get telegram => 'टेलीग्राम';
	@override String get whatsapp => 'व्हाट्सऐप';
	@override String get more => 'अधिक';
}

// Path: referral.rules
class _TranslationsReferralRulesHi implements TranslationsReferralRulesEn {
	_TranslationsReferralRulesHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get how_to_refer_title => 'सफलतापूर्वक रेफर कैसे करें';
	@override String get how_to_refer_content => 'आपके दोस्तों को सफल रेफरल स्थापित करने के लिए पंजीकरण के दौरान आपके अद्वितीय रेफरल लिंक का उपयोग करना होगा या आपकी रेफरल आईडी दर्ज करनी होगी। एक बार रेफरल हो जाने के बाद, इसे बदला नहीं जा सकता। उपयोगकर्ताओं के पहले से पंजीकृत होने के बाद रेफरल संबंध स्थापित नहीं किया जा सकता।';
	@override String get how_to_earn_title => 'कमीशन कैसे कमाएं';
	@override String get how_to_earn_content => 'एक दोस्त को रेफर करें, और जब वे अपना कार्ड सक्रिय करेंगे तो आपको तुरंत कमीशन मिलेगा। आप उनके लेनदेन पर भी निरंतर कमीशन कमाएंगे, जो 30 दिनों के बाद निपटाया जाएगा।\n\nइसके अतिरिक्त, हम टियर 2 रेफरल प्रोग्राम प्रदान करते हैं। जब आपका दोस्त दूसरों को रेफर करता है तो आपको उनकी कमाई को प्रभावित किए बिना उनके द्वारा अर्जित कमीशन का अधिक हिस्सा मिलेगा।';
	@override String get how_to_earn_more_title => 'अधिक कमीशन कैसे कमाएं';
	@override String get how_to_earn_more_content => 'अधिक कमीशन कमाने के लिए अपना रिवॉर्ड लेवल बढ़ाएं।\n\nदोस्तों को अपने कार्ड सक्रिय करने के लिए आमंत्रित करें और रेफरल पेज पर कभी भी अपना लेवल जांचें।';
	@override String get related_statement_title => 'संबंधित विवरण';
	@override String get related_statement_content => 'हम किसी भी समय रेफरल प्रोग्राम के नियम और शर्तें बदल सकते हैं, कृपया इसे नियमित रूप से जांचना सुनिश्चित करें। यदि आप नियम और शर्तों में बदलाव करने के बाद भी दोस्तों को रेफर करना जारी रखते हैं, तो इसका मतलब होगा कि आपने नई शर्तें स्वीकार कर ली हैं।';
}

// Path: auth.sign_in.validators
class _TranslationsAuthSignInValidatorsHi implements TranslationsAuthSignInValidatorsEn {
	_TranslationsAuthSignInValidatorsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get email_required => 'कृपया अपना ईमेल दर्ज करें';
	@override String get email_invalid => 'कृपया एक मान्य ईमेल दर्ज करें';
	@override String get password_required => 'कृपया अपना पासवर्ड दर्ज करें';
}

// Path: auth.sign_up.referal
class _TranslationsAuthSignUpReferalHi implements TranslationsAuthSignUpReferalEn {
	_TranslationsAuthSignUpReferalHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get do_you_have_a_referral_code => 'क्या आपके पास रेफरल कोड है?';
	@override String get enter_your_referral_code => 'पुरस्कार कमाने के लिए अपना रेफरल कोड दर्ज करें';
	@override String get enter_referral_code => 'रेफरल कोड दर्ज करें ';
	@override String get kContinue => 'जारी रखें';
	@override String get congratulations => 'बधाई हो!';
	@override String get you_have_earned => 'आपने कमाया है';
}

// Path: auth.sign_up.validators
class _TranslationsAuthSignUpValidatorsHi implements TranslationsAuthSignUpValidatorsEn {
	_TranslationsAuthSignUpValidatorsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get password_length => 'पासवर्ड कम से कम 6 वर्णों का होना चाहिए';
	@override String get repeat_password_required => 'कृपया अपना पासवर्ड दोहराएं';
	@override String get password_mismatch => 'पासवर्ड मेल नहीं खाते';
}

// Path: auth.biometric.types
class _TranslationsAuthBiometricTypesHi implements TranslationsAuthBiometricTypesEn {
	_TranslationsAuthBiometricTypesHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get face_id => 'फेस आईडी';
	@override String get fingerprint => 'फिंगरप्रिंट';
	@override String get biometric => 'बायोमेट्रिक';
}

// Path: auth.reset_password.validators
class _TranslationsAuthResetPasswordValidatorsHi implements TranslationsAuthResetPasswordValidatorsEn {
	_TranslationsAuthResetPasswordValidatorsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get required => 'कृपया अपना नया पासवर्ड दर्ज करें';
	@override String get confirm_required => 'कृपया अपना पासवर्ड सत्यापित करें';
	@override String get mismatch => 'पासवर्ड मेल नहीं खाते';
}

// Path: auth.phone_login.validators
class _TranslationsAuthPhoneLoginValidatorsHi implements TranslationsAuthPhoneLoginValidatorsEn {
	_TranslationsAuthPhoneLoginValidatorsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get phone_required => 'Please enter your phone number';
	@override String get phone_invalid => 'Please enter a valid phone number';
}

// Path: dashboard.apply_card.virtual_card
class _TranslationsDashboardApplyCardVirtualCardHi implements TranslationsDashboardApplyCardVirtualCardEn {
	_TranslationsDashboardApplyCardVirtualCardHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'वर्चुअल कार्ड';
	@override String get subtitle => 'ऑनलाइन या स्टोर में संपर्क रहित भुगतान करें';
}

// Path: dashboard.apply_card.physical_card
class _TranslationsDashboardApplyCardPhysicalCardHi implements TranslationsDashboardApplyCardPhysicalCardEn {
	_TranslationsDashboardApplyCardPhysicalCardHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'भौतिक कार्ड';
	@override String get subtitle => 'टैप करें और भुगतान करें • एटीएम निकासी';
}

// Path: dashboard.apply_card.errors
class _TranslationsDashboardApplyCardErrorsHi implements TranslationsDashboardApplyCardErrorsEn {
	_TranslationsDashboardApplyCardErrorsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get virtual_limit => 'आपके पास केवल 2 वर्चुअल कार्ड हो सकते हैं।';
	@override String get physical_limit => 'आपके पास केवल 3 भौतिक कार्ड हो सकते हैं।';
	@override String get kyc_required => 'कार्ड के लिए आवेदन करने के लिए कृपया पहचान सत्यापन (KYC) पूरा करें।';
}

// Path: dashboard.deposit.select_currency
class _TranslationsDashboardDepositSelectCurrencyHi implements TranslationsDashboardDepositSelectCurrencyEn {
	_TranslationsDashboardDepositSelectCurrencyHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'मुद्रा चुनें';
	@override late final _TranslationsDashboardDepositSelectCurrencyTabsHi tabs = _TranslationsDashboardDepositSelectCurrencyTabsHi._(_root);
	@override late final _TranslationsDashboardDepositSelectCurrencyLocalDescHi local_desc = _TranslationsDashboardDepositSelectCurrencyLocalDescHi._(_root);
}

// Path: dashboard.send.transfer_amount
class _TranslationsDashboardSendTransferAmountHi implements TranslationsDashboardSendTransferAmountEn {
	_TranslationsDashboardSendTransferAmountHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'हस्तांतरण राशि';
	@override String get available => 'उपलब्ध शेष';
	@override String get add_note => 'नोट जोड़ें';
	@override String get confirm => 'पुष्टि करें';
}

// Path: dashboard.send.send_to_blonix_user
class _TranslationsDashboardSendSendToBlonixUserHi implements TranslationsDashboardSendSendToBlonixUserEn {
	_TranslationsDashboardSendSendToBlonixUserHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonix उपयोगकर्ता को भेजें';
	@override String get subtitle => 'तेज़ आंतरिक स्थानांतरण, UID/ईमेल/फ़ोन के माध्यम से भेजें';
}

// Path: dashboard.send.payout
class _TranslationsDashboardSendPayoutHi implements TranslationsDashboardSendPayoutEn {
	_TranslationsDashboardSendPayoutHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'फिएट भुगतान';
	@override String get subtitle => 'क्रिप्टो भेजें और अपने बैंक खाते या ई-वॉलेट में फिएट प्राप्त करें';
	@override String get amount_label => 'भेजने की राशि';
	@override String get recipient_label => 'प्राप्तकर्ता को मिलता है';
	@override String get receive_with => 'के साथ प्राप्त करें';
	@override String get select_recipient => 'प्राप्तकर्ता चुनें/जोड़ें';
	@override String get fee => 'शुल्क';
	@override String get estimated_arrival => 'अनुमानित आगमन ';
	@override String get check_recipient => 'जांचने के लिए प्राप्तकर्ता चुनें';
	@override String get error_amount => 'कृपया एक वैध राशि दर्ज करें';
	@override String get available => 'उपलब्ध 0 USDT';
}

// Path: earn.withdraw.on_chain
class _TranslationsEarnWithdrawOnChainHi implements TranslationsEarnWithdrawOnChainEn {
	_TranslationsEarnWithdrawOnChainHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'ऑन-चेन निकासी';
	@override String get subtitle => 'बाहरी वॉलेट पते पर क्रिप्टो हस्तांतरित करें';
}

// Path: earn.withdraw.fiat
class _TranslationsEarnWithdrawFiatHi implements TranslationsEarnWithdrawFiatEn {
	_TranslationsEarnWithdrawFiatHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'फिएट भुगतान';
	@override String get subtitle => 'क्रिप्टो निकालें और अपने बैंक खाते में फिएट प्राप्त करें';
}

// Path: verification.form.hint
class _TranslationsVerificationFormHintHi implements TranslationsVerificationFormHintEn {
	_TranslationsVerificationFormHintHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get first_name => 'पहला नाम दर्ज करें';
	@override String get last_name => 'अंतिम नाम दर्ज करें';
	@override String get date => 'तिलथि चुनें';
	@override String get nationality => 'राष्ट्रीयता चुनें';
	@override String get id_type => 'आईडी प्रकार चुनें';
	@override String get id_number => 'आईडी नंबर दर्ज करें';
	@override String get address => 'पता दर्ज करें';
	@override String get city => 'शहर दर्ज करें';
	@override String get country => 'देश दर्ज करें';
	@override String get post_code => 'पोस्टल कोड दर्ज करें';
}

// Path: dashboard.deposit.select_currency.tabs
class _TranslationsDashboardDepositSelectCurrencyTabsHi implements TranslationsDashboardDepositSelectCurrencyTabsEn {
	_TranslationsDashboardDepositSelectCurrencyTabsHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get all => 'सभी';
	@override String get crypto => 'क्रिप्टो';
	@override String get local => 'स्थानीय मुद्रा';
}

// Path: dashboard.deposit.select_currency.local_desc
class _TranslationsDashboardDepositSelectCurrencyLocalDescHi implements TranslationsDashboardDepositSelectCurrencyLocalDescEn {
	_TranslationsDashboardDepositSelectCurrencyLocalDescHi._(this._root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get sort_code => 'सॉर्ट कोड और खाता संख्या';
	@override String get iban => 'IBAN और Swift/BIC';
}

/// The flat map containing all translations for locale <hi>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsHi {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'welcome.title' => 'Blonix में आपका स्वागत है',
			'onboarding.page1.title' => 'तेज़ और आसान क्रिप्टो\nभुगतान समाधान।',
			'onboarding.page1.description' => 'डिजिटल बैंकों के माध्यम से\nखर्च के तरीके और वित्तीय प्रबंधन',
			'onboarding.page2.title' => 'सुरक्षित लेनदेन\nआपकी उंगलियों पर',
			'onboarding.page2.description' => 'डिजिटल बैंकों के माध्यम से\nखर्च के तरीके और वित्तीय प्रबंधन',
			'onboarding.page3.title' => 'अपने क्रिप्टो पोर्टफोलियो\nको आसानी से प्रबंधित करें',
			'onboarding.page3.description' => 'डिजिटल बैंकों के माध्यम से\nखर्च के तरीके और वित्तीय प्रबंधन',
			'buttons.get_started' => 'शुरू करें',
			'buttons.login' => 'लॉग इन',
			'buttons.continue_action' => 'जारी रखें',
			'buttons.sign_up' => 'साइन अप',
			'buttons.register' => 'रजिस्टर',
			'buttons.send' => 'भेजें',
			'buttons.deposit' => 'जमा',
			'buttons.scan' => 'स्कैन',
			'buttons.earn' => 'कमाएं',
			'buttons.more' => 'अधिक',
			'buttons.apply_now' => 'अभी आवेदन करें',
			'buttons.go_referral' => 'रेफरल पर जाएं',
			'buttons.cancel' => 'रद्द करें',
			'buttons.logout' => 'लॉग आउट',
			'buttons.withdraw' => 'निकालें',
			'auth.sign_in.title' => 'अपने खाते में साइन इन करें',
			'auth.sign_in.subtitle' => 'लॉग इन करने के लिए अपना ईमेल और पासवर्ड दर्ज करें',
			'auth.sign_in.email_hint' => 'mailali@gmail.com',
			'auth.sign_in.email_label' => 'ईमेल',
			'auth.sign_in.password_hint' => '***********',
			'auth.sign_in.password_label' => 'पासवर्ड',
			'auth.sign_in.forgot_password' => 'पासवर्ड भूल गए?',
			'auth.sign_in.no_account' => 'खाता नहीं है?  ',
			'auth.sign_in.or_login_with' => 'या इसके साथ लॉग इन करें',
			'auth.sign_in.google_title' => 'Google',
			'auth.sign_in.phone_title' => 'फ़ोन नंबर',
			'auth.sign_in.validators.email_required' => 'कृपया अपना ईमेल दर्ज करें',
			'auth.sign_in.validators.email_invalid' => 'कृपया एक मान्य ईमेल दर्ज करें',
			'auth.sign_in.validators.password_required' => 'कृपया अपना पासवर्ड दर्ज करें',
			'auth.sign_up.title' => 'साइन अप',
			'auth.sign_up.subtitle' => 'जारी रखने के लिए एक खाता बनाएँ!',
			'auth.sign_up.repeat_password_hint' => '***********',
			'auth.sign_up.repeat_password_label' => 'पासवर्ड दोहराएं',
			'auth.sign_up.already_account' => 'क्या आपके पास पहले से एक खाता है? ',
			'auth.sign_up.any_referral' => 'कोई रेफरल? ',
			'auth.sign_up.apply_code' => 'कोड लागू करें',
			'auth.sign_up.referal.do_you_have_a_referral_code' => 'क्या आपके पास रेफरल कोड है?',
			'auth.sign_up.referal.enter_your_referral_code' => 'पुरस्कार कमाने के लिए अपना रेफरल कोड दर्ज करें',
			'auth.sign_up.referal.enter_referral_code' => 'रेफरल कोड दर्ज करें ',
			'auth.sign_up.referal.kContinue' => 'जारी रखें',
			'auth.sign_up.referal.congratulations' => 'बधाई हो!',
			'auth.sign_up.referal.you_have_earned' => 'आपने कमाया है',
			'auth.sign_up.or_sign_up_with' => 'या इसके साथ साइन अप करें',
			'auth.sign_up.validators.password_length' => 'पासवर्ड कम से कम 6 वर्णों का होना चाहिए',
			'auth.sign_up.validators.repeat_password_required' => 'कृपया अपना पासवर्ड दोहराएं',
			'auth.sign_up.validators.password_mismatch' => 'पासवर्ड मेल नहीं खाते',
			'auth.logout_dialog.title' => 'लॉग आउट',
			'auth.logout_dialog.content' => 'क्या आप वाकई लॉग आउट करना चाहते हैं?',
			'auth.biometric.title' => 'Blonix अनलॉक करें',
			'auth.biometric.subtitle' => ({required Object biometricType}) => 'अपने खाते तक पहुँचने के लिए ${biometricType} का उपयोग करें',
			'auth.biometric.types.face_id' => 'फेस आईडी',
			'auth.biometric.types.fingerprint' => 'फिंगरप्रिंट',
			'auth.biometric.types.biometric' => 'बायोमेट्रिक',
			'auth.biometric.error_auth' => 'प्रमाणीकरण विफल। कृपया पुन: प्रयास करें।',
			'auth.biometric.error_generic' => 'एक त्रुटि हुई। कृपया पुन: प्रयास करें।',
			'auth.biometric.try_again' => 'पुनः प्रयास करें',
			'auth.forgot_password.title' => 'पासवर्ड भूल गए',
			'auth.forgot_password.subtitle' => 'पासवर्ड रीसेट के लिए ओटीपी प्राप्त करने के लिए अपना ईमेल दर्ज करें',
			'auth.forgot_password.send_otp' => 'ओटीपी भेजें',
			'auth.otp.title' => 'सत्यापन',
			'auth.otp.subtitle' => 'हमने आपके ईमेल पर सत्यापन कोड भेज दिया है',
			'auth.otp.validator' => 'कृपया एक मान्य 6-अंकीय कोड दर्ज करें',
			'auth.otp.error_missing_password' => 'पंजीकरण के लिए पासवर्ड गायब है',
			'auth.reset_password.title' => 'पासवर्ड रीसेट करें',
			'auth.reset_password.subtitle' => 'नया पासवर्ड दर्ज करें और लॉग इन करें',
			'auth.reset_password.new_password_label' => 'नया पासवर्ड',
			'auth.reset_password.confirm_password_label' => '*नए पासवर्ड की पुष्टि करें',
			'auth.reset_password.change_button' => 'पासवर्ड बदलें',
			'auth.reset_password.validators.required' => 'कृपया अपना नया पासवर्ड दर्ज करें',
			'auth.reset_password.validators.confirm_required' => 'कृपया अपना पासवर्ड सत्यापित करें',
			'auth.reset_password.validators.mismatch' => 'पासवर्ड मेल नहीं खाते',
			'auth.mpin.title' => 'Set mPIN',
			'auth.mpin.optional' => '(Optional)',
			'auth.mpin.description' => 'Set you security pin for account authentication & security',
			'auth.mpin.enter_new_pin' => 'Enter the New Pin',
			'auth.mpin.re_enter_pin' => 'Re-Enter Pin',
			'auth.mpin.set_pin' => 'Set Pin',
			'auth.mpin.skip' => 'Skip',
			'auth.mpin.pin_required' => 'Please enter a 4-digit PIN',
			'auth.mpin.pin_mismatch' => 'PINs do not match',
			'auth.enter_mpin.title' => 'Enter mPin',
			'auth.enter_mpin.subtitle' => 'Enter mPin to get into the app',
			'auth.enter_mpin.enter_mpin_label' => 'Enter mPin',
			'auth.enter_mpin.forgot_mpin' => 'Forgot mPin?',
			'auth.enter_mpin.pin_required' => 'Please enter your 4-digit PIN',
			'auth.enter_mpin.invalid_pin' => 'Invalid PIN. Please try again.',
			'auth.forgot_mpin.title' => 'Forgot mPin',
			'auth.forgot_mpin.subtitle' => 'Reset your security PIN using OTP verification',
			'auth.forgot_mpin.send_otp' => 'Send OTP',
			'auth.forgot_mpin.send_otp_description' => 'We\'ll send an OTP to your registered email to reset your PIN',
			'auth.forgot_mpin.reset_pin' => 'Reset Pin',
			'auth.phone_login.title' => 'Log In via Phone Number',
			'auth.phone_login.subtitle' => 'Enter your phone number to log in to your account',
			'auth.phone_login.phone_label' => 'Phone Number',
			'auth.phone_login.phone_hint' => 'Enter phone number',
			'auth.phone_login.send_otp' => 'Send OTP',
			'auth.phone_login.no_account' => 'Don\'t have an account? ',
			'auth.phone_login.otp_subtitle' => 'We\'ve sent you the verification code on your phone',
			'auth.phone_login.validators.phone_required' => 'Please enter your phone number',
			'auth.phone_login.validators.phone_invalid' => 'Please enter a valid phone number',
			'dashboard.title' => 'मेरा डैशबोर्ड',
			'dashboard.total_balance' => 'कुल शेष',
			'dashboard.transaction_history' => 'लेनदेन इतिहास',
			'dashboard.monthly' => 'मासिक',
			'dashboard.apply_card.apply_for' => 'आवेदन करें',
			'dashboard.apply_card.card_today' => 'कार्ड आज ही!',
			'dashboard.apply_card.subtitle' => 'आज ही अपनी क्रिप्टो खर्च यात्रा शुरू करें',
			'dashboard.apply_card.title' => 'कार्ड चुनें',
			'dashboard.apply_card.virtual_card.title' => 'वर्चुअल कार्ड',
			'dashboard.apply_card.virtual_card.subtitle' => 'ऑनलाइन या स्टोर में संपर्क रहित भुगतान करें',
			'dashboard.apply_card.physical_card.title' => 'भौतिक कार्ड',
			'dashboard.apply_card.physical_card.subtitle' => 'टैप करें और भुगतान करें • एटीएम निकासी',
			'dashboard.apply_card.apply_button' => 'कार्ड आवेदन • ',
			'dashboard.apply_card.price' => '10 USD',
			'dashboard.apply_card.errors.virtual_limit' => 'आपके पास केवल 2 वर्चुअल कार्ड हो सकते हैं।',
			'dashboard.apply_card.errors.physical_limit' => 'आपके पास केवल 3 भौतिक कार्ड हो सकते हैं।',
			'dashboard.apply_card.errors.kyc_required' => 'कार्ड के लिए आवेदन करने के लिए कृपया पहचान सत्यापन (KYC) पूरा करें।',
			'dashboard.physical_card.title' => 'अपना भौतिक कार्ड अभी प्राप्त करें!',
			'dashboard.physical_card.subtitle' => 'हमारे पास आपके चुनने के लिए 20+ कार्ड हैं। अभी अपना कार्ड चुनें!',
			'dashboard.team_up.deal' => 'टीम डील',
			'dashboard.team_up.title' => 'टीम बनाएं\n30% छूट',
			'dashboard.team_up.subtitle' => 'अपने दोस्तों के साथ जुड़ें और साथ में छूट का आनंद लें',
			'dashboard.deposit.title' => 'जमा',
			'dashboard.deposit.amount_label' => 'जमा राशि',
			'dashboard.deposit.enter_amount' => 'राशि दर्ज करें',
			'dashboard.deposit.min_max_limit' => '0.01 USD - 50000 USD',
			'dashboard.deposit.button' => 'पैसे भेजें',
			'dashboard.deposit.get_code' => 'कोड प्राप्त करें',
			'dashboard.deposit.code_subtitle' => 'जमा करने के लिए क्यूआर कोड स्कैन करें',
			'dashboard.deposit.copy_address' => 'पता कॉपी करें',
			'dashboard.deposit.save_image' => 'छवि सहेजें',
			'dashboard.deposit.deposit_code_title' => 'जमा कोड',
			'dashboard.deposit.enter_code_label' => 'जमा कोड दर्ज करें',
			'dashboard.deposit.code_hint' => 'कोड',
			'dashboard.deposit.coming_soon' => 'जल्द ही आ रहा है',
			'dashboard.deposit.select_currency.title' => 'मुद्रा चुनें',
			'dashboard.deposit.select_currency.tabs.all' => 'सभी',
			'dashboard.deposit.select_currency.tabs.crypto' => 'क्रिप्टो',
			'dashboard.deposit.select_currency.tabs.local' => 'स्थानीय मुद्रा',
			'dashboard.deposit.select_currency.local_desc.sort_code' => 'सॉर्ट कोड और खाता संख्या',
			'dashboard.deposit.select_currency.local_desc.iban' => 'IBAN और Swift/BIC',
			'dashboard.send.title' => 'Blonix उपयोगकर्ता को भेजा गया',
			'dashboard.send.new_recipient' => 'नया प्राप्तकर्ता',
			'dashboard.send.recent_recipient' => 'हाल का प्राप्तकर्ता',
			'dashboard.send.no_data' => 'कोई डेटा नहीं',
			'dashboard.send.next' => 'अगला',
			'dashboard.send.receive' => 'प्राप्त करें',
			'dashboard.send.transfer_amount.title' => 'हस्तांतरण राशि',
			'dashboard.send.transfer_amount.available' => 'उपलब्ध शेष',
			'dashboard.send.transfer_amount.add_note' => 'नोट जोड़ें',
			'dashboard.send.transfer_amount.confirm' => 'पुष्टि करें',
			'dashboard.send.recipient' => 'प्राप्तकर्ता',
			'dashboard.send.success_title' => 'सफलतापूर्वक भेजा गया',
			'dashboard.send.send_to_blonix_user.title' => 'Blonix उपयोगकर्ता को भेजें',
			'dashboard.send.send_to_blonix_user.subtitle' => 'तेज़ आंतरिक स्थानांतरण, UID/ईमेल/फ़ोन के माध्यम से भेजें',
			'dashboard.send.payout.title' => 'फिएट भुगतान',
			'dashboard.send.payout.subtitle' => 'क्रिप्टो भेजें और अपने बैंक खाते या ई-वॉलेट में फिएट प्राप्त करें',
			'dashboard.send.payout.amount_label' => 'भेजने की राशि',
			'dashboard.send.payout.recipient_label' => 'प्राप्तकर्ता को मिलता है',
			'dashboard.send.payout.receive_with' => 'के साथ प्राप्त करें',
			'dashboard.send.payout.select_recipient' => 'प्राप्तकर्ता चुनें/जोड़ें',
			'dashboard.send.payout.fee' => 'शुल्क',
			'dashboard.send.payout.estimated_arrival' => 'अनुमानित आगमन ',
			'dashboard.send.payout.check_recipient' => 'जांचने के लिए प्राप्तकर्ता चुनें',
			'dashboard.send.payout.error_amount' => 'कृपया एक वैध राशि दर्ज करें',
			'dashboard.send.payout.available' => 'उपलब्ध 0 USDT',
			'dashboard.send.add_recipient' => 'प्राप्तकर्ता जोड़ें',
			'dashboard.send.recipient_name' => 'प्राप्तकर्ता का नाम',
			'dashboard.send.enter_name' => 'नाम दर्ज करें',
			'dashboard.send.bank_name' => 'बैंक का नाम',
			'dashboard.send.enter_bank_name' => 'बैंक का नाम दर्ज करें',
			'dashboard.send.swift_code' => 'SWIFT कोड',
			'dashboard.send.enter_swift_code' => 'SWIFT कोड दर्ज करें',
			'dashboard.send.account_number' => 'खाता संख्या',
			'dashboard.send.enter_account_number' => 'खाता संख्या दर्ज करें',
			'earn.withdraw.title' => 'निकालें',
			'earn.withdraw.enter_amount' => 'राशि दर्ज करें',
			'earn.withdraw.select_network' => 'नेटवर्क चुनें',
			'earn.withdraw.success_title' => 'निकासी सफल',
			'earn.withdraw.success_subtitle' => 'आपका निकासी अनुरोध सफलतापूर्वक संसाधित किया गया है।',
			'earn.withdraw.on_chain.title' => 'ऑन-चेन निकासी',
			'earn.withdraw.on_chain.subtitle' => 'बाहरी वॉलेट पते पर क्रिप्टो हस्तांतरित करें',
			'earn.withdraw.fiat.title' => 'फिएट भुगतान',
			'earn.withdraw.fiat.subtitle' => 'क्रिप्टो निकालें और अपने बैंक खाते में फिएट प्राप्त करें',
			'profile.title' => 'प्रोफ़ाइल',
			'profile.loading' => 'लोड हो रहा है...',
			'profile.referral.title' => 'रेफरल',
			'profile.referral.subtitle' => 'रेफर करें और 40% तक कमीशन कमाएं।',
			'profile.security.header' => 'सुरक्षा सेटिंग्स',
			'profile.security.title' => 'सुरक्षा',
			'profile.security.status' => 'मध्यम',
			'profile.security.app_lock_desc' => 'ऐप लॉक बायोमेट्रिक अनलॉकिंग और जेस्चर पासवर्ड का समर्थन करता है। हम आपके द्वारा सक्षम किए गए अनलॉकिंग विधि का उपयोग आपकी अनुमतियों को सत्यापित करने के लिए करेंगे।',
			'profile.payment.header' => 'भुगतान सेटिंग्स',
			'profile.payment.priority' => 'भुगतान प्राथमिकता',
			'profile.payment.account_priority' => 'खाता प्राथमिकता',
			'profile.payment.low_balance' => 'कम शेष चेतावनी',
			'profile.general.header' => 'सामान्य',
			'profile.general.settings' => 'सेटिंग्स',
			'profile.general.language' => 'भाषा',
			'profile.general.support' => 'सहायता केंद्र',
			'profile.general.community' => 'समुदाय',
			'profile.general.share' => 'साझा करें',
			'profile.general.about' => 'हमारे बारे में',
			'profile.general.terms_and_conditions' => 'नियम और शर्तें',
			'profile.general.privacy_policy' => 'गोपनीयता नीति',
			'profile.action.logout' => 'लॉग आउट',
			'profile.change_email' => 'ईमेल बदलें',
			'profile.new_email_address' => 'नया ईमेल पता',
			'profile.enter_new_email' => 'नया ईमेल दर्ज करें',
			'profile.otp_code' => 'ओटीपी कोड',
			'profile.send_otp' => 'ओटीपी भेजें',
			'profile.verify_update' => 'सत्यापित करें और अपडेट करें',
			'profile.uid' => 'यूआईडी',
			'profile.set_nickname' => 'उपनाम सेट करें',
			'profile.enter_nickname' => 'उपनाम दर्ज करें',
			'profile.identity_verification' => 'पहचान सत्यापन',
			'profile.account_verification' => 'खाता सत्यापन',
			'profile.save' => 'सहेजें',
			'profile.delete_account' => 'खाता हटाएं',
			'profile.profile' => 'प्रोफ़ाइल',
			'profile.no_nickname' => 'कोई उपनाम नहीं',
			'profile.uid_label' => 'UID :',
			'profile.uid_copied' => 'UID क्लिपबोर्ड पर कॉपी किया गया',
			'verification.title' => 'खाता सत्यापन',
			'verification.intro.title' => 'आईडी, फेस स्कैन,\nदस्तावेज़ सत्यापन\nके लिए तैयार हो जाओ',
			'verification.intro.id_scan_title' => 'आईडी स्कैन',
			'verification.intro.id_scan_desc' => 'कृपया एक स्पष्ट और पूरी छवि कैप्चर करें',
			'verification.intro.face_scan_title' => 'फेस स्कैन',
			'verification.intro.face_scan_desc' => 'सुनिश्चित करें कि आपकी सेल्फी आपकी आईडी फोटो से स्पष्ट रूप से मेल खाती है',
			'verification.intro.button' => 'सत्यापन शुरू करें',
			'verification.form.title' => 'आईडी स्कैन करें',
			'verification.form.subtitle' => 'कृपया निम्नलिखित विवरण दर्ज करें',
			'verification.form.first_name' => 'पहला नाम',
			'verification.form.last_name' => 'अंतिम नाम',
			'verification.form.dob' => 'जन्म तिथि',
			'verification.form.nationality' => 'राष्ट्रीयता',
			'verification.form.id_type' => 'आईडी प्रकार',
			'verification.form.id_number' => 'आईडी नंबर',
			'verification.form.address' => 'पता',
			'verification.form.city' => 'शहर',
			'verification.form.country' => 'देश',
			'verification.form.post_code' => 'पोस्टल कोड',
			'verification.form.hint.first_name' => 'पहला नाम दर्ज करें',
			'verification.form.hint.last_name' => 'अंतिम नाम दर्ज करें',
			'verification.form.hint.date' => 'तिलथि चुनें',
			'verification.form.hint.nationality' => 'राष्ट्रीयता चुनें',
			'verification.form.hint.id_type' => 'आईडी प्रकार चुनें',
			'verification.form.hint.id_number' => 'आईडी नंबर दर्ज करें',
			'verification.form.hint.address' => 'पता दर्ज करें',
			'verification.form.hint.city' => 'शहर दर्ज करें',
			'verification.form.hint.country' => 'देश दर्ज करें',
			'verification.form.hint.post_code' => 'पोस्टल कोड दर्ज करें',
			'verification.form.button' => 'जारी रखें',
			'verification.scan.title_id' => 'आईडी स्कैन करें',
			'verification.scan.desc_id' => 'कृपया एक स्पष्ट और पूरी छवि कैप्चर करें',
			'verification.scan.title_face' => 'फेस स्कैन',
			'verification.scan.desc_face' => 'सुनिश्चित करें कि आपकी सेल्फी आपकी आईडी फोटो से स्पष्ट रूप से मेल खाती है',
			'verification.scan.step_front' => 'सामने की ओर',
			'verification.scan.step_back' => 'पीछे की ओर',
			'verification.scan.upload_hint' => 'अपनी आईडी की एक स्पष्ट सामने की तस्वीर अपलोड करें',
			'verification.scan.confirm' => 'क्या आप छवि के साथ जारी रखना चाहेंगे?',
			'verification.scan.capture_image' => 'छवि कैप्चर करें',
			'verification.scan.capture_face' => 'चेहरा कैप्चर करें',
			'verification.scan.take_again' => 'फिर से लें',
			'verification.scan.continue_action' => 'जारी रखें',
			'verification.scan.upload_id_back' => 'कृपया ID का पिछला चित्र अपलोड करें',
			'verification.scan.upload_id_front' => 'कृपया ID का सामने का चित्र अपलोड करें',
			'verification.steps.follow_steps' => 'अपने खाते को सत्यापित करने के लिए चरणों का पालन करें',
			'verification.steps.personal_information' => 'व्यक्तिगत जानकारी',
			'verification.steps.kContinue' => 'जारी रखें',
			'verification.steps.start_over' => 'शुरू से शुरू करें',
			'verification.steps.go_to_home' => 'होम पर जाएं',
			'verification.steps.liveness_check' => 'लाइवनेस जांच',
			'verification.steps.follow_instructions' => 'कृपया स्क्रीन पर दिए गए निर्देशों का पालन करें।',
			'verification.steps.camera' => 'कैमरा',
			'verification.steps.gallery' => 'गैलरी',
			'verification.steps.coming_soon' => 'जल्द ही आ रहा है',
			'verification.steps.step_coming_soon' => 'चरण {currentStep} जल्द आ रहा है',
			'verification.steps.verified' => 'सत्यापित',
			'verification.steps.in_progress' => 'प्रगति में',
			'verification.steps.rejected' => 'अस्वीकृत',
			'verification.steps.verified_success' => 'आपकी पहचान सफलतापूर्वक सत्यापित हो गई है।',
			'verification.steps.verification_under_process' => 'सत्यापन प्रक्रिया में है, हम जल्द ही आपको सूचित करेंगे',
			'verification.steps.verification_rejected' => 'आपका सत्यापन अस्वीकृत कर दिया गया। सहायता के लिए कृपया सहायता से संपर्क करें।',
			'verification.steps.facial_recognition' => 'चेहरा पहचान',
			'verification.steps.continue_action' => 'जारी रखें',
			'verification.steps.kyc_submitted_successfully' => 'KYC सफलतापूर्वक जमा किया गया',
			'card_detail.expiry_date' => 'समाप्ति तिथि',
			'card_detail.card_holder' => 'कार्ड धारक',
			'card_detail.cvv_code' => 'सीवीवी कोड',
			'card_detail.virtual_card' => 'वर्चुअल कार्ड',
			'card_detail.physical_card' => 'भौतिक कार्ड',
			'card_settings.title' => 'सेटिंग्स',
			'card_settings.virtual_card' => 'वर्चुअल कार्ड',
			'card_settings.physical_card' => 'भौतिक कार्ड',
			'card_settings.card_number_cvv' => 'कार्ड नंबर और सीवीवी',
			'card_settings.pin_atm' => 'पिन / एटीएम निकासी पासवर्ड',
			'card_settings.freeze_card' => 'कार्ड फ्रीज करें',
			'card_settings.limit' => 'सीमा',
			'card_settings.change_card_name' => 'कार्ड का नाम बदलें',
			'card_settings.close_card' => 'कार्ड बंद करें',
			'limits.title' => 'सीमाएं',
			'limits.non_atm' => 'गैर-एटीएम लेनदेन',
			'limits.per_transaction' => 'प्रति लेनदेन सीमा',
			'limits.daily' => 'दैनिक सीमा',
			'limits.monthly' => 'मासिक सीमा',
			'limits.yearly_limit' => 'वार्षिक सीमा',
			'limits.failed_to_load' => 'सीमाएं लोड करने में विफल',
			'close_card.title' => ' अपना कार्ड बंद करें',
			'close_card.attention' => 'ध्यान दें:',
			'close_card.point_1' => '1. कार्ड बंद करने का कार्य अपरिवर्तनीय है',
			'close_card.point_2' => '2. कार्ड बंद करने के लिए 2 USD का हैंडलिंग शुल्क लिया जाएगा',
			'close_card.point_3' => '3. कृपया ध्यान दें कि कार्ड बंद करने से पहले, शुल्क का भुगतान करने के लिए कार्ड शेष 2 USD रखा जाना चाहिए, अन्यथा कार्ड बंद नहीं हो पाएगा',
			'close_card.confirm' => 'पुष्टि करें',
			'close_card.closed_successfully' => 'कार्ड सफलतापूर्वक बंद कर दिया गया',
			'change_card_name.title' => 'कार्ड का नाम बदलें',
			'change_card_name.description' => 'आप इस कार्ड का नाम संपादित कर सकते हैं, कृपया नीचे दर्ज करें',
			'change_card_name.label' => 'कार्ड का नाम',
			'change_card_name.confirm' => 'पुष्टि करें',
			'change_card_name.cancel' => 'रद्द करें',
			'bind_card.title' => 'अपना कार्ड बाइंड करें',
			'bind_card.activation_code' => 'सक्रियण कोड',
			'bind_card.activation_code_hint' => 'कृपया दर्ज करें',
			'bind_card.last_four_digits' => 'कार्ड के अंतिम चार अंक',
			'bind_card.last_four_digits_hint' => 'कृपया दर्ज करें',
			'bind_card.attention' => 'ध्यान दें',
			'bind_card.points.p1' => '1. कार्ड बाइंड करने के बाद, यह अपने आप सक्रिय हो जाएगा। कृपया अपर्याप्त शेष राशि और जोखिम नियंत्रण ट्रिगर के कारण लेनदेन की विफलता से बचने के लिए उपयोग करने से पहले टॉप अप करें।',
			'bind_card.points.p2' => '2. कृपया सुनिश्चित करें कि जानकारी सही है। कार्ड सफलतापूर्वक जोड़ने के बाद, आपकी सत्यापन जानकारी इस कार्ड से बाइंड हो जाएगी।',
			'bind_card.points.p3' => '3. सक्रियण कोड पैकेजिंग पर है। कृपया सक्रियण से पहले पैकेजिंग को फेंके नहीं!',
			'bind_card.next' => 'अगला',
			'bind_card.confirm_title' => 'कार्ड बाइंड करने की पुष्टि करें',
			'bind_card.card_details' => 'कार्ड विवरण',
			'bind_card.card_number' => 'कार्ड नंबर',
			'bind_card.contact_info' => 'संपर्क जानकारी',
			'bind_card.verify_info' => 'कृपया सुनिश्चित करें कि सभी जानकारी सही है। कार्ड को सफलतापूर्वक बाइंड करने के बाद, आपकी जानकारी इस कार्ड से लिंक हो जाएगी।',
			'bind_card.bind_btn' => 'कार्ड बाइंड करें',
			'bind_card.bound_success' => 'कार्ड सफलतापूर्वक बाइंड और सक्रिय हो गया!',
			'bind_card.failed_card_id' => 'कार्ड ID पुनर्प्राप्त करने में विफल',
			'bind_card.dont_go_back' => 'कृपया अपने कार्ड प्रक्रिया तक वापस न जाएं',
			'bind_card.exact_4_digits' => 'ठीक 4 अंक होने चाहिए',
			'bind_card.billing_req' => 'बिलिंग पता आवश्यक है',
			'security.title' => 'सुरक्षा',
			'security.security_level.title' => 'सुरक्षा स्तर',
			'security.security_level.subtitle' => 'अपने खाते की सुरक्षा बढ़ाएं',
			'security.authentication_methods.title' => 'प्रमाणीकरण विधियाँ',
			'security.authentication_methods.passkey' => 'पासकी',
			'security.authentication_methods.google_authenticator' => 'Google Authenticator',
			'security.authentication_methods.email' => 'ईमेल',
			'security.authentication_methods.phone' => 'फ़ोन',
			'security.phone_authentication.add_phone_number' => 'फ़ोन नंबर जोड़ें',
			'security.phone_authentication.change_phone_number' => 'फ़ोन नंबर बदलें',
			'security.phone_authentication.no_phone_number' => 'कोई फ़ोन नंबर नहीं जोड़ा गया',
			'security.phone_authentication.phone_number_label' => 'फ़ोन नंबर',
			'security.phone_authentication.phone_number_hint' => 'फ़ोन नंबर दर्ज करें',
			'security.phone_authentication.phone_required' => 'कृपया अपना फ़ोन नंबर दर्ज करें',
			'security.phone_authentication.phone_invalid' => 'कृपया एक वैध फ़ोन नंबर दर्ज करें',
			'security.phone_authentication.verify_update' => 'सत्यापित करें और अपडेट करें',
			'security.advanced_security.title' => 'उन्नत सुरक्षा',
			'security.advanced_security.devices' => 'उपकरण',
			'security.advanced_security.change_password' => 'पासवर्ड बदलें',
			'security.advanced_security.change_password_security_warning' => 'अतिरिक्त सुरक्षा के लिए, निकासी और आंतरिक स्थानांतरण अक्षम कर दिया जाएगा और 24 घंटे के लिए 1000 USD लेनदेन सीमा निर्धारित की जाएगी।',
			'security.advanced_security.old_password' => 'पुराना पासवर्ड',
			'security.advanced_security.new_password' => 'नया पासवर्ड',
			'security.advanced_security.new_password_confirmed' => 'नया पासवर्ड पुष्टि',
			'security.advanced_security.old_password_required' => 'पासवर्ड आवश्यक है',
			'security.advanced_security.new_password_required' => 'पासवर्ड आवश्यक है',
			'security.advanced_security.confirm_password_required' => 'पासवर्ड की पुष्टि करें आवश्यक है',
			'security.advanced_security.password_min_length' => 'पासवर्ड कम से कम 6 अक्षर का होना चाहिए',
			'security.advanced_security.passwords_do_not_match' => 'पासवर्ड मेल नहीं खाते',
			'security.advanced_security.please_fill_all_fields' => 'कृपया सभी फ़ील्ड भरें',
			'security.advanced_security.app_lock' => 'ऐप लॉक',
			'security.advanced_security.card_privacy_control' => 'कार्ड गोपनीयता नियंत्रण',
			'security.advanced_security.device' => 'डिवाइस',
			'security.advanced_security.no_devices_found' => 'कोई डिवाइस नहीं मिला',
			'security.advanced_security.device_warning' => 'यदि आपको कोई असामान्य गतिविधि दिखाई देती है, तो खाता सुरक्षा सुनिश्चित करने के लिए तुरंत अपना पासवर्ड अपडेट करें। अपडेट करने के बाद, आप सभी डिवाइस से लॉग आउट हो जाएंगे।',
			'security.advanced_security.remove_device_confirm' => 'क्या आप वाकई इस डिवाइस को हटाना चाहते हैं? यह कार्रवाई पूर्ववत नहीं की जा सकती।',
			'security.advanced_security.remove_device' => 'डिवाइस हटाएं',
			'security.advanced_security.removing' => 'हटा रहे हैं...',
			'security.advanced_security.remove' => 'हटाएं',
			'security.advanced_security.logout_from_all_devices' => 'सभी डिवाइस से लॉग आउट करें',
			'security.advanced_security.app_lock_desc' => 'ऐप लॉक बायोमेट्रिक अनलॉकिंग और जेस्चर पासवर्ड का समर्थन करता है। हम आपके द्वारा सक्षम किए गए अनलॉकिंग विधि का उपयोग आपकी अनुमतियों को सत्यापित करने के लिए करेंगे।',
			'security.advanced_security.logout_all_devices_confirm' => 'This will log you out from all devices except the current one. You will need to log in again on those devices. Are you sure?',
			'security.account_management.title' => 'खाता प्रबंधन',
			'security.account_management.account_enabled' => 'खाता सक्षम',
			'security.account_management.delete_account' => 'खाता हटाएं',
			'create_passkey.title' => 'पासकी बनाएं',
			'create_passkey.no_password_title' => 'कोई पासवर्ड या सत्यापन कोड आवश्यक नहीं',
			'create_passkey.no_password_subtitle' => 'केवल अपने चेहरे की पहचान या फिंगरप्रिंट के साथ अपने खाते तक पहुंचें।',
			'create_passkey.more_secure_title' => 'पासवर्ड से अधिक सुरक्षित',
			'create_passkey.more_secure_subtitle' => 'अपने डिवाइस के आधार पर संपत्ति की सुरक्षा सुनिश्चित करें',
			'create_passkey.cross_device_title' => 'क्रॉस-डिवाइस उपयोग',
			'create_passkey.cross_device_subtitle' => 'अपने सिंक किए गए डिवाइस पर उसी पासकी का उपयोग करें।',
			'create_passkey.add_new_passkey' => 'नई पासकी जोड़ें',
			'cards.title' => 'कार्ड',
			'cards.virtual_card' => 'वर्चुअल कार्ड',
			'cards.physical_card' => 'भौतिक कार्ड',
			'cards.card_balance' => 'कार्ड शेष',
			'cards.no_transactions' => 'अभी तक कोई लेनदेन नहीं',
			'cards.load_more' => 'और लोड करें',
			'cards.transaction_history' => 'लेनदेन इतिहास',
			'cards.yearly' => 'वार्षिक',
			'cards.actions.top_up' => 'टॉप-अप',
			'cards.actions.view' => 'देखें',
			'cards.actions.settings' => 'सेटिंग्स',
			'cards.actions.new_card' => 'नया कार्ड',
			'cards.top_up.title' => 'टॉप-अप',
			'cards.top_up.amount_label' => 'टॉप-अप राशि',
			'cards.top_up.min_amount' => 'न्यूनतम 10 USD',
			'cards.top_up.fees' => 'शुल्क',
			'cards.top_up.received_amount' => 'प्राप्त राशि',
			'cards.top_up.confirm' => 'पुष्टि करें',
			'cards.top_up.max' => 'अधिकतम',
			'cards.top_up.success' => 'जमा सफल',
			'cards.top_up.error_generic' => 'कुछ गलत हो गया',
			'cards.details.title' => 'कार्ड विवरण',
			'cards.details.security_info_title' => 'सुरक्षा जानकारी',
			'cards.details.security_info_desc' => 'ये विवरण सुरक्षित रूप से प्राप्त किए गए हैं और केवल तब तक दिखाई देते हैं जब तक आप इस स्क्रीन को छोड़ नहीं देते।',
			'cards.details.copy_number' => 'कार्ड नंबर',
			'cards.details.copy_expiry' => 'समाप्ति तिथि',
			'cards.details.copy_cvv' => 'CVV कोड',
			'cards.details.copied_success' => ({required Object label}) => '${label} क्लिपबोर्ड पर कॉपी किया गया',
			'cards.days.monday' => 'सोमवार',
			'cards.days.tuesday' => 'मंगलवार',
			'cards.days.wednesday' => 'बुधवार',
			'cards.days.thursday' => 'गुरुवार',
			'cards.days.friday' => 'शुक्रवार',
			'cards.days.saturday' => 'शनिवार',
			'cards.days.sunday' => 'रविवार',
			'cards.months.jan' => 'जन',
			'cards.months.feb' => 'फर',
			'cards.months.mar' => 'मार',
			'cards.months.apr' => 'अप्रै',
			'cards.months.may' => 'मई',
			'cards.months.jun' => 'जून',
			'cards.months.jul' => 'जुल',
			'cards.months.aug' => 'अग',
			'cards.months.sep' => 'सितं',
			'cards.months.oct' => 'अक्टू',
			'cards.months.nov' => 'नवं',
			'cards.months.dec' => 'दिसं',
			'cards.transaction_status.authorization' => 'अधिकृत',
			'cards.transaction_status.completed' => 'पूर्ण',
			'cards.transaction_status.refunded' => 'वापस किया गया',
			'cards.transaction_status.failed' => 'असफल',
			'cards.card_pin.title' => 'कार्ड पिन',
			'cards.card_pin.error_loading' => 'पिन लोड करने में त्रुटि',
			'cards.card_pin.attention' => 'ध्यान',
			'cards.card_pin.pin_required' => 'एटीएम निकासी या ऑफलाइन लेनदेन के लिए पिन आवश्यक है।',
			'cards.card_pin.do_not_share' => 'अपनी कार्ड सुरक्षा की सुरक्षा के लिए, अपना पिन दूसरों के साथ साझा न करें।',
			'cards.card_pin.change_limit' => 'पिन कोड हर 6 महीने में केवल एक बार बदला जा सकता है।',
			'cards.card_pin.change_pin' => 'पिन बदलें',
			'cards.transaction_detail.title' => 'लेनदेन विवरण',
			'cards.transaction_detail.no_details' => 'कोई लेनदेन विवरण उपलब्ध नहीं है',
			'cards.transaction_detail.retry' => 'पुनः प्रयास करें',
			'cards.transaction_detail.session_expired' => 'सत्र समाप्त हो गया',
			'cards.transaction_detail.payment_account' => 'भुगतान खाता',
			'cards.transaction_detail.payment_method' => 'भुगतान विधि',
			'cards.transaction_detail.credit_account' => 'क्रेडिट खाता',
			'cards.transaction_detail.transaction_events' => 'लेनदेन इवेंट्स',
			'cards.transaction_detail.date' => 'तारीख',
			'cards.transaction_detail.card_number' => 'कार्ड नंबर',
			'cards.transaction_detail.mcc' => 'MCC',
			'cards.transaction_detail.eating_place' => 'खाने की जगह',
			'cards.transaction_detail.type' => 'प्रकार',
			'cards.transaction_detail.channel' => 'चैनल',
			'cards.transaction_detail.merchant_country' => 'व्यापारी देश',
			'cards.transaction_detail.transaction_id' => 'लेनदेन ID',
			'cards.transaction_detail.principal' => 'मूलधन',
			'cards.transaction_detail.reversal' => 'उत्क्रमण',
			'cards.transaction_detail.refund' => 'वापसी',
			'cards.card_actions.apply_physical' => 'भौतिक कार्ड के लिए आवेदन करें',
			'cards.card_actions.apply_physical_subtitle' => 'अपने भौतिक कार्ड को ऑनलाइन चिह्नित करें\nएटीएम निकासी और पीओएस लेनदेन का समर्थन करता है',
			'cards.card_actions.apply_virtual' => 'वर्चुअल कार्ड के लिए आवेदन करें',
			'cards.card_actions.apply_virtual_subtitle' => 'वर्चुअल कार्ड के लिए ऑनलाइन आवेदन करें',
			'cards.card_actions.bind_physical' => 'भौतिक कार्ड बाइंड करें',
			'cards.card_actions.bind_physical_subtitle' => 'ऑफलाइन एजेंट से प्राप्त कार्ड को\nसक्रिय करें',
			'bottom_nav.home' => 'होम',
			'bottom_nav.card' => 'कार्ड',
			'bottom_nav.benefits' => 'लाभ',
			'bottom_nav.hub' => 'हब',
			'hub.categories.popular' => 'लोकप्रिय',
			'hub.categories.card' => 'कार्ड',
			'hub.categories.transaction' => 'लेनदेन',
			'hub.categories.support' => 'सहायता',
			'hub.items.p2p' => 'P2P',
			'hub.items.referral' => 'रेफरल',
			'hub.items.gift' => 'उपहार',
			'hub.items.vouchers' => 'वाउचर',
			'hub.items.credit' => 'क्रेडिट',
			'hub.items.withdraw' => 'निकासी',
			'hub.items.apply' => 'आवेदन करें',
			'hub.items.priority' => 'प्राथमिकता',
			'hub.items.deposit' => 'जमा',
			'hub.items.earn' => 'कमाएं',
			'hub.items.send' => 'भेजें',
			'hub.items.receive' => 'प्राप्त करें',
			'hub.items.scan' => 'स्कैन करें',
			'hub.items.convert' => 'कन्वर्ट करें',
			'hub.items.alert' => 'अलर्ट',
			'hub.items.help' => 'मदद',
			'hub.items.community' => 'समुदाय',
			'hub.items.chat' => 'चैट',
			'hub.coming_soon' => 'जल्द ही आ रहा है',
			'hub.got_it' => 'समझ गया',
			'hub.working_hard' => 'हम जल्द ही इस सुविधा को आपके लिए लाने के लिए कड़ी मेहनत कर रहे हैं। अपडेट के लिए बने रहें!',
			_ => null,
		} ?? switch (path) {
			'success_screen.payment_to' => 'भुगतान करने के लिए',
			'success_screen.amount' => 'राशि',
			'success_screen.transition_info' => 'संक्रमण जानकारी',
			'success_screen.view_details' => 'अपने संक्रमण विवरण देखें',
			'success_screen.back_home' => 'होम पर वापस जाएं',
			'benefits.title' => 'लाभ',
			'benefits.send_amount' => 'राशि भेजें',
			'benefits.share_qr' => 'QR कोड साझा करें',
			'benefits.hot_picks' => 'हॉट पिक्स',
			'benefits.refer_earn' => 'रेफर करें\nऔर कमाएं',
			'benefits.commission' => '40% तक\nकमीशन!',
			'benefits.total_earned' => 'कुल कमाई (USDT)',
			'benefits.friends_referred' => 'रेफर किए गए दोस्त',
			'benefits.exclusive_offers' => 'विशेष ऑफर',
			'benefits.limited_sale' => 'सीमित बिक्री \n30% छूट',
			'benefits.lets_invite' => 'चलो आमंत्रित करें',
			'benefits.referral_challenge' => 'रेफरल\nचैलेंज',
			'benefits.limited_offer' => 'सीमित ऑफर',
			'benefits.use_p2p' => 'P2P का उपयोग करें',
			'benefits.get_free' => 'मुफ्त प्राप्त करें',
			'benefits.card' => 'कार्ड',
			'benefits.p2p_desc' => 'हमारा Blonix कार्ड मुफ्त में पाने के लिए\nसीमित समय का ऑफर!',
			'benefits.last_period' => 'अंतिम अवधि: 25 - 12 - 2025',
			'apply_card.title' => 'कार्ड आवेदन आदेश',
			'apply_card.in_progress' => 'प्रगति में',
			'apply_card.in_progress_desc' => 'आपका आवेदन प्रक्रिया में है, आपको जल्द ही एक अपडेट मिलेगा',
			'apply_card.back_home' => 'होम पर वापस जाएं',
			'apply_card.success' => 'आवेदन सफल',
			'apply_card.success_desc' => 'आपका आवेदन सफलतापूर्वक पूर्ण हो गया है,\nआप अपने BLONIX कार्ड का उपयोग शुरू कर सकते हैं',
			'apply_card.view_card' => 'कार्ड देखें',
			'apply_card.billing_address' => 'बिलिंग पता',
			'apply_card.postal_address' => 'डाक पता',
			'apply_card.country_region' => 'देश या क्षेत्र',
			'apply_card.search' => 'खोजें',
			'apply_card.start_typing' => 'खोजने के लिए टाइप करना शुरू करें',
			'apply_card.title_label' => 'शीर्षक',
			'apply_card.first_name' => 'पहला नाम',
			'apply_card.last_name' => 'अंतिम नाम',
			'apply_card.city' => 'शहर (अंग्रेजी)',
			'apply_card.province' => 'प्रांत/राज्य',
			'apply_card.email' => 'ईमेल',
			'apply_card.required' => 'आवश्यक',
			'apply_card.invalid_email' => 'अमान्य ईमेल',
			'apply_card.address_label' => 'पता (अंग्रेजी)',
			'apply_card.postal_code' => 'पोस्टल कोड',
			'apply_card.phone_number' => 'फ़ोन नंबर',
			'apply_card.continue_btn' => 'जारी रखें',
			'apply_card.pay' => 'भुगतान करें',
			'apply_card.type' => 'प्रकार',
			'apply_card.virtual_card' => 'वर्चुअल कार्ड',
			'apply_card.physical_card' => 'भौतिक कार्ड',
			'apply_card.subtotal' => 'उप-योग',
			'apply_card.promo_code' => 'प्रोमो कोड',
			'apply_card.enter_promo' => 'प्रोमो कोड दर्ज करें',
			'apply_card.discount' => 'छूट',
			'apply_card.total' => 'कुल',
			'apply_card.add_billing_err' => 'कृपया बिलिंग पता जोड़ें',
			'apply_card.add_postal_err' => 'कृपया डाक पता जोड़ें',
			'apply_card.success_msg' => 'कार्ड आवेदन सफलतापूर्वक जमा किया गया',
			'apply_card.add_billing_address' => 'कृपया बिलिंग पता जोड़ें',
			'apply_card.add_postal_address' => 'कृपया डाक पता जोड़ें',
			'apply_card.auth_token_missing' => 'प्रमाणीकरण टोकन गायब है',
			'apply_card.user_email_missing' => 'उपयोगकर्ता ईमेल गायब है। कृपया प्रोफ़ाइल अपडेट करें या बिलिंग पते में दर्ज करें।',
			'apply_card.something_went_wrong' => 'कुछ गलत हो गया',
			'common.retry' => 'पुनः प्रयास करें',
			'common.unknown' => 'अज्ञात',
			'common.copied_to_clipboard' => 'क्लिपबोर्ड पर कॉपी किया गया',
			'common.error' => 'त्रुटि',
			'common.ok' => 'ठीक है',
			'common.gallery' => 'गैलरी',
			'common.camera' => 'कैमरा',
			'common.share' => 'साझा करें',
			'common.save' => 'सहेजें',
			'common.more' => 'अधिक',
			'common.failed_to_pick_image' => 'छवि चुनने में विफल',
			'common.email_not_found' => 'ईमेल नहीं मिला',
			'common.email_session_lost' => 'ईमेल सत्र खो गया',
			'common.please_enter_email' => 'कृपया अपना ईमेल दर्ज करें',
			'common.error_prefix' => 'त्रुटि',
			'common.image_saved_to_gallery' => 'छवि गैलरी में सहेजी गई',
			'common.failed_to_save_image' => 'छवि सहेजने में विफल',
			'common.passwords_do_not_match' => 'पासवर्ड मेल नहीं खाते',
			'common.session_expired' => 'सत्र समाप्त हो गया',
			'common.nickname_cannot_be_empty' => 'उपनाम खाली नहीं हो सकता',
			'common.approved' => 'अनुमोदित',
			'common.new_password_length' => 'नया पासवर्ड कम से कम 6 वर्णों का होना चाहिए',
			'deposit.deposit_usd' => 'USD जमा करें',
			'deposit.select_method' => 'एक विधि चुनें',
			'deposit.deposited_note' => 'जमा किया गया USD निकासी के लिए उपलब्ध नहीं है',
			'deposit.on_chain_deposit' => 'ऑन-चेन जमा',
			'deposit.binance_pay' => 'Binance Pay',
			'deposit.network' => 'नेटवर्क',
			'deposit.share' => 'साझा करें',
			'deposit.select_network' => 'नेटवर्क चुनें',
			'deposit.fee' => 'शुल्क',
			'deposit.est_arrival' => 'अनुमानित आगमन',
			'deposit.address' => 'पता',
			'deposit.address_copied' => 'पता क्लिपबोर्ड पर कॉपी किया गया',
			'deposit.minimum_deposit' => 'न्यूनतम जमा',
			'deposit.contract_address' => 'अनुबंध पता',
			'deposit.send_only_network' => 'केवल {network} संपत्ति इस पते पर भेजें। अन्य संपत्ति भेजने से स्थायी नुकसान हो सकता है।',
			'send.scan_qr_code' => 'QR कोड स्कैन करें',
			'send.scan_qr_to_transfer' => 'स्थानांतरित करने के लिए QR कोड स्कैन करें',
			'send.receive' => 'प्राप्त करें',
			'send.gallery' => 'गैलरी',
			'send.select_country' => 'देश चुनें',
			'send.bank_account' => 'बैंक खाता',
			'send.country_region' => 'देश/क्षेत्र',
			'send.next' => 'अगला',
			'send.set_amount' => 'राशि निर्धारित करें',
			'send.continue_action' => 'जारी रखें',
			'send.share_qr_code' => 'QR कोड साझा करें',
			'send.scan_to_pay' => 'भुगतान करने के लिए Blonix ऐप से स्कैन करें',
			'send.receive_crypto_wallet' => 'अपने वॉलेट में Blonix उपयोगकर्ताओं से क्रिप्टो प्राप्त करें',
			'send.receive_crypto_pay' => 'भुगतान करने के लिए Blonix ऐप से क्रिप्टो प्राप्त करें',
			'send.edit_amount' => 'राशि संपादित करें',
			'send.add_recipient' => 'प्राप्तकर्ता जोड़ें',
			'send.recipient_name' => 'प्राप्तकर्ता का नाम',
			'send.enter_name' => 'नाम दर्ज करें',
			'send.bank_name' => 'बैंक का नाम',
			'send.enter_bank_name' => 'बैंक का नाम दर्ज करें',
			'send.swift_code' => 'SWIFT कोड',
			'send.enter_swift_code' => 'SWIFT कोड दर्ज करें',
			'send.account_number' => 'खाता संख्या',
			'send.enter_account_number' => 'खाता संख्या दर्ज करें',
			'send.share_labels.save' => 'सहेजें',
			'send.share_labels.x' => 'X',
			'send.share_labels.telegram' => 'टेलीग्राम',
			'send.share_labels.whatsapp' => 'व्हाट्सऐप',
			'send.share_labels.more' => 'अधिक',
			'send.qr_default_title' => 'BLONIX',
			'send.qr_default_subtitle' => 'सहेजें',
			'send.payment_qr_code_subject' => 'BLONIX भुगतान QR कोड',
			'send.pay_me_via_blonix' => 'BLONIX के माध्यम से मुझे {amount} {tokenSymbol} भुगतान करें',
			'referral.invite_friends' => 'दोस्तों को आमंत्रित करें',
			'referral.invite_now' => 'अभी आमंत्रित करें',
			'referral.how_to_refer' => 'कैसे रेफर करें',
			'referral.refer_earn_up_to' => 'रेफर करें और कमाएं \nतक ',
			'referral.commission_label' => 'कमीशन',
			'referral.share_referral_link' => 'अपना रेफरल लिंक साझा करें और USDT पुरस्कार कमाना शुरू करें',
			'referral.claim' => 'दावा करें',
			'referral.ready_to_claim' => 'दावा करने के लिए तैयार',
			'referral.referral_code' => 'रेफरल कोड',
			'referral.referral_link' => 'रेफरल लिंक',
			'referral.referral_rules' => 'रेफरल नियम',
			'referral.rules.how_to_refer_title' => 'सफलतापूर्वक रेफर कैसे करें',
			'referral.rules.how_to_refer_content' => 'आपके दोस्तों को सफल रेफरल स्थापित करने के लिए पंजीकरण के दौरान आपके अद्वितीय रेफरल लिंक का उपयोग करना होगा या आपकी रेफरल आईडी दर्ज करनी होगी। एक बार रेफरल हो जाने के बाद, इसे बदला नहीं जा सकता। उपयोगकर्ताओं के पहले से पंजीकृत होने के बाद रेफरल संबंध स्थापित नहीं किया जा सकता।',
			'referral.rules.how_to_earn_title' => 'कमीशन कैसे कमाएं',
			'referral.rules.how_to_earn_content' => 'एक दोस्त को रेफर करें, और जब वे अपना कार्ड सक्रिय करेंगे तो आपको तुरंत कमीशन मिलेगा। आप उनके लेनदेन पर भी निरंतर कमीशन कमाएंगे, जो 30 दिनों के बाद निपटाया जाएगा।\n\nइसके अतिरिक्त, हम टियर 2 रेफरल प्रोग्राम प्रदान करते हैं। जब आपका दोस्त दूसरों को रेफर करता है तो आपको उनकी कमाई को प्रभावित किए बिना उनके द्वारा अर्जित कमीशन का अधिक हिस्सा मिलेगा।',
			'referral.rules.how_to_earn_more_title' => 'अधिक कमीशन कैसे कमाएं',
			'referral.rules.how_to_earn_more_content' => 'अधिक कमीशन कमाने के लिए अपना रिवॉर्ड लेवल बढ़ाएं।\n\nदोस्तों को अपने कार्ड सक्रिय करने के लिए आमंत्रित करें और रेफरल पेज पर कभी भी अपना लेवल जांचें।',
			'referral.rules.related_statement_title' => 'संबंधित विवरण',
			'referral.rules.related_statement_content' => 'हम किसी भी समय रेफरल प्रोग्राम के नियम और शर्तें बदल सकते हैं, कृपया इसे नियमित रूप से जांचना सुनिश्चित करें। यदि आप नियम और शर्तों में बदलाव करने के बाद भी दोस्तों को रेफर करना जारी रखते हैं, तो इसका मतलब होगा कि आपने नई शर्तें स्वीकार कर ली हैं।',
			_ => null,
		};
	}
}
