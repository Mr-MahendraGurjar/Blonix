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
class TranslationsPl with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsPl({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.pl,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <pl>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsPl _root = this; // ignore: unused_field

	@override 
	TranslationsPl $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsPl(meta: meta ?? this.$meta);

	// Translations
	@override late final _TranslationsWelcomePl welcome = _TranslationsWelcomePl._(_root);
	@override late final _TranslationsOnboardingPl onboarding = _TranslationsOnboardingPl._(_root);
	@override late final _TranslationsButtonsPl buttons = _TranslationsButtonsPl._(_root);
	@override late final _TranslationsAuthPl auth = _TranslationsAuthPl._(_root);
	@override late final _TranslationsDashboardPl dashboard = _TranslationsDashboardPl._(_root);
	@override late final _TranslationsEarnPl earn = _TranslationsEarnPl._(_root);
	@override late final _TranslationsProfilePl profile = _TranslationsProfilePl._(_root);
	@override late final _TranslationsVerificationPl verification = _TranslationsVerificationPl._(_root);
	@override late final _TranslationsCardDetailPl card_detail = _TranslationsCardDetailPl._(_root);
	@override late final _TranslationsCardSettingsPl card_settings = _TranslationsCardSettingsPl._(_root);
	@override late final _TranslationsLimitsPl limits = _TranslationsLimitsPl._(_root);
	@override late final _TranslationsCloseCardPl close_card = _TranslationsCloseCardPl._(_root);
	@override late final _TranslationsChangeCardNamePl change_card_name = _TranslationsChangeCardNamePl._(_root);
	@override late final _TranslationsBindCardPl bind_card = _TranslationsBindCardPl._(_root);
	@override late final _TranslationsSecurityPl security = _TranslationsSecurityPl._(_root);
	@override late final _TranslationsCreatePasskeyPl create_passkey = _TranslationsCreatePasskeyPl._(_root);
	@override late final _TranslationsCardsPl cards = _TranslationsCardsPl._(_root);
	@override late final _TranslationsBottomNavPl bottom_nav = _TranslationsBottomNavPl._(_root);
	@override late final _TranslationsHubPl hub = _TranslationsHubPl._(_root);
	@override late final _TranslationsSuccessScreenPl success_screen = _TranslationsSuccessScreenPl._(_root);
	@override late final _TranslationsBenefitsPl benefits = _TranslationsBenefitsPl._(_root);
	@override late final _TranslationsApplyCardPl apply_card = _TranslationsApplyCardPl._(_root);
	@override late final _TranslationsCommonPl common = _TranslationsCommonPl._(_root);
	@override late final _TranslationsDepositPl deposit = _TranslationsDepositPl._(_root);
	@override late final _TranslationsSendPl send = _TranslationsSendPl._(_root);
	@override late final _TranslationsReferralPl referral = _TranslationsReferralPl._(_root);
}

// Path: welcome
class _TranslationsWelcomePl implements TranslationsWelcomeEn {
	_TranslationsWelcomePl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Witamy w Blonix';
}

// Path: onboarding
class _TranslationsOnboardingPl implements TranslationsOnboardingEn {
	_TranslationsOnboardingPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsOnboardingPage1Pl page1 = _TranslationsOnboardingPage1Pl._(_root);
	@override late final _TranslationsOnboardingPage2Pl page2 = _TranslationsOnboardingPage2Pl._(_root);
	@override late final _TranslationsOnboardingPage3Pl page3 = _TranslationsOnboardingPage3Pl._(_root);
}

// Path: buttons
class _TranslationsButtonsPl implements TranslationsButtonsEn {
	_TranslationsButtonsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get get_started => 'Rozpocznij';
	@override String get login => 'Zaloguj się';
	@override String get continue_action => 'Kontynuuj';
	@override String get sign_up => 'Zarejestruj się';
	@override String get register => 'Rejestr';
	@override String get send => 'Wyślij';
	@override String get deposit => 'Depozyt';
	@override String get scan => 'Skanuj';
	@override String get earn => 'Zarabiaj';
	@override String get more => 'Więcej';
	@override String get apply_now => 'Złóż wniosek teraz';
	@override String get go_referral => 'Przejdź do poleceń';
	@override String get cancel => 'Anuluj';
	@override String get logout => 'Wyloguj';
	@override String get withdraw => 'Wypłać';
}

// Path: auth
class _TranslationsAuthPl implements TranslationsAuthEn {
	_TranslationsAuthPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsAuthSignInPl sign_in = _TranslationsAuthSignInPl._(_root);
	@override late final _TranslationsAuthSignUpPl sign_up = _TranslationsAuthSignUpPl._(_root);
	@override late final _TranslationsAuthLogoutDialogPl logout_dialog = _TranslationsAuthLogoutDialogPl._(_root);
	@override late final _TranslationsAuthBiometricPl biometric = _TranslationsAuthBiometricPl._(_root);
	@override late final _TranslationsAuthForgotPasswordPl forgot_password = _TranslationsAuthForgotPasswordPl._(_root);
	@override late final _TranslationsAuthOtpPl otp = _TranslationsAuthOtpPl._(_root);
	@override late final _TranslationsAuthResetPasswordPl reset_password = _TranslationsAuthResetPasswordPl._(_root);
	@override late final _TranslationsAuthMpinPl mpin = _TranslationsAuthMpinPl._(_root);
	@override late final _TranslationsAuthEnterMpinPl enter_mpin = _TranslationsAuthEnterMpinPl._(_root);
	@override late final _TranslationsAuthForgotMpinPl forgot_mpin = _TranslationsAuthForgotMpinPl._(_root);
	@override late final _TranslationsAuthPhoneLoginPl phone_login = _TranslationsAuthPhoneLoginPl._(_root);
}

// Path: dashboard
class _TranslationsDashboardPl implements TranslationsDashboardEn {
	_TranslationsDashboardPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mój Pulpit';
	@override String get total_balance => 'CAŁKOWITE SALDO';
	@override String get transaction_history => 'Historia Transakcji';
	@override String get monthly => 'Miesięcznie';
	@override late final _TranslationsDashboardApplyCardPl apply_card = _TranslationsDashboardApplyCardPl._(_root);
	@override late final _TranslationsDashboardPhysicalCardPl physical_card = _TranslationsDashboardPhysicalCardPl._(_root);
	@override late final _TranslationsDashboardTeamUpPl team_up = _TranslationsDashboardTeamUpPl._(_root);
	@override late final _TranslationsDashboardDepositPl deposit = _TranslationsDashboardDepositPl._(_root);
	@override late final _TranslationsDashboardSendPl send = _TranslationsDashboardSendPl._(_root);
}

// Path: earn
class _TranslationsEarnPl implements TranslationsEarnEn {
	_TranslationsEarnPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsEarnWithdrawPl withdraw = _TranslationsEarnWithdrawPl._(_root);
}

// Path: profile
class _TranslationsProfilePl implements TranslationsProfileEn {
	_TranslationsProfilePl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Profil';
	@override String get loading => 'Ładowanie...';
	@override late final _TranslationsProfileReferralPl referral = _TranslationsProfileReferralPl._(_root);
	@override late final _TranslationsProfileSecurityPl security = _TranslationsProfileSecurityPl._(_root);
	@override late final _TranslationsProfilePaymentPl payment = _TranslationsProfilePaymentPl._(_root);
	@override late final _TranslationsProfileGeneralPl general = _TranslationsProfileGeneralPl._(_root);
	@override late final _TranslationsProfileActionPl action = _TranslationsProfileActionPl._(_root);
	@override String get change_email => 'Zmień Email';
	@override String get new_email_address => 'Nowy Adres Email';
	@override String get enter_new_email => 'Wprowadź nowy email';
	@override String get otp_code => 'Kod OTP';
	@override String get send_otp => 'Wyślij OTP';
	@override String get verify_update => 'Zweryfikuj i Zaktualizuj';
	@override String get uid => 'UID';
	@override String get set_nickname => 'Ustaw Pseudonim';
	@override String get enter_nickname => 'Wprowadź pseudonim';
	@override String get identity_verification => 'Weryfikacja Tożsamości';
	@override String get account_verification => 'Weryfikacja Konta';
	@override String get save => 'Zapisz';
	@override String get delete_account => 'Usuń Konto';
	@override String get profile => 'Profil';
	@override String get no_nickname => 'Brak Pseudonimu';
	@override String get uid_label => 'UID :';
	@override String get uid_copied => 'UID skopiowano do schowka';
}

// Path: verification
class _TranslationsVerificationPl implements TranslationsVerificationEn {
	_TranslationsVerificationPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Weryfikacja Konta';
	@override late final _TranslationsVerificationIntroPl intro = _TranslationsVerificationIntroPl._(_root);
	@override late final _TranslationsVerificationFormPl form = _TranslationsVerificationFormPl._(_root);
	@override late final _TranslationsVerificationScanPl scan = _TranslationsVerificationScanPl._(_root);
	@override late final _TranslationsVerificationStepsPl steps = _TranslationsVerificationStepsPl._(_root);
}

// Path: card_detail
class _TranslationsCardDetailPl implements TranslationsCardDetailEn {
	_TranslationsCardDetailPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get expiry_date => 'Data Ważności';
	@override String get card_holder => 'Posiadacz Karty';
	@override String get cvv_code => 'Kod CVV';
	@override String get virtual_card => 'Karta Wirtualna';
	@override String get physical_card => 'Karta Fizyczna';
}

// Path: card_settings
class _TranslationsCardSettingsPl implements TranslationsCardSettingsEn {
	_TranslationsCardSettingsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ustawienia';
	@override String get virtual_card => 'Karta Wirtualna';
	@override String get physical_card => 'Karta Fizyczna';
	@override String get card_number_cvv => 'Numer Karty i CVV';
	@override String get pin_atm => 'PIN / Hasło Wypłaty z Bankomatu';
	@override String get freeze_card => 'Zablokuj Kartę';
	@override String get limit => 'Limit';
	@override String get change_card_name => 'Zmień Nazwę Karty';
	@override String get close_card => 'Zamknij Kartę';
}

// Path: limits
class _TranslationsLimitsPl implements TranslationsLimitsEn {
	_TranslationsLimitsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Limity';
	@override String get non_atm => 'Transakcje bezgotówkowe';
	@override String get per_transaction => 'Limit na transakcję';
	@override String get daily => 'Limit dzienny';
	@override String get monthly => 'Limit miesięczny';
	@override String get yearly_limit => 'Limit Roczny';
	@override String get failed_to_load => 'Nie udało się załadować limitów';
}

// Path: close_card
class _TranslationsCloseCardPl implements TranslationsCloseCardEn {
	_TranslationsCloseCardPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zamknij Swoją Kartę';
	@override String get attention => 'Uwaga:';
	@override String get point_1 => '1. Operacja zamknięcia karty jest nieodwracalna';
	@override String get point_2 => '2. Za zamknięcie karty zostanie pobrana opłata manipulacyjna w wysokości 2 USD';
	@override String get point_3 => '3. Pamiętaj, że przed zamknięciem karty saldo karty musi wynosić co najmniej 2 USD, aby pokryć opłatę, w przeciwnym razie zamknięcie karty nie powiedzie się';
	@override String get confirm => 'Potwierdź';
	@override String get closed_successfully => 'Karta została pomyślnie zamknięta';
}

// Path: change_card_name
class _TranslationsChangeCardNamePl implements TranslationsChangeCardNameEn {
	_TranslationsChangeCardNamePl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zmień Nazwę Karty';
	@override String get description => 'Możesz edytować nazwę tej karty, wprowadź poniżej';
	@override String get label => 'Nazwa Karty';
	@override String get confirm => 'Potwierdź';
	@override String get cancel => 'Anuluj';
}

// Path: bind_card
class _TranslationsBindCardPl implements TranslationsBindCardEn {
	_TranslationsBindCardPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Połącz Swoją Kartę';
	@override String get activation_code => 'Kod Aktywacyjny';
	@override String get activation_code_hint => 'Proszę Wprowadzić';
	@override String get last_four_digits => 'Ostatnie cztery cyfry karty';
	@override String get last_four_digits_hint => 'Proszę Wprowadzić';
	@override String get attention => 'Uwaga';
	@override late final _TranslationsBindCardPointsPl points = _TranslationsBindCardPointsPl._(_root);
	@override String get next => 'Dalej';
	@override String get confirm_title => 'Potwierdź Połączenie Karty';
	@override String get card_details => 'Szczegóły Karty';
	@override String get card_number => 'Numer Karty';
	@override String get contact_info => 'Informacje Kontaktowe';
	@override String get verify_info => 'Proszę zweryfikować, czy wszystkie informacje są poprawne. Po pomyślnym połączeniu karty, Twoje informacje zostaną połączone z tą kartą.';
	@override String get bind_btn => 'Połącz Kartę';
	@override String get bound_success => 'Karta została pomyślnie połączona i aktywowana!';
	@override String get failed_card_id => 'Nie udało się pobrać ID karty';
	@override String get dont_go_back => 'Proszę nie wracać, dopóki proces karty nie zakończy się';
	@override String get exact_4_digits => 'Musi mieć dokładnie 4 cyfry';
	@override String get billing_req => 'Adres rozliczeniowy jest wymagany';
}

// Path: security
class _TranslationsSecurityPl implements TranslationsSecurityEn {
	_TranslationsSecurityPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bezpieczeństwo';
	@override late final _TranslationsSecuritySecurityLevelPl security_level = _TranslationsSecuritySecurityLevelPl._(_root);
	@override late final _TranslationsSecurityAuthenticationMethodsPl authentication_methods = _TranslationsSecurityAuthenticationMethodsPl._(_root);
	@override late final _TranslationsSecurityPhoneAuthenticationPl phone_authentication = _TranslationsSecurityPhoneAuthenticationPl._(_root);
	@override late final _TranslationsSecurityAdvancedSecurityPl advanced_security = _TranslationsSecurityAdvancedSecurityPl._(_root);
	@override late final _TranslationsSecurityAccountManagementPl account_management = _TranslationsSecurityAccountManagementPl._(_root);
}

// Path: create_passkey
class _TranslationsCreatePasskeyPl implements TranslationsCreatePasskeyEn {
	_TranslationsCreatePasskeyPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Utwórz Klucz Dostępu';
	@override String get no_password_title => 'Nie wymaga hasła ani kodu weryfikacyjnego';
	@override String get no_password_subtitle => 'Uzyskaj dostęp do konta za pomocą rozpoznawania twarzy lub odcisku palca.';
	@override String get more_secure_title => 'Bezpieczniejsze niż hasło';
	@override String get more_secure_subtitle => 'Zapewnij bezpieczeństwo aktywów w oparciu o swoje urządzenie';
	@override String get cross_device_title => 'Użycie na wielu urządzeniach';
	@override String get cross_device_subtitle => 'Używaj tego samego klucza dostępu na zsynchronizowanych urządzeniach.';
	@override String get add_new_passkey => 'Dodaj Nowy Klucz Dostępu';
}

// Path: cards
class _TranslationsCardsPl implements TranslationsCardsEn {
	_TranslationsCardsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Karty';
	@override String get virtual_card => 'Karta Wirtualna';
	@override String get physical_card => 'Karta Fizyczna';
	@override String get card_balance => 'SALDO KARTY';
	@override String get no_transactions => 'Brak transakcji';
	@override String get load_more => 'Załaduj Więcej';
	@override String get transaction_history => 'Historia Transakcji';
	@override String get yearly => 'Rocznie';
	@override late final _TranslationsCardsActionsPl actions = _TranslationsCardsActionsPl._(_root);
	@override late final _TranslationsCardsTopUpPl top_up = _TranslationsCardsTopUpPl._(_root);
	@override late final _TranslationsCardsDetailsPl details = _TranslationsCardsDetailsPl._(_root);
	@override late final _TranslationsCardsDaysPl days = _TranslationsCardsDaysPl._(_root);
	@override late final _TranslationsCardsMonthsPl months = _TranslationsCardsMonthsPl._(_root);
	@override late final _TranslationsCardsTransactionStatusPl transaction_status = _TranslationsCardsTransactionStatusPl._(_root);
	@override late final _TranslationsCardsCardPinPl card_pin = _TranslationsCardsCardPinPl._(_root);
	@override late final _TranslationsCardsTransactionDetailPl transaction_detail = _TranslationsCardsTransactionDetailPl._(_root);
	@override late final _TranslationsCardsCardActionsPl card_actions = _TranslationsCardsCardActionsPl._(_root);
}

// Path: bottom_nav
class _TranslationsBottomNavPl implements TranslationsBottomNavEn {
	_TranslationsBottomNavPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get home => 'Strona główna';
	@override String get card => 'Karta';
	@override String get benefits => 'Korzyści';
	@override String get hub => 'Centrum';
}

// Path: hub
class _TranslationsHubPl implements TranslationsHubEn {
	_TranslationsHubPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsHubCategoriesPl categories = _TranslationsHubCategoriesPl._(_root);
	@override late final _TranslationsHubItemsPl items = _TranslationsHubItemsPl._(_root);
	@override String get coming_soon => 'Wkrótce';
	@override String get got_it => 'Rozumiem';
	@override String get working_hard => 'Ciężko pracujemy, aby wkrótce dostarczyć Ci tę funkcję. Bądź na bieżąco z aktualizacjami!';
}

// Path: success_screen
class _TranslationsSuccessScreenPl implements TranslationsSuccessScreenEn {
	_TranslationsSuccessScreenPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get payment_to => 'Płatność do';
	@override String get amount => 'Kwota';
	@override String get transition_info => 'Informacje o przejściu';
	@override String get view_details => 'Zobacz szczegóły przejścia';
	@override String get back_home => 'Powrót do strony głównej';
}

// Path: benefits
class _TranslationsBenefitsPl implements TranslationsBenefitsEn {
	_TranslationsBenefitsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Korzyści';
	@override String get send_amount => 'Kwota do Wysłania';
	@override String get share_qr => 'Udostępnij Kod QR';
	@override String get hot_picks => 'Gorące Wybory';
	@override String get refer_earn => 'Polecaj\n& Zarabiaj';
	@override String get commission => 'Do 40%\nProwizji!';
	@override String get total_earned => 'Łącznie Zarobione (USDT)';
	@override String get friends_referred => 'Poleceni Przyjaciele';
	@override String get exclusive_offers => 'Ekskluzywne Oferty';
	@override String get limited_sale => 'Ograniczona Wyprzedaż \n30% zniżki';
	@override String get lets_invite => 'Zaprośmy';
	@override String get referral_challenge => 'Wyzwanie\nPoleceń';
	@override String get limited_offer => 'Ograniczona Oferta';
	@override String get use_p2p => 'Użyj P2P';
	@override String get get_free => 'Otrzymaj Za Darmo';
	@override String get card => 'Karta';
	@override String get p2p_desc => 'Oferta czasowa, aby otrzymać\nnaszą Kartę Blonix ZA DARMO!';
	@override String get last_period => 'Ostatni Okres: 25 - 12 - 2025';
}

// Path: apply_card
class _TranslationsApplyCardPl implements TranslationsApplyCardEn {
	_TranslationsApplyCardPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zamówienie Złożenia Karty';
	@override String get in_progress => 'W Trakcie';
	@override String get in_progress_desc => 'Twoje zgłoszenie jest w trakcie przetwarzania, wkrótce otrzymasz aktualizację';
	@override String get back_home => 'Powrót do Strony Głównej';
	@override String get success => 'Zgłoszenie Pomyślne';
	@override String get success_desc => 'Twoje zgłoszenie zostało pomyślnie ukończone,\nmożesz zacząć używać swojej Karty BLONIX';
	@override String get view_card => 'Zobacz Kartę';
	@override String get billing_address => 'Adres Rozliczeniowy';
	@override String get postal_address => 'Adres Pocztowy';
	@override String get country_region => 'Kraj lub Region';
	@override String get search => 'Szukaj';
	@override String get start_typing => 'Zacznij pisać, aby wyszukać';
	@override String get title_label => 'Tytuł';
	@override String get first_name => 'Imię';
	@override String get last_name => 'Nazwisko';
	@override String get city => 'Miasto (Angielskie)';
	@override String get province => 'Województwo/Stan';
	@override String get email => 'Email';
	@override String get required => 'Wymagane';
	@override String get invalid_email => 'Nieprawidłowy email';
	@override String get address_label => 'Adres (Angielski)';
	@override String get postal_code => 'Kod Pocztowy';
	@override String get phone_number => 'Numer Telefonu';
	@override String get continue_btn => 'Kontynuuj';
	@override String get pay => 'Zapłać';
	@override String get type => 'Typ';
	@override String get virtual_card => 'Karta Wirtualna';
	@override String get physical_card => 'Karta Fizyczna';
	@override String get subtotal => 'Suma Częściowa';
	@override String get promo_code => 'Kod Promocyjny';
	@override String get enter_promo => 'Wprowadź kod promocyjny';
	@override String get discount => 'Zniżka';
	@override String get total => 'Suma';
	@override String get add_billing_err => 'Proszę dodać adres rozliczeniowy';
	@override String get add_postal_err => 'Proszę dodać adres pocztowy';
	@override String get success_msg => 'Zgłoszenie karty zostało pomyślnie przesłane';
	@override String get add_billing_address => 'Proszę dodać adres rozliczeniowy';
	@override String get add_postal_address => 'Proszę dodać adres pocztowy';
	@override String get auth_token_missing => 'Brak tokenu uwierzytelniającego';
	@override String get user_email_missing => 'Brak emaila użytkownika. Proszę zaktualizować profil lub wprowadzić w adresie rozliczeniowym.';
	@override String get something_went_wrong => 'Coś poszło nie tak';
}

// Path: common
class _TranslationsCommonPl implements TranslationsCommonEn {
	_TranslationsCommonPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get retry => 'Spróbuj ponownie';
	@override String get unknown => 'Nieznane';
	@override String get copied_to_clipboard => 'Skopiowano do schowka';
	@override String get error => 'Błąd';
	@override String get ok => 'OK';
	@override String get gallery => 'Galeria';
	@override String get camera => 'Aparat';
	@override String get share => 'Udostępnij';
	@override String get save => 'Zapisz';
	@override String get more => 'Więcej';
	@override String get failed_to_pick_image => 'Nie udało się wybrać obrazu';
	@override String get email_not_found => 'E-mail nie znaleziony';
	@override String get email_session_lost => 'Sesja e-mail utracona';
	@override String get please_enter_email => 'Proszę wprowadzić swój e-mail';
	@override String get error_prefix => 'Błąd';
	@override String get image_saved_to_gallery => 'Obraz zapisany w galerii';
	@override String get failed_to_save_image => 'Nie udało się zapisać obrazu';
	@override String get passwords_do_not_match => 'Hasła nie pasują';
	@override String get session_expired => 'Sesja wygasła';
	@override String get nickname_cannot_be_empty => 'Pseudonim nie może być pusty';
	@override String get approved => 'Zatwierdzono';
	@override String get new_password_length => 'Nowe hasło musi mieć co najmniej 6 znaków';
}

// Path: deposit
class _TranslationsDepositPl implements TranslationsDepositEn {
	_TranslationsDepositPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get deposit_usd => 'Wpłać USD';
	@override String get select_method => 'Wybierz Metodę';
	@override String get deposited_note => 'Zdeponowane USD nie są dostępne do wypłaty';
	@override String get on_chain_deposit => 'Wpłata On-Chain';
	@override String get binance_pay => 'Binance Pay';
	@override String get network => 'Sieć';
	@override String get share => 'Udostępnij';
	@override String get select_network => 'Wybierz sieć';
	@override String get fee => 'Opłata';
	@override String get est_arrival => 'Szacowany czas przybycia';
	@override String get address => 'Adres';
	@override String get address_copied => 'Adres skopiowany do schowka';
	@override String get minimum_deposit => 'Minimalna wpłata';
	@override String get contract_address => 'Adres kontraktu';
	@override String get send_only_network => 'Wyślij tylko aktywa {network} na ten adres. Wysłanie innych aktywów może spowodować trwałą stratę.';
}

// Path: send
class _TranslationsSendPl implements TranslationsSendEn {
	_TranslationsSendPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get scan_qr_code => 'Skanuj kod QR';
	@override String get scan_qr_to_transfer => 'Zeskanuj kod QR, aby przelać';
	@override String get receive => 'Odbierz';
	@override String get gallery => 'Galeria';
	@override String get select_country => 'Wybierz kraj';
	@override String get bank_account => 'Konto bankowe';
	@override String get country_region => 'Kraj/Region';
	@override String get next => 'Dalej';
	@override String get set_amount => 'Ustaw kwotę';
	@override String get continue_action => 'Kontynuuj';
	@override String get share_qr_code => 'Udostępnij kod QR';
	@override String get scan_to_pay => 'Zeskanuj aplikacją Blonix, aby zapłacić';
	@override String get receive_crypto_wallet => 'Odbierz kryptowaluty od użytkowników Blonix w swoim portfelu';
	@override String get receive_crypto_pay => 'Odbierz kryptowaluty z aplikacji Blonix, aby zapłacić';
	@override String get edit_amount => 'Edytuj kwotę';
	@override String get add_recipient => 'Dodaj Odbiorcę';
	@override String get recipient_name => 'Nazwa Odbiorcy';
	@override String get enter_name => 'Wprowadź Imię';
	@override String get bank_name => 'Nazwa Banku';
	@override String get enter_bank_name => 'Wprowadź Nazwę Banku';
	@override String get swift_code => 'Kod SWIFT';
	@override String get enter_swift_code => 'Wprowadź Kod SWIFT';
	@override String get account_number => 'Numer Konta';
	@override String get enter_account_number => 'Wprowadź Numer Konta';
	@override late final _TranslationsSendShareLabelsPl share_labels = _TranslationsSendShareLabelsPl._(_root);
	@override String get qr_default_title => 'BLONIX';
	@override String get qr_default_subtitle => 'Zapisz';
	@override String get payment_qr_code_subject => 'Kod QR płatności BLONIX';
	@override String get pay_me_via_blonix => 'Zapłać mi {amount} {tokenSymbol} przez BLONIX';
}

// Path: referral
class _TranslationsReferralPl implements TranslationsReferralEn {
	_TranslationsReferralPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get invite_friends => 'Zaproś znajomych';
	@override String get invite_now => 'Zaproś teraz';
	@override String get how_to_refer => 'Jak polecać';
	@override String get refer_earn_up_to => 'Polecaj i zarabiaj do \n';
	@override String get commission_label => 'Prowizja';
	@override String get share_referral_link => 'Udostępnij swój link polecający i zacznij zarabiać nagrody USDT';
	@override String get claim => 'Odbierz';
	@override String get ready_to_claim => 'Gotowe do Odbioru';
	@override String get referral_code => 'Kod Polecający';
	@override String get referral_link => 'Link Polecający';
	@override String get referral_rules => 'Zasady Polecania';
	@override late final _TranslationsReferralRulesPl rules = _TranslationsReferralRulesPl._(_root);
}

// Path: onboarding.page1
class _TranslationsOnboardingPage1Pl implements TranslationsOnboardingPage1En {
	_TranslationsOnboardingPage1Pl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Szybkie i łatwe rozwiązanie\npłatności kryptowalutowych.';
	@override String get description => 'Metody wydatków i zarządzanie finansami\npoprzez banki cyfrowe';
}

// Path: onboarding.page2
class _TranslationsOnboardingPage2Pl implements TranslationsOnboardingPage2En {
	_TranslationsOnboardingPage2Pl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bezpieczne transakcje\nw zasięgu ręki';
	@override String get description => 'Metody wydatków i zarządzanie finansami\npoprzez banki cyfrowe';
}

// Path: onboarding.page3
class _TranslationsOnboardingPage3Pl implements TranslationsOnboardingPage3En {
	_TranslationsOnboardingPage3Pl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zarządzaj swoim portfelem\nkryptowalut z łatwością';
	@override String get description => 'Metody wydatków i zarządzanie finansami\npoprzez banki cyfrowe';
}

// Path: auth.sign_in
class _TranslationsAuthSignInPl implements TranslationsAuthSignInEn {
	_TranslationsAuthSignInPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zaloguj się na swoje konto';
	@override String get subtitle => 'Wprowadź swój e-mail i hasło, aby się zalogować';
	@override String get email_hint => 'mailali@gmail.com';
	@override String get email_label => 'E-mail';
	@override String get password_hint => '***********';
	@override String get password_label => 'Hasło';
	@override String get forgot_password => 'Zapomniałeś hasła?';
	@override String get no_account => 'Nie masz konta? ';
	@override String get or_login_with => 'Lub zaloguj się przez';
	@override String get google_title => 'Google';
	@override String get phone_title => 'Numer telefonu';
	@override late final _TranslationsAuthSignInValidatorsPl validators = _TranslationsAuthSignInValidatorsPl._(_root);
}

// Path: auth.sign_up
class _TranslationsAuthSignUpPl implements TranslationsAuthSignUpEn {
	_TranslationsAuthSignUpPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zarejestruj się';
	@override String get subtitle => 'Utwórz konto, aby kontynuować!';
	@override String get repeat_password_hint => '***********';
	@override String get repeat_password_label => 'Powtórz hasło';
	@override String get already_account => 'Masz już konto? ';
	@override String get any_referral => 'Jakieś Polecenie? ';
	@override String get apply_code => 'Zastosuj Kod';
	@override late final _TranslationsAuthSignUpReferalPl referal = _TranslationsAuthSignUpReferalPl._(_root);
	@override String get or_sign_up_with => 'Lub zarejestruj się przez';
	@override late final _TranslationsAuthSignUpValidatorsPl validators = _TranslationsAuthSignUpValidatorsPl._(_root);
}

// Path: auth.logout_dialog
class _TranslationsAuthLogoutDialogPl implements TranslationsAuthLogoutDialogEn {
	_TranslationsAuthLogoutDialogPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Wyloguj';
	@override String get content => 'Czy na pewno chcesz się wylogować?';
}

// Path: auth.biometric
class _TranslationsAuthBiometricPl implements TranslationsAuthBiometricEn {
	_TranslationsAuthBiometricPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Odblokuj Blonix';
	@override String subtitle({required Object biometricType}) => 'Użyj ${biometricType}, aby uzyskać dostęp do konta';
	@override late final _TranslationsAuthBiometricTypesPl types = _TranslationsAuthBiometricTypesPl._(_root);
	@override String get error_auth => 'Uwierzytelnianie nie powiodło się. Spróbuj ponownie.';
	@override String get error_generic => 'Wystąpił błąd. Spróbuj ponownie.';
	@override String get try_again => 'Spróbuj ponownie';
}

// Path: auth.forgot_password
class _TranslationsAuthForgotPasswordPl implements TranslationsAuthForgotPasswordEn {
	_TranslationsAuthForgotPasswordPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zapomniane hasło';
	@override String get subtitle => 'Wprowadź swój e-mail, aby otrzymać kod OTP do resetowania hasła';
	@override String get send_otp => 'Wyślij OTP';
}

// Path: auth.otp
class _TranslationsAuthOtpPl implements TranslationsAuthOtpEn {
	_TranslationsAuthOtpPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Weryfikacja';
	@override String get subtitle => 'Wysłaliśmy kod weryfikacyjny na Twój e-mail';
	@override String get validator => 'Proszę wprowadzić poprawny 6-cyfrowy kod';
	@override String get error_missing_password => 'Brak hasła do rejestracji';
}

// Path: auth.reset_password
class _TranslationsAuthResetPasswordPl implements TranslationsAuthResetPasswordEn {
	_TranslationsAuthResetPasswordPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zresetuj hasło';
	@override String get subtitle => 'Wprowadź nowe hasło i zaloguj się';
	@override String get new_password_label => 'Nowe hasło';
	@override String get confirm_password_label => '*Potwierdź nowe hasło';
	@override String get change_button => 'Zmień hasło';
	@override late final _TranslationsAuthResetPasswordValidatorsPl validators = _TranslationsAuthResetPasswordValidatorsPl._(_root);
}

// Path: auth.mpin
class _TranslationsAuthMpinPl implements TranslationsAuthMpinEn {
	_TranslationsAuthMpinPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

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
class _TranslationsAuthEnterMpinPl implements TranslationsAuthEnterMpinEn {
	_TranslationsAuthEnterMpinPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enter mPin';
	@override String get subtitle => 'Enter mPin to get into the app';
	@override String get enter_mpin_label => 'Enter mPin';
	@override String get forgot_mpin => 'Forgot mPin?';
	@override String get pin_required => 'Please enter your 4-digit PIN';
	@override String get invalid_pin => 'Invalid PIN. Please try again.';
}

// Path: auth.forgot_mpin
class _TranslationsAuthForgotMpinPl implements TranslationsAuthForgotMpinEn {
	_TranslationsAuthForgotMpinPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Forgot mPin';
	@override String get subtitle => 'Reset your security PIN using OTP verification';
	@override String get send_otp => 'Send OTP';
	@override String get send_otp_description => 'We\'ll send an OTP to your registered email to reset your PIN';
	@override String get reset_pin => 'Reset Pin';
}

// Path: auth.phone_login
class _TranslationsAuthPhoneLoginPl implements TranslationsAuthPhoneLoginEn {
	_TranslationsAuthPhoneLoginPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Log In via Phone Number';
	@override String get subtitle => 'Enter your phone number to log in to your account';
	@override String get phone_label => 'Phone Number';
	@override String get phone_hint => 'Enter phone number';
	@override String get send_otp => 'Send OTP';
	@override String get no_account => 'Don\'t have an account? ';
	@override String get otp_subtitle => 'We\'ve sent you the verification code on your phone';
	@override late final _TranslationsAuthPhoneLoginValidatorsPl validators = _TranslationsAuthPhoneLoginValidatorsPl._(_root);
}

// Path: dashboard.apply_card
class _TranslationsDashboardApplyCardPl implements TranslationsDashboardApplyCardEn {
	_TranslationsDashboardApplyCardPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get apply_for => 'Złóż wniosek o';
	@override String get card_today => 'Kartę Dziś!';
	@override String get subtitle => 'Rozpocznij swoją podróż z wydatkami krypto już dziś';
	@override String get title => 'Wybierz Kartę';
	@override late final _TranslationsDashboardApplyCardVirtualCardPl virtual_card = _TranslationsDashboardApplyCardVirtualCardPl._(_root);
	@override late final _TranslationsDashboardApplyCardPhysicalCardPl physical_card = _TranslationsDashboardApplyCardPhysicalCardPl._(_root);
	@override String get apply_button => 'Złóż Wniosek o Kartę • ';
	@override String get price => '10 USD';
	@override late final _TranslationsDashboardApplyCardErrorsPl errors = _TranslationsDashboardApplyCardErrorsPl._(_root);
}

// Path: dashboard.physical_card
class _TranslationsDashboardPhysicalCardPl implements TranslationsDashboardPhysicalCardEn {
	_TranslationsDashboardPhysicalCardPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Odbierz swoją fizyczną kartę teraz!';
	@override String get subtitle => 'Mamy ponad 20 kart do wyboru. Wybierz swoją kartę teraz!';
}

// Path: dashboard.team_up
class _TranslationsDashboardTeamUpPl implements TranslationsDashboardTeamUpEn {
	_TranslationsDashboardTeamUpPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get deal => 'Oferta Zespołowa';
	@override String get title => 'Połącz siły dla\n30% zniżki';
	@override String get subtitle => 'Dołącz do znajomych i cieszcie się zniżkami razem';
}

// Path: dashboard.deposit
class _TranslationsDashboardDepositPl implements TranslationsDashboardDepositEn {
	_TranslationsDashboardDepositPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Depozyt';
	@override String get amount_label => 'Kwota Depozytu';
	@override String get enter_amount => 'Wprowadź Kwotę';
	@override String get min_max_limit => '0.01 USD - 50000 USD';
	@override String get button => 'Wyślij Pieniądze';
	@override String get get_code => 'Pobierz Kod';
	@override String get code_subtitle => 'Zeskanuj kod QR, aby wpłacić';
	@override String get copy_address => 'Kopiuj Adres';
	@override String get save_image => 'Zapisz Obraz';
	@override String get deposit_code_title => 'Kod Depozytu';
	@override String get enter_code_label => 'Wprowadź Kod Depozytu';
	@override String get code_hint => 'kod';
	@override String get coming_soon => 'Wkrótce';
	@override late final _TranslationsDashboardDepositSelectCurrencyPl select_currency = _TranslationsDashboardDepositSelectCurrencyPl._(_root);
}

// Path: dashboard.send
class _TranslationsDashboardSendPl implements TranslationsDashboardSendEn {
	_TranslationsDashboardSendPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Wysłano do Użytkownika Blonix';
	@override String get new_recipient => 'Nowy Odbiorca';
	@override String get recent_recipient => 'Ostatni Odbiorca';
	@override String get no_data => 'Brak Danych';
	@override String get next => 'Dalej';
	@override String get receive => 'Odbierz';
	@override late final _TranslationsDashboardSendTransferAmountPl transfer_amount = _TranslationsDashboardSendTransferAmountPl._(_root);
	@override String get recipient => 'Odbiorca';
	@override String get success_title => 'Wysłano pomyślnie';
	@override late final _TranslationsDashboardSendSendToBlonixUserPl send_to_blonix_user = _TranslationsDashboardSendSendToBlonixUserPl._(_root);
	@override late final _TranslationsDashboardSendPayoutPl payout = _TranslationsDashboardSendPayoutPl._(_root);
	@override String get add_recipient => 'Dodaj Odbiorcę';
	@override String get recipient_name => 'Nazwa Odbiorcy';
	@override String get enter_name => 'Wprowadź Imię';
	@override String get bank_name => 'Nazwa Banku';
	@override String get enter_bank_name => 'Wprowadź Nazwę Banku';
	@override String get swift_code => 'Kod SWIFT';
	@override String get enter_swift_code => 'Wprowadź Kod SWIFT';
	@override String get account_number => 'Numer Konta';
	@override String get enter_account_number => 'Wprowadź Numer Konta';
}

// Path: earn.withdraw
class _TranslationsEarnWithdrawPl implements TranslationsEarnWithdrawEn {
	_TranslationsEarnWithdrawPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Wypłać';
	@override String get enter_amount => 'Wprowadź Kwotę';
	@override String get select_network => 'Wybierz Sieć';
	@override String get success_title => 'Wypłata Udana';
	@override String get success_subtitle => 'Twoje żądanie wypłaty zostało pomyślnie przetworzone.';
	@override late final _TranslationsEarnWithdrawOnChainPl on_chain = _TranslationsEarnWithdrawOnChainPl._(_root);
	@override late final _TranslationsEarnWithdrawFiatPl fiat = _TranslationsEarnWithdrawFiatPl._(_root);
}

// Path: profile.referral
class _TranslationsProfileReferralPl implements TranslationsProfileReferralEn {
	_TranslationsProfileReferralPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Polecenie';
	@override String get subtitle => 'Polecaj i zarabiaj do 40% prowizji.';
}

// Path: profile.security
class _TranslationsProfileSecurityPl implements TranslationsProfileSecurityEn {
	_TranslationsProfileSecurityPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get header => 'Ustawienia Bezpieczeństwa';
	@override String get title => 'Bezpieczeństwo';
	@override String get status => 'Średni';
	@override String get app_lock_desc => 'App Lock obsługuje odblokowywanie biometryczne i hasło gestowe. Użyjemy włączonej metody odblokowywania do weryfikacji Twoich uprawnień.';
}

// Path: profile.payment
class _TranslationsProfilePaymentPl implements TranslationsProfilePaymentEn {
	_TranslationsProfilePaymentPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get header => 'Ustawienia Płatności';
	@override String get priority => 'Priorytet Płatności';
	@override String get account_priority => 'Priorytet Konta';
	@override String get low_balance => 'Alert Niskiego Salda';
}

// Path: profile.general
class _TranslationsProfileGeneralPl implements TranslationsProfileGeneralEn {
	_TranslationsProfileGeneralPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get header => 'Ogólne';
	@override String get settings => 'Ustawienia';
	@override String get language => 'Język';
	@override String get support => 'Centrum Wsparcia';
	@override String get community => 'Społeczność';
	@override String get share => 'Udostępnij';
	@override String get about => 'O Nas';
	@override String get terms_and_conditions => 'Regulamin';
	@override String get privacy_policy => 'Polityka prywatności';
}

// Path: profile.action
class _TranslationsProfileActionPl implements TranslationsProfileActionEn {
	_TranslationsProfileActionPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get logout => 'Wyloguj';
}

// Path: verification.intro
class _TranslationsVerificationIntroPl implements TranslationsVerificationIntroEn {
	_TranslationsVerificationIntroPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Przygotuj się na ID,\nSkan Twarzy, Weryfikację\nDokumentów';
	@override String get id_scan_title => 'Skan ID';
	@override String get id_scan_desc => 'Proszę przechwycić wyraźny i kompletny obraz';
	@override String get face_scan_title => 'Skan Twarzy';
	@override String get face_scan_desc => 'Upewnij się, że Twoje selfie wyraźnie pasuje do zdjęcia w ID';
	@override String get button => 'Rozpocznij Weryfikację';
}

// Path: verification.form
class _TranslationsVerificationFormPl implements TranslationsVerificationFormEn {
	_TranslationsVerificationFormPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Skanuj ID';
	@override String get subtitle => 'Proszę wprowadzić następujące szczegóły';
	@override String get first_name => 'Imię';
	@override String get last_name => 'Nazwisko';
	@override String get dob => 'Data Urodzenia';
	@override String get nationality => 'Narodowość';
	@override String get id_type => 'Typ ID';
	@override String get id_number => 'Numer ID';
	@override String get address => 'Adres';
	@override String get city => 'Miasto';
	@override String get country => 'Kraj';
	@override String get post_code => 'Kod Pocztowy';
	@override late final _TranslationsVerificationFormHintPl hint = _TranslationsVerificationFormHintPl._(_root);
	@override String get button => 'Kontynuuj';
}

// Path: verification.scan
class _TranslationsVerificationScanPl implements TranslationsVerificationScanEn {
	_TranslationsVerificationScanPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title_id => 'Skanuj ID';
	@override String get desc_id => 'Proszę przechwycić wyraźny i kompletny obraz';
	@override String get title_face => 'Skan Twarzy';
	@override String get desc_face => 'Upewnij się, że Twoje selfie wyraźnie pasuje do zdjęcia w ID';
	@override String get step_front => 'Strona Przednia';
	@override String get step_back => 'Tył';
	@override String get upload_hint => 'Prześlij wyraźne zdjęcie przodu swojego ID';
	@override String get confirm => 'Czy chcesz kontynuować z tym obrazem?';
	@override String get capture_image => 'Przechwyć Obraz';
	@override String get capture_face => 'Przechwyć Twarz';
	@override String get take_again => 'Zrób Ponownie';
	@override String get continue_action => 'Kontynuuj';
	@override String get upload_id_back => 'Proszę przesłać zdjęcie tyłu dokumentu tożsamości';
	@override String get upload_id_front => 'Proszę przesłać zdjęcie przodu dokumentu tożsamości';
}

// Path: verification.steps
class _TranslationsVerificationStepsPl implements TranslationsVerificationStepsEn {
	_TranslationsVerificationStepsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get follow_steps => 'Wykonaj kroki, aby zweryfikować swoje konto';
	@override String get personal_information => 'Informacje osobiste';
	@override String get kContinue => 'Kontynuuj';
	@override String get start_over => 'Zacznij od nowa';
	@override String get go_to_home => 'Idź do Strony Głównej';
	@override String get liveness_check => 'Sprawdzenie żywości';
	@override String get follow_instructions => 'Proszę postępować zgodnie z instrukcjami na ekranie.';
	@override String get camera => 'Aparat';
	@override String get gallery => 'Galeria';
	@override String get coming_soon => 'Wkrótce';
	@override String get step_coming_soon => 'Krok {currentStep} Wkrótce';
	@override String get verified => 'Zweryfikowano';
	@override String get in_progress => 'W toku';
	@override String get rejected => 'Odrzucony';
	@override String get verified_success => 'Twoja tożsamość została pomyślnie zweryfikowana.';
	@override String get verification_under_process => 'Weryfikacja jest w toku, wkrótce Cię powiadomimy';
	@override String get verification_rejected => 'Twoja weryfikacja została odrzucona. Skontaktuj się z pomocą techniczną.';
	@override String get facial_recognition => 'Rozpoznawanie twarzy';
	@override String get continue_action => 'Kontynuuj';
	@override String get kyc_submitted_successfully => 'KYC przesłane pomyślnie';
}

// Path: bind_card.points
class _TranslationsBindCardPointsPl implements TranslationsBindCardPointsEn {
	_TranslationsBindCardPointsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get p1 => '1. Po połączeniu karty zostanie ona automatycznie aktywowana. Proszę doładować przed użyciem, aby uniknąć niepowodzenia transakcji z powodu niewystarczającego salda i uruchomienia kontroli ryzyka.';
	@override String get p2 => '2. Proszę potwierdzić, że informacje są poprawne. Po pomyślnym dodaniu karty Twoje informacje weryfikacyjne zostaną połączone z tą kartą.';
	@override String get p3 => '3. Kod aktywacyjny znajduje się na opakowaniu. Proszę nie wyrzucać opakowania przed aktywacją!';
}

// Path: security.security_level
class _TranslationsSecuritySecurityLevelPl implements TranslationsSecuritySecurityLevelEn {
	_TranslationsSecuritySecurityLevelPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Poziom Bezpieczeństwa';
	@override String get subtitle => 'Zwiększ bezpieczeństwo swojego konta';
}

// Path: security.authentication_methods
class _TranslationsSecurityAuthenticationMethodsPl implements TranslationsSecurityAuthenticationMethodsEn {
	_TranslationsSecurityAuthenticationMethodsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Metody Uwierzytelniania';
	@override String get passkey => 'Klucz dostępu';
	@override String get google_authenticator => 'Google Authenticator';
	@override String get email => 'E-mail';
	@override String get phone => 'Telefon';
}

// Path: security.phone_authentication
class _TranslationsSecurityPhoneAuthenticationPl implements TranslationsSecurityPhoneAuthenticationEn {
	_TranslationsSecurityPhoneAuthenticationPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get add_phone_number => 'Dodaj numer telefonu';
	@override String get change_phone_number => 'Zmień numer telefonu';
	@override String get no_phone_number => 'Nie dodano numeru telefonu';
	@override String get phone_number_label => 'Numer Telefonu';
	@override String get phone_number_hint => 'Wprowadź numer telefonu';
	@override String get phone_required => 'Proszę podać numer telefonu';
	@override String get phone_invalid => 'Proszę podać prawidłowy numer telefonu';
	@override String get verify_update => 'Zweryfikuj i Zaktualizuj';
}

// Path: security.advanced_security
class _TranslationsSecurityAdvancedSecurityPl implements TranslationsSecurityAdvancedSecurityEn {
	_TranslationsSecurityAdvancedSecurityPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zaawansowane Bezpieczeństwo';
	@override String get devices => 'Urządzenia';
	@override String get change_password => 'Zmień Hasło';
	@override String get app_lock => 'Blokada Aplikacji';
	@override String get card_privacy_control => 'Kontrola Prywatności Karty';
	@override String get device => 'Urządzenie';
	@override String get no_devices_found => 'Nie znaleziono urządzeń';
	@override String get device_warning => 'Jeśli wykryjesz jakąkolwiek nietypową aktywność, natychmiast zaktualizuj hasło, aby zapewnić bezpieczeństwo konta. Po aktualizacji zostaniesz wylogowany ze wszystkich urządzeń.';
	@override String get remove_device_confirm => 'Czy na pewno chcesz usunąć to urządzenie? Tej akcji nie można cofnąć.';
	@override String get remove_device => 'Usuń Urządzenie';
	@override String get removing => 'Usuwanie...';
	@override String get remove => 'Usuń';
	@override String get logout_from_all_devices => 'Wyloguj ze wszystkich urządzeń';
	@override String get app_lock_desc => 'Blokada aplikacji obsługuje odblokowanie biometryczne i hasło gestowe. Użyjemy metody odblokowania, którą włączysz, aby zweryfikować Twoje uprawnienia.';
	@override String get change_password_security_warning => 'For added security, withdrawal and internal transfer will be disabled and 1000 USD transaction limit will be set for 24 hours.';
	@override String get old_password => 'Old Password';
	@override String get new_password => 'New Password';
	@override String get new_password_confirmed => 'New Password Confirmed';
	@override String get old_password_required => 'Password is required';
	@override String get new_password_required => 'Password is required';
	@override String get confirm_password_required => 'Confirm password is required';
	@override String get password_min_length => 'Password must be at least 6 characters';
	@override String get passwords_do_not_match => 'Passwords do not match';
	@override String get please_fill_all_fields => 'Please fill all fields';
	@override String get logout_all_devices_confirm => 'This will log you out from all devices except the current one. You will need to log in again on those devices. Are you sure?';
}

// Path: security.account_management
class _TranslationsSecurityAccountManagementPl implements TranslationsSecurityAccountManagementEn {
	_TranslationsSecurityAccountManagementPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zarządzanie Kontem';
	@override String get account_enabled => 'Konto Włączone';
	@override String get delete_account => 'Usuń Konto';
}

// Path: cards.actions
class _TranslationsCardsActionsPl implements TranslationsCardsActionsEn {
	_TranslationsCardsActionsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get top_up => 'Doładuj';
	@override String get view => 'Zobacz';
	@override String get settings => 'Ustawienia';
	@override String get new_card => 'Nowa Karta';
}

// Path: cards.top_up
class _TranslationsCardsTopUpPl implements TranslationsCardsTopUpEn {
	_TranslationsCardsTopUpPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Doładuj';
	@override String get amount_label => 'Kwota Doładowania';
	@override String get min_amount => 'Min. 10 USD';
	@override String get fees => 'Opłaty';
	@override String get received_amount => 'Otrzymana Kwota';
	@override String get confirm => 'Potwierdź';
	@override String get max => 'Maks';
	@override String get success => 'Wpłata Powiodła Się';
	@override String get error_generic => 'Coś poszło nie tak';
}

// Path: cards.details
class _TranslationsCardsDetailsPl implements TranslationsCardsDetailsEn {
	_TranslationsCardsDetailsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Szczegóły Karty';
	@override String get security_info_title => 'Informacje o Bezpieczeństwie';
	@override String get security_info_desc => 'Te szczegóły są bezpiecznie pobierane i widoczne tylko do momentu opuszczenia tego ekranu.';
	@override String get copy_number => 'Numer Karty';
	@override String get copy_expiry => 'Data Ważności';
	@override String get copy_cvv => 'Kod CVV';
	@override String copied_success({required Object label}) => '${label} skopiowano do schowka';
}

// Path: cards.days
class _TranslationsCardsDaysPl implements TranslationsCardsDaysEn {
	_TranslationsCardsDaysPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get monday => 'Poniedziałek';
	@override String get tuesday => 'Wtorek';
	@override String get wednesday => 'Środa';
	@override String get thursday => 'Czwartek';
	@override String get friday => 'Piątek';
	@override String get saturday => 'Sobota';
	@override String get sunday => 'Niedziela';
}

// Path: cards.months
class _TranslationsCardsMonthsPl implements TranslationsCardsMonthsEn {
	_TranslationsCardsMonthsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get jan => 'Sty';
	@override String get feb => 'Lut';
	@override String get mar => 'Mar';
	@override String get apr => 'Kwi';
	@override String get may => 'Maj';
	@override String get jun => 'Cze';
	@override String get jul => 'Lip';
	@override String get aug => 'Sie';
	@override String get sep => 'Wrz';
	@override String get oct => 'Paź';
	@override String get nov => 'Lis';
	@override String get dec => 'Gru';
}

// Path: cards.transaction_status
class _TranslationsCardsTransactionStatusPl implements TranslationsCardsTransactionStatusEn {
	_TranslationsCardsTransactionStatusPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get authorization => 'Autoryzacja';
	@override String get completed => 'Zakończone';
	@override String get refunded => 'Zwrócone';
	@override String get failed => 'Nieudane';
}

// Path: cards.card_pin
class _TranslationsCardsCardPinPl implements TranslationsCardsCardPinEn {
	_TranslationsCardsCardPinPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'PIN karty';
	@override String get error_loading => 'Błąd ładowania PIN';
	@override String get attention => 'Uwaga';
	@override String get pin_required => 'PIN jest wymagany do wypłat z bankomatu lub transakcji offline.';
	@override String get do_not_share => 'Aby chronić bezpieczeństwo karty, nie udostępniaj PIN innym.';
	@override String get change_limit => 'Kod PIN można zmienić tylko raz na 6 miesięcy.';
	@override String get change_pin => 'Zmień PIN';
}

// Path: cards.transaction_detail
class _TranslationsCardsTransactionDetailPl implements TranslationsCardsTransactionDetailEn {
	_TranslationsCardsTransactionDetailPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Szczegóły transakcji';
	@override String get no_details => 'Brak dostępnych szczegółów transakcji';
	@override String get retry => 'Spróbuj ponownie';
	@override String get session_expired => 'Sesja wygasła';
	@override String get payment_account => 'Konto płatnicze';
	@override String get payment_method => 'Metoda płatności';
	@override String get credit_account => 'Konto kredytowe';
	@override String get transaction_events => 'Zdarzenia transakcji';
	@override String get date => 'Data';
	@override String get card_number => 'Numer karty';
	@override String get mcc => 'MCC';
	@override String get eating_place => 'Miejsce jedzenia';
	@override String get type => 'Typ';
	@override String get channel => 'Kanał';
	@override String get merchant_country => 'Kraj sprzedawcy';
	@override String get transaction_id => 'ID transakcji';
	@override String get principal => 'Kapitał';
	@override String get reversal => 'Odwrócenie';
	@override String get refund => 'Zwrot';
}

// Path: cards.card_actions
class _TranslationsCardsCardActionsPl implements TranslationsCardsCardActionsEn {
	_TranslationsCardsCardActionsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get apply_physical => 'Złóż wniosek o Kartę Fizyczną';
	@override String get apply_physical_subtitle => 'Zarejestruj swoją kartę fizyczną online\nObsługuje wypłaty z bankomatów i\ntransakcje POS';
	@override String get apply_virtual => 'Złóż wniosek o Kartę Wirtualną';
	@override String get apply_virtual_subtitle => 'Złóż wniosek o kartę wirtualną online';
	@override String get bind_physical => 'Powiąż Kartę Fizyczną';
	@override String get bind_physical_subtitle => 'Aktywuj kartę otrzymaną od\nagenta offline';
}

// Path: hub.categories
class _TranslationsHubCategoriesPl implements TranslationsHubCategoriesEn {
	_TranslationsHubCategoriesPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get popular => 'Popularne';
	@override String get card => 'Karta';
	@override String get transaction => 'Transakcja';
	@override String get support => 'Wsparcie';
}

// Path: hub.items
class _TranslationsHubItemsPl implements TranslationsHubItemsEn {
	_TranslationsHubItemsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get p2p => 'P2P';
	@override String get referral => 'Polecenie';
	@override String get gift => 'Prezent';
	@override String get vouchers => 'Vouchery';
	@override String get credit => 'Kredyt';
	@override String get withdraw => 'Wypłać';
	@override String get apply => 'Złóż wniosek';
	@override String get priority => 'Priorytet';
	@override String get deposit => 'Wpłata';
	@override String get earn => 'Zarabiaj';
	@override String get send => 'Wyślij';
	@override String get receive => 'Odbierz';
	@override String get scan => 'Skanuj';
	@override String get convert => 'Konwertuj';
	@override String get alert => 'Alert';
	@override String get help => 'Pomoc';
	@override String get community => 'Społeczność';
	@override String get chat => 'Czat';
}

// Path: send.share_labels
class _TranslationsSendShareLabelsPl implements TranslationsSendShareLabelsEn {
	_TranslationsSendShareLabelsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get save => 'Zapisz';
	@override String get x => 'X';
	@override String get telegram => 'Telegram';
	@override String get whatsapp => 'WhatsApp';
	@override String get more => 'Więcej';
}

// Path: referral.rules
class _TranslationsReferralRulesPl implements TranslationsReferralRulesEn {
	_TranslationsReferralRulesPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get how_to_refer_title => 'Jak skutecznie polecać';
	@override String get how_to_refer_content => 'Twoi znajomi muszą użyć Twojego unikalnego linku polecającego lub wprowadzić Twój ID polecającego podczas rejestracji, aby ustanowić udane polecenie. Po dokonaniu polecenia nie można go zmienić. Relacja polecająca nie może zostać ustanowiona po tym, jak użytkownicy są już zarejestrowani.';
	@override String get how_to_earn_title => 'Jak zarabiać prowizję';
	@override String get how_to_earn_content => 'Poleć znajomego, a natychmiast otrzymasz prowizję, gdy aktywuje swoją kartę. Będziesz również zarabiać bieżące prowizje od ich transakcji, rozliczane po 30 dniach.\n\nDodatkowo oferujemy program poleceń poziomu 2. Otrzymasz więcej prowizji, którą zarabia Twój znajomy, gdy poleca innych, bez wpływu na ich zarobki.';
	@override String get how_to_earn_more_title => 'Jak zarabiać więcej prowizji';
	@override String get how_to_earn_more_content => 'Zwiększ swój poziom nagród, aby zarabiać więcej prowizji.\n\nZaproś znajomych do aktywacji kart i sprawdzaj swój poziom w dowolnym momencie na stronie Poleceń.';
	@override String get related_statement_title => 'Powiązane oświadczenie';
	@override String get related_statement_content => 'Możemy zmienić warunki programu poleceń w dowolnym momencie, prosimy o regularne sprawdzanie. Jeśli będziesz kontynuować polecanie znajomych po wprowadzeniu przez nas zmian w warunkach, będzie to oznaczać, że zaakceptowałeś nowe warunki.';
}

// Path: auth.sign_in.validators
class _TranslationsAuthSignInValidatorsPl implements TranslationsAuthSignInValidatorsEn {
	_TranslationsAuthSignInValidatorsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get email_required => 'Proszę wprowadzić swój e-mail';
	@override String get email_invalid => 'Proszę wprowadzić poprawny e-mail';
	@override String get password_required => 'Proszę wprowadzić hasło';
}

// Path: auth.sign_up.referal
class _TranslationsAuthSignUpReferalPl implements TranslationsAuthSignUpReferalEn {
	_TranslationsAuthSignUpReferalPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get do_you_have_a_referral_code => 'Czy masz kod polecający?';
	@override String get enter_your_referral_code => 'Wprowadź swój kod polecający, aby zdobyć nagrody';
	@override String get enter_referral_code => 'Wprowadź Kod Polecający ';
	@override String get kContinue => 'Kontynuuj';
	@override String get congratulations => 'Gratulacje!';
	@override String get you_have_earned => 'Zarobiłeś';
}

// Path: auth.sign_up.validators
class _TranslationsAuthSignUpValidatorsPl implements TranslationsAuthSignUpValidatorsEn {
	_TranslationsAuthSignUpValidatorsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get password_length => 'Hasło musi mieć co najmniej 6 znaków';
	@override String get repeat_password_required => 'Proszę powtórzyć hasło';
	@override String get password_mismatch => 'Hasła nie pasują do siebie';
}

// Path: auth.biometric.types
class _TranslationsAuthBiometricTypesPl implements TranslationsAuthBiometricTypesEn {
	_TranslationsAuthBiometricTypesPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get face_id => 'Face ID';
	@override String get fingerprint => 'Odcisk palca';
	@override String get biometric => 'Biometria';
}

// Path: auth.reset_password.validators
class _TranslationsAuthResetPasswordValidatorsPl implements TranslationsAuthResetPasswordValidatorsEn {
	_TranslationsAuthResetPasswordValidatorsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get required => 'Proszę wprowadzić nowe hasło';
	@override String get confirm_required => 'Proszę potwierdzić hasło';
	@override String get mismatch => 'Hasła nie pasują do siebie';
}

// Path: auth.phone_login.validators
class _TranslationsAuthPhoneLoginValidatorsPl implements TranslationsAuthPhoneLoginValidatorsEn {
	_TranslationsAuthPhoneLoginValidatorsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get phone_required => 'Please enter your phone number';
	@override String get phone_invalid => 'Please enter a valid phone number';
}

// Path: dashboard.apply_card.virtual_card
class _TranslationsDashboardApplyCardVirtualCardPl implements TranslationsDashboardApplyCardVirtualCardEn {
	_TranslationsDashboardApplyCardVirtualCardPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Karta Wirtualna';
	@override String get subtitle => 'Płać zbliżeniowo online lub w sklepie';
}

// Path: dashboard.apply_card.physical_card
class _TranslationsDashboardApplyCardPhysicalCardPl implements TranslationsDashboardApplyCardPhysicalCardEn {
	_TranslationsDashboardApplyCardPhysicalCardPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Karta Fizyczna';
	@override String get subtitle => 'Dotknij i płać • Wypłata z bankomatu';
}

// Path: dashboard.apply_card.errors
class _TranslationsDashboardApplyCardErrorsPl implements TranslationsDashboardApplyCardErrorsEn {
	_TranslationsDashboardApplyCardErrorsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get virtual_limit => 'Możesz mieć tylko do 2 kart wirtualnych.';
	@override String get physical_limit => 'Możesz mieć tylko do 3 kart fizycznych.';
	@override String get kyc_required => 'Aby złożyć wniosek o kartę, ukończ weryfikację tożsamości (KYC).';
}

// Path: dashboard.deposit.select_currency
class _TranslationsDashboardDepositSelectCurrencyPl implements TranslationsDashboardDepositSelectCurrencyEn {
	_TranslationsDashboardDepositSelectCurrencyPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Wybierz Walutę';
	@override late final _TranslationsDashboardDepositSelectCurrencyTabsPl tabs = _TranslationsDashboardDepositSelectCurrencyTabsPl._(_root);
	@override late final _TranslationsDashboardDepositSelectCurrencyLocalDescPl local_desc = _TranslationsDashboardDepositSelectCurrencyLocalDescPl._(_root);
}

// Path: dashboard.send.transfer_amount
class _TranslationsDashboardSendTransferAmountPl implements TranslationsDashboardSendTransferAmountEn {
	_TranslationsDashboardSendTransferAmountPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kwota Przelewu';
	@override String get available => 'Dostępne Saldo';
	@override String get add_note => 'Dodaj Notatkę';
	@override String get confirm => 'Potwierdź';
}

// Path: dashboard.send.send_to_blonix_user
class _TranslationsDashboardSendSendToBlonixUserPl implements TranslationsDashboardSendSendToBlonixUserEn {
	_TranslationsDashboardSendSendToBlonixUserPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Wyślij do użytkownika Blonix';
	@override String get subtitle => 'Szybki wewnętrzny przelew, wyślij przez UID/Email/Telefon';
}

// Path: dashboard.send.payout
class _TranslationsDashboardSendPayoutPl implements TranslationsDashboardSendPayoutEn {
	_TranslationsDashboardSendPayoutPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Wypłata Fiat';
	@override String get subtitle => 'Wyślij kryptowalutę i otrzymaj fiat na swoje konto bankowe lub portfel elektroniczny';
	@override String get amount_label => 'Kwota do wysłania';
	@override String get recipient_label => 'Odbiorca otrzymuje';
	@override String get receive_with => 'Otrzymaj z';
	@override String get select_recipient => 'Wybierz/dodaj odbiorcę';
	@override String get fee => 'Opłata';
	@override String get estimated_arrival => 'Szacowany czas przybycia ';
	@override String get check_recipient => 'Wybierz odbiorcę do sprawdzenia';
	@override String get error_amount => 'Proszę podać prawidłową kwotę';
	@override String get available => 'Dostępne 0 USDT';
}

// Path: earn.withdraw.on_chain
class _TranslationsEarnWithdrawOnChainPl implements TranslationsEarnWithdrawOnChainEn {
	_TranslationsEarnWithdrawOnChainPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Wypłata on-chain';
	@override String get subtitle => 'Przelej krypto na zewnętrzny adres portfela';
}

// Path: earn.withdraw.fiat
class _TranslationsEarnWithdrawFiatPl implements TranslationsEarnWithdrawFiatEn {
	_TranslationsEarnWithdrawFiatPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Wypłata Fiat';
	@override String get subtitle => 'Wypłać krypto i otrzymaj walutę fiat na swoje konto bankowe';
}

// Path: verification.form.hint
class _TranslationsVerificationFormHintPl implements TranslationsVerificationFormHintEn {
	_TranslationsVerificationFormHintPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get first_name => 'Wprowadź Imię';
	@override String get last_name => 'Wprowadź Nazwisko';
	@override String get date => 'Wybierz Datę';
	@override String get nationality => 'Wybierz Narodowość';
	@override String get id_type => 'Wybierz Typ ID';
	@override String get id_number => 'Wprowadź Numer ID';
	@override String get address => 'Wprowadź Adres';
	@override String get city => 'Wprowadź Miasto';
	@override String get country => 'Wprowadź Kraj';
	@override String get post_code => 'Wprowadź Kod Pocztowy';
}

// Path: dashboard.deposit.select_currency.tabs
class _TranslationsDashboardDepositSelectCurrencyTabsPl implements TranslationsDashboardDepositSelectCurrencyTabsEn {
	_TranslationsDashboardDepositSelectCurrencyTabsPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get all => 'Wszystko';
	@override String get crypto => 'Krypto';
	@override String get local => 'Waluta Lokalna';
}

// Path: dashboard.deposit.select_currency.local_desc
class _TranslationsDashboardDepositSelectCurrencyLocalDescPl implements TranslationsDashboardDepositSelectCurrencyLocalDescEn {
	_TranslationsDashboardDepositSelectCurrencyLocalDescPl._(this._root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get sort_code => 'Kod Sortowania i Numer Konta';
	@override String get iban => 'IBAN i Swift/BIC';
}

/// The flat map containing all translations for locale <pl>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsPl {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'welcome.title' => 'Witamy w Blonix',
			'onboarding.page1.title' => 'Szybkie i łatwe rozwiązanie\npłatności kryptowalutowych.',
			'onboarding.page1.description' => 'Metody wydatków i zarządzanie finansami\npoprzez banki cyfrowe',
			'onboarding.page2.title' => 'Bezpieczne transakcje\nw zasięgu ręki',
			'onboarding.page2.description' => 'Metody wydatków i zarządzanie finansami\npoprzez banki cyfrowe',
			'onboarding.page3.title' => 'Zarządzaj swoim portfelem\nkryptowalut z łatwością',
			'onboarding.page3.description' => 'Metody wydatków i zarządzanie finansami\npoprzez banki cyfrowe',
			'buttons.get_started' => 'Rozpocznij',
			'buttons.login' => 'Zaloguj się',
			'buttons.continue_action' => 'Kontynuuj',
			'buttons.sign_up' => 'Zarejestruj się',
			'buttons.register' => 'Rejestr',
			'buttons.send' => 'Wyślij',
			'buttons.deposit' => 'Depozyt',
			'buttons.scan' => 'Skanuj',
			'buttons.earn' => 'Zarabiaj',
			'buttons.more' => 'Więcej',
			'buttons.apply_now' => 'Złóż wniosek teraz',
			'buttons.go_referral' => 'Przejdź do poleceń',
			'buttons.cancel' => 'Anuluj',
			'buttons.logout' => 'Wyloguj',
			'buttons.withdraw' => 'Wypłać',
			'auth.sign_in.title' => 'Zaloguj się na swoje konto',
			'auth.sign_in.subtitle' => 'Wprowadź swój e-mail i hasło, aby się zalogować',
			'auth.sign_in.email_hint' => 'mailali@gmail.com',
			'auth.sign_in.email_label' => 'E-mail',
			'auth.sign_in.password_hint' => '***********',
			'auth.sign_in.password_label' => 'Hasło',
			'auth.sign_in.forgot_password' => 'Zapomniałeś hasła?',
			'auth.sign_in.no_account' => 'Nie masz konta? ',
			'auth.sign_in.or_login_with' => 'Lub zaloguj się przez',
			'auth.sign_in.google_title' => 'Google',
			'auth.sign_in.phone_title' => 'Numer telefonu',
			'auth.sign_in.validators.email_required' => 'Proszę wprowadzić swój e-mail',
			'auth.sign_in.validators.email_invalid' => 'Proszę wprowadzić poprawny e-mail',
			'auth.sign_in.validators.password_required' => 'Proszę wprowadzić hasło',
			'auth.sign_up.title' => 'Zarejestruj się',
			'auth.sign_up.subtitle' => 'Utwórz konto, aby kontynuować!',
			'auth.sign_up.repeat_password_hint' => '***********',
			'auth.sign_up.repeat_password_label' => 'Powtórz hasło',
			'auth.sign_up.already_account' => 'Masz już konto? ',
			'auth.sign_up.any_referral' => 'Jakieś Polecenie? ',
			'auth.sign_up.apply_code' => 'Zastosuj Kod',
			'auth.sign_up.referal.do_you_have_a_referral_code' => 'Czy masz kod polecający?',
			'auth.sign_up.referal.enter_your_referral_code' => 'Wprowadź swój kod polecający, aby zdobyć nagrody',
			'auth.sign_up.referal.enter_referral_code' => 'Wprowadź Kod Polecający ',
			'auth.sign_up.referal.kContinue' => 'Kontynuuj',
			'auth.sign_up.referal.congratulations' => 'Gratulacje!',
			'auth.sign_up.referal.you_have_earned' => 'Zarobiłeś',
			'auth.sign_up.or_sign_up_with' => 'Lub zarejestruj się przez',
			'auth.sign_up.validators.password_length' => 'Hasło musi mieć co najmniej 6 znaków',
			'auth.sign_up.validators.repeat_password_required' => 'Proszę powtórzyć hasło',
			'auth.sign_up.validators.password_mismatch' => 'Hasła nie pasują do siebie',
			'auth.logout_dialog.title' => 'Wyloguj',
			'auth.logout_dialog.content' => 'Czy na pewno chcesz się wylogować?',
			'auth.biometric.title' => 'Odblokuj Blonix',
			'auth.biometric.subtitle' => ({required Object biometricType}) => 'Użyj ${biometricType}, aby uzyskać dostęp do konta',
			'auth.biometric.types.face_id' => 'Face ID',
			'auth.biometric.types.fingerprint' => 'Odcisk palca',
			'auth.biometric.types.biometric' => 'Biometria',
			'auth.biometric.error_auth' => 'Uwierzytelnianie nie powiodło się. Spróbuj ponownie.',
			'auth.biometric.error_generic' => 'Wystąpił błąd. Spróbuj ponownie.',
			'auth.biometric.try_again' => 'Spróbuj ponownie',
			'auth.forgot_password.title' => 'Zapomniane hasło',
			'auth.forgot_password.subtitle' => 'Wprowadź swój e-mail, aby otrzymać kod OTP do resetowania hasła',
			'auth.forgot_password.send_otp' => 'Wyślij OTP',
			'auth.otp.title' => 'Weryfikacja',
			'auth.otp.subtitle' => 'Wysłaliśmy kod weryfikacyjny na Twój e-mail',
			'auth.otp.validator' => 'Proszę wprowadzić poprawny 6-cyfrowy kod',
			'auth.otp.error_missing_password' => 'Brak hasła do rejestracji',
			'auth.reset_password.title' => 'Zresetuj hasło',
			'auth.reset_password.subtitle' => 'Wprowadź nowe hasło i zaloguj się',
			'auth.reset_password.new_password_label' => 'Nowe hasło',
			'auth.reset_password.confirm_password_label' => '*Potwierdź nowe hasło',
			'auth.reset_password.change_button' => 'Zmień hasło',
			'auth.reset_password.validators.required' => 'Proszę wprowadzić nowe hasło',
			'auth.reset_password.validators.confirm_required' => 'Proszę potwierdzić hasło',
			'auth.reset_password.validators.mismatch' => 'Hasła nie pasują do siebie',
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
			'dashboard.title' => 'Mój Pulpit',
			'dashboard.total_balance' => 'CAŁKOWITE SALDO',
			'dashboard.transaction_history' => 'Historia Transakcji',
			'dashboard.monthly' => 'Miesięcznie',
			'dashboard.apply_card.apply_for' => 'Złóż wniosek o',
			'dashboard.apply_card.card_today' => 'Kartę Dziś!',
			'dashboard.apply_card.subtitle' => 'Rozpocznij swoją podróż z wydatkami krypto już dziś',
			'dashboard.apply_card.title' => 'Wybierz Kartę',
			'dashboard.apply_card.virtual_card.title' => 'Karta Wirtualna',
			'dashboard.apply_card.virtual_card.subtitle' => 'Płać zbliżeniowo online lub w sklepie',
			'dashboard.apply_card.physical_card.title' => 'Karta Fizyczna',
			'dashboard.apply_card.physical_card.subtitle' => 'Dotknij i płać • Wypłata z bankomatu',
			'dashboard.apply_card.apply_button' => 'Złóż Wniosek o Kartę • ',
			'dashboard.apply_card.price' => '10 USD',
			'dashboard.apply_card.errors.virtual_limit' => 'Możesz mieć tylko do 2 kart wirtualnych.',
			'dashboard.apply_card.errors.physical_limit' => 'Możesz mieć tylko do 3 kart fizycznych.',
			'dashboard.apply_card.errors.kyc_required' => 'Aby złożyć wniosek o kartę, ukończ weryfikację tożsamości (KYC).',
			'dashboard.physical_card.title' => 'Odbierz swoją fizyczną kartę teraz!',
			'dashboard.physical_card.subtitle' => 'Mamy ponad 20 kart do wyboru. Wybierz swoją kartę teraz!',
			'dashboard.team_up.deal' => 'Oferta Zespołowa',
			'dashboard.team_up.title' => 'Połącz siły dla\n30% zniżki',
			'dashboard.team_up.subtitle' => 'Dołącz do znajomych i cieszcie się zniżkami razem',
			'dashboard.deposit.title' => 'Depozyt',
			'dashboard.deposit.amount_label' => 'Kwota Depozytu',
			'dashboard.deposit.enter_amount' => 'Wprowadź Kwotę',
			'dashboard.deposit.min_max_limit' => '0.01 USD - 50000 USD',
			'dashboard.deposit.button' => 'Wyślij Pieniądze',
			'dashboard.deposit.get_code' => 'Pobierz Kod',
			'dashboard.deposit.code_subtitle' => 'Zeskanuj kod QR, aby wpłacić',
			'dashboard.deposit.copy_address' => 'Kopiuj Adres',
			'dashboard.deposit.save_image' => 'Zapisz Obraz',
			'dashboard.deposit.deposit_code_title' => 'Kod Depozytu',
			'dashboard.deposit.enter_code_label' => 'Wprowadź Kod Depozytu',
			'dashboard.deposit.code_hint' => 'kod',
			'dashboard.deposit.coming_soon' => 'Wkrótce',
			'dashboard.deposit.select_currency.title' => 'Wybierz Walutę',
			'dashboard.deposit.select_currency.tabs.all' => 'Wszystko',
			'dashboard.deposit.select_currency.tabs.crypto' => 'Krypto',
			'dashboard.deposit.select_currency.tabs.local' => 'Waluta Lokalna',
			'dashboard.deposit.select_currency.local_desc.sort_code' => 'Kod Sortowania i Numer Konta',
			'dashboard.deposit.select_currency.local_desc.iban' => 'IBAN i Swift/BIC',
			'dashboard.send.title' => 'Wysłano do Użytkownika Blonix',
			'dashboard.send.new_recipient' => 'Nowy Odbiorca',
			'dashboard.send.recent_recipient' => 'Ostatni Odbiorca',
			'dashboard.send.no_data' => 'Brak Danych',
			'dashboard.send.next' => 'Dalej',
			'dashboard.send.receive' => 'Odbierz',
			'dashboard.send.transfer_amount.title' => 'Kwota Przelewu',
			'dashboard.send.transfer_amount.available' => 'Dostępne Saldo',
			'dashboard.send.transfer_amount.add_note' => 'Dodaj Notatkę',
			'dashboard.send.transfer_amount.confirm' => 'Potwierdź',
			'dashboard.send.recipient' => 'Odbiorca',
			'dashboard.send.success_title' => 'Wysłano pomyślnie',
			'dashboard.send.send_to_blonix_user.title' => 'Wyślij do użytkownika Blonix',
			'dashboard.send.send_to_blonix_user.subtitle' => 'Szybki wewnętrzny przelew, wyślij przez UID/Email/Telefon',
			'dashboard.send.payout.title' => 'Wypłata Fiat',
			'dashboard.send.payout.subtitle' => 'Wyślij kryptowalutę i otrzymaj fiat na swoje konto bankowe lub portfel elektroniczny',
			'dashboard.send.payout.amount_label' => 'Kwota do wysłania',
			'dashboard.send.payout.recipient_label' => 'Odbiorca otrzymuje',
			'dashboard.send.payout.receive_with' => 'Otrzymaj z',
			'dashboard.send.payout.select_recipient' => 'Wybierz/dodaj odbiorcę',
			'dashboard.send.payout.fee' => 'Opłata',
			'dashboard.send.payout.estimated_arrival' => 'Szacowany czas przybycia ',
			'dashboard.send.payout.check_recipient' => 'Wybierz odbiorcę do sprawdzenia',
			'dashboard.send.payout.error_amount' => 'Proszę podać prawidłową kwotę',
			'dashboard.send.payout.available' => 'Dostępne 0 USDT',
			'dashboard.send.add_recipient' => 'Dodaj Odbiorcę',
			'dashboard.send.recipient_name' => 'Nazwa Odbiorcy',
			'dashboard.send.enter_name' => 'Wprowadź Imię',
			'dashboard.send.bank_name' => 'Nazwa Banku',
			'dashboard.send.enter_bank_name' => 'Wprowadź Nazwę Banku',
			'dashboard.send.swift_code' => 'Kod SWIFT',
			'dashboard.send.enter_swift_code' => 'Wprowadź Kod SWIFT',
			'dashboard.send.account_number' => 'Numer Konta',
			'dashboard.send.enter_account_number' => 'Wprowadź Numer Konta',
			'earn.withdraw.title' => 'Wypłać',
			'earn.withdraw.enter_amount' => 'Wprowadź Kwotę',
			'earn.withdraw.select_network' => 'Wybierz Sieć',
			'earn.withdraw.success_title' => 'Wypłata Udana',
			'earn.withdraw.success_subtitle' => 'Twoje żądanie wypłaty zostało pomyślnie przetworzone.',
			'earn.withdraw.on_chain.title' => 'Wypłata on-chain',
			'earn.withdraw.on_chain.subtitle' => 'Przelej krypto na zewnętrzny adres portfela',
			'earn.withdraw.fiat.title' => 'Wypłata Fiat',
			'earn.withdraw.fiat.subtitle' => 'Wypłać krypto i otrzymaj walutę fiat na swoje konto bankowe',
			'profile.title' => 'Profil',
			'profile.loading' => 'Ładowanie...',
			'profile.referral.title' => 'Polecenie',
			'profile.referral.subtitle' => 'Polecaj i zarabiaj do 40% prowizji.',
			'profile.security.header' => 'Ustawienia Bezpieczeństwa',
			'profile.security.title' => 'Bezpieczeństwo',
			'profile.security.status' => 'Średni',
			'profile.security.app_lock_desc' => 'App Lock obsługuje odblokowywanie biometryczne i hasło gestowe. Użyjemy włączonej metody odblokowywania do weryfikacji Twoich uprawnień.',
			'profile.payment.header' => 'Ustawienia Płatności',
			'profile.payment.priority' => 'Priorytet Płatności',
			'profile.payment.account_priority' => 'Priorytet Konta',
			'profile.payment.low_balance' => 'Alert Niskiego Salda',
			'profile.general.header' => 'Ogólne',
			'profile.general.settings' => 'Ustawienia',
			'profile.general.language' => 'Język',
			'profile.general.support' => 'Centrum Wsparcia',
			'profile.general.community' => 'Społeczność',
			'profile.general.share' => 'Udostępnij',
			'profile.general.about' => 'O Nas',
			'profile.general.terms_and_conditions' => 'Regulamin',
			'profile.general.privacy_policy' => 'Polityka prywatności',
			'profile.action.logout' => 'Wyloguj',
			'profile.change_email' => 'Zmień Email',
			'profile.new_email_address' => 'Nowy Adres Email',
			'profile.enter_new_email' => 'Wprowadź nowy email',
			'profile.otp_code' => 'Kod OTP',
			'profile.send_otp' => 'Wyślij OTP',
			'profile.verify_update' => 'Zweryfikuj i Zaktualizuj',
			'profile.uid' => 'UID',
			'profile.set_nickname' => 'Ustaw Pseudonim',
			'profile.enter_nickname' => 'Wprowadź pseudonim',
			'profile.identity_verification' => 'Weryfikacja Tożsamości',
			'profile.account_verification' => 'Weryfikacja Konta',
			'profile.save' => 'Zapisz',
			'profile.delete_account' => 'Usuń Konto',
			'profile.profile' => 'Profil',
			'profile.no_nickname' => 'Brak Pseudonimu',
			'profile.uid_label' => 'UID :',
			'profile.uid_copied' => 'UID skopiowano do schowka',
			'verification.title' => 'Weryfikacja Konta',
			'verification.intro.title' => 'Przygotuj się na ID,\nSkan Twarzy, Weryfikację\nDokumentów',
			'verification.intro.id_scan_title' => 'Skan ID',
			'verification.intro.id_scan_desc' => 'Proszę przechwycić wyraźny i kompletny obraz',
			'verification.intro.face_scan_title' => 'Skan Twarzy',
			'verification.intro.face_scan_desc' => 'Upewnij się, że Twoje selfie wyraźnie pasuje do zdjęcia w ID',
			'verification.intro.button' => 'Rozpocznij Weryfikację',
			'verification.form.title' => 'Skanuj ID',
			'verification.form.subtitle' => 'Proszę wprowadzić następujące szczegóły',
			'verification.form.first_name' => 'Imię',
			'verification.form.last_name' => 'Nazwisko',
			'verification.form.dob' => 'Data Urodzenia',
			'verification.form.nationality' => 'Narodowość',
			'verification.form.id_type' => 'Typ ID',
			'verification.form.id_number' => 'Numer ID',
			'verification.form.address' => 'Adres',
			'verification.form.city' => 'Miasto',
			'verification.form.country' => 'Kraj',
			'verification.form.post_code' => 'Kod Pocztowy',
			'verification.form.hint.first_name' => 'Wprowadź Imię',
			'verification.form.hint.last_name' => 'Wprowadź Nazwisko',
			'verification.form.hint.date' => 'Wybierz Datę',
			'verification.form.hint.nationality' => 'Wybierz Narodowość',
			'verification.form.hint.id_type' => 'Wybierz Typ ID',
			'verification.form.hint.id_number' => 'Wprowadź Numer ID',
			'verification.form.hint.address' => 'Wprowadź Adres',
			'verification.form.hint.city' => 'Wprowadź Miasto',
			'verification.form.hint.country' => 'Wprowadź Kraj',
			'verification.form.hint.post_code' => 'Wprowadź Kod Pocztowy',
			'verification.form.button' => 'Kontynuuj',
			'verification.scan.title_id' => 'Skanuj ID',
			'verification.scan.desc_id' => 'Proszę przechwycić wyraźny i kompletny obraz',
			'verification.scan.title_face' => 'Skan Twarzy',
			'verification.scan.desc_face' => 'Upewnij się, że Twoje selfie wyraźnie pasuje do zdjęcia w ID',
			'verification.scan.step_front' => 'Strona Przednia',
			'verification.scan.step_back' => 'Tył',
			'verification.scan.upload_hint' => 'Prześlij wyraźne zdjęcie przodu swojego ID',
			'verification.scan.confirm' => 'Czy chcesz kontynuować z tym obrazem?',
			'verification.scan.capture_image' => 'Przechwyć Obraz',
			'verification.scan.capture_face' => 'Przechwyć Twarz',
			'verification.scan.take_again' => 'Zrób Ponownie',
			'verification.scan.continue_action' => 'Kontynuuj',
			'verification.scan.upload_id_back' => 'Proszę przesłać zdjęcie tyłu dokumentu tożsamości',
			'verification.scan.upload_id_front' => 'Proszę przesłać zdjęcie przodu dokumentu tożsamości',
			'verification.steps.follow_steps' => 'Wykonaj kroki, aby zweryfikować swoje konto',
			'verification.steps.personal_information' => 'Informacje osobiste',
			'verification.steps.kContinue' => 'Kontynuuj',
			'verification.steps.start_over' => 'Zacznij od nowa',
			'verification.steps.go_to_home' => 'Idź do Strony Głównej',
			'verification.steps.liveness_check' => 'Sprawdzenie żywości',
			'verification.steps.follow_instructions' => 'Proszę postępować zgodnie z instrukcjami na ekranie.',
			'verification.steps.camera' => 'Aparat',
			'verification.steps.gallery' => 'Galeria',
			'verification.steps.coming_soon' => 'Wkrótce',
			'verification.steps.step_coming_soon' => 'Krok {currentStep} Wkrótce',
			'verification.steps.verified' => 'Zweryfikowano',
			'verification.steps.in_progress' => 'W toku',
			'verification.steps.rejected' => 'Odrzucony',
			'verification.steps.verified_success' => 'Twoja tożsamość została pomyślnie zweryfikowana.',
			'verification.steps.verification_under_process' => 'Weryfikacja jest w toku, wkrótce Cię powiadomimy',
			'verification.steps.verification_rejected' => 'Twoja weryfikacja została odrzucona. Skontaktuj się z pomocą techniczną.',
			'verification.steps.facial_recognition' => 'Rozpoznawanie twarzy',
			'verification.steps.continue_action' => 'Kontynuuj',
			'verification.steps.kyc_submitted_successfully' => 'KYC przesłane pomyślnie',
			'card_detail.expiry_date' => 'Data Ważności',
			'card_detail.card_holder' => 'Posiadacz Karty',
			'card_detail.cvv_code' => 'Kod CVV',
			'card_detail.virtual_card' => 'Karta Wirtualna',
			'card_detail.physical_card' => 'Karta Fizyczna',
			'card_settings.title' => 'Ustawienia',
			'card_settings.virtual_card' => 'Karta Wirtualna',
			'card_settings.physical_card' => 'Karta Fizyczna',
			'card_settings.card_number_cvv' => 'Numer Karty i CVV',
			'card_settings.pin_atm' => 'PIN / Hasło Wypłaty z Bankomatu',
			'card_settings.freeze_card' => 'Zablokuj Kartę',
			'card_settings.limit' => 'Limit',
			'card_settings.change_card_name' => 'Zmień Nazwę Karty',
			'card_settings.close_card' => 'Zamknij Kartę',
			'limits.title' => 'Limity',
			'limits.non_atm' => 'Transakcje bezgotówkowe',
			'limits.per_transaction' => 'Limit na transakcję',
			'limits.daily' => 'Limit dzienny',
			'limits.monthly' => 'Limit miesięczny',
			'limits.yearly_limit' => 'Limit Roczny',
			'limits.failed_to_load' => 'Nie udało się załadować limitów',
			'close_card.title' => 'Zamknij Swoją Kartę',
			'close_card.attention' => 'Uwaga:',
			'close_card.point_1' => '1. Operacja zamknięcia karty jest nieodwracalna',
			'close_card.point_2' => '2. Za zamknięcie karty zostanie pobrana opłata manipulacyjna w wysokości 2 USD',
			'close_card.point_3' => '3. Pamiętaj, że przed zamknięciem karty saldo karty musi wynosić co najmniej 2 USD, aby pokryć opłatę, w przeciwnym razie zamknięcie karty nie powiedzie się',
			'close_card.confirm' => 'Potwierdź',
			'close_card.closed_successfully' => 'Karta została pomyślnie zamknięta',
			'change_card_name.title' => 'Zmień Nazwę Karty',
			'change_card_name.description' => 'Możesz edytować nazwę tej karty, wprowadź poniżej',
			'change_card_name.label' => 'Nazwa Karty',
			'change_card_name.confirm' => 'Potwierdź',
			'change_card_name.cancel' => 'Anuluj',
			'bind_card.title' => 'Połącz Swoją Kartę',
			'bind_card.activation_code' => 'Kod Aktywacyjny',
			'bind_card.activation_code_hint' => 'Proszę Wprowadzić',
			'bind_card.last_four_digits' => 'Ostatnie cztery cyfry karty',
			'bind_card.last_four_digits_hint' => 'Proszę Wprowadzić',
			'bind_card.attention' => 'Uwaga',
			'bind_card.points.p1' => '1. Po połączeniu karty zostanie ona automatycznie aktywowana. Proszę doładować przed użyciem, aby uniknąć niepowodzenia transakcji z powodu niewystarczającego salda i uruchomienia kontroli ryzyka.',
			'bind_card.points.p2' => '2. Proszę potwierdzić, że informacje są poprawne. Po pomyślnym dodaniu karty Twoje informacje weryfikacyjne zostaną połączone z tą kartą.',
			'bind_card.points.p3' => '3. Kod aktywacyjny znajduje się na opakowaniu. Proszę nie wyrzucać opakowania przed aktywacją!',
			'bind_card.next' => 'Dalej',
			'bind_card.confirm_title' => 'Potwierdź Połączenie Karty',
			'bind_card.card_details' => 'Szczegóły Karty',
			'bind_card.card_number' => 'Numer Karty',
			'bind_card.contact_info' => 'Informacje Kontaktowe',
			'bind_card.verify_info' => 'Proszę zweryfikować, czy wszystkie informacje są poprawne. Po pomyślnym połączeniu karty, Twoje informacje zostaną połączone z tą kartą.',
			'bind_card.bind_btn' => 'Połącz Kartę',
			'bind_card.bound_success' => 'Karta została pomyślnie połączona i aktywowana!',
			'bind_card.failed_card_id' => 'Nie udało się pobrać ID karty',
			'bind_card.dont_go_back' => 'Proszę nie wracać, dopóki proces karty nie zakończy się',
			'bind_card.exact_4_digits' => 'Musi mieć dokładnie 4 cyfry',
			'bind_card.billing_req' => 'Adres rozliczeniowy jest wymagany',
			'security.title' => 'Bezpieczeństwo',
			'security.security_level.title' => 'Poziom Bezpieczeństwa',
			'security.security_level.subtitle' => 'Zwiększ bezpieczeństwo swojego konta',
			'security.authentication_methods.title' => 'Metody Uwierzytelniania',
			'security.authentication_methods.passkey' => 'Klucz dostępu',
			'security.authentication_methods.google_authenticator' => 'Google Authenticator',
			'security.authentication_methods.email' => 'E-mail',
			'security.authentication_methods.phone' => 'Telefon',
			'security.phone_authentication.add_phone_number' => 'Dodaj numer telefonu',
			'security.phone_authentication.change_phone_number' => 'Zmień numer telefonu',
			'security.phone_authentication.no_phone_number' => 'Nie dodano numeru telefonu',
			'security.phone_authentication.phone_number_label' => 'Numer Telefonu',
			'security.phone_authentication.phone_number_hint' => 'Wprowadź numer telefonu',
			'security.phone_authentication.phone_required' => 'Proszę podać numer telefonu',
			'security.phone_authentication.phone_invalid' => 'Proszę podać prawidłowy numer telefonu',
			'security.phone_authentication.verify_update' => 'Zweryfikuj i Zaktualizuj',
			'security.advanced_security.title' => 'Zaawansowane Bezpieczeństwo',
			'security.advanced_security.devices' => 'Urządzenia',
			'security.advanced_security.change_password' => 'Zmień Hasło',
			'security.advanced_security.app_lock' => 'Blokada Aplikacji',
			'security.advanced_security.card_privacy_control' => 'Kontrola Prywatności Karty',
			'security.advanced_security.device' => 'Urządzenie',
			'security.advanced_security.no_devices_found' => 'Nie znaleziono urządzeń',
			'security.advanced_security.device_warning' => 'Jeśli wykryjesz jakąkolwiek nietypową aktywność, natychmiast zaktualizuj hasło, aby zapewnić bezpieczeństwo konta. Po aktualizacji zostaniesz wylogowany ze wszystkich urządzeń.',
			'security.advanced_security.remove_device_confirm' => 'Czy na pewno chcesz usunąć to urządzenie? Tej akcji nie można cofnąć.',
			'security.advanced_security.remove_device' => 'Usuń Urządzenie',
			'security.advanced_security.removing' => 'Usuwanie...',
			'security.advanced_security.remove' => 'Usuń',
			'security.advanced_security.logout_from_all_devices' => 'Wyloguj ze wszystkich urządzeń',
			'security.advanced_security.app_lock_desc' => 'Blokada aplikacji obsługuje odblokowanie biometryczne i hasło gestowe. Użyjemy metody odblokowania, którą włączysz, aby zweryfikować Twoje uprawnienia.',
			'security.advanced_security.change_password_security_warning' => 'For added security, withdrawal and internal transfer will be disabled and 1000 USD transaction limit will be set for 24 hours.',
			'security.advanced_security.old_password' => 'Old Password',
			'security.advanced_security.new_password' => 'New Password',
			'security.advanced_security.new_password_confirmed' => 'New Password Confirmed',
			'security.advanced_security.old_password_required' => 'Password is required',
			'security.advanced_security.new_password_required' => 'Password is required',
			'security.advanced_security.confirm_password_required' => 'Confirm password is required',
			'security.advanced_security.password_min_length' => 'Password must be at least 6 characters',
			'security.advanced_security.passwords_do_not_match' => 'Passwords do not match',
			'security.advanced_security.please_fill_all_fields' => 'Please fill all fields',
			'security.advanced_security.logout_all_devices_confirm' => 'This will log you out from all devices except the current one. You will need to log in again on those devices. Are you sure?',
			'security.account_management.title' => 'Zarządzanie Kontem',
			'security.account_management.account_enabled' => 'Konto Włączone',
			'security.account_management.delete_account' => 'Usuń Konto',
			'create_passkey.title' => 'Utwórz Klucz Dostępu',
			'create_passkey.no_password_title' => 'Nie wymaga hasła ani kodu weryfikacyjnego',
			'create_passkey.no_password_subtitle' => 'Uzyskaj dostęp do konta za pomocą rozpoznawania twarzy lub odcisku palca.',
			'create_passkey.more_secure_title' => 'Bezpieczniejsze niż hasło',
			'create_passkey.more_secure_subtitle' => 'Zapewnij bezpieczeństwo aktywów w oparciu o swoje urządzenie',
			'create_passkey.cross_device_title' => 'Użycie na wielu urządzeniach',
			'create_passkey.cross_device_subtitle' => 'Używaj tego samego klucza dostępu na zsynchronizowanych urządzeniach.',
			'create_passkey.add_new_passkey' => 'Dodaj Nowy Klucz Dostępu',
			'cards.title' => 'Karty',
			'cards.virtual_card' => 'Karta Wirtualna',
			'cards.physical_card' => 'Karta Fizyczna',
			'cards.card_balance' => 'SALDO KARTY',
			'cards.no_transactions' => 'Brak transakcji',
			'cards.load_more' => 'Załaduj Więcej',
			'cards.transaction_history' => 'Historia Transakcji',
			'cards.yearly' => 'Rocznie',
			'cards.actions.top_up' => 'Doładuj',
			'cards.actions.view' => 'Zobacz',
			'cards.actions.settings' => 'Ustawienia',
			'cards.actions.new_card' => 'Nowa Karta',
			'cards.top_up.title' => 'Doładuj',
			'cards.top_up.amount_label' => 'Kwota Doładowania',
			'cards.top_up.min_amount' => 'Min. 10 USD',
			'cards.top_up.fees' => 'Opłaty',
			'cards.top_up.received_amount' => 'Otrzymana Kwota',
			'cards.top_up.confirm' => 'Potwierdź',
			'cards.top_up.max' => 'Maks',
			'cards.top_up.success' => 'Wpłata Powiodła Się',
			'cards.top_up.error_generic' => 'Coś poszło nie tak',
			'cards.details.title' => 'Szczegóły Karty',
			'cards.details.security_info_title' => 'Informacje o Bezpieczeństwie',
			'cards.details.security_info_desc' => 'Te szczegóły są bezpiecznie pobierane i widoczne tylko do momentu opuszczenia tego ekranu.',
			'cards.details.copy_number' => 'Numer Karty',
			'cards.details.copy_expiry' => 'Data Ważności',
			'cards.details.copy_cvv' => 'Kod CVV',
			'cards.details.copied_success' => ({required Object label}) => '${label} skopiowano do schowka',
			'cards.days.monday' => 'Poniedziałek',
			'cards.days.tuesday' => 'Wtorek',
			'cards.days.wednesday' => 'Środa',
			'cards.days.thursday' => 'Czwartek',
			'cards.days.friday' => 'Piątek',
			'cards.days.saturday' => 'Sobota',
			'cards.days.sunday' => 'Niedziela',
			'cards.months.jan' => 'Sty',
			'cards.months.feb' => 'Lut',
			'cards.months.mar' => 'Mar',
			'cards.months.apr' => 'Kwi',
			'cards.months.may' => 'Maj',
			'cards.months.jun' => 'Cze',
			'cards.months.jul' => 'Lip',
			'cards.months.aug' => 'Sie',
			'cards.months.sep' => 'Wrz',
			'cards.months.oct' => 'Paź',
			'cards.months.nov' => 'Lis',
			'cards.months.dec' => 'Gru',
			'cards.transaction_status.authorization' => 'Autoryzacja',
			'cards.transaction_status.completed' => 'Zakończone',
			'cards.transaction_status.refunded' => 'Zwrócone',
			'cards.transaction_status.failed' => 'Nieudane',
			'cards.card_pin.title' => 'PIN karty',
			'cards.card_pin.error_loading' => 'Błąd ładowania PIN',
			'cards.card_pin.attention' => 'Uwaga',
			'cards.card_pin.pin_required' => 'PIN jest wymagany do wypłat z bankomatu lub transakcji offline.',
			'cards.card_pin.do_not_share' => 'Aby chronić bezpieczeństwo karty, nie udostępniaj PIN innym.',
			'cards.card_pin.change_limit' => 'Kod PIN można zmienić tylko raz na 6 miesięcy.',
			'cards.card_pin.change_pin' => 'Zmień PIN',
			'cards.transaction_detail.title' => 'Szczegóły transakcji',
			'cards.transaction_detail.no_details' => 'Brak dostępnych szczegółów transakcji',
			'cards.transaction_detail.retry' => 'Spróbuj ponownie',
			'cards.transaction_detail.session_expired' => 'Sesja wygasła',
			'cards.transaction_detail.payment_account' => 'Konto płatnicze',
			'cards.transaction_detail.payment_method' => 'Metoda płatności',
			'cards.transaction_detail.credit_account' => 'Konto kredytowe',
			'cards.transaction_detail.transaction_events' => 'Zdarzenia transakcji',
			'cards.transaction_detail.date' => 'Data',
			'cards.transaction_detail.card_number' => 'Numer karty',
			'cards.transaction_detail.mcc' => 'MCC',
			'cards.transaction_detail.eating_place' => 'Miejsce jedzenia',
			'cards.transaction_detail.type' => 'Typ',
			'cards.transaction_detail.channel' => 'Kanał',
			'cards.transaction_detail.merchant_country' => 'Kraj sprzedawcy',
			'cards.transaction_detail.transaction_id' => 'ID transakcji',
			'cards.transaction_detail.principal' => 'Kapitał',
			'cards.transaction_detail.reversal' => 'Odwrócenie',
			'cards.transaction_detail.refund' => 'Zwrot',
			'cards.card_actions.apply_physical' => 'Złóż wniosek o Kartę Fizyczną',
			'cards.card_actions.apply_physical_subtitle' => 'Zarejestruj swoją kartę fizyczną online\nObsługuje wypłaty z bankomatów i\ntransakcje POS',
			'cards.card_actions.apply_virtual' => 'Złóż wniosek o Kartę Wirtualną',
			'cards.card_actions.apply_virtual_subtitle' => 'Złóż wniosek o kartę wirtualną online',
			'cards.card_actions.bind_physical' => 'Powiąż Kartę Fizyczną',
			'cards.card_actions.bind_physical_subtitle' => 'Aktywuj kartę otrzymaną od\nagenta offline',
			'bottom_nav.home' => 'Strona główna',
			'bottom_nav.card' => 'Karta',
			'bottom_nav.benefits' => 'Korzyści',
			'bottom_nav.hub' => 'Centrum',
			'hub.categories.popular' => 'Popularne',
			'hub.categories.card' => 'Karta',
			'hub.categories.transaction' => 'Transakcja',
			'hub.categories.support' => 'Wsparcie',
			'hub.items.p2p' => 'P2P',
			'hub.items.referral' => 'Polecenie',
			'hub.items.gift' => 'Prezent',
			'hub.items.vouchers' => 'Vouchery',
			'hub.items.credit' => 'Kredyt',
			'hub.items.withdraw' => 'Wypłać',
			'hub.items.apply' => 'Złóż wniosek',
			'hub.items.priority' => 'Priorytet',
			'hub.items.deposit' => 'Wpłata',
			'hub.items.earn' => 'Zarabiaj',
			'hub.items.send' => 'Wyślij',
			'hub.items.receive' => 'Odbierz',
			'hub.items.scan' => 'Skanuj',
			'hub.items.convert' => 'Konwertuj',
			'hub.items.alert' => 'Alert',
			'hub.items.help' => 'Pomoc',
			'hub.items.community' => 'Społeczność',
			'hub.items.chat' => 'Czat',
			'hub.coming_soon' => 'Wkrótce',
			'hub.got_it' => 'Rozumiem',
			'hub.working_hard' => 'Ciężko pracujemy, aby wkrótce dostarczyć Ci tę funkcję. Bądź na bieżąco z aktualizacjami!',
			_ => null,
		} ?? switch (path) {
			'success_screen.payment_to' => 'Płatność do',
			'success_screen.amount' => 'Kwota',
			'success_screen.transition_info' => 'Informacje o przejściu',
			'success_screen.view_details' => 'Zobacz szczegóły przejścia',
			'success_screen.back_home' => 'Powrót do strony głównej',
			'benefits.title' => 'Korzyści',
			'benefits.send_amount' => 'Kwota do Wysłania',
			'benefits.share_qr' => 'Udostępnij Kod QR',
			'benefits.hot_picks' => 'Gorące Wybory',
			'benefits.refer_earn' => 'Polecaj\n& Zarabiaj',
			'benefits.commission' => 'Do 40%\nProwizji!',
			'benefits.total_earned' => 'Łącznie Zarobione (USDT)',
			'benefits.friends_referred' => 'Poleceni Przyjaciele',
			'benefits.exclusive_offers' => 'Ekskluzywne Oferty',
			'benefits.limited_sale' => 'Ograniczona Wyprzedaż \n30% zniżki',
			'benefits.lets_invite' => 'Zaprośmy',
			'benefits.referral_challenge' => 'Wyzwanie\nPoleceń',
			'benefits.limited_offer' => 'Ograniczona Oferta',
			'benefits.use_p2p' => 'Użyj P2P',
			'benefits.get_free' => 'Otrzymaj Za Darmo',
			'benefits.card' => 'Karta',
			'benefits.p2p_desc' => 'Oferta czasowa, aby otrzymać\nnaszą Kartę Blonix ZA DARMO!',
			'benefits.last_period' => 'Ostatni Okres: 25 - 12 - 2025',
			'apply_card.title' => 'Zamówienie Złożenia Karty',
			'apply_card.in_progress' => 'W Trakcie',
			'apply_card.in_progress_desc' => 'Twoje zgłoszenie jest w trakcie przetwarzania, wkrótce otrzymasz aktualizację',
			'apply_card.back_home' => 'Powrót do Strony Głównej',
			'apply_card.success' => 'Zgłoszenie Pomyślne',
			'apply_card.success_desc' => 'Twoje zgłoszenie zostało pomyślnie ukończone,\nmożesz zacząć używać swojej Karty BLONIX',
			'apply_card.view_card' => 'Zobacz Kartę',
			'apply_card.billing_address' => 'Adres Rozliczeniowy',
			'apply_card.postal_address' => 'Adres Pocztowy',
			'apply_card.country_region' => 'Kraj lub Region',
			'apply_card.search' => 'Szukaj',
			'apply_card.start_typing' => 'Zacznij pisać, aby wyszukać',
			'apply_card.title_label' => 'Tytuł',
			'apply_card.first_name' => 'Imię',
			'apply_card.last_name' => 'Nazwisko',
			'apply_card.city' => 'Miasto (Angielskie)',
			'apply_card.province' => 'Województwo/Stan',
			'apply_card.email' => 'Email',
			'apply_card.required' => 'Wymagane',
			'apply_card.invalid_email' => 'Nieprawidłowy email',
			'apply_card.address_label' => 'Adres (Angielski)',
			'apply_card.postal_code' => 'Kod Pocztowy',
			'apply_card.phone_number' => 'Numer Telefonu',
			'apply_card.continue_btn' => 'Kontynuuj',
			'apply_card.pay' => 'Zapłać',
			'apply_card.type' => 'Typ',
			'apply_card.virtual_card' => 'Karta Wirtualna',
			'apply_card.physical_card' => 'Karta Fizyczna',
			'apply_card.subtotal' => 'Suma Częściowa',
			'apply_card.promo_code' => 'Kod Promocyjny',
			'apply_card.enter_promo' => 'Wprowadź kod promocyjny',
			'apply_card.discount' => 'Zniżka',
			'apply_card.total' => 'Suma',
			'apply_card.add_billing_err' => 'Proszę dodać adres rozliczeniowy',
			'apply_card.add_postal_err' => 'Proszę dodać adres pocztowy',
			'apply_card.success_msg' => 'Zgłoszenie karty zostało pomyślnie przesłane',
			'apply_card.add_billing_address' => 'Proszę dodać adres rozliczeniowy',
			'apply_card.add_postal_address' => 'Proszę dodać adres pocztowy',
			'apply_card.auth_token_missing' => 'Brak tokenu uwierzytelniającego',
			'apply_card.user_email_missing' => 'Brak emaila użytkownika. Proszę zaktualizować profil lub wprowadzić w adresie rozliczeniowym.',
			'apply_card.something_went_wrong' => 'Coś poszło nie tak',
			'common.retry' => 'Spróbuj ponownie',
			'common.unknown' => 'Nieznane',
			'common.copied_to_clipboard' => 'Skopiowano do schowka',
			'common.error' => 'Błąd',
			'common.ok' => 'OK',
			'common.gallery' => 'Galeria',
			'common.camera' => 'Aparat',
			'common.share' => 'Udostępnij',
			'common.save' => 'Zapisz',
			'common.more' => 'Więcej',
			'common.failed_to_pick_image' => 'Nie udało się wybrać obrazu',
			'common.email_not_found' => 'E-mail nie znaleziony',
			'common.email_session_lost' => 'Sesja e-mail utracona',
			'common.please_enter_email' => 'Proszę wprowadzić swój e-mail',
			'common.error_prefix' => 'Błąd',
			'common.image_saved_to_gallery' => 'Obraz zapisany w galerii',
			'common.failed_to_save_image' => 'Nie udało się zapisać obrazu',
			'common.passwords_do_not_match' => 'Hasła nie pasują',
			'common.session_expired' => 'Sesja wygasła',
			'common.nickname_cannot_be_empty' => 'Pseudonim nie może być pusty',
			'common.approved' => 'Zatwierdzono',
			'common.new_password_length' => 'Nowe hasło musi mieć co najmniej 6 znaków',
			'deposit.deposit_usd' => 'Wpłać USD',
			'deposit.select_method' => 'Wybierz Metodę',
			'deposit.deposited_note' => 'Zdeponowane USD nie są dostępne do wypłaty',
			'deposit.on_chain_deposit' => 'Wpłata On-Chain',
			'deposit.binance_pay' => 'Binance Pay',
			'deposit.network' => 'Sieć',
			'deposit.share' => 'Udostępnij',
			'deposit.select_network' => 'Wybierz sieć',
			'deposit.fee' => 'Opłata',
			'deposit.est_arrival' => 'Szacowany czas przybycia',
			'deposit.address' => 'Adres',
			'deposit.address_copied' => 'Adres skopiowany do schowka',
			'deposit.minimum_deposit' => 'Minimalna wpłata',
			'deposit.contract_address' => 'Adres kontraktu',
			'deposit.send_only_network' => 'Wyślij tylko aktywa {network} na ten adres. Wysłanie innych aktywów może spowodować trwałą stratę.',
			'send.scan_qr_code' => 'Skanuj kod QR',
			'send.scan_qr_to_transfer' => 'Zeskanuj kod QR, aby przelać',
			'send.receive' => 'Odbierz',
			'send.gallery' => 'Galeria',
			'send.select_country' => 'Wybierz kraj',
			'send.bank_account' => 'Konto bankowe',
			'send.country_region' => 'Kraj/Region',
			'send.next' => 'Dalej',
			'send.set_amount' => 'Ustaw kwotę',
			'send.continue_action' => 'Kontynuuj',
			'send.share_qr_code' => 'Udostępnij kod QR',
			'send.scan_to_pay' => 'Zeskanuj aplikacją Blonix, aby zapłacić',
			'send.receive_crypto_wallet' => 'Odbierz kryptowaluty od użytkowników Blonix w swoim portfelu',
			'send.receive_crypto_pay' => 'Odbierz kryptowaluty z aplikacji Blonix, aby zapłacić',
			'send.edit_amount' => 'Edytuj kwotę',
			'send.add_recipient' => 'Dodaj Odbiorcę',
			'send.recipient_name' => 'Nazwa Odbiorcy',
			'send.enter_name' => 'Wprowadź Imię',
			'send.bank_name' => 'Nazwa Banku',
			'send.enter_bank_name' => 'Wprowadź Nazwę Banku',
			'send.swift_code' => 'Kod SWIFT',
			'send.enter_swift_code' => 'Wprowadź Kod SWIFT',
			'send.account_number' => 'Numer Konta',
			'send.enter_account_number' => 'Wprowadź Numer Konta',
			'send.share_labels.save' => 'Zapisz',
			'send.share_labels.x' => 'X',
			'send.share_labels.telegram' => 'Telegram',
			'send.share_labels.whatsapp' => 'WhatsApp',
			'send.share_labels.more' => 'Więcej',
			'send.qr_default_title' => 'BLONIX',
			'send.qr_default_subtitle' => 'Zapisz',
			'send.payment_qr_code_subject' => 'Kod QR płatności BLONIX',
			'send.pay_me_via_blonix' => 'Zapłać mi {amount} {tokenSymbol} przez BLONIX',
			'referral.invite_friends' => 'Zaproś znajomych',
			'referral.invite_now' => 'Zaproś teraz',
			'referral.how_to_refer' => 'Jak polecać',
			'referral.refer_earn_up_to' => 'Polecaj i zarabiaj do \n',
			'referral.commission_label' => 'Prowizja',
			'referral.share_referral_link' => 'Udostępnij swój link polecający i zacznij zarabiać nagrody USDT',
			'referral.claim' => 'Odbierz',
			'referral.ready_to_claim' => 'Gotowe do Odbioru',
			'referral.referral_code' => 'Kod Polecający',
			'referral.referral_link' => 'Link Polecający',
			'referral.referral_rules' => 'Zasady Polecania',
			'referral.rules.how_to_refer_title' => 'Jak skutecznie polecać',
			'referral.rules.how_to_refer_content' => 'Twoi znajomi muszą użyć Twojego unikalnego linku polecającego lub wprowadzić Twój ID polecającego podczas rejestracji, aby ustanowić udane polecenie. Po dokonaniu polecenia nie można go zmienić. Relacja polecająca nie może zostać ustanowiona po tym, jak użytkownicy są już zarejestrowani.',
			'referral.rules.how_to_earn_title' => 'Jak zarabiać prowizję',
			'referral.rules.how_to_earn_content' => 'Poleć znajomego, a natychmiast otrzymasz prowizję, gdy aktywuje swoją kartę. Będziesz również zarabiać bieżące prowizje od ich transakcji, rozliczane po 30 dniach.\n\nDodatkowo oferujemy program poleceń poziomu 2. Otrzymasz więcej prowizji, którą zarabia Twój znajomy, gdy poleca innych, bez wpływu na ich zarobki.',
			'referral.rules.how_to_earn_more_title' => 'Jak zarabiać więcej prowizji',
			'referral.rules.how_to_earn_more_content' => 'Zwiększ swój poziom nagród, aby zarabiać więcej prowizji.\n\nZaproś znajomych do aktywacji kart i sprawdzaj swój poziom w dowolnym momencie na stronie Poleceń.',
			'referral.rules.related_statement_title' => 'Powiązane oświadczenie',
			'referral.rules.related_statement_content' => 'Możemy zmienić warunki programu poleceń w dowolnym momencie, prosimy o regularne sprawdzanie. Jeśli będziesz kontynuować polecanie znajomych po wprowadzeniu przez nas zmian w warunkach, będzie to oznaczać, że zaakceptowałeś nowe warunki.',
			_ => null,
		};
	}
}
