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
class TranslationsRo with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsRo({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ro,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ro>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsRo _root = this; // ignore: unused_field

	@override 
	TranslationsRo $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsRo(meta: meta ?? this.$meta);

	// Translations
	@override late final _TranslationsWelcomeRo welcome = _TranslationsWelcomeRo._(_root);
	@override late final _TranslationsOnboardingRo onboarding = _TranslationsOnboardingRo._(_root);
	@override late final _TranslationsButtonsRo buttons = _TranslationsButtonsRo._(_root);
	@override late final _TranslationsAuthRo auth = _TranslationsAuthRo._(_root);
	@override late final _TranslationsDashboardRo dashboard = _TranslationsDashboardRo._(_root);
	@override late final _TranslationsEarnRo earn = _TranslationsEarnRo._(_root);
	@override late final _TranslationsProfileRo profile = _TranslationsProfileRo._(_root);
	@override late final _TranslationsVerificationRo verification = _TranslationsVerificationRo._(_root);
	@override late final _TranslationsCardDetailRo card_detail = _TranslationsCardDetailRo._(_root);
	@override late final _TranslationsCardSettingsRo card_settings = _TranslationsCardSettingsRo._(_root);
	@override late final _TranslationsLimitsRo limits = _TranslationsLimitsRo._(_root);
	@override late final _TranslationsCloseCardRo close_card = _TranslationsCloseCardRo._(_root);
	@override late final _TranslationsChangeCardNameRo change_card_name = _TranslationsChangeCardNameRo._(_root);
	@override late final _TranslationsBindCardRo bind_card = _TranslationsBindCardRo._(_root);
	@override late final _TranslationsSecurityRo security = _TranslationsSecurityRo._(_root);
	@override late final _TranslationsCreatePasskeyRo create_passkey = _TranslationsCreatePasskeyRo._(_root);
	@override late final _TranslationsCardsRo cards = _TranslationsCardsRo._(_root);
	@override late final _TranslationsBottomNavRo bottom_nav = _TranslationsBottomNavRo._(_root);
	@override late final _TranslationsHubRo hub = _TranslationsHubRo._(_root);
	@override late final _TranslationsSuccessScreenRo success_screen = _TranslationsSuccessScreenRo._(_root);
	@override late final _TranslationsBenefitsRo benefits = _TranslationsBenefitsRo._(_root);
	@override late final _TranslationsApplyCardRo apply_card = _TranslationsApplyCardRo._(_root);
	@override late final _TranslationsCommonRo common = _TranslationsCommonRo._(_root);
	@override late final _TranslationsDepositRo deposit = _TranslationsDepositRo._(_root);
	@override late final _TranslationsSendRo send = _TranslationsSendRo._(_root);
	@override late final _TranslationsReferralRo referral = _TranslationsReferralRo._(_root);
}

// Path: welcome
class _TranslationsWelcomeRo implements TranslationsWelcomeEn {
	_TranslationsWelcomeRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bun venit la Blonix';
}

// Path: onboarding
class _TranslationsOnboardingRo implements TranslationsOnboardingEn {
	_TranslationsOnboardingRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsOnboardingPage1Ro page1 = _TranslationsOnboardingPage1Ro._(_root);
	@override late final _TranslationsOnboardingPage2Ro page2 = _TranslationsOnboardingPage2Ro._(_root);
	@override late final _TranslationsOnboardingPage3Ro page3 = _TranslationsOnboardingPage3Ro._(_root);
}

// Path: buttons
class _TranslationsButtonsRo implements TranslationsButtonsEn {
	_TranslationsButtonsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get get_started => 'Începe';
	@override String get login => 'Autentificare';
	@override String get continue_action => 'Continuă';
	@override String get sign_up => 'Înscrie-te';
	@override String get register => 'Înregistrare';
	@override String get send => 'Trimite';
	@override String get deposit => 'Depune';
	@override String get scan => 'Scanează';
	@override String get earn => 'Câștigă';
	@override String get more => 'Mai mult';
	@override String get apply_now => 'Aplică Acum';
	@override String get go_referral => 'Mergi la Recomandări';
	@override String get cancel => 'Anulează';
	@override String get logout => 'Deconectare';
	@override String get withdraw => 'Retrage';
}

// Path: auth
class _TranslationsAuthRo implements TranslationsAuthEn {
	_TranslationsAuthRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsAuthSignInRo sign_in = _TranslationsAuthSignInRo._(_root);
	@override late final _TranslationsAuthSignUpRo sign_up = _TranslationsAuthSignUpRo._(_root);
	@override late final _TranslationsAuthLogoutDialogRo logout_dialog = _TranslationsAuthLogoutDialogRo._(_root);
	@override late final _TranslationsAuthBiometricRo biometric = _TranslationsAuthBiometricRo._(_root);
	@override late final _TranslationsAuthForgotPasswordRo forgot_password = _TranslationsAuthForgotPasswordRo._(_root);
	@override late final _TranslationsAuthOtpRo otp = _TranslationsAuthOtpRo._(_root);
	@override late final _TranslationsAuthResetPasswordRo reset_password = _TranslationsAuthResetPasswordRo._(_root);
	@override late final _TranslationsAuthMpinRo mpin = _TranslationsAuthMpinRo._(_root);
	@override late final _TranslationsAuthEnterMpinRo enter_mpin = _TranslationsAuthEnterMpinRo._(_root);
	@override late final _TranslationsAuthForgotMpinRo forgot_mpin = _TranslationsAuthForgotMpinRo._(_root);
	@override late final _TranslationsAuthPhoneLoginRo phone_login = _TranslationsAuthPhoneLoginRo._(_root);
}

// Path: dashboard
class _TranslationsDashboardRo implements TranslationsDashboardEn {
	_TranslationsDashboardRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Panoul Meu';
	@override String get total_balance => 'SOLD TOTAL';
	@override String get transaction_history => 'Istoric Tranzacții';
	@override String get monthly => 'Lunar';
	@override late final _TranslationsDashboardApplyCardRo apply_card = _TranslationsDashboardApplyCardRo._(_root);
	@override late final _TranslationsDashboardPhysicalCardRo physical_card = _TranslationsDashboardPhysicalCardRo._(_root);
	@override late final _TranslationsDashboardTeamUpRo team_up = _TranslationsDashboardTeamUpRo._(_root);
	@override late final _TranslationsDashboardDepositRo deposit = _TranslationsDashboardDepositRo._(_root);
	@override late final _TranslationsDashboardSendRo send = _TranslationsDashboardSendRo._(_root);
}

// Path: earn
class _TranslationsEarnRo implements TranslationsEarnEn {
	_TranslationsEarnRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsEarnWithdrawRo withdraw = _TranslationsEarnWithdrawRo._(_root);
}

// Path: profile
class _TranslationsProfileRo implements TranslationsProfileEn {
	_TranslationsProfileRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Profil';
	@override String get loading => 'Se încarcă...';
	@override late final _TranslationsProfileReferralRo referral = _TranslationsProfileReferralRo._(_root);
	@override late final _TranslationsProfileSecurityRo security = _TranslationsProfileSecurityRo._(_root);
	@override late final _TranslationsProfilePaymentRo payment = _TranslationsProfilePaymentRo._(_root);
	@override late final _TranslationsProfileGeneralRo general = _TranslationsProfileGeneralRo._(_root);
	@override late final _TranslationsProfileActionRo action = _TranslationsProfileActionRo._(_root);
	@override String get change_email => 'Schimbă Email';
	@override String get new_email_address => 'Adresă Email Nouă';
	@override String get enter_new_email => 'Introdu email nou';
	@override String get otp_code => 'Cod OTP';
	@override String get send_otp => 'Trimite OTP';
	@override String get verify_update => 'Verifică și Actualizează';
	@override String get uid => 'UID';
	@override String get set_nickname => 'Setează Pseudonim';
	@override String get enter_nickname => 'Introdu pseudonim';
	@override String get identity_verification => 'Verificare Identitate';
	@override String get account_verification => 'Verificare Cont';
	@override String get save => 'Salvează';
	@override String get delete_account => 'Șterge Cont';
	@override String get profile => 'Profil';
	@override String get no_nickname => 'Fără Pseudonim';
	@override String get uid_label => 'UID :';
	@override String get uid_copied => 'UID copiat în clipboard';
}

// Path: verification
class _TranslationsVerificationRo implements TranslationsVerificationEn {
	_TranslationsVerificationRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verificare Cont';
	@override late final _TranslationsVerificationIntroRo intro = _TranslationsVerificationIntroRo._(_root);
	@override late final _TranslationsVerificationFormRo form = _TranslationsVerificationFormRo._(_root);
	@override late final _TranslationsVerificationScanRo scan = _TranslationsVerificationScanRo._(_root);
	@override late final _TranslationsVerificationStepsRo steps = _TranslationsVerificationStepsRo._(_root);
}

// Path: card_detail
class _TranslationsCardDetailRo implements TranslationsCardDetailEn {
	_TranslationsCardDetailRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get expiry_date => 'Data Expirării';
	@override String get card_holder => 'Titular Card';
	@override String get cvv_code => 'Cod CVV';
	@override String get virtual_card => 'Card Virtual';
	@override String get physical_card => 'Card Fizic';
}

// Path: card_settings
class _TranslationsCardSettingsRo implements TranslationsCardSettingsEn {
	_TranslationsCardSettingsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Setări';
	@override String get virtual_card => 'Card Virtual';
	@override String get physical_card => 'Card Fizic';
	@override String get card_number_cvv => 'Număr Card și CVV';
	@override String get pin_atm => 'PIN / Parolă Retragere ATM';
	@override String get freeze_card => 'Îngheață Card';
	@override String get limit => 'Limită';
	@override String get change_card_name => 'Schimbă Nume Card';
	@override String get close_card => 'Închide Card';
}

// Path: limits
class _TranslationsLimitsRo implements TranslationsLimitsEn {
	_TranslationsLimitsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Limite';
	@override String get non_atm => 'Tranzacții Non-ATM';
	@override String get per_transaction => 'Limită pe Tranzacție';
	@override String get daily => 'Limită Zilnică';
	@override String get monthly => 'Limită Lunară';
	@override String get yearly_limit => 'Limită Anuală';
	@override String get failed_to_load => 'Eșec la încărcarea limitelor';
}

// Path: close_card
class _TranslationsCloseCardRo implements TranslationsCloseCardEn {
	_TranslationsCloseCardRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Închide Cardul Tău';
	@override String get attention => 'Atenție:';
	@override String get point_1 => '1. Operațiunea de închidere a cardului este ireversibilă';
	@override String get point_2 => '2. Se va percepe o taxă de procesare de 2 USD pentru închiderea cardului';
	@override String get point_3 => '3. Te rugăm să reții că înainte de a închide cardul, soldul cardului trebuie menținut la 2 USD pentru a plăti taxa, altfel închiderea cardului va eșua';
	@override String get confirm => 'Confirmă';
	@override String get closed_successfully => 'Cardul a fost închis cu succes';
}

// Path: change_card_name
class _TranslationsChangeCardNameRo implements TranslationsChangeCardNameEn {
	_TranslationsChangeCardNameRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Schimbă Nume Card';
	@override String get description => 'Poți edita numele acestui card, te rugăm să introduci mai jos';
	@override String get label => 'Nume Card';
	@override String get confirm => 'Confirmă';
	@override String get cancel => 'Anulează';
}

// Path: bind_card
class _TranslationsBindCardRo implements TranslationsBindCardEn {
	_TranslationsBindCardRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Leagă Cardul Tău';
	@override String get activation_code => 'Cod Activare';
	@override String get activation_code_hint => 'Te rugăm să Introduci';
	@override String get last_four_digits => 'Ultimele patru cifre ale cardului';
	@override String get last_four_digits_hint => 'Te rugăm să Introduci';
	@override String get attention => 'Atenție';
	@override late final _TranslationsBindCardPointsRo points = _TranslationsBindCardPointsRo._(_root);
	@override String get next => 'Următorul';
	@override String get confirm_title => 'Confirmă Legarea Cardului';
	@override String get card_details => 'Detalii Card';
	@override String get card_number => 'Număr Card';
	@override String get contact_info => 'Informații de Contact';
	@override String get verify_info => 'Te rugăm să verifici că toate informațiile sunt corecte. După legarea cu succes a cardului, informațiile tale vor fi legate de acest card.';
	@override String get bind_btn => 'Leagă Cardul';
	@override String get bound_success => 'Cardul a fost legat și activat cu succes!';
	@override String get failed_card_id => 'Eșec la recuperarea ID-ului cardului';
	@override String get dont_go_back => 'Te rugăm să nu te întorci până când procesul cardului se termină';
	@override String get exact_4_digits => 'Trebuie să fie exact 4 cifre';
	@override String get billing_req => 'Adresa de facturare este obligatorie';
}

// Path: security
class _TranslationsSecurityRo implements TranslationsSecurityEn {
	_TranslationsSecurityRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Securitate';
	@override late final _TranslationsSecuritySecurityLevelRo security_level = _TranslationsSecuritySecurityLevelRo._(_root);
	@override late final _TranslationsSecurityAuthenticationMethodsRo authentication_methods = _TranslationsSecurityAuthenticationMethodsRo._(_root);
	@override late final _TranslationsSecurityPhoneAuthenticationRo phone_authentication = _TranslationsSecurityPhoneAuthenticationRo._(_root);
	@override late final _TranslationsSecurityAdvancedSecurityRo advanced_security = _TranslationsSecurityAdvancedSecurityRo._(_root);
	@override late final _TranslationsSecurityAccountManagementRo account_management = _TranslationsSecurityAccountManagementRo._(_root);
}

// Path: create_passkey
class _TranslationsCreatePasskeyRo implements TranslationsCreatePasskeyEn {
	_TranslationsCreatePasskeyRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Creează Cheie de Acces';
	@override String get no_password_title => 'Nu este necesară parolă sau cod de verificare';
	@override String get no_password_subtitle => 'Accesează-ți contul doar cu recunoașterea facială sau amprenta.';
	@override String get more_secure_title => 'Mai sigur decât o parolă';
	@override String get more_secure_subtitle => 'Asigură securitatea activelor pe baza dispozitivului tău';
	@override String get cross_device_title => 'Utilizare pe mai multe dispozitive';
	@override String get cross_device_subtitle => 'Folosește aceeași cheie de acces pe dispozitivele tale sincronizate.';
	@override String get add_new_passkey => 'Adaugă Cheie de Acces Nouă';
}

// Path: cards
class _TranslationsCardsRo implements TranslationsCardsEn {
	_TranslationsCardsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Carduri';
	@override String get virtual_card => 'Card Virtual';
	@override String get physical_card => 'Card Fizic';
	@override String get card_balance => 'SOLD CARD';
	@override String get no_transactions => 'Nu există tranzacții încă';
	@override String get load_more => 'Încarcă Mai Mult';
	@override String get transaction_history => 'Istoric Tranzacții';
	@override String get yearly => 'Anual';
	@override late final _TranslationsCardsActionsRo actions = _TranslationsCardsActionsRo._(_root);
	@override late final _TranslationsCardsTopUpRo top_up = _TranslationsCardsTopUpRo._(_root);
	@override late final _TranslationsCardsDetailsRo details = _TranslationsCardsDetailsRo._(_root);
	@override late final _TranslationsCardsDaysRo days = _TranslationsCardsDaysRo._(_root);
	@override late final _TranslationsCardsMonthsRo months = _TranslationsCardsMonthsRo._(_root);
	@override late final _TranslationsCardsTransactionStatusRo transaction_status = _TranslationsCardsTransactionStatusRo._(_root);
	@override late final _TranslationsCardsCardPinRo card_pin = _TranslationsCardsCardPinRo._(_root);
	@override late final _TranslationsCardsTransactionDetailRo transaction_detail = _TranslationsCardsTransactionDetailRo._(_root);
	@override late final _TranslationsCardsCardActionsRo card_actions = _TranslationsCardsCardActionsRo._(_root);
}

// Path: bottom_nav
class _TranslationsBottomNavRo implements TranslationsBottomNavEn {
	_TranslationsBottomNavRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get home => 'Acasă';
	@override String get card => 'Card';
	@override String get benefits => 'Beneficii';
	@override String get hub => 'Centru';
}

// Path: hub
class _TranslationsHubRo implements TranslationsHubEn {
	_TranslationsHubRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsHubCategoriesRo categories = _TranslationsHubCategoriesRo._(_root);
	@override late final _TranslationsHubItemsRo items = _TranslationsHubItemsRo._(_root);
	@override String get coming_soon => 'În curând';
	@override String get got_it => 'Am înțeles';
	@override String get working_hard => 'Lucrăm din greu pentru a vă aduce această funcție în curând. Rămâneți la curent cu actualizările!';
}

// Path: success_screen
class _TranslationsSuccessScreenRo implements TranslationsSuccessScreenEn {
	_TranslationsSuccessScreenRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get payment_to => 'Plată către';
	@override String get amount => 'Sumă';
	@override String get transition_info => 'Informații Tranziție';
	@override String get view_details => 'Vezi detaliile tranziției tale';
	@override String get back_home => 'Înapoi Acasă';
}

// Path: benefits
class _TranslationsBenefitsRo implements TranslationsBenefitsEn {
	_TranslationsBenefitsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Beneficii';
	@override String get send_amount => 'Sumă de Trimis';
	@override String get share_qr => 'Partajează Codul QR';
	@override String get hot_picks => 'Alegeri Populare';
	@override String get refer_earn => 'Recomandă\n& Câștigă';
	@override String get commission => 'Până la 40%\nComision!';
	@override String get total_earned => 'Total Câștigat (USDT)';
	@override String get friends_referred => 'Prieteni Recomandați';
	@override String get exclusive_offers => 'Oferte Exclusiviste';
	@override String get limited_sale => 'Vânzare Limitată \n30% reducere';
	@override String get lets_invite => 'Să Invităm';
	@override String get referral_challenge => 'Provocare\nRecomandări';
	@override String get limited_offer => 'Ofertă Limitată';
	@override String get use_p2p => 'Folosește P2P';
	@override String get get_free => 'Obține Gratuit';
	@override String get card => 'Card';
	@override String get p2p_desc => 'Ofertă pentru timp limitat pentru a obține\nCardul nostru Blonix GRATUIT!';
	@override String get last_period => 'Ultima Perioadă: 25 - 12 - 2025';
}

// Path: apply_card
class _TranslationsApplyCardRo implements TranslationsApplyCardEn {
	_TranslationsApplyCardRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Comandă Aplicare Card';
	@override String get in_progress => 'În Proces';
	@override String get in_progress_desc => 'Aplicația ta este în proces, vei primi o actualizare în curând';
	@override String get back_home => 'Înapoi Acasă';
	@override String get success => 'Aplicație Reușită';
	@override String get success_desc => 'Aplicația ta este completată cu succes,\npoți începe să folosești Cardul BLONIX';
	@override String get view_card => 'Vezi Cardul';
	@override String get billing_address => 'Adresă de Facturare';
	@override String get postal_address => 'Adresă Postală';
	@override String get country_region => 'Țară sau Regiune';
	@override String get search => 'Caută';
	@override String get start_typing => 'Începe să scrii pentru a căuta';
	@override String get title_label => 'Titlu';
	@override String get first_name => 'Prenume';
	@override String get last_name => 'Nume';
	@override String get city => 'Oraș (Engleză)';
	@override String get province => 'Provincie/Județ';
	@override String get email => 'Email';
	@override String get required => 'Obligatoriu';
	@override String get invalid_email => 'Email invalid';
	@override String get address_label => 'Adresă (Engleză)';
	@override String get postal_code => 'Cod Poștal';
	@override String get phone_number => 'Număr de Telefon';
	@override String get continue_btn => 'Continuă';
	@override String get pay => 'Plătește';
	@override String get type => 'Tip';
	@override String get virtual_card => 'Card Virtual';
	@override String get physical_card => 'Card Fizic';
	@override String get subtotal => 'Subtotal';
	@override String get promo_code => 'Cod Promoțional';
	@override String get enter_promo => 'Introdu codul promoțional';
	@override String get discount => 'Reducere';
	@override String get total => 'Total';
	@override String get add_billing_err => 'Te rugăm să adaugi adresa de facturare';
	@override String get add_postal_err => 'Te rugăm să adaugi adresa poștală';
	@override String get success_msg => 'Aplicarea cardului a fost trimisă cu succes';
	@override String get add_billing_address => 'Te rugăm să adaugi adresa de facturare';
	@override String get add_postal_address => 'Te rugăm să adaugi adresa poștală';
	@override String get auth_token_missing => 'Token de autentificare lipsă';
	@override String get user_email_missing => 'Emailul utilizatorului lipsește. Te rugăm să actualizezi profilul sau să introduci în adresa de facturare.';
	@override String get something_went_wrong => 'Ceva a mers greșit';
}

// Path: common
class _TranslationsCommonRo implements TranslationsCommonEn {
	_TranslationsCommonRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get retry => 'Încearcă din nou';
	@override String get unknown => 'Necunoscut';
	@override String get copied_to_clipboard => 'Copiat în clipboard';
	@override String get error => 'Eroare';
	@override String get ok => 'OK';
	@override String get gallery => 'Galerie';
	@override String get camera => 'Cameră';
	@override String get share => 'Distribuie';
	@override String get save => 'Salvează';
	@override String get more => 'Mai mult';
	@override String get failed_to_pick_image => 'Eșec la selectarea imaginii';
	@override String get email_not_found => 'E-mail negăsit';
	@override String get email_session_lost => 'Sesiunea de e-mail pierdută';
	@override String get please_enter_email => 'Vă rugăm să introduceți e-mailul dvs.';
	@override String get error_prefix => 'Eroare';
	@override String get image_saved_to_gallery => 'Imagine salvată în galerie';
	@override String get failed_to_save_image => 'Eșec la salvarea imaginii';
	@override String get passwords_do_not_match => 'Parolele nu se potrivesc';
	@override String get session_expired => 'Sesiunea a expirat';
	@override String get nickname_cannot_be_empty => 'Pseudonimul nu poate fi gol';
	@override String get approved => 'Aprobat';
	@override String get new_password_length => 'Noua parolă trebuie să aibă cel puțin 6 caractere';
}

// Path: deposit
class _TranslationsDepositRo implements TranslationsDepositEn {
	_TranslationsDepositRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get deposit_usd => 'Depune USD';
	@override String get select_method => 'Selectează o Metodă';
	@override String get deposited_note => 'USD depus nu este disponibil pentru retragere';
	@override String get on_chain_deposit => 'Depunere On-Chain';
	@override String get binance_pay => 'Binance Pay';
	@override String get network => 'Rețea';
	@override String get share => 'Partajează';
	@override String get select_network => 'Selectează Rețeaua';
	@override String get fee => 'Taxă';
	@override String get est_arrival => 'Sosire estimată';
	@override String get address => 'Adresă';
	@override String get address_copied => 'Adresa copiată în clipboard';
	@override String get minimum_deposit => 'Depozit Minim';
	@override String get contract_address => 'Adresă Contract';
	@override String get send_only_network => 'Trimite doar active {network} la această adresă. Trimiterea altor active poate rezulta în pierdere permanentă.';
}

// Path: send
class _TranslationsSendRo implements TranslationsSendEn {
	_TranslationsSendRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get scan_qr_code => 'Scanează Codul QR';
	@override String get scan_qr_to_transfer => 'Scanează codul QR pentru a transfera';
	@override String get receive => 'Primește';
	@override String get gallery => 'Galerie';
	@override String get select_country => 'Selectează Țara';
	@override String get bank_account => 'Cont Bancar';
	@override String get country_region => 'Țară/Regiune';
	@override String get next => 'Următorul';
	@override String get set_amount => 'Setează Suma';
	@override String get continue_action => 'Continuă';
	@override String get share_qr_code => 'Partajează Codul QR';
	@override String get scan_to_pay => 'Scanează cu aplicația Blonix pentru a plăti';
	@override String get receive_crypto_wallet => 'Primește cripto de la utilizatorii Blonix în portofelul tău';
	@override String get receive_crypto_pay => 'Primește cripto din aplicația Blonix pentru a plăti';
	@override String get edit_amount => 'Editează Suma';
	@override String get add_recipient => 'Adaugă Destinatar';
	@override String get recipient_name => 'Nume Destinatar';
	@override String get enter_name => 'Introduceți Numele';
	@override String get bank_name => 'Nume Bancă';
	@override String get enter_bank_name => 'Introduceți Numele Băncii';
	@override String get swift_code => 'Cod SWIFT';
	@override String get enter_swift_code => 'Introduceți Codul SWIFT';
	@override String get account_number => 'Număr Cont';
	@override String get enter_account_number => 'Introduceți Numărul Contului';
	@override late final _TranslationsSendShareLabelsRo share_labels = _TranslationsSendShareLabelsRo._(_root);
	@override String get qr_default_title => 'BLONIX';
	@override String get qr_default_subtitle => 'Salvează';
	@override String get payment_qr_code_subject => 'Cod QR de plată BLONIX';
	@override String get pay_me_via_blonix => 'Plătește-mi {amount} {tokenSymbol} prin BLONIX';
}

// Path: referral
class _TranslationsReferralRo implements TranslationsReferralEn {
	_TranslationsReferralRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get invite_friends => 'Invită Prieteni';
	@override String get invite_now => 'Invită Acum';
	@override String get how_to_refer => 'Cum să Recomanzi';
	@override String get refer_earn_up_to => 'Recomandă și Câștigă Până la \n';
	@override String get commission_label => 'Comision';
	@override String get share_referral_link => 'Partajează link-ul tău de recomandare și începe să câștigi recompense USDT';
	@override String get claim => 'Revendică';
	@override String get ready_to_claim => 'Gata de Revendicat';
	@override String get referral_code => 'Cod de Recomandare';
	@override String get referral_link => 'Link de Recomandare';
	@override String get referral_rules => 'Reguli de Recomandare';
	@override late final _TranslationsReferralRulesRo rules = _TranslationsReferralRulesRo._(_root);
}

// Path: onboarding.page1
class _TranslationsOnboardingPage1Ro implements TranslationsOnboardingPage1En {
	_TranslationsOnboardingPage1Ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Soluție de plată\ncrypto rapidă și ușoară.';
	@override String get description => 'Metode de cheltuieli și management financiar\nprin bănci digitale';
}

// Path: onboarding.page2
class _TranslationsOnboardingPage2Ro implements TranslationsOnboardingPage2En {
	_TranslationsOnboardingPage2Ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tranzacții sigure\nla îndemâna ta';
	@override String get description => 'Metode de cheltuieli și management financiar\nprin bănci digitale';
}

// Path: onboarding.page3
class _TranslationsOnboardingPage3Ro implements TranslationsOnboardingPage3En {
	_TranslationsOnboardingPage3Ro._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gestionează-ți portofoliul\ncrypto cu ușurință';
	@override String get description => 'Metode de cheltuieli și management financiar\nprin bănci digitale';
}

// Path: auth.sign_in
class _TranslationsAuthSignInRo implements TranslationsAuthSignInEn {
	_TranslationsAuthSignInRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Autentifică-te în contul tău';
	@override String get subtitle => 'Introdu email-ul și parola pentru a te autentifica';
	@override String get email_hint => 'mailali@gmail.com';
	@override String get email_label => 'Email';
	@override String get password_hint => '***********';
	@override String get password_label => 'Parolă';
	@override String get forgot_password => 'Ai uitat parola?';
	@override String get no_account => 'Nu ai un cont? ';
	@override String get or_login_with => 'Sau autentifică-te cu';
	@override String get google_title => 'Google';
	@override String get phone_title => 'Număr de Telefon';
	@override late final _TranslationsAuthSignInValidatorsRo validators = _TranslationsAuthSignInValidatorsRo._(_root);
}

// Path: auth.sign_up
class _TranslationsAuthSignUpRo implements TranslationsAuthSignUpEn {
	_TranslationsAuthSignUpRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Înscrie-te';
	@override String get subtitle => 'Creează un cont pentru a continua!';
	@override String get repeat_password_hint => '***********';
	@override String get repeat_password_label => 'Repetă Parola';
	@override String get already_account => 'Ai deja un cont? ';
	@override String get any_referral => 'Vreo Recomandare? ';
	@override String get apply_code => 'Aplică Codul';
	@override late final _TranslationsAuthSignUpReferalRo referal = _TranslationsAuthSignUpReferalRo._(_root);
	@override String get or_sign_up_with => 'Sau înscrie-te cu';
	@override late final _TranslationsAuthSignUpValidatorsRo validators = _TranslationsAuthSignUpValidatorsRo._(_root);
}

// Path: auth.logout_dialog
class _TranslationsAuthLogoutDialogRo implements TranslationsAuthLogoutDialogEn {
	_TranslationsAuthLogoutDialogRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Deconectare';
	@override String get content => 'Ești sigur că vrei să te deconectezi?';
}

// Path: auth.biometric
class _TranslationsAuthBiometricRo implements TranslationsAuthBiometricEn {
	_TranslationsAuthBiometricRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Deblochează Blonix';
	@override String subtitle({required Object biometricType}) => 'Folosește ${biometricType} pentru a accesa contul';
	@override late final _TranslationsAuthBiometricTypesRo types = _TranslationsAuthBiometricTypesRo._(_root);
	@override String get error_auth => 'Autentificarea a eșuat. Te rugăm să încerci din nou.';
	@override String get error_generic => 'A apărut o eroare. Te rugăm să încerci din nou.';
	@override String get try_again => 'Încearcă din nou';
}

// Path: auth.forgot_password
class _TranslationsAuthForgotPasswordRo implements TranslationsAuthForgotPasswordEn {
	_TranslationsAuthForgotPasswordRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Parolă Uitată';
	@override String get subtitle => 'Introdu email-ul pentru a primi un OTP pentru resetarea parolei';
	@override String get send_otp => 'Trimite OTP';
}

// Path: auth.otp
class _TranslationsAuthOtpRo implements TranslationsAuthOtpEn {
	_TranslationsAuthOtpRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verificare';
	@override String get subtitle => 'Ți-am trimis codul de verificare pe email';
	@override String get validator => 'Te rugăm să introduci un cod valid din 6 cifre';
	@override String get error_missing_password => 'Parola lipsește pentru înregistrare';
}

// Path: auth.reset_password
class _TranslationsAuthResetPasswordRo implements TranslationsAuthResetPasswordEn {
	_TranslationsAuthResetPasswordRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Resetează Parola';
	@override String get subtitle => 'Introdu o nouă parolă și autentifică-te';
	@override String get new_password_label => 'Parolă Nouă';
	@override String get confirm_password_label => '*Confirmă Parola Nouă';
	@override String get change_button => 'Schimbă Parola';
	@override late final _TranslationsAuthResetPasswordValidatorsRo validators = _TranslationsAuthResetPasswordValidatorsRo._(_root);
}

// Path: auth.mpin
class _TranslationsAuthMpinRo implements TranslationsAuthMpinEn {
	_TranslationsAuthMpinRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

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
class _TranslationsAuthEnterMpinRo implements TranslationsAuthEnterMpinEn {
	_TranslationsAuthEnterMpinRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enter mPin';
	@override String get subtitle => 'Enter mPin to get into the app';
	@override String get enter_mpin_label => 'Enter mPin';
	@override String get forgot_mpin => 'Forgot mPin?';
	@override String get pin_required => 'Please enter your 4-digit PIN';
	@override String get invalid_pin => 'Invalid PIN. Please try again.';
}

// Path: auth.forgot_mpin
class _TranslationsAuthForgotMpinRo implements TranslationsAuthForgotMpinEn {
	_TranslationsAuthForgotMpinRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Forgot mPin';
	@override String get subtitle => 'Reset your security PIN using OTP verification';
	@override String get send_otp => 'Send OTP';
	@override String get send_otp_description => 'We\'ll send an OTP to your registered email to reset your PIN';
	@override String get reset_pin => 'Reset Pin';
}

// Path: auth.phone_login
class _TranslationsAuthPhoneLoginRo implements TranslationsAuthPhoneLoginEn {
	_TranslationsAuthPhoneLoginRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Log In via Phone Number';
	@override String get subtitle => 'Enter your phone number to log in to your account';
	@override String get phone_label => 'Phone Number';
	@override String get phone_hint => 'Enter phone number';
	@override String get send_otp => 'Send OTP';
	@override String get no_account => 'Don\'t have an account? ';
	@override String get otp_subtitle => 'We\'ve sent you the verification code on your phone';
	@override late final _TranslationsAuthPhoneLoginValidatorsRo validators = _TranslationsAuthPhoneLoginValidatorsRo._(_root);
}

// Path: dashboard.apply_card
class _TranslationsDashboardApplyCardRo implements TranslationsDashboardApplyCardEn {
	_TranslationsDashboardApplyCardRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get apply_for => 'Aplică pentru';
	@override String get card_today => 'Card Astăzi!';
	@override String get subtitle => 'Începe călătoria ta de cheltuieli crypto astăzi';
	@override String get title => 'Alege Card';
	@override late final _TranslationsDashboardApplyCardVirtualCardRo virtual_card = _TranslationsDashboardApplyCardVirtualCardRo._(_root);
	@override late final _TranslationsDashboardApplyCardPhysicalCardRo physical_card = _TranslationsDashboardApplyCardPhysicalCardRo._(_root);
	@override String get apply_button => 'Aplică Card • ';
	@override String get price => '10 USD';
	@override late final _TranslationsDashboardApplyCardErrorsRo errors = _TranslationsDashboardApplyCardErrorsRo._(_root);
}

// Path: dashboard.physical_card
class _TranslationsDashboardPhysicalCardRo implements TranslationsDashboardPhysicalCardEn {
	_TranslationsDashboardPhysicalCardRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Obține cardul fizic acum!';
	@override String get subtitle => 'Avem peste 20 de carduri din care să alegi. Selectează-ți cardul acum!';
}

// Path: dashboard.team_up
class _TranslationsDashboardTeamUpRo implements TranslationsDashboardTeamUpEn {
	_TranslationsDashboardTeamUpRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get deal => 'Ofertă de Echipă';
	@override String get title => 'Faceți echipă pentru\n30% reducere';
	@override String get subtitle => 'Alătură-te prietenilor tăi și bucurați-vă de reduceri împreună';
}

// Path: dashboard.deposit
class _TranslationsDashboardDepositRo implements TranslationsDashboardDepositEn {
	_TranslationsDashboardDepositRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Depunere';
	@override String get amount_label => 'Sumă Depunere';
	@override String get enter_amount => 'Introdu Suma';
	@override String get min_max_limit => '0.01 USD - 50000 USD';
	@override String get button => 'Trimite Bani';
	@override String get get_code => 'Obține Cod';
	@override String get code_subtitle => 'Scanează codul QR pentru a depune';
	@override String get copy_address => 'Copiază Adresa';
	@override String get save_image => 'Salvează Imaginea';
	@override String get deposit_code_title => 'Cod Depunere';
	@override String get enter_code_label => 'Introduceți Codul de Depunere';
	@override String get code_hint => 'cod';
	@override String get coming_soon => 'În Curând';
	@override late final _TranslationsDashboardDepositSelectCurrencyRo select_currency = _TranslationsDashboardDepositSelectCurrencyRo._(_root);
}

// Path: dashboard.send
class _TranslationsDashboardSendRo implements TranslationsDashboardSendEn {
	_TranslationsDashboardSendRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Trimite către Utilizator Blonix';
	@override String get new_recipient => 'Destinatar Nou';
	@override String get recent_recipient => 'Destinatar Recent';
	@override String get no_data => 'Fără Date';
	@override String get next => 'Următorul';
	@override String get receive => 'Primește';
	@override late final _TranslationsDashboardSendTransferAmountRo transfer_amount = _TranslationsDashboardSendTransferAmountRo._(_root);
	@override String get recipient => 'Destinatar';
	@override String get success_title => 'Trimis cu succes';
	@override late final _TranslationsDashboardSendSendToBlonixUserRo send_to_blonix_user = _TranslationsDashboardSendSendToBlonixUserRo._(_root);
	@override late final _TranslationsDashboardSendPayoutRo payout = _TranslationsDashboardSendPayoutRo._(_root);
	@override String get add_recipient => 'Adaugă Destinatar';
	@override String get recipient_name => 'Nume Destinatar';
	@override String get enter_name => 'Introduceți Numele';
	@override String get bank_name => 'Nume Bancă';
	@override String get enter_bank_name => 'Introduceți Numele Băncii';
	@override String get swift_code => 'Cod SWIFT';
	@override String get enter_swift_code => 'Introduceți Codul SWIFT';
	@override String get account_number => 'Număr Cont';
	@override String get enter_account_number => 'Introduceți Numărul Contului';
}

// Path: earn.withdraw
class _TranslationsEarnWithdrawRo implements TranslationsEarnWithdrawEn {
	_TranslationsEarnWithdrawRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Retrage';
	@override String get enter_amount => 'Introdu Suma';
	@override String get select_network => 'Selectează Rețeaua';
	@override String get success_title => 'Retragere Reușită';
	@override String get success_subtitle => 'Cererea ta de retragere a fost procesată cu succes.';
	@override late final _TranslationsEarnWithdrawOnChainRo on_chain = _TranslationsEarnWithdrawOnChainRo._(_root);
	@override late final _TranslationsEarnWithdrawFiatRo fiat = _TranslationsEarnWithdrawFiatRo._(_root);
}

// Path: profile.referral
class _TranslationsProfileReferralRo implements TranslationsProfileReferralEn {
	_TranslationsProfileReferralRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Recomandare';
	@override String get subtitle => 'Recomandă & Câștigă până la 40% Comision.';
}

// Path: profile.security
class _TranslationsProfileSecurityRo implements TranslationsProfileSecurityEn {
	_TranslationsProfileSecurityRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get header => 'Setări de Securitate';
	@override String get title => 'Securitate';
	@override String get status => 'Mediu';
	@override String get app_lock_desc => 'App Lock suportă deblocarea biometrică și parola gestuală. Vom folosi metoda de deblocare pe care o activați pentru a verifica permisiunile dvs.';
}

// Path: profile.payment
class _TranslationsProfilePaymentRo implements TranslationsProfilePaymentEn {
	_TranslationsProfilePaymentRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get header => 'Setări de Plată';
	@override String get priority => 'Prioritate Plată';
	@override String get account_priority => 'Prioritate Cont';
	@override String get low_balance => 'Alertă Sold Scăzut';
}

// Path: profile.general
class _TranslationsProfileGeneralRo implements TranslationsProfileGeneralEn {
	_TranslationsProfileGeneralRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get header => 'General';
	@override String get settings => 'Setări';
	@override String get language => 'Limbă';
	@override String get support => 'Centru de Suport';
	@override String get community => 'Comunitate';
	@override String get share => 'Partajează';
	@override String get about => 'Despre Noi';
	@override String get terms_and_conditions => 'Termeni și Condiții';
	@override String get privacy_policy => 'Politica de Confidențialitate';
}

// Path: profile.action
class _TranslationsProfileActionRo implements TranslationsProfileActionEn {
	_TranslationsProfileActionRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get logout => 'Deconectare';
}

// Path: verification.intro
class _TranslationsVerificationIntroRo implements TranslationsVerificationIntroEn {
	_TranslationsVerificationIntroRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pregătește-te pentru ID,\nScanare Facială, Verificare\nDocumente';
	@override String get id_scan_title => 'Scanare ID';
	@override String get id_scan_desc => 'Te rugăm să capturezi o imagine clară și completă';
	@override String get face_scan_title => 'Scanare Facială';
	@override String get face_scan_desc => 'Asigură-te că selfie-ul tău se potrivește clar cu poza din ID';
	@override String get button => 'Începe Verificarea';
}

// Path: verification.form
class _TranslationsVerificationFormRo implements TranslationsVerificationFormEn {
	_TranslationsVerificationFormRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Scanează ID';
	@override String get subtitle => 'Te rugăm să introduci următoarele detalii';
	@override String get first_name => 'Prenume';
	@override String get last_name => 'Nume';
	@override String get dob => 'Data Nașterii';
	@override String get nationality => 'Naționalitate';
	@override String get id_type => 'Tip ID';
	@override String get id_number => 'Număr ID';
	@override String get address => 'Adresă';
	@override String get city => 'Oraș';
	@override String get country => 'Țară';
	@override String get post_code => 'Cod Poștal';
	@override late final _TranslationsVerificationFormHintRo hint = _TranslationsVerificationFormHintRo._(_root);
	@override String get button => 'Continuă';
}

// Path: verification.scan
class _TranslationsVerificationScanRo implements TranslationsVerificationScanEn {
	_TranslationsVerificationScanRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title_id => 'Scanează ID';
	@override String get desc_id => 'Te rugăm să capturezi o imagine clară și completă';
	@override String get title_face => 'Scanare Facială';
	@override String get desc_face => 'Asigură-te că selfie-ul tău se potrivește clar cu poza din ID';
	@override String get step_front => 'Partea din Față';
	@override String get step_back => 'Partea din Spate';
	@override String get upload_hint => 'Încarcă o poză clară a feței ID-ului tău';
	@override String get confirm => 'Dorești să continui cu imaginea?';
	@override String get capture_image => 'Capturează Imagine';
	@override String get capture_face => 'Capturează Față';
	@override String get take_again => 'Fă din Nou';
	@override String get continue_action => 'Continuă';
	@override String get upload_id_back => 'Vă rugăm să încărcați imaginea din spatele actului de identitate';
	@override String get upload_id_front => 'Vă rugăm să încărcați imaginea din fața actului de identitate';
}

// Path: verification.steps
class _TranslationsVerificationStepsRo implements TranslationsVerificationStepsEn {
	_TranslationsVerificationStepsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get follow_steps => 'Urmează pașii pentru a-ți verifica contul';
	@override String get personal_information => 'Informații personale';
	@override String get kContinue => 'Continuă';
	@override String get start_over => 'Începe din nou';
	@override String get go_to_home => 'Mergi la Acasă';
	@override String get liveness_check => 'Verificare Viață';
	@override String get follow_instructions => 'Te rugăm să urmezi instrucțiunile de pe ecran.';
	@override String get camera => 'Cameră';
	@override String get gallery => 'Galerie';
	@override String get coming_soon => 'În curând';
	@override String get step_coming_soon => 'Pasul {currentStep} În curând';
	@override String get verified => 'Verificat';
	@override String get in_progress => 'În Proces';
	@override String get rejected => 'Respins';
	@override String get verified_success => 'Identitatea ta a fost verificată cu succes.';
	@override String get verification_under_process => 'Verificarea este în proces, te vom notifica în curând';
	@override String get verification_rejected => 'Verificarea ta a fost respinsă. Te rugăm să contactezi suportul pentru asistență.';
	@override String get facial_recognition => 'Recunoaștere Facială';
	@override String get continue_action => 'Continuă';
	@override String get kyc_submitted_successfully => 'KYC trimis cu succes';
}

// Path: bind_card.points
class _TranslationsBindCardPointsRo implements TranslationsBindCardPointsEn {
	_TranslationsBindCardPointsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get p1 => '1. După legarea cardului, acesta va fi activat automat. Te rugăm să încarci înainte de utilizare pentru a evita eșecul tranzacției din cauza soldului insuficient și declanșarea controlului riscului.';
	@override String get p2 => '2. Te rugăm să confirmi că informațiile sunt corecte. După adăugarea cu succes a cardului, informațiile tale de verificare vor fi legate de acest card.';
	@override String get p3 => '3. Codul de activare este pe ambalaj. Te rugăm să nu arunci ambalajul înainte de activare!';
}

// Path: security.security_level
class _TranslationsSecuritySecurityLevelRo implements TranslationsSecuritySecurityLevelEn {
	_TranslationsSecuritySecurityLevelRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nivel Securitate';
	@override String get subtitle => 'Îmbunătățește securitatea contului tău';
}

// Path: security.authentication_methods
class _TranslationsSecurityAuthenticationMethodsRo implements TranslationsSecurityAuthenticationMethodsEn {
	_TranslationsSecurityAuthenticationMethodsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Metode Autentificare';
	@override String get passkey => 'Cheie de Acces';
	@override String get google_authenticator => 'Google Authenticator';
	@override String get email => 'Email';
	@override String get phone => 'Telefon';
}

// Path: security.phone_authentication
class _TranslationsSecurityPhoneAuthenticationRo implements TranslationsSecurityPhoneAuthenticationEn {
	_TranslationsSecurityPhoneAuthenticationRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get add_phone_number => 'Adăugați număr de telefon';
	@override String get change_phone_number => 'Schimbați numărul de telefon';
	@override String get no_phone_number => 'Nu a fost adăugat niciun număr de telefon';
	@override String get phone_number_label => 'Număr de Telefon';
	@override String get phone_number_hint => 'Introduceți numărul de telefon';
	@override String get phone_required => 'Vă rugăm să introduceți numărul dvs. de telefon';
	@override String get phone_invalid => 'Vă rugăm să introduceți un număr de telefon valid';
	@override String get verify_update => 'Verificați și Actualizați';
}

// Path: security.advanced_security
class _TranslationsSecurityAdvancedSecurityRo implements TranslationsSecurityAdvancedSecurityEn {
	_TranslationsSecurityAdvancedSecurityRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Securitate Avansată';
	@override String get devices => 'Dispozitive';
	@override String get change_password => 'Schimbă Parola';
	@override String get app_lock => 'Blocare Aplicație';
	@override String get card_privacy_control => 'Control Confidențialitate Card';
	@override String get device => 'Dispozitiv';
	@override String get no_devices_found => 'Nu s-au găsit dispozitive';
	@override String get device_warning => 'Dacă detectați orice activitate neobișnuită, actualizați parola imediat pentru a asigura securitatea contului. După actualizare, veți fi deconectat de pe toate dispozitivele.';
	@override String get remove_device_confirm => 'Sigur doriți să eliminați acest dispozitiv? Această acțiune nu poate fi anulată.';
	@override String get remove_device => 'Elimină Dispozitiv';
	@override String get removing => 'Eliminare...';
	@override String get remove => 'Elimină';
	@override String get logout_from_all_devices => 'Deconectare de pe toate dispozitivele';
	@override String get app_lock_desc => 'Blocarea aplicației suportă deblocarea biometrică și parola gestuală. Vom folosi metoda de deblocare pe care o activați pentru a vă verifica permisiunile.';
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
class _TranslationsSecurityAccountManagementRo implements TranslationsSecurityAccountManagementEn {
	_TranslationsSecurityAccountManagementRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Management Cont';
	@override String get account_enabled => 'Cont Activat';
	@override String get delete_account => 'Șterge Cont';
}

// Path: cards.actions
class _TranslationsCardsActionsRo implements TranslationsCardsActionsEn {
	_TranslationsCardsActionsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get top_up => 'Reîncarcă';
	@override String get view => 'Vezi';
	@override String get settings => 'Setări';
	@override String get new_card => 'Card Nou';
}

// Path: cards.top_up
class _TranslationsCardsTopUpRo implements TranslationsCardsTopUpEn {
	_TranslationsCardsTopUpRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Reîncarcă';
	@override String get amount_label => 'Suma Reîncărcare';
	@override String get min_amount => 'Min. 10 USD';
	@override String get fees => 'Taxe';
	@override String get received_amount => 'Suma Primită';
	@override String get confirm => 'Confirmă';
	@override String get max => 'Max';
	@override String get success => 'Depunere Reușită';
	@override String get error_generic => 'Ceva a mers greșit';
}

// Path: cards.details
class _TranslationsCardsDetailsRo implements TranslationsCardsDetailsEn {
	_TranslationsCardsDetailsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Detalii Card';
	@override String get security_info_title => 'Informații de Securitate';
	@override String get security_info_desc => 'Aceste detalii sunt preluate în siguranță și sunt vizibile doar până când părăsiți acest ecran.';
	@override String get copy_number => 'Numărul Cardului';
	@override String get copy_expiry => 'Data Expirării';
	@override String get copy_cvv => 'Cod CVV';
	@override String copied_success({required Object label}) => '${label} copiat în clipboard';
}

// Path: cards.days
class _TranslationsCardsDaysRo implements TranslationsCardsDaysEn {
	_TranslationsCardsDaysRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get monday => 'Luni';
	@override String get tuesday => 'Marți';
	@override String get wednesday => 'Miercuri';
	@override String get thursday => 'Joi';
	@override String get friday => 'Vineri';
	@override String get saturday => 'Sâmbătă';
	@override String get sunday => 'Duminică';
}

// Path: cards.months
class _TranslationsCardsMonthsRo implements TranslationsCardsMonthsEn {
	_TranslationsCardsMonthsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get jan => 'Ian';
	@override String get feb => 'Feb';
	@override String get mar => 'Mar';
	@override String get apr => 'Apr';
	@override String get may => 'Mai';
	@override String get jun => 'Iun';
	@override String get jul => 'Iul';
	@override String get aug => 'Aug';
	@override String get sep => 'Sep';
	@override String get oct => 'Oct';
	@override String get nov => 'Nov';
	@override String get dec => 'Dec';
}

// Path: cards.transaction_status
class _TranslationsCardsTransactionStatusRo implements TranslationsCardsTransactionStatusEn {
	_TranslationsCardsTransactionStatusRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get authorization => 'Autorizare';
	@override String get completed => 'Finalizat';
	@override String get refunded => 'Rambursat';
	@override String get failed => 'Eșuat';
}

// Path: cards.card_pin
class _TranslationsCardsCardPinRo implements TranslationsCardsCardPinEn {
	_TranslationsCardsCardPinRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'PIN Card';
	@override String get error_loading => 'Eroare la încărcarea PIN';
	@override String get attention => 'Atenție';
	@override String get pin_required => 'PIN-ul este necesar pentru retragerile de la ATM sau tranzacțiile offline.';
	@override String get do_not_share => 'Pentru a-ți proteja securitatea cardului, nu-ți partaja PIN-ul cu alții.';
	@override String get change_limit => 'Codul PIN poate fi schimbat o singură dată la fiecare 6 luni.';
	@override String get change_pin => 'Schimbă PIN';
}

// Path: cards.transaction_detail
class _TranslationsCardsTransactionDetailRo implements TranslationsCardsTransactionDetailEn {
	_TranslationsCardsTransactionDetailRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Detalii Tranzacție';
	@override String get no_details => 'Nu sunt disponibile detalii despre tranzacție';
	@override String get retry => 'Încearcă din nou';
	@override String get session_expired => 'Sesiunea a expirat';
	@override String get payment_account => 'Cont de Plată';
	@override String get payment_method => 'Metodă de Plată';
	@override String get credit_account => 'Cont de Credit';
	@override String get transaction_events => 'Evenimente Tranzacție';
	@override String get date => 'Data';
	@override String get card_number => 'Număr Card';
	@override String get mcc => 'MCC';
	@override String get eating_place => 'Loc de Mâncare';
	@override String get type => 'Tip';
	@override String get channel => 'Canal';
	@override String get merchant_country => 'Țara Comerciantului';
	@override String get transaction_id => 'ID Tranzacție';
	@override String get principal => 'Principal';
	@override String get reversal => 'Anulare';
	@override String get refund => 'Rambursare';
}

// Path: cards.card_actions
class _TranslationsCardsCardActionsRo implements TranslationsCardsCardActionsEn {
	_TranslationsCardsCardActionsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get apply_physical => 'Aplică pentru Card Fizic';
	@override String get apply_physical_subtitle => 'Înregistrează-ți cardul fizic online\nSuportă retrageri ATM și\ntranzacții POS';
	@override String get apply_virtual => 'Aplică pentru Card Virtual';
	@override String get apply_virtual_subtitle => 'Aplică pentru card virtual online';
	@override String get bind_physical => 'Leagă Card Fizic';
	@override String get bind_physical_subtitle => 'Activează un card obținut de la un\nagent offline';
}

// Path: hub.categories
class _TranslationsHubCategoriesRo implements TranslationsHubCategoriesEn {
	_TranslationsHubCategoriesRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get popular => 'Popular';
	@override String get card => 'Card';
	@override String get transaction => 'Tranzacție';
	@override String get support => 'Suport';
}

// Path: hub.items
class _TranslationsHubItemsRo implements TranslationsHubItemsEn {
	_TranslationsHubItemsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get p2p => 'P2P';
	@override String get referral => 'Recomandare';
	@override String get gift => 'Cadou';
	@override String get vouchers => 'Vouchere';
	@override String get credit => 'Credit';
	@override String get withdraw => 'Retragere';
	@override String get apply => 'Aplică';
	@override String get priority => 'Prioritate';
	@override String get deposit => 'Depunere';
	@override String get earn => 'Câștigă';
	@override String get send => 'Trimite';
	@override String get receive => 'Primește';
	@override String get scan => 'Scanează';
	@override String get convert => 'Convertește';
	@override String get alert => 'Alertă';
	@override String get help => 'Ajutor';
	@override String get community => 'Comunitate';
	@override String get chat => 'Chat';
}

// Path: send.share_labels
class _TranslationsSendShareLabelsRo implements TranslationsSendShareLabelsEn {
	_TranslationsSendShareLabelsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get save => 'Salvează';
	@override String get x => 'X';
	@override String get telegram => 'Telegram';
	@override String get whatsapp => 'WhatsApp';
	@override String get more => 'Mai mult';
}

// Path: referral.rules
class _TranslationsReferralRulesRo implements TranslationsReferralRulesEn {
	_TranslationsReferralRulesRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get how_to_refer_title => 'Cum să recomanzi cu succes';
	@override String get how_to_refer_content => 'Prietenii tăi trebuie să folosească linkul tău unic de recomandare sau să introducă ID-ul tău de recomandare în timpul înregistrării pentru a stabili o recomandare de succes. Odată făcută recomandarea, nu poate fi schimbată. O relație de recomandare nu poate fi stabilită după ce utilizatorii sunt deja înregistrați.';
	@override String get how_to_earn_title => 'Cum să câștigi comision';
	@override String get how_to_earn_content => 'Recomandă un prieten și vei primi imediat comision când își activează cardul. Vei câștiga și comisioane continue din tranzacțiile lor, decontate după 30 de zile.\n\nÎn plus, oferim un program de recomandare de Nivel 2. Vei primi mai mult din comisionul pe care îl câștigă prietenul tău când recomandă pe alții, fără a le afecta câștigurile.';
	@override String get how_to_earn_more_title => 'Cum să câștigi mai multe comisioane';
	@override String get how_to_earn_more_content => 'Crește-ți nivelul de recompense pentru a câștiga mai mult comision.\n\nInvită prieteni să-și activeze cardurile și verifică-ți nivelul oricând pe pagina de Recomandare.';
	@override String get related_statement_title => 'Declarație aferentă';
	@override String get related_statement_content => 'Putem modifica termenii și condițiile programului de recomandare în orice moment, te rugăm să le verifici regulat. Dacă continui să recomanzi prieteni după ce am făcut modificări la termeni și condiții, aceasta va însemna că ai acceptat noii termeni.';
}

// Path: auth.sign_in.validators
class _TranslationsAuthSignInValidatorsRo implements TranslationsAuthSignInValidatorsEn {
	_TranslationsAuthSignInValidatorsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get email_required => 'Te rugăm să introduci emailul';
	@override String get email_invalid => 'Te rugăm să introduci un email valid';
	@override String get password_required => 'Te rugăm să introduci parola';
}

// Path: auth.sign_up.referal
class _TranslationsAuthSignUpReferalRo implements TranslationsAuthSignUpReferalEn {
	_TranslationsAuthSignUpReferalRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get do_you_have_a_referral_code => 'Ai un cod de recomandare?';
	@override String get enter_your_referral_code => 'Introdu codul tău de recomandare pentru a câștiga recompense';
	@override String get enter_referral_code => 'Introdu Codul de Recomandare ';
	@override String get kContinue => 'Continuă';
	@override String get congratulations => 'Felicitări!';
	@override String get you_have_earned => 'Ai câștigat';
}

// Path: auth.sign_up.validators
class _TranslationsAuthSignUpValidatorsRo implements TranslationsAuthSignUpValidatorsEn {
	_TranslationsAuthSignUpValidatorsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get password_length => 'Parola trebuie să aibă cel puțin 6 caractere';
	@override String get repeat_password_required => 'Te rugăm să repeți parola';
	@override String get password_mismatch => 'Parolele nu se potrivesc';
}

// Path: auth.biometric.types
class _TranslationsAuthBiometricTypesRo implements TranslationsAuthBiometricTypesEn {
	_TranslationsAuthBiometricTypesRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get face_id => 'Face ID';
	@override String get fingerprint => 'Amprentă';
	@override String get biometric => 'Biometric';
}

// Path: auth.reset_password.validators
class _TranslationsAuthResetPasswordValidatorsRo implements TranslationsAuthResetPasswordValidatorsEn {
	_TranslationsAuthResetPasswordValidatorsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get required => 'Te rugăm să introduci noua parolă';
	@override String get confirm_required => 'Te rugăm să confirmi parola';
	@override String get mismatch => 'Parolele nu se potrivesc';
}

// Path: auth.phone_login.validators
class _TranslationsAuthPhoneLoginValidatorsRo implements TranslationsAuthPhoneLoginValidatorsEn {
	_TranslationsAuthPhoneLoginValidatorsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get phone_required => 'Please enter your phone number';
	@override String get phone_invalid => 'Please enter a valid phone number';
}

// Path: dashboard.apply_card.virtual_card
class _TranslationsDashboardApplyCardVirtualCardRo implements TranslationsDashboardApplyCardVirtualCardEn {
	_TranslationsDashboardApplyCardVirtualCardRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Card Virtual';
	@override String get subtitle => 'Plătește contactless online sau în magazin';
}

// Path: dashboard.apply_card.physical_card
class _TranslationsDashboardApplyCardPhysicalCardRo implements TranslationsDashboardApplyCardPhysicalCardEn {
	_TranslationsDashboardApplyCardPhysicalCardRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Card Fizic';
	@override String get subtitle => 'Atinge & Plătește • Retragere ATM';
}

// Path: dashboard.apply_card.errors
class _TranslationsDashboardApplyCardErrorsRo implements TranslationsDashboardApplyCardErrorsEn {
	_TranslationsDashboardApplyCardErrorsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get virtual_limit => 'Poți avea doar până la 2 carduri virtuale.';
	@override String get physical_limit => 'Poți avea doar până la 3 carduri fizice.';
	@override String get kyc_required => 'Finalizează verificarea identității (KYC) pentru a aplica pentru un card.';
}

// Path: dashboard.deposit.select_currency
class _TranslationsDashboardDepositSelectCurrencyRo implements TranslationsDashboardDepositSelectCurrencyEn {
	_TranslationsDashboardDepositSelectCurrencyRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Selectați Moneda';
	@override late final _TranslationsDashboardDepositSelectCurrencyTabsRo tabs = _TranslationsDashboardDepositSelectCurrencyTabsRo._(_root);
	@override late final _TranslationsDashboardDepositSelectCurrencyLocalDescRo local_desc = _TranslationsDashboardDepositSelectCurrencyLocalDescRo._(_root);
}

// Path: dashboard.send.transfer_amount
class _TranslationsDashboardSendTransferAmountRo implements TranslationsDashboardSendTransferAmountEn {
	_TranslationsDashboardSendTransferAmountRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sumă Transfer';
	@override String get available => 'Sold Disponibil';
	@override String get add_note => 'Adaugă Notă';
	@override String get confirm => 'Confirmă';
}

// Path: dashboard.send.send_to_blonix_user
class _TranslationsDashboardSendSendToBlonixUserRo implements TranslationsDashboardSendSendToBlonixUserEn {
	_TranslationsDashboardSendSendToBlonixUserRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Trimite către Utilizator Blonix';
	@override String get subtitle => 'Transfer intern rapid, trimite via UID/Email/Telefon';
}

// Path: dashboard.send.payout
class _TranslationsDashboardSendPayoutRo implements TranslationsDashboardSendPayoutEn {
	_TranslationsDashboardSendPayoutRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Plată Fiat';
	@override String get subtitle => 'Trimite Cripto și primește fiat în contul tău bancar sau portofel electronic';
	@override String get amount_label => 'Sumă de Trimis';
	@override String get recipient_label => 'Destinatarul Primește';
	@override String get receive_with => 'Primește cu';
	@override String get select_recipient => 'Selectează/adaugă un destinatar';
	@override String get fee => 'Taxă';
	@override String get estimated_arrival => 'Sosire Estimată ';
	@override String get check_recipient => 'Selectează destinatar pentru verificare';
	@override String get error_amount => 'Te rugăm să introduci o sumă validă';
	@override String get available => 'Disponibil 0 USDT';
}

// Path: earn.withdraw.on_chain
class _TranslationsEarnWithdrawOnChainRo implements TranslationsEarnWithdrawOnChainEn {
	_TranslationsEarnWithdrawOnChainRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Retragere on-chain';
	@override String get subtitle => 'Transferă crypto către o adresă de portofel externă';
}

// Path: earn.withdraw.fiat
class _TranslationsEarnWithdrawFiatRo implements TranslationsEarnWithdrawFiatEn {
	_TranslationsEarnWithdrawFiatRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Plată Fiat';
	@override String get subtitle => 'Retrage Crypto și primește fiat în contul tău bancar';
}

// Path: verification.form.hint
class _TranslationsVerificationFormHintRo implements TranslationsVerificationFormHintEn {
	_TranslationsVerificationFormHintRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get first_name => 'Introdu Prenume';
	@override String get last_name => 'Introdu Nume';
	@override String get date => 'Selectează Data';
	@override String get nationality => 'Selectează Naționalitatea';
	@override String get id_type => 'Selectează Tip ID';
	@override String get id_number => 'Introdu Număr ID';
	@override String get address => 'Introdu Adresa';
	@override String get city => 'Introdu Orașul';
	@override String get country => 'Introdu Țara';
	@override String get post_code => 'Introdu Codul Poștal';
}

// Path: dashboard.deposit.select_currency.tabs
class _TranslationsDashboardDepositSelectCurrencyTabsRo implements TranslationsDashboardDepositSelectCurrencyTabsEn {
	_TranslationsDashboardDepositSelectCurrencyTabsRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get all => 'Toate';
	@override String get crypto => 'Cripto';
	@override String get local => 'Monedă Locală';
}

// Path: dashboard.deposit.select_currency.local_desc
class _TranslationsDashboardDepositSelectCurrencyLocalDescRo implements TranslationsDashboardDepositSelectCurrencyLocalDescEn {
	_TranslationsDashboardDepositSelectCurrencyLocalDescRo._(this._root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get sort_code => 'Cod Sortare și Număr Cont';
	@override String get iban => 'IBAN și Swift/BIC';
}

/// The flat map containing all translations for locale <ro>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsRo {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'welcome.title' => 'Bun venit la Blonix',
			'onboarding.page1.title' => 'Soluție de plată\ncrypto rapidă și ușoară.',
			'onboarding.page1.description' => 'Metode de cheltuieli și management financiar\nprin bănci digitale',
			'onboarding.page2.title' => 'Tranzacții sigure\nla îndemâna ta',
			'onboarding.page2.description' => 'Metode de cheltuieli și management financiar\nprin bănci digitale',
			'onboarding.page3.title' => 'Gestionează-ți portofoliul\ncrypto cu ușurință',
			'onboarding.page3.description' => 'Metode de cheltuieli și management financiar\nprin bănci digitale',
			'buttons.get_started' => 'Începe',
			'buttons.login' => 'Autentificare',
			'buttons.continue_action' => 'Continuă',
			'buttons.sign_up' => 'Înscrie-te',
			'buttons.register' => 'Înregistrare',
			'buttons.send' => 'Trimite',
			'buttons.deposit' => 'Depune',
			'buttons.scan' => 'Scanează',
			'buttons.earn' => 'Câștigă',
			'buttons.more' => 'Mai mult',
			'buttons.apply_now' => 'Aplică Acum',
			'buttons.go_referral' => 'Mergi la Recomandări',
			'buttons.cancel' => 'Anulează',
			'buttons.logout' => 'Deconectare',
			'buttons.withdraw' => 'Retrage',
			'auth.sign_in.title' => 'Autentifică-te în contul tău',
			'auth.sign_in.subtitle' => 'Introdu email-ul și parola pentru a te autentifica',
			'auth.sign_in.email_hint' => 'mailali@gmail.com',
			'auth.sign_in.email_label' => 'Email',
			'auth.sign_in.password_hint' => '***********',
			'auth.sign_in.password_label' => 'Parolă',
			'auth.sign_in.forgot_password' => 'Ai uitat parola?',
			'auth.sign_in.no_account' => 'Nu ai un cont? ',
			'auth.sign_in.or_login_with' => 'Sau autentifică-te cu',
			'auth.sign_in.google_title' => 'Google',
			'auth.sign_in.phone_title' => 'Număr de Telefon',
			'auth.sign_in.validators.email_required' => 'Te rugăm să introduci emailul',
			'auth.sign_in.validators.email_invalid' => 'Te rugăm să introduci un email valid',
			'auth.sign_in.validators.password_required' => 'Te rugăm să introduci parola',
			'auth.sign_up.title' => 'Înscrie-te',
			'auth.sign_up.subtitle' => 'Creează un cont pentru a continua!',
			'auth.sign_up.repeat_password_hint' => '***********',
			'auth.sign_up.repeat_password_label' => 'Repetă Parola',
			'auth.sign_up.already_account' => 'Ai deja un cont? ',
			'auth.sign_up.any_referral' => 'Vreo Recomandare? ',
			'auth.sign_up.apply_code' => 'Aplică Codul',
			'auth.sign_up.referal.do_you_have_a_referral_code' => 'Ai un cod de recomandare?',
			'auth.sign_up.referal.enter_your_referral_code' => 'Introdu codul tău de recomandare pentru a câștiga recompense',
			'auth.sign_up.referal.enter_referral_code' => 'Introdu Codul de Recomandare ',
			'auth.sign_up.referal.kContinue' => 'Continuă',
			'auth.sign_up.referal.congratulations' => 'Felicitări!',
			'auth.sign_up.referal.you_have_earned' => 'Ai câștigat',
			'auth.sign_up.or_sign_up_with' => 'Sau înscrie-te cu',
			'auth.sign_up.validators.password_length' => 'Parola trebuie să aibă cel puțin 6 caractere',
			'auth.sign_up.validators.repeat_password_required' => 'Te rugăm să repeți parola',
			'auth.sign_up.validators.password_mismatch' => 'Parolele nu se potrivesc',
			'auth.logout_dialog.title' => 'Deconectare',
			'auth.logout_dialog.content' => 'Ești sigur că vrei să te deconectezi?',
			'auth.biometric.title' => 'Deblochează Blonix',
			'auth.biometric.subtitle' => ({required Object biometricType}) => 'Folosește ${biometricType} pentru a accesa contul',
			'auth.biometric.types.face_id' => 'Face ID',
			'auth.biometric.types.fingerprint' => 'Amprentă',
			'auth.biometric.types.biometric' => 'Biometric',
			'auth.biometric.error_auth' => 'Autentificarea a eșuat. Te rugăm să încerci din nou.',
			'auth.biometric.error_generic' => 'A apărut o eroare. Te rugăm să încerci din nou.',
			'auth.biometric.try_again' => 'Încearcă din nou',
			'auth.forgot_password.title' => 'Parolă Uitată',
			'auth.forgot_password.subtitle' => 'Introdu email-ul pentru a primi un OTP pentru resetarea parolei',
			'auth.forgot_password.send_otp' => 'Trimite OTP',
			'auth.otp.title' => 'Verificare',
			'auth.otp.subtitle' => 'Ți-am trimis codul de verificare pe email',
			'auth.otp.validator' => 'Te rugăm să introduci un cod valid din 6 cifre',
			'auth.otp.error_missing_password' => 'Parola lipsește pentru înregistrare',
			'auth.reset_password.title' => 'Resetează Parola',
			'auth.reset_password.subtitle' => 'Introdu o nouă parolă și autentifică-te',
			'auth.reset_password.new_password_label' => 'Parolă Nouă',
			'auth.reset_password.confirm_password_label' => '*Confirmă Parola Nouă',
			'auth.reset_password.change_button' => 'Schimbă Parola',
			'auth.reset_password.validators.required' => 'Te rugăm să introduci noua parolă',
			'auth.reset_password.validators.confirm_required' => 'Te rugăm să confirmi parola',
			'auth.reset_password.validators.mismatch' => 'Parolele nu se potrivesc',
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
			'dashboard.title' => 'Panoul Meu',
			'dashboard.total_balance' => 'SOLD TOTAL',
			'dashboard.transaction_history' => 'Istoric Tranzacții',
			'dashboard.monthly' => 'Lunar',
			'dashboard.apply_card.apply_for' => 'Aplică pentru',
			'dashboard.apply_card.card_today' => 'Card Astăzi!',
			'dashboard.apply_card.subtitle' => 'Începe călătoria ta de cheltuieli crypto astăzi',
			'dashboard.apply_card.title' => 'Alege Card',
			'dashboard.apply_card.virtual_card.title' => 'Card Virtual',
			'dashboard.apply_card.virtual_card.subtitle' => 'Plătește contactless online sau în magazin',
			'dashboard.apply_card.physical_card.title' => 'Card Fizic',
			'dashboard.apply_card.physical_card.subtitle' => 'Atinge & Plătește • Retragere ATM',
			'dashboard.apply_card.apply_button' => 'Aplică Card • ',
			'dashboard.apply_card.price' => '10 USD',
			'dashboard.apply_card.errors.virtual_limit' => 'Poți avea doar până la 2 carduri virtuale.',
			'dashboard.apply_card.errors.physical_limit' => 'Poți avea doar până la 3 carduri fizice.',
			'dashboard.apply_card.errors.kyc_required' => 'Finalizează verificarea identității (KYC) pentru a aplica pentru un card.',
			'dashboard.physical_card.title' => 'Obține cardul fizic acum!',
			'dashboard.physical_card.subtitle' => 'Avem peste 20 de carduri din care să alegi. Selectează-ți cardul acum!',
			'dashboard.team_up.deal' => 'Ofertă de Echipă',
			'dashboard.team_up.title' => 'Faceți echipă pentru\n30% reducere',
			'dashboard.team_up.subtitle' => 'Alătură-te prietenilor tăi și bucurați-vă de reduceri împreună',
			'dashboard.deposit.title' => 'Depunere',
			'dashboard.deposit.amount_label' => 'Sumă Depunere',
			'dashboard.deposit.enter_amount' => 'Introdu Suma',
			'dashboard.deposit.min_max_limit' => '0.01 USD - 50000 USD',
			'dashboard.deposit.button' => 'Trimite Bani',
			'dashboard.deposit.get_code' => 'Obține Cod',
			'dashboard.deposit.code_subtitle' => 'Scanează codul QR pentru a depune',
			'dashboard.deposit.copy_address' => 'Copiază Adresa',
			'dashboard.deposit.save_image' => 'Salvează Imaginea',
			'dashboard.deposit.deposit_code_title' => 'Cod Depunere',
			'dashboard.deposit.enter_code_label' => 'Introduceți Codul de Depunere',
			'dashboard.deposit.code_hint' => 'cod',
			'dashboard.deposit.coming_soon' => 'În Curând',
			'dashboard.deposit.select_currency.title' => 'Selectați Moneda',
			'dashboard.deposit.select_currency.tabs.all' => 'Toate',
			'dashboard.deposit.select_currency.tabs.crypto' => 'Cripto',
			'dashboard.deposit.select_currency.tabs.local' => 'Monedă Locală',
			'dashboard.deposit.select_currency.local_desc.sort_code' => 'Cod Sortare și Număr Cont',
			'dashboard.deposit.select_currency.local_desc.iban' => 'IBAN și Swift/BIC',
			'dashboard.send.title' => 'Trimite către Utilizator Blonix',
			'dashboard.send.new_recipient' => 'Destinatar Nou',
			'dashboard.send.recent_recipient' => 'Destinatar Recent',
			'dashboard.send.no_data' => 'Fără Date',
			'dashboard.send.next' => 'Următorul',
			'dashboard.send.receive' => 'Primește',
			'dashboard.send.transfer_amount.title' => 'Sumă Transfer',
			'dashboard.send.transfer_amount.available' => 'Sold Disponibil',
			'dashboard.send.transfer_amount.add_note' => 'Adaugă Notă',
			'dashboard.send.transfer_amount.confirm' => 'Confirmă',
			'dashboard.send.recipient' => 'Destinatar',
			'dashboard.send.success_title' => 'Trimis cu succes',
			'dashboard.send.send_to_blonix_user.title' => 'Trimite către Utilizator Blonix',
			'dashboard.send.send_to_blonix_user.subtitle' => 'Transfer intern rapid, trimite via UID/Email/Telefon',
			'dashboard.send.payout.title' => 'Plată Fiat',
			'dashboard.send.payout.subtitle' => 'Trimite Cripto și primește fiat în contul tău bancar sau portofel electronic',
			'dashboard.send.payout.amount_label' => 'Sumă de Trimis',
			'dashboard.send.payout.recipient_label' => 'Destinatarul Primește',
			'dashboard.send.payout.receive_with' => 'Primește cu',
			'dashboard.send.payout.select_recipient' => 'Selectează/adaugă un destinatar',
			'dashboard.send.payout.fee' => 'Taxă',
			'dashboard.send.payout.estimated_arrival' => 'Sosire Estimată ',
			'dashboard.send.payout.check_recipient' => 'Selectează destinatar pentru verificare',
			'dashboard.send.payout.error_amount' => 'Te rugăm să introduci o sumă validă',
			'dashboard.send.payout.available' => 'Disponibil 0 USDT',
			'dashboard.send.add_recipient' => 'Adaugă Destinatar',
			'dashboard.send.recipient_name' => 'Nume Destinatar',
			'dashboard.send.enter_name' => 'Introduceți Numele',
			'dashboard.send.bank_name' => 'Nume Bancă',
			'dashboard.send.enter_bank_name' => 'Introduceți Numele Băncii',
			'dashboard.send.swift_code' => 'Cod SWIFT',
			'dashboard.send.enter_swift_code' => 'Introduceți Codul SWIFT',
			'dashboard.send.account_number' => 'Număr Cont',
			'dashboard.send.enter_account_number' => 'Introduceți Numărul Contului',
			'earn.withdraw.title' => 'Retrage',
			'earn.withdraw.enter_amount' => 'Introdu Suma',
			'earn.withdraw.select_network' => 'Selectează Rețeaua',
			'earn.withdraw.success_title' => 'Retragere Reușită',
			'earn.withdraw.success_subtitle' => 'Cererea ta de retragere a fost procesată cu succes.',
			'earn.withdraw.on_chain.title' => 'Retragere on-chain',
			'earn.withdraw.on_chain.subtitle' => 'Transferă crypto către o adresă de portofel externă',
			'earn.withdraw.fiat.title' => 'Plată Fiat',
			'earn.withdraw.fiat.subtitle' => 'Retrage Crypto și primește fiat în contul tău bancar',
			'profile.title' => 'Profil',
			'profile.loading' => 'Se încarcă...',
			'profile.referral.title' => 'Recomandare',
			'profile.referral.subtitle' => 'Recomandă & Câștigă până la 40% Comision.',
			'profile.security.header' => 'Setări de Securitate',
			'profile.security.title' => 'Securitate',
			'profile.security.status' => 'Mediu',
			'profile.security.app_lock_desc' => 'App Lock suportă deblocarea biometrică și parola gestuală. Vom folosi metoda de deblocare pe care o activați pentru a verifica permisiunile dvs.',
			'profile.payment.header' => 'Setări de Plată',
			'profile.payment.priority' => 'Prioritate Plată',
			'profile.payment.account_priority' => 'Prioritate Cont',
			'profile.payment.low_balance' => 'Alertă Sold Scăzut',
			'profile.general.header' => 'General',
			'profile.general.settings' => 'Setări',
			'profile.general.language' => 'Limbă',
			'profile.general.support' => 'Centru de Suport',
			'profile.general.community' => 'Comunitate',
			'profile.general.share' => 'Partajează',
			'profile.general.about' => 'Despre Noi',
			'profile.general.terms_and_conditions' => 'Termeni și Condiții',
			'profile.general.privacy_policy' => 'Politica de Confidențialitate',
			'profile.action.logout' => 'Deconectare',
			'profile.change_email' => 'Schimbă Email',
			'profile.new_email_address' => 'Adresă Email Nouă',
			'profile.enter_new_email' => 'Introdu email nou',
			'profile.otp_code' => 'Cod OTP',
			'profile.send_otp' => 'Trimite OTP',
			'profile.verify_update' => 'Verifică și Actualizează',
			'profile.uid' => 'UID',
			'profile.set_nickname' => 'Setează Pseudonim',
			'profile.enter_nickname' => 'Introdu pseudonim',
			'profile.identity_verification' => 'Verificare Identitate',
			'profile.account_verification' => 'Verificare Cont',
			'profile.save' => 'Salvează',
			'profile.delete_account' => 'Șterge Cont',
			'profile.profile' => 'Profil',
			'profile.no_nickname' => 'Fără Pseudonim',
			'profile.uid_label' => 'UID :',
			'profile.uid_copied' => 'UID copiat în clipboard',
			'verification.title' => 'Verificare Cont',
			'verification.intro.title' => 'Pregătește-te pentru ID,\nScanare Facială, Verificare\nDocumente',
			'verification.intro.id_scan_title' => 'Scanare ID',
			'verification.intro.id_scan_desc' => 'Te rugăm să capturezi o imagine clară și completă',
			'verification.intro.face_scan_title' => 'Scanare Facială',
			'verification.intro.face_scan_desc' => 'Asigură-te că selfie-ul tău se potrivește clar cu poza din ID',
			'verification.intro.button' => 'Începe Verificarea',
			'verification.form.title' => 'Scanează ID',
			'verification.form.subtitle' => 'Te rugăm să introduci următoarele detalii',
			'verification.form.first_name' => 'Prenume',
			'verification.form.last_name' => 'Nume',
			'verification.form.dob' => 'Data Nașterii',
			'verification.form.nationality' => 'Naționalitate',
			'verification.form.id_type' => 'Tip ID',
			'verification.form.id_number' => 'Număr ID',
			'verification.form.address' => 'Adresă',
			'verification.form.city' => 'Oraș',
			'verification.form.country' => 'Țară',
			'verification.form.post_code' => 'Cod Poștal',
			'verification.form.hint.first_name' => 'Introdu Prenume',
			'verification.form.hint.last_name' => 'Introdu Nume',
			'verification.form.hint.date' => 'Selectează Data',
			'verification.form.hint.nationality' => 'Selectează Naționalitatea',
			'verification.form.hint.id_type' => 'Selectează Tip ID',
			'verification.form.hint.id_number' => 'Introdu Număr ID',
			'verification.form.hint.address' => 'Introdu Adresa',
			'verification.form.hint.city' => 'Introdu Orașul',
			'verification.form.hint.country' => 'Introdu Țara',
			'verification.form.hint.post_code' => 'Introdu Codul Poștal',
			'verification.form.button' => 'Continuă',
			'verification.scan.title_id' => 'Scanează ID',
			'verification.scan.desc_id' => 'Te rugăm să capturezi o imagine clară și completă',
			'verification.scan.title_face' => 'Scanare Facială',
			'verification.scan.desc_face' => 'Asigură-te că selfie-ul tău se potrivește clar cu poza din ID',
			'verification.scan.step_front' => 'Partea din Față',
			'verification.scan.step_back' => 'Partea din Spate',
			'verification.scan.upload_hint' => 'Încarcă o poză clară a feței ID-ului tău',
			'verification.scan.confirm' => 'Dorești să continui cu imaginea?',
			'verification.scan.capture_image' => 'Capturează Imagine',
			'verification.scan.capture_face' => 'Capturează Față',
			'verification.scan.take_again' => 'Fă din Nou',
			'verification.scan.continue_action' => 'Continuă',
			'verification.scan.upload_id_back' => 'Vă rugăm să încărcați imaginea din spatele actului de identitate',
			'verification.scan.upload_id_front' => 'Vă rugăm să încărcați imaginea din fața actului de identitate',
			'verification.steps.follow_steps' => 'Urmează pașii pentru a-ți verifica contul',
			'verification.steps.personal_information' => 'Informații personale',
			'verification.steps.kContinue' => 'Continuă',
			'verification.steps.start_over' => 'Începe din nou',
			'verification.steps.go_to_home' => 'Mergi la Acasă',
			'verification.steps.liveness_check' => 'Verificare Viață',
			'verification.steps.follow_instructions' => 'Te rugăm să urmezi instrucțiunile de pe ecran.',
			'verification.steps.camera' => 'Cameră',
			'verification.steps.gallery' => 'Galerie',
			'verification.steps.coming_soon' => 'În curând',
			'verification.steps.step_coming_soon' => 'Pasul {currentStep} În curând',
			'verification.steps.verified' => 'Verificat',
			'verification.steps.in_progress' => 'În Proces',
			'verification.steps.rejected' => 'Respins',
			'verification.steps.verified_success' => 'Identitatea ta a fost verificată cu succes.',
			'verification.steps.verification_under_process' => 'Verificarea este în proces, te vom notifica în curând',
			'verification.steps.verification_rejected' => 'Verificarea ta a fost respinsă. Te rugăm să contactezi suportul pentru asistență.',
			'verification.steps.facial_recognition' => 'Recunoaștere Facială',
			'verification.steps.continue_action' => 'Continuă',
			'verification.steps.kyc_submitted_successfully' => 'KYC trimis cu succes',
			'card_detail.expiry_date' => 'Data Expirării',
			'card_detail.card_holder' => 'Titular Card',
			'card_detail.cvv_code' => 'Cod CVV',
			'card_detail.virtual_card' => 'Card Virtual',
			'card_detail.physical_card' => 'Card Fizic',
			'card_settings.title' => 'Setări',
			'card_settings.virtual_card' => 'Card Virtual',
			'card_settings.physical_card' => 'Card Fizic',
			'card_settings.card_number_cvv' => 'Număr Card și CVV',
			'card_settings.pin_atm' => 'PIN / Parolă Retragere ATM',
			'card_settings.freeze_card' => 'Îngheață Card',
			'card_settings.limit' => 'Limită',
			'card_settings.change_card_name' => 'Schimbă Nume Card',
			'card_settings.close_card' => 'Închide Card',
			'limits.title' => 'Limite',
			'limits.non_atm' => 'Tranzacții Non-ATM',
			'limits.per_transaction' => 'Limită pe Tranzacție',
			'limits.daily' => 'Limită Zilnică',
			'limits.monthly' => 'Limită Lunară',
			'limits.yearly_limit' => 'Limită Anuală',
			'limits.failed_to_load' => 'Eșec la încărcarea limitelor',
			'close_card.title' => 'Închide Cardul Tău',
			'close_card.attention' => 'Atenție:',
			'close_card.point_1' => '1. Operațiunea de închidere a cardului este ireversibilă',
			'close_card.point_2' => '2. Se va percepe o taxă de procesare de 2 USD pentru închiderea cardului',
			'close_card.point_3' => '3. Te rugăm să reții că înainte de a închide cardul, soldul cardului trebuie menținut la 2 USD pentru a plăti taxa, altfel închiderea cardului va eșua',
			'close_card.confirm' => 'Confirmă',
			'close_card.closed_successfully' => 'Cardul a fost închis cu succes',
			'change_card_name.title' => 'Schimbă Nume Card',
			'change_card_name.description' => 'Poți edita numele acestui card, te rugăm să introduci mai jos',
			'change_card_name.label' => 'Nume Card',
			'change_card_name.confirm' => 'Confirmă',
			'change_card_name.cancel' => 'Anulează',
			'bind_card.title' => 'Leagă Cardul Tău',
			'bind_card.activation_code' => 'Cod Activare',
			'bind_card.activation_code_hint' => 'Te rugăm să Introduci',
			'bind_card.last_four_digits' => 'Ultimele patru cifre ale cardului',
			'bind_card.last_four_digits_hint' => 'Te rugăm să Introduci',
			'bind_card.attention' => 'Atenție',
			'bind_card.points.p1' => '1. După legarea cardului, acesta va fi activat automat. Te rugăm să încarci înainte de utilizare pentru a evita eșecul tranzacției din cauza soldului insuficient și declanșarea controlului riscului.',
			'bind_card.points.p2' => '2. Te rugăm să confirmi că informațiile sunt corecte. După adăugarea cu succes a cardului, informațiile tale de verificare vor fi legate de acest card.',
			'bind_card.points.p3' => '3. Codul de activare este pe ambalaj. Te rugăm să nu arunci ambalajul înainte de activare!',
			'bind_card.next' => 'Următorul',
			'bind_card.confirm_title' => 'Confirmă Legarea Cardului',
			'bind_card.card_details' => 'Detalii Card',
			'bind_card.card_number' => 'Număr Card',
			'bind_card.contact_info' => 'Informații de Contact',
			'bind_card.verify_info' => 'Te rugăm să verifici că toate informațiile sunt corecte. După legarea cu succes a cardului, informațiile tale vor fi legate de acest card.',
			'bind_card.bind_btn' => 'Leagă Cardul',
			'bind_card.bound_success' => 'Cardul a fost legat și activat cu succes!',
			'bind_card.failed_card_id' => 'Eșec la recuperarea ID-ului cardului',
			'bind_card.dont_go_back' => 'Te rugăm să nu te întorci până când procesul cardului se termină',
			'bind_card.exact_4_digits' => 'Trebuie să fie exact 4 cifre',
			'bind_card.billing_req' => 'Adresa de facturare este obligatorie',
			'security.title' => 'Securitate',
			'security.security_level.title' => 'Nivel Securitate',
			'security.security_level.subtitle' => 'Îmbunătățește securitatea contului tău',
			'security.authentication_methods.title' => 'Metode Autentificare',
			'security.authentication_methods.passkey' => 'Cheie de Acces',
			'security.authentication_methods.google_authenticator' => 'Google Authenticator',
			'security.authentication_methods.email' => 'Email',
			'security.authentication_methods.phone' => 'Telefon',
			'security.phone_authentication.add_phone_number' => 'Adăugați număr de telefon',
			'security.phone_authentication.change_phone_number' => 'Schimbați numărul de telefon',
			'security.phone_authentication.no_phone_number' => 'Nu a fost adăugat niciun număr de telefon',
			'security.phone_authentication.phone_number_label' => 'Număr de Telefon',
			'security.phone_authentication.phone_number_hint' => 'Introduceți numărul de telefon',
			'security.phone_authentication.phone_required' => 'Vă rugăm să introduceți numărul dvs. de telefon',
			'security.phone_authentication.phone_invalid' => 'Vă rugăm să introduceți un număr de telefon valid',
			'security.phone_authentication.verify_update' => 'Verificați și Actualizați',
			'security.advanced_security.title' => 'Securitate Avansată',
			'security.advanced_security.devices' => 'Dispozitive',
			'security.advanced_security.change_password' => 'Schimbă Parola',
			'security.advanced_security.app_lock' => 'Blocare Aplicație',
			'security.advanced_security.card_privacy_control' => 'Control Confidențialitate Card',
			'security.advanced_security.device' => 'Dispozitiv',
			'security.advanced_security.no_devices_found' => 'Nu s-au găsit dispozitive',
			'security.advanced_security.device_warning' => 'Dacă detectați orice activitate neobișnuită, actualizați parola imediat pentru a asigura securitatea contului. După actualizare, veți fi deconectat de pe toate dispozitivele.',
			'security.advanced_security.remove_device_confirm' => 'Sigur doriți să eliminați acest dispozitiv? Această acțiune nu poate fi anulată.',
			'security.advanced_security.remove_device' => 'Elimină Dispozitiv',
			'security.advanced_security.removing' => 'Eliminare...',
			'security.advanced_security.remove' => 'Elimină',
			'security.advanced_security.logout_from_all_devices' => 'Deconectare de pe toate dispozitivele',
			'security.advanced_security.app_lock_desc' => 'Blocarea aplicației suportă deblocarea biometrică și parola gestuală. Vom folosi metoda de deblocare pe care o activați pentru a vă verifica permisiunile.',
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
			'security.account_management.title' => 'Management Cont',
			'security.account_management.account_enabled' => 'Cont Activat',
			'security.account_management.delete_account' => 'Șterge Cont',
			'create_passkey.title' => 'Creează Cheie de Acces',
			'create_passkey.no_password_title' => 'Nu este necesară parolă sau cod de verificare',
			'create_passkey.no_password_subtitle' => 'Accesează-ți contul doar cu recunoașterea facială sau amprenta.',
			'create_passkey.more_secure_title' => 'Mai sigur decât o parolă',
			'create_passkey.more_secure_subtitle' => 'Asigură securitatea activelor pe baza dispozitivului tău',
			'create_passkey.cross_device_title' => 'Utilizare pe mai multe dispozitive',
			'create_passkey.cross_device_subtitle' => 'Folosește aceeași cheie de acces pe dispozitivele tale sincronizate.',
			'create_passkey.add_new_passkey' => 'Adaugă Cheie de Acces Nouă',
			'cards.title' => 'Carduri',
			'cards.virtual_card' => 'Card Virtual',
			'cards.physical_card' => 'Card Fizic',
			'cards.card_balance' => 'SOLD CARD',
			'cards.no_transactions' => 'Nu există tranzacții încă',
			'cards.load_more' => 'Încarcă Mai Mult',
			'cards.transaction_history' => 'Istoric Tranzacții',
			'cards.yearly' => 'Anual',
			'cards.actions.top_up' => 'Reîncarcă',
			'cards.actions.view' => 'Vezi',
			'cards.actions.settings' => 'Setări',
			'cards.actions.new_card' => 'Card Nou',
			'cards.top_up.title' => 'Reîncarcă',
			'cards.top_up.amount_label' => 'Suma Reîncărcare',
			'cards.top_up.min_amount' => 'Min. 10 USD',
			'cards.top_up.fees' => 'Taxe',
			'cards.top_up.received_amount' => 'Suma Primită',
			'cards.top_up.confirm' => 'Confirmă',
			'cards.top_up.max' => 'Max',
			'cards.top_up.success' => 'Depunere Reușită',
			'cards.top_up.error_generic' => 'Ceva a mers greșit',
			'cards.details.title' => 'Detalii Card',
			'cards.details.security_info_title' => 'Informații de Securitate',
			'cards.details.security_info_desc' => 'Aceste detalii sunt preluate în siguranță și sunt vizibile doar până când părăsiți acest ecran.',
			'cards.details.copy_number' => 'Numărul Cardului',
			'cards.details.copy_expiry' => 'Data Expirării',
			'cards.details.copy_cvv' => 'Cod CVV',
			'cards.details.copied_success' => ({required Object label}) => '${label} copiat în clipboard',
			'cards.days.monday' => 'Luni',
			'cards.days.tuesday' => 'Marți',
			'cards.days.wednesday' => 'Miercuri',
			'cards.days.thursday' => 'Joi',
			'cards.days.friday' => 'Vineri',
			'cards.days.saturday' => 'Sâmbătă',
			'cards.days.sunday' => 'Duminică',
			'cards.months.jan' => 'Ian',
			'cards.months.feb' => 'Feb',
			'cards.months.mar' => 'Mar',
			'cards.months.apr' => 'Apr',
			'cards.months.may' => 'Mai',
			'cards.months.jun' => 'Iun',
			'cards.months.jul' => 'Iul',
			'cards.months.aug' => 'Aug',
			'cards.months.sep' => 'Sep',
			'cards.months.oct' => 'Oct',
			'cards.months.nov' => 'Nov',
			'cards.months.dec' => 'Dec',
			'cards.transaction_status.authorization' => 'Autorizare',
			'cards.transaction_status.completed' => 'Finalizat',
			'cards.transaction_status.refunded' => 'Rambursat',
			'cards.transaction_status.failed' => 'Eșuat',
			'cards.card_pin.title' => 'PIN Card',
			'cards.card_pin.error_loading' => 'Eroare la încărcarea PIN',
			'cards.card_pin.attention' => 'Atenție',
			'cards.card_pin.pin_required' => 'PIN-ul este necesar pentru retragerile de la ATM sau tranzacțiile offline.',
			'cards.card_pin.do_not_share' => 'Pentru a-ți proteja securitatea cardului, nu-ți partaja PIN-ul cu alții.',
			'cards.card_pin.change_limit' => 'Codul PIN poate fi schimbat o singură dată la fiecare 6 luni.',
			'cards.card_pin.change_pin' => 'Schimbă PIN',
			'cards.transaction_detail.title' => 'Detalii Tranzacție',
			'cards.transaction_detail.no_details' => 'Nu sunt disponibile detalii despre tranzacție',
			'cards.transaction_detail.retry' => 'Încearcă din nou',
			'cards.transaction_detail.session_expired' => 'Sesiunea a expirat',
			'cards.transaction_detail.payment_account' => 'Cont de Plată',
			'cards.transaction_detail.payment_method' => 'Metodă de Plată',
			'cards.transaction_detail.credit_account' => 'Cont de Credit',
			'cards.transaction_detail.transaction_events' => 'Evenimente Tranzacție',
			'cards.transaction_detail.date' => 'Data',
			'cards.transaction_detail.card_number' => 'Număr Card',
			'cards.transaction_detail.mcc' => 'MCC',
			'cards.transaction_detail.eating_place' => 'Loc de Mâncare',
			'cards.transaction_detail.type' => 'Tip',
			'cards.transaction_detail.channel' => 'Canal',
			'cards.transaction_detail.merchant_country' => 'Țara Comerciantului',
			'cards.transaction_detail.transaction_id' => 'ID Tranzacție',
			'cards.transaction_detail.principal' => 'Principal',
			'cards.transaction_detail.reversal' => 'Anulare',
			'cards.transaction_detail.refund' => 'Rambursare',
			'cards.card_actions.apply_physical' => 'Aplică pentru Card Fizic',
			'cards.card_actions.apply_physical_subtitle' => 'Înregistrează-ți cardul fizic online\nSuportă retrageri ATM și\ntranzacții POS',
			'cards.card_actions.apply_virtual' => 'Aplică pentru Card Virtual',
			'cards.card_actions.apply_virtual_subtitle' => 'Aplică pentru card virtual online',
			'cards.card_actions.bind_physical' => 'Leagă Card Fizic',
			'cards.card_actions.bind_physical_subtitle' => 'Activează un card obținut de la un\nagent offline',
			'bottom_nav.home' => 'Acasă',
			'bottom_nav.card' => 'Card',
			'bottom_nav.benefits' => 'Beneficii',
			'bottom_nav.hub' => 'Centru',
			'hub.categories.popular' => 'Popular',
			'hub.categories.card' => 'Card',
			'hub.categories.transaction' => 'Tranzacție',
			'hub.categories.support' => 'Suport',
			'hub.items.p2p' => 'P2P',
			'hub.items.referral' => 'Recomandare',
			'hub.items.gift' => 'Cadou',
			'hub.items.vouchers' => 'Vouchere',
			'hub.items.credit' => 'Credit',
			'hub.items.withdraw' => 'Retragere',
			'hub.items.apply' => 'Aplică',
			'hub.items.priority' => 'Prioritate',
			'hub.items.deposit' => 'Depunere',
			'hub.items.earn' => 'Câștigă',
			'hub.items.send' => 'Trimite',
			'hub.items.receive' => 'Primește',
			'hub.items.scan' => 'Scanează',
			'hub.items.convert' => 'Convertește',
			'hub.items.alert' => 'Alertă',
			'hub.items.help' => 'Ajutor',
			'hub.items.community' => 'Comunitate',
			'hub.items.chat' => 'Chat',
			'hub.coming_soon' => 'În curând',
			'hub.got_it' => 'Am înțeles',
			'hub.working_hard' => 'Lucrăm din greu pentru a vă aduce această funcție în curând. Rămâneți la curent cu actualizările!',
			_ => null,
		} ?? switch (path) {
			'success_screen.payment_to' => 'Plată către',
			'success_screen.amount' => 'Sumă',
			'success_screen.transition_info' => 'Informații Tranziție',
			'success_screen.view_details' => 'Vezi detaliile tranziției tale',
			'success_screen.back_home' => 'Înapoi Acasă',
			'benefits.title' => 'Beneficii',
			'benefits.send_amount' => 'Sumă de Trimis',
			'benefits.share_qr' => 'Partajează Codul QR',
			'benefits.hot_picks' => 'Alegeri Populare',
			'benefits.refer_earn' => 'Recomandă\n& Câștigă',
			'benefits.commission' => 'Până la 40%\nComision!',
			'benefits.total_earned' => 'Total Câștigat (USDT)',
			'benefits.friends_referred' => 'Prieteni Recomandați',
			'benefits.exclusive_offers' => 'Oferte Exclusiviste',
			'benefits.limited_sale' => 'Vânzare Limitată \n30% reducere',
			'benefits.lets_invite' => 'Să Invităm',
			'benefits.referral_challenge' => 'Provocare\nRecomandări',
			'benefits.limited_offer' => 'Ofertă Limitată',
			'benefits.use_p2p' => 'Folosește P2P',
			'benefits.get_free' => 'Obține Gratuit',
			'benefits.card' => 'Card',
			'benefits.p2p_desc' => 'Ofertă pentru timp limitat pentru a obține\nCardul nostru Blonix GRATUIT!',
			'benefits.last_period' => 'Ultima Perioadă: 25 - 12 - 2025',
			'apply_card.title' => 'Comandă Aplicare Card',
			'apply_card.in_progress' => 'În Proces',
			'apply_card.in_progress_desc' => 'Aplicația ta este în proces, vei primi o actualizare în curând',
			'apply_card.back_home' => 'Înapoi Acasă',
			'apply_card.success' => 'Aplicație Reușită',
			'apply_card.success_desc' => 'Aplicația ta este completată cu succes,\npoți începe să folosești Cardul BLONIX',
			'apply_card.view_card' => 'Vezi Cardul',
			'apply_card.billing_address' => 'Adresă de Facturare',
			'apply_card.postal_address' => 'Adresă Postală',
			'apply_card.country_region' => 'Țară sau Regiune',
			'apply_card.search' => 'Caută',
			'apply_card.start_typing' => 'Începe să scrii pentru a căuta',
			'apply_card.title_label' => 'Titlu',
			'apply_card.first_name' => 'Prenume',
			'apply_card.last_name' => 'Nume',
			'apply_card.city' => 'Oraș (Engleză)',
			'apply_card.province' => 'Provincie/Județ',
			'apply_card.email' => 'Email',
			'apply_card.required' => 'Obligatoriu',
			'apply_card.invalid_email' => 'Email invalid',
			'apply_card.address_label' => 'Adresă (Engleză)',
			'apply_card.postal_code' => 'Cod Poștal',
			'apply_card.phone_number' => 'Număr de Telefon',
			'apply_card.continue_btn' => 'Continuă',
			'apply_card.pay' => 'Plătește',
			'apply_card.type' => 'Tip',
			'apply_card.virtual_card' => 'Card Virtual',
			'apply_card.physical_card' => 'Card Fizic',
			'apply_card.subtotal' => 'Subtotal',
			'apply_card.promo_code' => 'Cod Promoțional',
			'apply_card.enter_promo' => 'Introdu codul promoțional',
			'apply_card.discount' => 'Reducere',
			'apply_card.total' => 'Total',
			'apply_card.add_billing_err' => 'Te rugăm să adaugi adresa de facturare',
			'apply_card.add_postal_err' => 'Te rugăm să adaugi adresa poștală',
			'apply_card.success_msg' => 'Aplicarea cardului a fost trimisă cu succes',
			'apply_card.add_billing_address' => 'Te rugăm să adaugi adresa de facturare',
			'apply_card.add_postal_address' => 'Te rugăm să adaugi adresa poștală',
			'apply_card.auth_token_missing' => 'Token de autentificare lipsă',
			'apply_card.user_email_missing' => 'Emailul utilizatorului lipsește. Te rugăm să actualizezi profilul sau să introduci în adresa de facturare.',
			'apply_card.something_went_wrong' => 'Ceva a mers greșit',
			'common.retry' => 'Încearcă din nou',
			'common.unknown' => 'Necunoscut',
			'common.copied_to_clipboard' => 'Copiat în clipboard',
			'common.error' => 'Eroare',
			'common.ok' => 'OK',
			'common.gallery' => 'Galerie',
			'common.camera' => 'Cameră',
			'common.share' => 'Distribuie',
			'common.save' => 'Salvează',
			'common.more' => 'Mai mult',
			'common.failed_to_pick_image' => 'Eșec la selectarea imaginii',
			'common.email_not_found' => 'E-mail negăsit',
			'common.email_session_lost' => 'Sesiunea de e-mail pierdută',
			'common.please_enter_email' => 'Vă rugăm să introduceți e-mailul dvs.',
			'common.error_prefix' => 'Eroare',
			'common.image_saved_to_gallery' => 'Imagine salvată în galerie',
			'common.failed_to_save_image' => 'Eșec la salvarea imaginii',
			'common.passwords_do_not_match' => 'Parolele nu se potrivesc',
			'common.session_expired' => 'Sesiunea a expirat',
			'common.nickname_cannot_be_empty' => 'Pseudonimul nu poate fi gol',
			'common.approved' => 'Aprobat',
			'common.new_password_length' => 'Noua parolă trebuie să aibă cel puțin 6 caractere',
			'deposit.deposit_usd' => 'Depune USD',
			'deposit.select_method' => 'Selectează o Metodă',
			'deposit.deposited_note' => 'USD depus nu este disponibil pentru retragere',
			'deposit.on_chain_deposit' => 'Depunere On-Chain',
			'deposit.binance_pay' => 'Binance Pay',
			'deposit.network' => 'Rețea',
			'deposit.share' => 'Partajează',
			'deposit.select_network' => 'Selectează Rețeaua',
			'deposit.fee' => 'Taxă',
			'deposit.est_arrival' => 'Sosire estimată',
			'deposit.address' => 'Adresă',
			'deposit.address_copied' => 'Adresa copiată în clipboard',
			'deposit.minimum_deposit' => 'Depozit Minim',
			'deposit.contract_address' => 'Adresă Contract',
			'deposit.send_only_network' => 'Trimite doar active {network} la această adresă. Trimiterea altor active poate rezulta în pierdere permanentă.',
			'send.scan_qr_code' => 'Scanează Codul QR',
			'send.scan_qr_to_transfer' => 'Scanează codul QR pentru a transfera',
			'send.receive' => 'Primește',
			'send.gallery' => 'Galerie',
			'send.select_country' => 'Selectează Țara',
			'send.bank_account' => 'Cont Bancar',
			'send.country_region' => 'Țară/Regiune',
			'send.next' => 'Următorul',
			'send.set_amount' => 'Setează Suma',
			'send.continue_action' => 'Continuă',
			'send.share_qr_code' => 'Partajează Codul QR',
			'send.scan_to_pay' => 'Scanează cu aplicația Blonix pentru a plăti',
			'send.receive_crypto_wallet' => 'Primește cripto de la utilizatorii Blonix în portofelul tău',
			'send.receive_crypto_pay' => 'Primește cripto din aplicația Blonix pentru a plăti',
			'send.edit_amount' => 'Editează Suma',
			'send.add_recipient' => 'Adaugă Destinatar',
			'send.recipient_name' => 'Nume Destinatar',
			'send.enter_name' => 'Introduceți Numele',
			'send.bank_name' => 'Nume Bancă',
			'send.enter_bank_name' => 'Introduceți Numele Băncii',
			'send.swift_code' => 'Cod SWIFT',
			'send.enter_swift_code' => 'Introduceți Codul SWIFT',
			'send.account_number' => 'Număr Cont',
			'send.enter_account_number' => 'Introduceți Numărul Contului',
			'send.share_labels.save' => 'Salvează',
			'send.share_labels.x' => 'X',
			'send.share_labels.telegram' => 'Telegram',
			'send.share_labels.whatsapp' => 'WhatsApp',
			'send.share_labels.more' => 'Mai mult',
			'send.qr_default_title' => 'BLONIX',
			'send.qr_default_subtitle' => 'Salvează',
			'send.payment_qr_code_subject' => 'Cod QR de plată BLONIX',
			'send.pay_me_via_blonix' => 'Plătește-mi {amount} {tokenSymbol} prin BLONIX',
			'referral.invite_friends' => 'Invită Prieteni',
			'referral.invite_now' => 'Invită Acum',
			'referral.how_to_refer' => 'Cum să Recomanzi',
			'referral.refer_earn_up_to' => 'Recomandă și Câștigă Până la \n',
			'referral.commission_label' => 'Comision',
			'referral.share_referral_link' => 'Partajează link-ul tău de recomandare și începe să câștigi recompense USDT',
			'referral.claim' => 'Revendică',
			'referral.ready_to_claim' => 'Gata de Revendicat',
			'referral.referral_code' => 'Cod de Recomandare',
			'referral.referral_link' => 'Link de Recomandare',
			'referral.referral_rules' => 'Reguli de Recomandare',
			'referral.rules.how_to_refer_title' => 'Cum să recomanzi cu succes',
			'referral.rules.how_to_refer_content' => 'Prietenii tăi trebuie să folosească linkul tău unic de recomandare sau să introducă ID-ul tău de recomandare în timpul înregistrării pentru a stabili o recomandare de succes. Odată făcută recomandarea, nu poate fi schimbată. O relație de recomandare nu poate fi stabilită după ce utilizatorii sunt deja înregistrați.',
			'referral.rules.how_to_earn_title' => 'Cum să câștigi comision',
			'referral.rules.how_to_earn_content' => 'Recomandă un prieten și vei primi imediat comision când își activează cardul. Vei câștiga și comisioane continue din tranzacțiile lor, decontate după 30 de zile.\n\nÎn plus, oferim un program de recomandare de Nivel 2. Vei primi mai mult din comisionul pe care îl câștigă prietenul tău când recomandă pe alții, fără a le afecta câștigurile.',
			'referral.rules.how_to_earn_more_title' => 'Cum să câștigi mai multe comisioane',
			'referral.rules.how_to_earn_more_content' => 'Crește-ți nivelul de recompense pentru a câștiga mai mult comision.\n\nInvită prieteni să-și activeze cardurile și verifică-ți nivelul oricând pe pagina de Recomandare.',
			'referral.rules.related_statement_title' => 'Declarație aferentă',
			'referral.rules.related_statement_content' => 'Putem modifica termenii și condițiile programului de recomandare în orice moment, te rugăm să le verifici regulat. Dacă continui să recomanzi prieteni după ce am făcut modificări la termeni și condiții, aceasta va însemna că ai acceptat noii termeni.',
			_ => null,
		};
	}
}
