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
class TranslationsTr with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsTr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.tr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <tr>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsTr _root = this; // ignore: unused_field

	@override 
	TranslationsTr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTr(meta: meta ?? this.$meta);

	// Translations
	@override late final _TranslationsWelcomeTr welcome = _TranslationsWelcomeTr._(_root);
	@override late final _TranslationsOnboardingTr onboarding = _TranslationsOnboardingTr._(_root);
	@override late final _TranslationsButtonsTr buttons = _TranslationsButtonsTr._(_root);
	@override late final _TranslationsAuthTr auth = _TranslationsAuthTr._(_root);
	@override late final _TranslationsDashboardTr dashboard = _TranslationsDashboardTr._(_root);
	@override late final _TranslationsEarnTr earn = _TranslationsEarnTr._(_root);
	@override late final _TranslationsProfileTr profile = _TranslationsProfileTr._(_root);
	@override late final _TranslationsVerificationTr verification = _TranslationsVerificationTr._(_root);
	@override late final _TranslationsCardDetailTr card_detail = _TranslationsCardDetailTr._(_root);
	@override late final _TranslationsCardSettingsTr card_settings = _TranslationsCardSettingsTr._(_root);
	@override late final _TranslationsLimitsTr limits = _TranslationsLimitsTr._(_root);
	@override late final _TranslationsCloseCardTr close_card = _TranslationsCloseCardTr._(_root);
	@override late final _TranslationsChangeCardNameTr change_card_name = _TranslationsChangeCardNameTr._(_root);
	@override late final _TranslationsBindCardTr bind_card = _TranslationsBindCardTr._(_root);
	@override late final _TranslationsSecurityTr security = _TranslationsSecurityTr._(_root);
	@override late final _TranslationsCreatePasskeyTr create_passkey = _TranslationsCreatePasskeyTr._(_root);
	@override late final _TranslationsCardsTr cards = _TranslationsCardsTr._(_root);
	@override late final _TranslationsBottomNavTr bottom_nav = _TranslationsBottomNavTr._(_root);
	@override late final _TranslationsHubTr hub = _TranslationsHubTr._(_root);
	@override late final _TranslationsSuccessScreenTr success_screen = _TranslationsSuccessScreenTr._(_root);
	@override late final _TranslationsBenefitsTr benefits = _TranslationsBenefitsTr._(_root);
	@override late final _TranslationsApplyCardTr apply_card = _TranslationsApplyCardTr._(_root);
	@override late final _TranslationsCommonTr common = _TranslationsCommonTr._(_root);
	@override late final _TranslationsDepositTr deposit = _TranslationsDepositTr._(_root);
	@override late final _TranslationsSendTr send = _TranslationsSendTr._(_root);
	@override late final _TranslationsReferralTr referral = _TranslationsReferralTr._(_root);
}

// Path: welcome
class _TranslationsWelcomeTr implements TranslationsWelcomeEn {
	_TranslationsWelcomeTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonix\'e Hoş Geldiniz';
}

// Path: onboarding
class _TranslationsOnboardingTr implements TranslationsOnboardingEn {
	_TranslationsOnboardingTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsOnboardingPage1Tr page1 = _TranslationsOnboardingPage1Tr._(_root);
	@override late final _TranslationsOnboardingPage2Tr page2 = _TranslationsOnboardingPage2Tr._(_root);
	@override late final _TranslationsOnboardingPage3Tr page3 = _TranslationsOnboardingPage3Tr._(_root);
}

// Path: buttons
class _TranslationsButtonsTr implements TranslationsButtonsEn {
	_TranslationsButtonsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get get_started => 'Başlayın';
	@override String get login => 'Giriş Yap';
	@override String get continue_action => 'Devam Et';
	@override String get sign_up => 'Kayıt Ol';
	@override String get register => 'Kaydol';
	@override String get send => 'Gönder';
	@override String get deposit => 'Yatır';
	@override String get scan => 'Tara';
	@override String get earn => 'Kazan';
	@override String get more => 'Daha Fazla';
	@override String get apply_now => 'Şimdi Başvur';
	@override String get go_referral => 'Referansa Git';
	@override String get cancel => 'İptal';
	@override String get logout => 'Çıkış Yap';
	@override String get withdraw => 'Çek';
}

// Path: auth
class _TranslationsAuthTr implements TranslationsAuthEn {
	_TranslationsAuthTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsAuthSignInTr sign_in = _TranslationsAuthSignInTr._(_root);
	@override late final _TranslationsAuthSignUpTr sign_up = _TranslationsAuthSignUpTr._(_root);
	@override late final _TranslationsAuthLogoutDialogTr logout_dialog = _TranslationsAuthLogoutDialogTr._(_root);
	@override late final _TranslationsAuthBiometricTr biometric = _TranslationsAuthBiometricTr._(_root);
	@override late final _TranslationsAuthForgotPasswordTr forgot_password = _TranslationsAuthForgotPasswordTr._(_root);
	@override late final _TranslationsAuthOtpTr otp = _TranslationsAuthOtpTr._(_root);
	@override late final _TranslationsAuthResetPasswordTr reset_password = _TranslationsAuthResetPasswordTr._(_root);
	@override late final _TranslationsAuthMpinTr mpin = _TranslationsAuthMpinTr._(_root);
	@override late final _TranslationsAuthEnterMpinTr enter_mpin = _TranslationsAuthEnterMpinTr._(_root);
	@override late final _TranslationsAuthForgotMpinTr forgot_mpin = _TranslationsAuthForgotMpinTr._(_root);
	@override late final _TranslationsAuthPhoneLoginTr phone_login = _TranslationsAuthPhoneLoginTr._(_root);
}

// Path: dashboard
class _TranslationsDashboardTr implements TranslationsDashboardEn {
	_TranslationsDashboardTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Panelim';
	@override String get total_balance => 'TOPLAM BAKİYE';
	@override String get transaction_history => 'İşlem Geçmişi';
	@override String get monthly => 'Aylık';
	@override late final _TranslationsDashboardApplyCardTr apply_card = _TranslationsDashboardApplyCardTr._(_root);
	@override late final _TranslationsDashboardPhysicalCardTr physical_card = _TranslationsDashboardPhysicalCardTr._(_root);
	@override late final _TranslationsDashboardTeamUpTr team_up = _TranslationsDashboardTeamUpTr._(_root);
	@override late final _TranslationsDashboardDepositTr deposit = _TranslationsDashboardDepositTr._(_root);
	@override late final _TranslationsDashboardSendTr send = _TranslationsDashboardSendTr._(_root);
}

// Path: earn
class _TranslationsEarnTr implements TranslationsEarnEn {
	_TranslationsEarnTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsEarnWithdrawTr withdraw = _TranslationsEarnWithdrawTr._(_root);
}

// Path: profile
class _TranslationsProfileTr implements TranslationsProfileEn {
	_TranslationsProfileTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Profil';
	@override String get loading => 'Yükleniyor...';
	@override late final _TranslationsProfileReferralTr referral = _TranslationsProfileReferralTr._(_root);
	@override late final _TranslationsProfileSecurityTr security = _TranslationsProfileSecurityTr._(_root);
	@override late final _TranslationsProfilePaymentTr payment = _TranslationsProfilePaymentTr._(_root);
	@override late final _TranslationsProfileGeneralTr general = _TranslationsProfileGeneralTr._(_root);
	@override late final _TranslationsProfileActionTr action = _TranslationsProfileActionTr._(_root);
	@override String get change_email => 'E-postayı Değiştir';
	@override String get new_email_address => 'Yeni E-posta Adresi';
	@override String get enter_new_email => 'Yeni e-posta girin';
	@override String get otp_code => 'OTP Kodu';
	@override String get send_otp => 'OTP Gönder';
	@override String get verify_update => 'Doğrula ve Güncelle';
	@override String get uid => 'UID';
	@override String get set_nickname => 'Takma Ad Belirle';
	@override String get enter_nickname => 'Takma ad girin';
	@override String get identity_verification => 'Kimlik Doğrulama';
	@override String get account_verification => 'Hesap Doğrulama';
	@override String get save => 'Kaydet';
	@override String get delete_account => 'Hesabı Sil';
	@override String get profile => 'Profil';
	@override String get no_nickname => 'Takma Ad Yok';
	@override String get uid_label => 'UID :';
	@override String get uid_copied => 'UID panoya kopyalandı';
}

// Path: verification
class _TranslationsVerificationTr implements TranslationsVerificationEn {
	_TranslationsVerificationTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hesap Doğrulama';
	@override late final _TranslationsVerificationIntroTr intro = _TranslationsVerificationIntroTr._(_root);
	@override late final _TranslationsVerificationFormTr form = _TranslationsVerificationFormTr._(_root);
	@override late final _TranslationsVerificationScanTr scan = _TranslationsVerificationScanTr._(_root);
	@override late final _TranslationsVerificationStepsTr steps = _TranslationsVerificationStepsTr._(_root);
}

// Path: card_detail
class _TranslationsCardDetailTr implements TranslationsCardDetailEn {
	_TranslationsCardDetailTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get expiry_date => 'Son Kullanma Tarihi';
	@override String get card_holder => 'Kart Sahibi';
	@override String get cvv_code => 'CVV Kodu';
	@override String get virtual_card => 'Sanal Kart';
	@override String get physical_card => 'Fiziksel Kart';
}

// Path: card_settings
class _TranslationsCardSettingsTr implements TranslationsCardSettingsEn {
	_TranslationsCardSettingsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ayarlar';
	@override String get virtual_card => 'Sanal Kart';
	@override String get physical_card => 'Fiziksel Kart';
	@override String get card_number_cvv => 'Kart Numarası ve CVV';
	@override String get pin_atm => 'PIN / ATM Çekim Şifresi';
	@override String get freeze_card => 'Kartı Dondur';
	@override String get limit => 'Limit';
	@override String get change_card_name => 'Kart İsmini Değiştir';
	@override String get close_card => 'Kartı Kapat';
}

// Path: limits
class _TranslationsLimitsTr implements TranslationsLimitsEn {
	_TranslationsLimitsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Limitler';
	@override String get non_atm => 'ATM Dışı İşlemler';
	@override String get per_transaction => 'İşlem Başına Limit';
	@override String get daily => 'Günlük Limit';
	@override String get monthly => 'Aylık Limit';
	@override String get yearly_limit => 'Yıllık Limit';
	@override String get failed_to_load => 'Limitler yüklenemedi';
}

// Path: close_card
class _TranslationsCloseCardTr implements TranslationsCloseCardEn {
	_TranslationsCloseCardTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kartınızı Kapatın';
	@override String get attention => 'Dikkat:';
	@override String get point_1 => '1. Kart kapatma işlemi geri alınamaz';
	@override String get point_2 => '2. Kartı kapatmak için 2 USD işlem ücreti alınacaktır';
	@override String get point_3 => '3. Kartı kapatmadan önce, ücreti ödemek için kart bakiyesinin 2 USD olması gerektiğini lütfen unutmayın, aksi takdirde kart kapatma başarısız olur';
	@override String get confirm => 'Onayla';
	@override String get closed_successfully => 'Kart başarıyla kapatıldı';
}

// Path: change_card_name
class _TranslationsChangeCardNameTr implements TranslationsChangeCardNameEn {
	_TranslationsChangeCardNameTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kart İsmini Değiştir';
	@override String get description => 'Bu kartın ismini düzenleyebilirsiniz, lütfen aşağıya girin';
	@override String get label => 'Kart İsmi';
	@override String get confirm => 'Onayla';
	@override String get cancel => 'İptal';
}

// Path: bind_card
class _TranslationsBindCardTr implements TranslationsBindCardEn {
	_TranslationsBindCardTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kartınızı Bağlayın';
	@override String get activation_code => 'Aktivasyon Kodu';
	@override String get activation_code_hint => 'Lütfen Girin';
	@override String get last_four_digits => 'Kartın son dört hanesi';
	@override String get last_four_digits_hint => 'Lütfen Girin';
	@override String get attention => 'Dikkat';
	@override late final _TranslationsBindCardPointsTr points = _TranslationsBindCardPointsTr._(_root);
	@override String get next => 'İleri';
	@override String get confirm_title => 'Kart Bağlamayı Onayla';
	@override String get card_details => 'Kart Detayları';
	@override String get card_number => 'Kart Numarası';
	@override String get contact_info => 'İletişim Bilgileri';
	@override String get verify_info => 'Lütfen tüm bilgilerin doğru olduğunu doğrulayın. Kartı başarıyla bağladıktan sonra, bilgileriniz bu karta bağlanacaktır.';
	@override String get bind_btn => 'Kartı Bağla';
	@override String get bound_success => 'Kart başarıyla bağlandı ve etkinleştirildi!';
	@override String get failed_card_id => 'Kart ID\'si alınamadı';
	@override String get dont_go_back => 'Lütfen kart işleminiz tamamlanana kadar geri dönmeyin';
	@override String get exact_4_digits => 'Tam olarak 4 haneli olmalıdır';
	@override String get billing_req => 'Fatura adresi gereklidir';
}

// Path: security
class _TranslationsSecurityTr implements TranslationsSecurityEn {
	_TranslationsSecurityTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Güvenlik';
	@override late final _TranslationsSecuritySecurityLevelTr security_level = _TranslationsSecuritySecurityLevelTr._(_root);
	@override late final _TranslationsSecurityAuthenticationMethodsTr authentication_methods = _TranslationsSecurityAuthenticationMethodsTr._(_root);
	@override late final _TranslationsSecurityPhoneAuthenticationTr phone_authentication = _TranslationsSecurityPhoneAuthenticationTr._(_root);
	@override late final _TranslationsSecurityAdvancedSecurityTr advanced_security = _TranslationsSecurityAdvancedSecurityTr._(_root);
	@override late final _TranslationsSecurityAccountManagementTr account_management = _TranslationsSecurityAccountManagementTr._(_root);
}

// Path: create_passkey
class _TranslationsCreatePasskeyTr implements TranslationsCreatePasskeyEn {
	_TranslationsCreatePasskeyTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Geçiş Anahtarı Oluştur';
	@override String get no_password_title => 'Şifre veya doğrulama kodu gerekmez';
	@override String get no_password_subtitle => 'Hesabınıza yalnızca yüz tanıma veya parmak izi ile erişin.';
	@override String get more_secure_title => 'Şifreden daha güvenli';
	@override String get more_secure_subtitle => 'Cihazınıza dayalı varlık güvenliğini sağlayın';
	@override String get cross_device_title => 'Cihazlar arası kullanım';
	@override String get cross_device_subtitle => 'Senkronize edilmiş cihazlarınızda aynı geçiş anahtarını kullanın.';
	@override String get add_new_passkey => 'Yeni Geçiş Anahtarı Ekle';
}

// Path: cards
class _TranslationsCardsTr implements TranslationsCardsEn {
	_TranslationsCardsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kartlar';
	@override String get virtual_card => 'Sanal Kart';
	@override String get physical_card => 'Fiziksel Kart';
	@override String get card_balance => 'KART BAKİYESİ';
	@override String get no_transactions => 'Henüz işlem yok';
	@override String get load_more => 'Daha Fazla Yükle';
	@override String get transaction_history => 'İşlem Geçmişi';
	@override String get yearly => 'Yıllık';
	@override late final _TranslationsCardsActionsTr actions = _TranslationsCardsActionsTr._(_root);
	@override late final _TranslationsCardsTopUpTr top_up = _TranslationsCardsTopUpTr._(_root);
	@override late final _TranslationsCardsDetailsTr details = _TranslationsCardsDetailsTr._(_root);
	@override late final _TranslationsCardsDaysTr days = _TranslationsCardsDaysTr._(_root);
	@override late final _TranslationsCardsMonthsTr months = _TranslationsCardsMonthsTr._(_root);
	@override late final _TranslationsCardsTransactionStatusTr transaction_status = _TranslationsCardsTransactionStatusTr._(_root);
	@override late final _TranslationsCardsCardPinTr card_pin = _TranslationsCardsCardPinTr._(_root);
	@override late final _TranslationsCardsTransactionDetailTr transaction_detail = _TranslationsCardsTransactionDetailTr._(_root);
	@override late final _TranslationsCardsCardActionsTr card_actions = _TranslationsCardsCardActionsTr._(_root);
}

// Path: bottom_nav
class _TranslationsBottomNavTr implements TranslationsBottomNavEn {
	_TranslationsBottomNavTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get home => 'Ana Sayfa';
	@override String get card => 'Kart';
	@override String get benefits => 'Avantajlar';
	@override String get hub => 'Merkez';
}

// Path: hub
class _TranslationsHubTr implements TranslationsHubEn {
	_TranslationsHubTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsHubCategoriesTr categories = _TranslationsHubCategoriesTr._(_root);
	@override late final _TranslationsHubItemsTr items = _TranslationsHubItemsTr._(_root);
	@override String get coming_soon => 'Yakında';
	@override String get got_it => 'Anladım';
	@override String get working_hard => 'Bu özelliği size yakında sunmak için çok çalışıyoruz. Güncellemeler için bizi takip edin!';
}

// Path: success_screen
class _TranslationsSuccessScreenTr implements TranslationsSuccessScreenEn {
	_TranslationsSuccessScreenTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get payment_to => 'Ödeme';
	@override String get amount => 'Tutar';
	@override String get transition_info => 'Geçiş Bilgileri';
	@override String get view_details => 'Geçiş detaylarınızı görüntüleyin';
	@override String get back_home => 'Ana Sayfaya Dön';
}

// Path: benefits
class _TranslationsBenefitsTr implements TranslationsBenefitsEn {
	_TranslationsBenefitsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Avantajlar';
	@override String get send_amount => 'Gönderilecek Tutar';
	@override String get share_qr => 'QR Kodu Paylaş';
	@override String get hot_picks => 'Popüler Seçimler';
	@override String get refer_earn => 'Tavsiye Et\n& Kazan';
	@override String get commission => '%40\'a Kadar\nKomisyon!';
	@override String get total_earned => 'Toplam Kazanç (USDT)';
	@override String get friends_referred => 'Tavsiye Edilen Arkadaşlar';
	@override String get exclusive_offers => 'Özel Teklifler';
	@override String get limited_sale => 'Sınırlı Satış \n%30 indirim';
	@override String get lets_invite => 'Davet Edelim';
	@override String get referral_challenge => 'Tavsiye\nMeydan Okuması';
	@override String get limited_offer => 'Sınırlı Teklif';
	@override String get use_p2p => 'P2P Kullan';
	@override String get get_free => 'Ücretsiz Al';
	@override String get card => 'Kart';
	@override String get p2p_desc => 'Blonix Kartımızı ÜCRETSİZ\nalmak için sınırlı süreli teklif!';
	@override String get last_period => 'Son Dönem: 25 - 12 - 2025';
}

// Path: apply_card
class _TranslationsApplyCardTr implements TranslationsApplyCardEn {
	_TranslationsApplyCardTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kart Başvuru Siparişi';
	@override String get in_progress => 'Devam Ediyor';
	@override String get in_progress_desc => 'Başvurunuz işlem aşamasında, yakında bir güncelleme alacaksınız';
	@override String get back_home => 'Ana Sayfaya Dön';
	@override String get success => 'Başvuru Başarılı';
	@override String get success_desc => 'Başvurunuz başarıyla tamamlandı,\nBLONIX Kartınızı kullanmaya başlayabilirsiniz';
	@override String get view_card => 'Kartı Görüntüle';
	@override String get billing_address => 'Fatura Adresi';
	@override String get postal_address => 'Posta Adresi';
	@override String get country_region => 'Ülke veya Bölge';
	@override String get search => 'Ara';
	@override String get start_typing => 'Aramak için yazmaya başlayın';
	@override String get title_label => 'Ünvan';
	@override String get first_name => 'Ad';
	@override String get last_name => 'Soyad';
	@override String get city => 'Şehir (İngilizce)';
	@override String get province => 'İl/Eyalet';
	@override String get email => 'Email';
	@override String get required => 'Gerekli';
	@override String get invalid_email => 'Geçersiz email';
	@override String get address_label => 'Adres (İngilizce)';
	@override String get postal_code => 'Posta Kodu';
	@override String get phone_number => 'Telefon Numarası';
	@override String get continue_btn => 'Devam Et';
	@override String get pay => 'Öde';
	@override String get type => 'Tür';
	@override String get virtual_card => 'Sanal Kart';
	@override String get physical_card => 'Fiziksel Kart';
	@override String get subtotal => 'Ara Toplam';
	@override String get promo_code => 'Promosyon Kodu';
	@override String get enter_promo => 'Promosyon kodunu girin';
	@override String get discount => 'İndirim';
	@override String get total => 'Toplam';
	@override String get add_billing_err => 'Lütfen fatura adresini ekleyin';
	@override String get add_postal_err => 'Lütfen posta adresini ekleyin';
	@override String get success_msg => 'Kart başvurusu başarıyla gönderildi';
	@override String get add_billing_address => 'Lütfen fatura adresini ekleyin';
	@override String get add_postal_address => 'Lütfen posta adresini ekleyin';
	@override String get auth_token_missing => 'Kimlik doğrulama token\'ı eksik';
	@override String get user_email_missing => 'Kullanıcı email\'i eksik. Lütfen profili güncelleyin veya fatura adresine girin.';
	@override String get something_went_wrong => 'Bir şeyler yanlış gitti';
}

// Path: common
class _TranslationsCommonTr implements TranslationsCommonEn {
	_TranslationsCommonTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get retry => 'Tekrar dene';
	@override String get unknown => 'Bilinmeyen';
	@override String get copied_to_clipboard => 'Panoya kopyalandı';
	@override String get error => 'Hata';
	@override String get ok => 'Tamam';
	@override String get gallery => 'Galeri';
	@override String get camera => 'Kamera';
	@override String get share => 'Paylaş';
	@override String get save => 'Kaydet';
	@override String get more => 'Daha fazla';
	@override String get failed_to_pick_image => 'Görüntü seçilemedi';
	@override String get email_not_found => 'E-posta bulunamadı';
	@override String get email_session_lost => 'E-posta oturumu kayboldu';
	@override String get please_enter_email => 'Lütfen e-postanızı girin';
	@override String get error_prefix => 'Hata';
	@override String get image_saved_to_gallery => 'Görüntü galeriye kaydedildi';
	@override String get failed_to_save_image => 'Görüntü kaydedilemedi';
	@override String get passwords_do_not_match => 'Şifreler eşleşmiyor';
	@override String get session_expired => 'Oturum süresi doldu';
	@override String get nickname_cannot_be_empty => 'Takma ad boş olamaz';
	@override String get approved => 'Onaylandı';
	@override String get new_password_length => 'Yeni şifre en az 6 karakter olmalıdır';
}

// Path: deposit
class _TranslationsDepositTr implements TranslationsDepositEn {
	_TranslationsDepositTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get deposit_usd => 'USD Yatır';
	@override String get select_method => 'Bir Yöntem Seçin';
	@override String get deposited_note => 'Yatırılan USD çekim için mevcut değil';
	@override String get on_chain_deposit => 'On-Chain Yatırma';
	@override String get binance_pay => 'Binance Pay';
	@override String get network => 'Ağ';
	@override String get share => 'Paylaş';
	@override String get select_network => 'Ağ Seç';
	@override String get fee => 'Ücret';
	@override String get est_arrival => 'Tahmini varış';
	@override String get address => 'Adres';
	@override String get address_copied => 'Adres panoya kopyalandı';
	@override String get minimum_deposit => 'Minimum Yatırım';
	@override String get contract_address => 'Sözleşme Adresi';
	@override String get send_only_network => 'Bu adrese yalnızca {network} varlıklarını gönderin. Diğer varlıkları göndermek kalıcı kayba neden olabilir.';
}

// Path: send
class _TranslationsSendTr implements TranslationsSendEn {
	_TranslationsSendTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get scan_qr_code => 'QR Kodu Tara';
	@override String get scan_qr_to_transfer => 'Transfer etmek için QR kodunu tara';
	@override String get receive => 'Al';
	@override String get gallery => 'Galeri';
	@override String get select_country => 'Ülke Seç';
	@override String get bank_account => 'Banka Hesabı';
	@override String get country_region => 'Ülke/Bölge';
	@override String get next => 'İleri';
	@override String get set_amount => 'Tutar Belirle';
	@override String get continue_action => 'Devam et';
	@override String get share_qr_code => 'QR Kodu Paylaş';
	@override String get scan_to_pay => 'Ödemek için Blonix uygulamasıyla tara';
	@override String get receive_crypto_wallet => 'Blonix kullanıcılarından cüzdanınıza kripto alın';
	@override String get receive_crypto_pay => 'Ödemek için Blonix uygulamasından kripto alın';
	@override String get edit_amount => 'Tutarı Düzenle';
	@override String get add_recipient => 'Alıcı Ekle';
	@override String get recipient_name => 'Alıcı Adı';
	@override String get enter_name => 'Ad Girin';
	@override String get bank_name => 'Banka Adı';
	@override String get enter_bank_name => 'Banka Adını Girin';
	@override String get swift_code => 'SWIFT Kodu';
	@override String get enter_swift_code => 'SWIFT Kodunu Girin';
	@override String get account_number => 'Hesap Numarası';
	@override String get enter_account_number => 'Hesap Numarasını Girin';
	@override late final _TranslationsSendShareLabelsTr share_labels = _TranslationsSendShareLabelsTr._(_root);
	@override String get qr_default_title => 'BLONIX';
	@override String get qr_default_subtitle => 'Kaydet';
	@override String get payment_qr_code_subject => 'BLONIX Ödeme QR Kodu';
	@override String get pay_me_via_blonix => 'BLONIX üzerinden bana {amount} {tokenSymbol} öde';
}

// Path: referral
class _TranslationsReferralTr implements TranslationsReferralEn {
	_TranslationsReferralTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get invite_friends => 'Arkadaşları Davet Et';
	@override String get invite_now => 'Şimdi Davet Et';
	@override String get how_to_refer => 'Nasıl Tavsiye Edilir';
	@override String get refer_earn_up_to => 'Tavsiye Et ve Kazan \n';
	@override String get commission_label => 'Komisyon';
	@override String get share_referral_link => 'Tavsiye bağlantınızı paylaşın ve USDT ödülleri kazanmaya başlayın';
	@override String get claim => 'Talep Et';
	@override String get ready_to_claim => 'Talep Etmeye Hazır';
	@override String get referral_code => 'Tavsiye Kodu';
	@override String get referral_link => 'Tavsiye Bağlantısı';
	@override String get referral_rules => 'Tavsiye Kuralları';
	@override late final _TranslationsReferralRulesTr rules = _TranslationsReferralRulesTr._(_root);
}

// Path: onboarding.page1
class _TranslationsOnboardingPage1Tr implements TranslationsOnboardingPage1En {
	_TranslationsOnboardingPage1Tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hızlı ve Kolay Kripto\nÖdeme Çözümü.';
	@override String get description => 'Harcama yöntemleri ve finans yönetimi\ndijital bankalar aracılığıyla';
}

// Path: onboarding.page2
class _TranslationsOnboardingPage2Tr implements TranslationsOnboardingPage2En {
	_TranslationsOnboardingPage2Tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Güvenli İşlemler\nParmaklarınızın Ucunda';
	@override String get description => 'Harcama yöntemleri ve finans yönetimi\ndijital bankalar aracılığıyla';
}

// Path: onboarding.page3
class _TranslationsOnboardingPage3Tr implements TranslationsOnboardingPage3En {
	_TranslationsOnboardingPage3Tr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kripto Portföyünüzü\nKolayca Yönetin';
	@override String get description => 'Harcama yöntemleri ve finans yönetimi\ndijital bankalar aracılığıyla';
}

// Path: auth.sign_in
class _TranslationsAuthSignInTr implements TranslationsAuthSignInEn {
	_TranslationsAuthSignInTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hesabınıza Giriş Yapın';
	@override String get subtitle => 'Giriş yapmak için e-posta ve şifrenizi girin';
	@override String get email_hint => 'mailali@gmail.com';
	@override String get email_label => 'E-posta';
	@override String get password_hint => '***********';
	@override String get password_label => 'Şifre';
	@override String get forgot_password => 'Şifrenizi mi unuttunuz?';
	@override String get no_account => 'Hesabınız yok mu? ';
	@override String get or_login_with => 'Veya şununla giriş yapın';
	@override String get google_title => 'Google';
	@override String get phone_title => 'Telefon Numarası';
	@override late final _TranslationsAuthSignInValidatorsTr validators = _TranslationsAuthSignInValidatorsTr._(_root);
}

// Path: auth.sign_up
class _TranslationsAuthSignUpTr implements TranslationsAuthSignUpEn {
	_TranslationsAuthSignUpTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kayıt Ol';
	@override String get subtitle => 'Devam etmek için bir hesap oluşturun!';
	@override String get repeat_password_hint => '***********';
	@override String get repeat_password_label => 'Şifreyi Tekrarla';
	@override String get already_account => 'Zaten hesabınız var mı? ';
	@override String get any_referral => 'Herhangi bir Tavsiye? ';
	@override String get apply_code => 'Kodu Uygula';
	@override late final _TranslationsAuthSignUpReferalTr referal = _TranslationsAuthSignUpReferalTr._(_root);
	@override String get or_sign_up_with => 'Veya şununla kayıt olun';
	@override late final _TranslationsAuthSignUpValidatorsTr validators = _TranslationsAuthSignUpValidatorsTr._(_root);
}

// Path: auth.logout_dialog
class _TranslationsAuthLogoutDialogTr implements TranslationsAuthLogoutDialogEn {
	_TranslationsAuthLogoutDialogTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Çıkış Yap';
	@override String get content => 'Çıkış yapmak istediğinizden emin misiniz?';
}

// Path: auth.biometric
class _TranslationsAuthBiometricTr implements TranslationsAuthBiometricEn {
	_TranslationsAuthBiometricTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonix Kilidini Aç';
	@override String subtitle({required Object biometricType}) => 'Hesabınıza erişmek için ${biometricType} kullanın';
	@override late final _TranslationsAuthBiometricTypesTr types = _TranslationsAuthBiometricTypesTr._(_root);
	@override String get error_auth => 'Kimlik doğrulama başarısız. Lütfen tekrar deneyin.';
	@override String get error_generic => 'Bir hata oluştu. Lütfen tekrar deneyin.';
	@override String get try_again => 'Tekrar Dene';
}

// Path: auth.forgot_password
class _TranslationsAuthForgotPasswordTr implements TranslationsAuthForgotPasswordEn {
	_TranslationsAuthForgotPasswordTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Şifremi Unuttum';
	@override String get subtitle => 'Şifre sıfırlama için OTP almak üzere e-postanızı girin';
	@override String get send_otp => 'OTP Gönder';
}

// Path: auth.otp
class _TranslationsAuthOtpTr implements TranslationsAuthOtpEn {
	_TranslationsAuthOtpTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Doğrulama';
	@override String get subtitle => 'Doğrulama kodunu e-postanıza gönderdik';
	@override String get validator => 'Lütfen geçerli bir 6 haneli kod girin';
	@override String get error_missing_password => 'Kayıt için şifre eksik';
}

// Path: auth.reset_password
class _TranslationsAuthResetPasswordTr implements TranslationsAuthResetPasswordEn {
	_TranslationsAuthResetPasswordTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Şifreyi Sıfırla';
	@override String get subtitle => 'Yeni bir şifre girin ve giriş yapın';
	@override String get new_password_label => 'Yeni Şifre';
	@override String get confirm_password_label => '*Yeni Şifreyi Onayla';
	@override String get change_button => 'Şifreyi Değiştir';
	@override late final _TranslationsAuthResetPasswordValidatorsTr validators = _TranslationsAuthResetPasswordValidatorsTr._(_root);
}

// Path: auth.mpin
class _TranslationsAuthMpinTr implements TranslationsAuthMpinEn {
	_TranslationsAuthMpinTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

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
class _TranslationsAuthEnterMpinTr implements TranslationsAuthEnterMpinEn {
	_TranslationsAuthEnterMpinTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enter mPin';
	@override String get subtitle => 'Enter mPin to get into the app';
	@override String get enter_mpin_label => 'Enter mPin';
	@override String get forgot_mpin => 'Forgot mPin?';
	@override String get pin_required => 'Please enter your 4-digit PIN';
	@override String get invalid_pin => 'Invalid PIN. Please try again.';
}

// Path: auth.forgot_mpin
class _TranslationsAuthForgotMpinTr implements TranslationsAuthForgotMpinEn {
	_TranslationsAuthForgotMpinTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Forgot mPin';
	@override String get subtitle => 'Reset your security PIN using OTP verification';
	@override String get send_otp => 'Send OTP';
	@override String get send_otp_description => 'We\'ll send an OTP to your registered email to reset your PIN';
	@override String get reset_pin => 'Reset Pin';
}

// Path: auth.phone_login
class _TranslationsAuthPhoneLoginTr implements TranslationsAuthPhoneLoginEn {
	_TranslationsAuthPhoneLoginTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Log In via Phone Number';
	@override String get subtitle => 'Enter your phone number to log in to your account';
	@override String get phone_label => 'Phone Number';
	@override String get phone_hint => 'Enter phone number';
	@override String get send_otp => 'Send OTP';
	@override String get no_account => 'Don\'t have an account? ';
	@override String get otp_subtitle => 'We\'ve sent you the verification code on your phone';
	@override late final _TranslationsAuthPhoneLoginValidatorsTr validators = _TranslationsAuthPhoneLoginValidatorsTr._(_root);
}

// Path: dashboard.apply_card
class _TranslationsDashboardApplyCardTr implements TranslationsDashboardApplyCardEn {
	_TranslationsDashboardApplyCardTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get apply_for => 'Başvur';
	@override String get card_today => 'Kart Bugün!';
	@override String get subtitle => 'Kripto harcama yolculuğunuza bugün başlayın';
	@override String get title => 'Kart Seç';
	@override late final _TranslationsDashboardApplyCardVirtualCardTr virtual_card = _TranslationsDashboardApplyCardVirtualCardTr._(_root);
	@override late final _TranslationsDashboardApplyCardPhysicalCardTr physical_card = _TranslationsDashboardApplyCardPhysicalCardTr._(_root);
	@override String get apply_button => 'Kart Başvurusu • ';
	@override String get price => '10 USD';
	@override late final _TranslationsDashboardApplyCardErrorsTr errors = _TranslationsDashboardApplyCardErrorsTr._(_root);
}

// Path: dashboard.physical_card
class _TranslationsDashboardPhysicalCardTr implements TranslationsDashboardPhysicalCardEn {
	_TranslationsDashboardPhysicalCardTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Fiziksel kartınızı şimdi alın!';
	@override String get subtitle => 'Seçebileceğiniz 20\'den fazla kartımız var. Kartınızı şimdi seçin!';
}

// Path: dashboard.team_up
class _TranslationsDashboardTeamUpTr implements TranslationsDashboardTeamUpEn {
	_TranslationsDashboardTeamUpTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get deal => 'Takım Fırsatı';
	@override String get title => 'Takım Olun\n%30 İndirim';
	@override String get subtitle => 'Arkadaşlarınızla katılın ve birlikte indirimlerin tadını çıkarın';
}

// Path: dashboard.deposit
class _TranslationsDashboardDepositTr implements TranslationsDashboardDepositEn {
	_TranslationsDashboardDepositTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Yatır';
	@override String get amount_label => 'Yatırma Tutarı';
	@override String get enter_amount => 'Tutar Girin';
	@override String get min_max_limit => '0.01 USD - 50000 USD';
	@override String get button => 'Para Gönder';
	@override String get get_code => 'Kod Al';
	@override String get code_subtitle => 'Yatırmak için QR kodunu tarayın';
	@override String get copy_address => 'Adresi Kopyala';
	@override String get save_image => 'Resmi Kaydet';
	@override String get deposit_code_title => 'Yatırma Kodu';
	@override String get enter_code_label => 'Yatırma Kodunu Girin';
	@override String get code_hint => 'kod';
	@override String get coming_soon => 'Yakında';
	@override late final _TranslationsDashboardDepositSelectCurrencyTr select_currency = _TranslationsDashboardDepositSelectCurrencyTr._(_root);
}

// Path: dashboard.send
class _TranslationsDashboardSendTr implements TranslationsDashboardSendEn {
	_TranslationsDashboardSendTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonix Kullanıcısına Gönderildi';
	@override String get new_recipient => 'Yeni Alıcı';
	@override String get recent_recipient => 'Son Alıcı';
	@override String get no_data => 'Veri Yok';
	@override String get next => 'İleri';
	@override String get receive => 'Al';
	@override late final _TranslationsDashboardSendTransferAmountTr transfer_amount = _TranslationsDashboardSendTransferAmountTr._(_root);
	@override String get recipient => 'Alıcı';
	@override String get success_title => 'Başarıyla gönderildi';
	@override late final _TranslationsDashboardSendSendToBlonixUserTr send_to_blonix_user = _TranslationsDashboardSendSendToBlonixUserTr._(_root);
	@override late final _TranslationsDashboardSendPayoutTr payout = _TranslationsDashboardSendPayoutTr._(_root);
	@override String get add_recipient => 'Alıcı Ekle';
	@override String get recipient_name => 'Alıcı Adı';
	@override String get enter_name => 'Ad Girin';
	@override String get bank_name => 'Banka Adı';
	@override String get enter_bank_name => 'Banka Adını Girin';
	@override String get swift_code => 'SWIFT Kodu';
	@override String get enter_swift_code => 'SWIFT Kodunu Girin';
	@override String get account_number => 'Hesap Numarası';
	@override String get enter_account_number => 'Hesap Numarasını Girin';
}

// Path: earn.withdraw
class _TranslationsEarnWithdrawTr implements TranslationsEarnWithdrawEn {
	_TranslationsEarnWithdrawTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Çek';
	@override String get enter_amount => 'Tutar Girin';
	@override String get select_network => 'Ağ Seçin';
	@override String get success_title => 'Çekim Başarılı';
	@override String get success_subtitle => 'Çekim talebiniz başarıyla işlendi.';
	@override late final _TranslationsEarnWithdrawOnChainTr on_chain = _TranslationsEarnWithdrawOnChainTr._(_root);
	@override late final _TranslationsEarnWithdrawFiatTr fiat = _TranslationsEarnWithdrawFiatTr._(_root);
}

// Path: profile.referral
class _TranslationsProfileReferralTr implements TranslationsProfileReferralEn {
	_TranslationsProfileReferralTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Referans';
	@override String get subtitle => 'Tavsiye Et ve %40\'a Varan Komisyon Kazan.';
}

// Path: profile.security
class _TranslationsProfileSecurityTr implements TranslationsProfileSecurityEn {
	_TranslationsProfileSecurityTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get header => 'Güvenlik Ayarları';
	@override String get title => 'Güvenlik';
	@override String get status => 'Orta';
	@override String get app_lock_desc => 'Uygulama Kilidi biyometrik kilidi açmayı ve jest şifresini destekler. İzinlerinizi doğrulamak için etkinleştirdiğiniz kilidi açma yöntemini kullanacağız.';
}

// Path: profile.payment
class _TranslationsProfilePaymentTr implements TranslationsProfilePaymentEn {
	_TranslationsProfilePaymentTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get header => 'Ödeme Ayarları';
	@override String get priority => 'Ödeme Önceliği';
	@override String get account_priority => 'Hesap Önceliği';
	@override String get low_balance => 'Düşük Bakiye Uyarısı';
}

// Path: profile.general
class _TranslationsProfileGeneralTr implements TranslationsProfileGeneralEn {
	_TranslationsProfileGeneralTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get header => 'Genel';
	@override String get settings => 'Ayarlar';
	@override String get language => 'Dil';
	@override String get support => 'Destek Merkezi';
	@override String get community => 'Topluluk';
	@override String get share => 'Paylaş';
	@override String get about => 'Hakkımızda';
	@override String get terms_and_conditions => 'Şartlar ve Koşullar';
	@override String get privacy_policy => 'Gizlilik Politikası';
}

// Path: profile.action
class _TranslationsProfileActionTr implements TranslationsProfileActionEn {
	_TranslationsProfileActionTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get logout => 'Çıkış Yap';
}

// Path: verification.intro
class _TranslationsVerificationIntroTr implements TranslationsVerificationIntroEn {
	_TranslationsVerificationIntroTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kimlik, Yüz Taraması,\nBelge Doğrulaması\niçin Hazırlanın';
	@override String get id_scan_title => 'Kimlik Taraması';
	@override String get id_scan_desc => 'Lütfen net ve eksiksiz bir görüntü yakalayın';
	@override String get face_scan_title => 'Yüz Taraması';
	@override String get face_scan_desc => 'Selfie\'nizin kimlik fotoğrafınızla net bir şekilde eşleştiğinden emin olun';
	@override String get button => 'Doğrulamayı Başlat';
}

// Path: verification.form
class _TranslationsVerificationFormTr implements TranslationsVerificationFormEn {
	_TranslationsVerificationFormTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kimlik Tara';
	@override String get subtitle => 'Lütfen aşağıdaki bilgileri girin';
	@override String get first_name => 'Ad';
	@override String get last_name => 'Soyad';
	@override String get dob => 'Doğum Tarihi';
	@override String get nationality => 'Uyruk';
	@override String get id_type => 'Kimlik Türü';
	@override String get id_number => 'Kimlik Numarası';
	@override String get address => 'Adres';
	@override String get city => 'Şehir';
	@override String get country => 'Ülke';
	@override String get post_code => 'Posta Kodu';
	@override late final _TranslationsVerificationFormHintTr hint = _TranslationsVerificationFormHintTr._(_root);
	@override String get button => 'Devam Et';
}

// Path: verification.scan
class _TranslationsVerificationScanTr implements TranslationsVerificationScanEn {
	_TranslationsVerificationScanTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title_id => 'Kimlik Tara';
	@override String get desc_id => 'Lütfen net ve eksiksiz bir görüntü yakalayın';
	@override String get title_face => 'Yüz Taraması';
	@override String get desc_face => 'Selfie\'nizin kimlik fotoğrafınızla net bir şekilde eşleştiğinden emin olun';
	@override String get step_front => 'Ön Yüz';
	@override String get step_back => 'Arka Yüz';
	@override String get upload_hint => 'Kimliğinizin net bir ön yüz fotoğrafını yükleyin';
	@override String get confirm => 'Görüntü ile devam etmek istiyor musunuz?';
	@override String get capture_image => 'Görüntü Yakala';
	@override String get capture_face => 'Yüz Yakala';
	@override String get take_again => 'Tekrar Çek';
	@override String get continue_action => 'Devam Et';
	@override String get upload_id_back => 'Lütfen kimliğin arka yüz görüntüsünü yükleyin';
	@override String get upload_id_front => 'Lütfen kimliğin ön yüz görüntüsünü yükleyin';
}

// Path: verification.steps
class _TranslationsVerificationStepsTr implements TranslationsVerificationStepsEn {
	_TranslationsVerificationStepsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get follow_steps => 'Hesabınızı doğrulamak için adımları takip edin';
	@override String get personal_information => 'Kişisel bilgiler';
	@override String get kContinue => 'Devam et';
	@override String get start_over => 'Baştan başla';
	@override String get go_to_home => 'Ana Sayfaya Git';
	@override String get liveness_check => 'Canlılık Kontrolü';
	@override String get follow_instructions => 'Lütfen ekrandaki talimatları takip edin.';
	@override String get camera => 'Kamera';
	@override String get gallery => 'Galeri';
	@override String get coming_soon => 'Yakında';
	@override String get step_coming_soon => 'Adım {currentStep} Yakında';
	@override String get verified => 'Doğrulandı';
	@override String get in_progress => 'İşlemde';
	@override String get rejected => 'Reddedildi';
	@override String get verified_success => 'Kimliğiniz başarıyla doğrulandı.';
	@override String get verification_under_process => 'Doğrulama işlemde, yakında size bildireceğiz';
	@override String get verification_rejected => 'Doğrulamanız reddedildi. Yardım için lütfen destek ile iletişime geçin.';
	@override String get facial_recognition => 'Yüz Tanıma';
	@override String get continue_action => 'Devam et';
	@override String get kyc_submitted_successfully => 'KYC başarıyla gönderildi';
}

// Path: bind_card.points
class _TranslationsBindCardPointsTr implements TranslationsBindCardPointsEn {
	_TranslationsBindCardPointsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get p1 => '1. Kartı bağladıktan sonra otomatik olarak aktif olacaktır. Yetersiz bakiye ve risk kontrolü tetiklemesi nedeniyle işlem başarısızlığını önlemek için kullanmadan önce lütfen yükleme yapın.';
	@override String get p2 => '2. Lütfen bilgilerin doğru olduğunu onaylayın. Kartı başarıyla ekledikten sonra, doğrulama bilgileriniz bu karta bağlanacaktır.';
	@override String get p3 => '3. Aktivasyon kodu paketin üzerindedir. Lütfen aktivasyondan önce paketi atmayın!';
}

// Path: security.security_level
class _TranslationsSecuritySecurityLevelTr implements TranslationsSecuritySecurityLevelEn {
	_TranslationsSecuritySecurityLevelTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Güvenlik Seviyesi';
	@override String get subtitle => 'Hesap güvenliğinizi artırın';
}

// Path: security.authentication_methods
class _TranslationsSecurityAuthenticationMethodsTr implements TranslationsSecurityAuthenticationMethodsEn {
	_TranslationsSecurityAuthenticationMethodsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kimlik Doğrulama Yöntemleri';
	@override String get passkey => 'Geçiş Anahtarı';
	@override String get google_authenticator => 'Google Authenticator';
	@override String get email => 'E-posta';
	@override String get phone => 'Telefon';
}

// Path: security.phone_authentication
class _TranslationsSecurityPhoneAuthenticationTr implements TranslationsSecurityPhoneAuthenticationEn {
	_TranslationsSecurityPhoneAuthenticationTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get add_phone_number => 'Telefon numarası ekle';
	@override String get change_phone_number => 'Telefon numarasını değiştir';
	@override String get no_phone_number => 'Telefon numarası eklenmedi';
	@override String get phone_number_label => 'Telefon Numarası';
	@override String get phone_number_hint => 'Telefon numarasını girin';
	@override String get phone_required => 'Lütfen telefon numaranızı girin';
	@override String get phone_invalid => 'Lütfen geçerli bir telefon numarası girin';
	@override String get verify_update => 'Doğrula ve Güncelle';
}

// Path: security.advanced_security
class _TranslationsSecurityAdvancedSecurityTr implements TranslationsSecurityAdvancedSecurityEn {
	_TranslationsSecurityAdvancedSecurityTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gelişmiş Güvenlik';
	@override String get devices => 'Cihazlar';
	@override String get change_password => 'Şifreyi Değiştir';
	@override String get app_lock => 'Uygulama Kilidi';
	@override String get card_privacy_control => 'Kart Gizlilik Kontrolü';
	@override String get device => 'Cihaz';
	@override String get no_devices_found => 'Cihaz bulunamadı';
	@override String get device_warning => 'Olağandışı bir aktivite tespit ederseniz, hesap güvenliğini sağlamak için hemen şifrenizi güncelleyin. Güncellemeden sonra tüm cihazlardan çıkış yapılacaksınız.';
	@override String get remove_device_confirm => 'Bu cihazı kaldırmak istediğinizden emin misiniz? Bu işlem geri alınamaz.';
	@override String get remove_device => 'Cihazı Kaldır';
	@override String get removing => 'Kaldırılıyor...';
	@override String get remove => 'Kaldır';
	@override String get logout_from_all_devices => 'Tüm cihazlardan çıkış yap';
	@override String get app_lock_desc => 'Uygulama kilidi biyometrik kilidi açmayı ve jest şifresini destekler. İzinlerinizi doğrulamak için etkinleştirdiğiniz kilidi açma yöntemini kullanacağız.';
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
class _TranslationsSecurityAccountManagementTr implements TranslationsSecurityAccountManagementEn {
	_TranslationsSecurityAccountManagementTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hesap Yönetimi';
	@override String get account_enabled => 'Hesap Etkin';
	@override String get delete_account => 'Hesabı Sil';
}

// Path: cards.actions
class _TranslationsCardsActionsTr implements TranslationsCardsActionsEn {
	_TranslationsCardsActionsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get top_up => 'Yükle';
	@override String get view => 'Görüntüle';
	@override String get settings => 'Ayarlar';
	@override String get new_card => 'Yeni Kart';
}

// Path: cards.top_up
class _TranslationsCardsTopUpTr implements TranslationsCardsTopUpEn {
	_TranslationsCardsTopUpTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Yükle';
	@override String get amount_label => 'Yükleme Tutarı';
	@override String get min_amount => 'Min. 10 USD';
	@override String get fees => 'Ücretler';
	@override String get received_amount => 'Alınan Tutar';
	@override String get confirm => 'Onayla';
	@override String get max => 'Maks';
	@override String get success => 'Para Yatırma Başarılı';
	@override String get error_generic => 'Bir şeyler yanlış gitti';
}

// Path: cards.details
class _TranslationsCardsDetailsTr implements TranslationsCardsDetailsEn {
	_TranslationsCardsDetailsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kart Detayları';
	@override String get security_info_title => 'Güvenlik Bilgileri';
	@override String get security_info_desc => 'Bu detaylar güvenli bir şekilde alınır ve bu ekrandan ayrılana kadar görünür.';
	@override String get copy_number => 'Kart Numarası';
	@override String get copy_expiry => 'Son Kullanma Tarihi';
	@override String get copy_cvv => 'CVV Kodu';
	@override String copied_success({required Object label}) => '${label} panoya kopyalandı';
}

// Path: cards.days
class _TranslationsCardsDaysTr implements TranslationsCardsDaysEn {
	_TranslationsCardsDaysTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get monday => 'Pazartesi';
	@override String get tuesday => 'Salı';
	@override String get wednesday => 'Çarşamba';
	@override String get thursday => 'Perşembe';
	@override String get friday => 'Cuma';
	@override String get saturday => 'Cumartesi';
	@override String get sunday => 'Pazar';
}

// Path: cards.months
class _TranslationsCardsMonthsTr implements TranslationsCardsMonthsEn {
	_TranslationsCardsMonthsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get jan => 'Oca';
	@override String get feb => 'Şub';
	@override String get mar => 'Mar';
	@override String get apr => 'Nis';
	@override String get may => 'May';
	@override String get jun => 'Haz';
	@override String get jul => 'Tem';
	@override String get aug => 'Ağu';
	@override String get sep => 'Eyl';
	@override String get oct => 'Eki';
	@override String get nov => 'Kas';
	@override String get dec => 'Ara';
}

// Path: cards.transaction_status
class _TranslationsCardsTransactionStatusTr implements TranslationsCardsTransactionStatusEn {
	_TranslationsCardsTransactionStatusTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get authorization => 'Yetkilendirme';
	@override String get completed => 'Tamamlandı';
	@override String get refunded => 'İade Edildi';
	@override String get failed => 'Başarısız';
}

// Path: cards.card_pin
class _TranslationsCardsCardPinTr implements TranslationsCardsCardPinEn {
	_TranslationsCardsCardPinTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kart PIN';
	@override String get error_loading => 'PIN yükleme hatası';
	@override String get attention => 'Dikkat';
	@override String get pin_required => 'ATM çekimleri veya çevrimdışı işlemler için PIN gereklidir.';
	@override String get do_not_share => 'Kart güvenliğinizi korumak için PIN\'inizi başkalarıyla paylaşmayın.';
	@override String get change_limit => 'PIN Kodu 6 ayda bir kez değiştirilebilir.';
	@override String get change_pin => 'PIN Değiştir';
}

// Path: cards.transaction_detail
class _TranslationsCardsTransactionDetailTr implements TranslationsCardsTransactionDetailEn {
	_TranslationsCardsTransactionDetailTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'İşlem Detayları';
	@override String get no_details => 'İşlem detayı mevcut değil';
	@override String get retry => 'Tekrar dene';
	@override String get session_expired => 'Oturum süresi doldu';
	@override String get payment_account => 'Ödeme Hesabı';
	@override String get payment_method => 'Ödeme Yöntemi';
	@override String get credit_account => 'Kredi Hesabı';
	@override String get transaction_events => 'İşlem Olayları';
	@override String get date => 'Tarih';
	@override String get card_number => 'Kart Numarası';
	@override String get mcc => 'MCC';
	@override String get eating_place => 'Yemek Yeri';
	@override String get type => 'Tür';
	@override String get channel => 'Kanal';
	@override String get merchant_country => 'Satıcı Ülkesi';
	@override String get transaction_id => 'İşlem ID';
	@override String get principal => 'Ana Para';
	@override String get reversal => 'İptal';
	@override String get refund => 'İade';
}

// Path: cards.card_actions
class _TranslationsCardsCardActionsTr implements TranslationsCardsCardActionsEn {
	_TranslationsCardsCardActionsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get apply_physical => 'Fiziksel Kart Başvurusu';
	@override String get apply_physical_subtitle => 'Fiziksel kartınızı çevrimiçi olarak kaydedin\nATM çekimleri ve POS\nişlemlerini destekler';
	@override String get apply_virtual => 'Sanal Kart Başvurusu';
	@override String get apply_virtual_subtitle => 'Sanal kart için çevrimiçi başvurun';
	@override String get bind_physical => 'Fiziksel Kartı Bağla';
	@override String get bind_physical_subtitle => 'Çevrimdışı bir acenteden alınan\nkartı etkinleştirin';
}

// Path: hub.categories
class _TranslationsHubCategoriesTr implements TranslationsHubCategoriesEn {
	_TranslationsHubCategoriesTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get popular => 'Popüler';
	@override String get card => 'Kart';
	@override String get transaction => 'İşlem';
	@override String get support => 'Destek';
}

// Path: hub.items
class _TranslationsHubItemsTr implements TranslationsHubItemsEn {
	_TranslationsHubItemsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get p2p => 'P2P';
	@override String get referral => 'Referans';
	@override String get gift => 'Hediye';
	@override String get vouchers => 'Kuponlar';
	@override String get credit => 'Kredi';
	@override String get withdraw => 'Çek';
	@override String get apply => 'Başvur';
	@override String get priority => 'Öncelik';
	@override String get deposit => 'Yatır';
	@override String get earn => 'Kazan';
	@override String get send => 'Gönder';
	@override String get receive => 'Al';
	@override String get scan => 'Tara';
	@override String get convert => 'Dönüştür';
	@override String get alert => 'Uyarı';
	@override String get help => 'Yardım';
	@override String get community => 'Topluluk';
	@override String get chat => 'Sohbet';
}

// Path: send.share_labels
class _TranslationsSendShareLabelsTr implements TranslationsSendShareLabelsEn {
	_TranslationsSendShareLabelsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get save => 'Kaydet';
	@override String get x => 'X';
	@override String get telegram => 'Telegram';
	@override String get whatsapp => 'WhatsApp';
	@override String get more => 'Daha fazla';
}

// Path: referral.rules
class _TranslationsReferralRulesTr implements TranslationsReferralRulesEn {
	_TranslationsReferralRulesTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get how_to_refer_title => 'Başarılı bir şekilde nasıl tavsiye edilir';
	@override String get how_to_refer_content => 'Arkadaşlarınızın başarılı bir tavsiye oluşturmak için kayıt sırasında benzersiz tavsiye bağlantınızı kullanması veya tavsiye kimliğinizi girmesi gerekir. Tavsiye yapıldıktan sonra değiştirilemez. Kullanıcılar zaten kayıtlı olduktan sonra tavsiye ilişkisi kurulamaz.';
	@override String get how_to_earn_title => 'Komisyon nasıl kazanılır';
	@override String get how_to_earn_content => 'Bir arkadaşınızı tavsiye edin ve kartlarını etkinleştirdiklerinde hemen komisyon alacaksınız. Ayrıca 30 gün sonra ödenen işlemlerinden sürekli komisyon kazanacaksınız.\n\nEk olarak, 2. Kademe tavsiye programı sunuyoruz. Arkadaşınız başkalarını tavsiye ettiğinde, kazançlarını etkilemeden arkadaşınızın kazandığı komisyondan daha fazlasını alacaksınız.';
	@override String get how_to_earn_more_title => 'Daha fazla komisyon nasıl kazanılır';
	@override String get how_to_earn_more_content => 'Daha fazla komisyon kazanmak için ödül seviyenizi artırın.\n\nArkadaşlarınızı kartlarını etkinleştirmeye davet edin ve Tavsiye sayfasında istediğiniz zaman seviyenizi kontrol edin.';
	@override String get related_statement_title => 'İlgili beyan';
	@override String get related_statement_content => 'Tavsiye programının şartlarını ve koşullarını istediğimiz zaman değiştirebiliriz, lütfen düzenli olarak kontrol ettiğinizden emin olun. Şartlar ve koşullarda değişiklik yaptıktan sonra arkadaşlarınızı tavsiye etmeye devam ederseniz, yeni şartları kabul etmiş sayılırsınız.';
}

// Path: auth.sign_in.validators
class _TranslationsAuthSignInValidatorsTr implements TranslationsAuthSignInValidatorsEn {
	_TranslationsAuthSignInValidatorsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get email_required => 'Lütfen e-postanızı girin';
	@override String get email_invalid => 'Lütfen geçerli bir e-posta girin';
	@override String get password_required => 'Lütfen şifrenizi girin';
}

// Path: auth.sign_up.referal
class _TranslationsAuthSignUpReferalTr implements TranslationsAuthSignUpReferalEn {
	_TranslationsAuthSignUpReferalTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get do_you_have_a_referral_code => 'Tavsiye kodunuz var mı?';
	@override String get enter_your_referral_code => 'Ödül kazanmak için tavsiye kodunuzu girin';
	@override String get enter_referral_code => 'Tavsiye Kodunu Girin ';
	@override String get kContinue => 'Devam Et';
	@override String get congratulations => 'Tebrikler!';
	@override String get you_have_earned => 'Kazandınız';
}

// Path: auth.sign_up.validators
class _TranslationsAuthSignUpValidatorsTr implements TranslationsAuthSignUpValidatorsEn {
	_TranslationsAuthSignUpValidatorsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get password_length => 'Şifre en az 6 karakter olmalıdır';
	@override String get repeat_password_required => 'Lütfen şifrenizi tekrarlayın';
	@override String get password_mismatch => 'Şifreler eşleşmiyor';
}

// Path: auth.biometric.types
class _TranslationsAuthBiometricTypesTr implements TranslationsAuthBiometricTypesEn {
	_TranslationsAuthBiometricTypesTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get face_id => 'Face ID';
	@override String get fingerprint => 'Parmak İzi';
	@override String get biometric => 'Biyometrik';
}

// Path: auth.reset_password.validators
class _TranslationsAuthResetPasswordValidatorsTr implements TranslationsAuthResetPasswordValidatorsEn {
	_TranslationsAuthResetPasswordValidatorsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Lütfen yeni şifrenizi girin';
	@override String get confirm_required => 'Lütfen şifrenizi onaylayın';
	@override String get mismatch => 'Şifreler eşleşmiyor';
}

// Path: auth.phone_login.validators
class _TranslationsAuthPhoneLoginValidatorsTr implements TranslationsAuthPhoneLoginValidatorsEn {
	_TranslationsAuthPhoneLoginValidatorsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get phone_required => 'Please enter your phone number';
	@override String get phone_invalid => 'Please enter a valid phone number';
}

// Path: dashboard.apply_card.virtual_card
class _TranslationsDashboardApplyCardVirtualCardTr implements TranslationsDashboardApplyCardVirtualCardEn {
	_TranslationsDashboardApplyCardVirtualCardTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sanal Kart';
	@override String get subtitle => 'Çevrimiçi veya mağazada temassız ödeme';
}

// Path: dashboard.apply_card.physical_card
class _TranslationsDashboardApplyCardPhysicalCardTr implements TranslationsDashboardApplyCardPhysicalCardEn {
	_TranslationsDashboardApplyCardPhysicalCardTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Fiziksel Kart';
	@override String get subtitle => 'Dokun ve Öde • ATM Çekimi';
}

// Path: dashboard.apply_card.errors
class _TranslationsDashboardApplyCardErrorsTr implements TranslationsDashboardApplyCardErrorsEn {
	_TranslationsDashboardApplyCardErrorsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get virtual_limit => 'Sadece en fazla 2 sanal karta sahip olabilirsiniz.';
	@override String get physical_limit => 'Sadece en fazla 3 fiziksel karta sahip olabilirsiniz.';
	@override String get kyc_required => 'Kart başvurusu yapmak için lütfen kimlik doğrulamasını (KYC) tamamlayın.';
}

// Path: dashboard.deposit.select_currency
class _TranslationsDashboardDepositSelectCurrencyTr implements TranslationsDashboardDepositSelectCurrencyEn {
	_TranslationsDashboardDepositSelectCurrencyTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Para Birimi Seçin';
	@override late final _TranslationsDashboardDepositSelectCurrencyTabsTr tabs = _TranslationsDashboardDepositSelectCurrencyTabsTr._(_root);
	@override late final _TranslationsDashboardDepositSelectCurrencyLocalDescTr local_desc = _TranslationsDashboardDepositSelectCurrencyLocalDescTr._(_root);
}

// Path: dashboard.send.transfer_amount
class _TranslationsDashboardSendTransferAmountTr implements TranslationsDashboardSendTransferAmountEn {
	_TranslationsDashboardSendTransferAmountTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Transfer Tutarı';
	@override String get available => 'Kullanılabilir Bakiye';
	@override String get add_note => 'Not Ekle';
	@override String get confirm => 'Onayla';
}

// Path: dashboard.send.send_to_blonix_user
class _TranslationsDashboardSendSendToBlonixUserTr implements TranslationsDashboardSendSendToBlonixUserEn {
	_TranslationsDashboardSendSendToBlonixUserTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonix Kullanıcısına Gönder';
	@override String get subtitle => 'Hızlı dahili transfer, UID/E-posta/Telefon ile gönder';
}

// Path: dashboard.send.payout
class _TranslationsDashboardSendPayoutTr implements TranslationsDashboardSendPayoutEn {
	_TranslationsDashboardSendPayoutTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Fiat Ödeme';
	@override String get subtitle => 'Kripto gönderin ve banka hesabınıza veya elektronik cüzdanınıza fiat alın';
	@override String get amount_label => 'Gönderilecek Tutar';
	@override String get recipient_label => 'Alıcı Alır';
	@override String get receive_with => 'ile Al';
	@override String get select_recipient => 'Alıcı seç/ekle';
	@override String get fee => 'Ücret';
	@override String get estimated_arrival => 'Tahmini Varış ';
	@override String get check_recipient => 'Kontrol etmek için alıcı seç';
	@override String get error_amount => 'Lütfen geçerli bir tutar girin';
	@override String get available => 'Kullanılabilir 0 USDT';
}

// Path: earn.withdraw.on_chain
class _TranslationsEarnWithdrawOnChainTr implements TranslationsEarnWithdrawOnChainEn {
	_TranslationsEarnWithdrawOnChainTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'On-chain Çekim';
	@override String get subtitle => 'Kriptoyu harici cüzdan adresine transfer et';
}

// Path: earn.withdraw.fiat
class _TranslationsEarnWithdrawFiatTr implements TranslationsEarnWithdrawFiatEn {
	_TranslationsEarnWithdrawFiatTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Fiat Ödeme';
	@override String get subtitle => 'Kripto çekin ve banka hesabınıza fiat alın';
}

// Path: verification.form.hint
class _TranslationsVerificationFormHintTr implements TranslationsVerificationFormHintEn {
	_TranslationsVerificationFormHintTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get first_name => 'Ad Girin';
	@override String get last_name => 'Soyad Girin';
	@override String get date => 'Tarih Seçin';
	@override String get nationality => 'Uyruk Seçin';
	@override String get id_type => 'Kimlik Türü Seçin';
	@override String get id_number => 'Kimlik Numarası Girin';
	@override String get address => 'Adres Girin';
	@override String get city => 'Şehir Girin';
	@override String get country => 'Ülke Girin';
	@override String get post_code => 'Posta Kodu Girin';
}

// Path: dashboard.deposit.select_currency.tabs
class _TranslationsDashboardDepositSelectCurrencyTabsTr implements TranslationsDashboardDepositSelectCurrencyTabsEn {
	_TranslationsDashboardDepositSelectCurrencyTabsTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get all => 'Tümü';
	@override String get crypto => 'Kripto';
	@override String get local => 'Yerel Para Birimi';
}

// Path: dashboard.deposit.select_currency.local_desc
class _TranslationsDashboardDepositSelectCurrencyLocalDescTr implements TranslationsDashboardDepositSelectCurrencyLocalDescEn {
	_TranslationsDashboardDepositSelectCurrencyLocalDescTr._(this._root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get sort_code => 'Sıralama Kodu ve Hesap Numarası';
	@override String get iban => 'IBAN ve Swift/BIC';
}

/// The flat map containing all translations for locale <tr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'welcome.title' => 'Blonix\'e Hoş Geldiniz',
			'onboarding.page1.title' => 'Hızlı ve Kolay Kripto\nÖdeme Çözümü.',
			'onboarding.page1.description' => 'Harcama yöntemleri ve finans yönetimi\ndijital bankalar aracılığıyla',
			'onboarding.page2.title' => 'Güvenli İşlemler\nParmaklarınızın Ucunda',
			'onboarding.page2.description' => 'Harcama yöntemleri ve finans yönetimi\ndijital bankalar aracılığıyla',
			'onboarding.page3.title' => 'Kripto Portföyünüzü\nKolayca Yönetin',
			'onboarding.page3.description' => 'Harcama yöntemleri ve finans yönetimi\ndijital bankalar aracılığıyla',
			'buttons.get_started' => 'Başlayın',
			'buttons.login' => 'Giriş Yap',
			'buttons.continue_action' => 'Devam Et',
			'buttons.sign_up' => 'Kayıt Ol',
			'buttons.register' => 'Kaydol',
			'buttons.send' => 'Gönder',
			'buttons.deposit' => 'Yatır',
			'buttons.scan' => 'Tara',
			'buttons.earn' => 'Kazan',
			'buttons.more' => 'Daha Fazla',
			'buttons.apply_now' => 'Şimdi Başvur',
			'buttons.go_referral' => 'Referansa Git',
			'buttons.cancel' => 'İptal',
			'buttons.logout' => 'Çıkış Yap',
			'buttons.withdraw' => 'Çek',
			'auth.sign_in.title' => 'Hesabınıza Giriş Yapın',
			'auth.sign_in.subtitle' => 'Giriş yapmak için e-posta ve şifrenizi girin',
			'auth.sign_in.email_hint' => 'mailali@gmail.com',
			'auth.sign_in.email_label' => 'E-posta',
			'auth.sign_in.password_hint' => '***********',
			'auth.sign_in.password_label' => 'Şifre',
			'auth.sign_in.forgot_password' => 'Şifrenizi mi unuttunuz?',
			'auth.sign_in.no_account' => 'Hesabınız yok mu? ',
			'auth.sign_in.or_login_with' => 'Veya şununla giriş yapın',
			'auth.sign_in.google_title' => 'Google',
			'auth.sign_in.phone_title' => 'Telefon Numarası',
			'auth.sign_in.validators.email_required' => 'Lütfen e-postanızı girin',
			'auth.sign_in.validators.email_invalid' => 'Lütfen geçerli bir e-posta girin',
			'auth.sign_in.validators.password_required' => 'Lütfen şifrenizi girin',
			'auth.sign_up.title' => 'Kayıt Ol',
			'auth.sign_up.subtitle' => 'Devam etmek için bir hesap oluşturun!',
			'auth.sign_up.repeat_password_hint' => '***********',
			'auth.sign_up.repeat_password_label' => 'Şifreyi Tekrarla',
			'auth.sign_up.already_account' => 'Zaten hesabınız var mı? ',
			'auth.sign_up.any_referral' => 'Herhangi bir Tavsiye? ',
			'auth.sign_up.apply_code' => 'Kodu Uygula',
			'auth.sign_up.referal.do_you_have_a_referral_code' => 'Tavsiye kodunuz var mı?',
			'auth.sign_up.referal.enter_your_referral_code' => 'Ödül kazanmak için tavsiye kodunuzu girin',
			'auth.sign_up.referal.enter_referral_code' => 'Tavsiye Kodunu Girin ',
			'auth.sign_up.referal.kContinue' => 'Devam Et',
			'auth.sign_up.referal.congratulations' => 'Tebrikler!',
			'auth.sign_up.referal.you_have_earned' => 'Kazandınız',
			'auth.sign_up.or_sign_up_with' => 'Veya şununla kayıt olun',
			'auth.sign_up.validators.password_length' => 'Şifre en az 6 karakter olmalıdır',
			'auth.sign_up.validators.repeat_password_required' => 'Lütfen şifrenizi tekrarlayın',
			'auth.sign_up.validators.password_mismatch' => 'Şifreler eşleşmiyor',
			'auth.logout_dialog.title' => 'Çıkış Yap',
			'auth.logout_dialog.content' => 'Çıkış yapmak istediğinizden emin misiniz?',
			'auth.biometric.title' => 'Blonix Kilidini Aç',
			'auth.biometric.subtitle' => ({required Object biometricType}) => 'Hesabınıza erişmek için ${biometricType} kullanın',
			'auth.biometric.types.face_id' => 'Face ID',
			'auth.biometric.types.fingerprint' => 'Parmak İzi',
			'auth.biometric.types.biometric' => 'Biyometrik',
			'auth.biometric.error_auth' => 'Kimlik doğrulama başarısız. Lütfen tekrar deneyin.',
			'auth.biometric.error_generic' => 'Bir hata oluştu. Lütfen tekrar deneyin.',
			'auth.biometric.try_again' => 'Tekrar Dene',
			'auth.forgot_password.title' => 'Şifremi Unuttum',
			'auth.forgot_password.subtitle' => 'Şifre sıfırlama için OTP almak üzere e-postanızı girin',
			'auth.forgot_password.send_otp' => 'OTP Gönder',
			'auth.otp.title' => 'Doğrulama',
			'auth.otp.subtitle' => 'Doğrulama kodunu e-postanıza gönderdik',
			'auth.otp.validator' => 'Lütfen geçerli bir 6 haneli kod girin',
			'auth.otp.error_missing_password' => 'Kayıt için şifre eksik',
			'auth.reset_password.title' => 'Şifreyi Sıfırla',
			'auth.reset_password.subtitle' => 'Yeni bir şifre girin ve giriş yapın',
			'auth.reset_password.new_password_label' => 'Yeni Şifre',
			'auth.reset_password.confirm_password_label' => '*Yeni Şifreyi Onayla',
			'auth.reset_password.change_button' => 'Şifreyi Değiştir',
			'auth.reset_password.validators.required' => 'Lütfen yeni şifrenizi girin',
			'auth.reset_password.validators.confirm_required' => 'Lütfen şifrenizi onaylayın',
			'auth.reset_password.validators.mismatch' => 'Şifreler eşleşmiyor',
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
			'dashboard.title' => 'Panelim',
			'dashboard.total_balance' => 'TOPLAM BAKİYE',
			'dashboard.transaction_history' => 'İşlem Geçmişi',
			'dashboard.monthly' => 'Aylık',
			'dashboard.apply_card.apply_for' => 'Başvur',
			'dashboard.apply_card.card_today' => 'Kart Bugün!',
			'dashboard.apply_card.subtitle' => 'Kripto harcama yolculuğunuza bugün başlayın',
			'dashboard.apply_card.title' => 'Kart Seç',
			'dashboard.apply_card.virtual_card.title' => 'Sanal Kart',
			'dashboard.apply_card.virtual_card.subtitle' => 'Çevrimiçi veya mağazada temassız ödeme',
			'dashboard.apply_card.physical_card.title' => 'Fiziksel Kart',
			'dashboard.apply_card.physical_card.subtitle' => 'Dokun ve Öde • ATM Çekimi',
			'dashboard.apply_card.apply_button' => 'Kart Başvurusu • ',
			'dashboard.apply_card.price' => '10 USD',
			'dashboard.apply_card.errors.virtual_limit' => 'Sadece en fazla 2 sanal karta sahip olabilirsiniz.',
			'dashboard.apply_card.errors.physical_limit' => 'Sadece en fazla 3 fiziksel karta sahip olabilirsiniz.',
			'dashboard.apply_card.errors.kyc_required' => 'Kart başvurusu yapmak için lütfen kimlik doğrulamasını (KYC) tamamlayın.',
			'dashboard.physical_card.title' => 'Fiziksel kartınızı şimdi alın!',
			'dashboard.physical_card.subtitle' => 'Seçebileceğiniz 20\'den fazla kartımız var. Kartınızı şimdi seçin!',
			'dashboard.team_up.deal' => 'Takım Fırsatı',
			'dashboard.team_up.title' => 'Takım Olun\n%30 İndirim',
			'dashboard.team_up.subtitle' => 'Arkadaşlarınızla katılın ve birlikte indirimlerin tadını çıkarın',
			'dashboard.deposit.title' => 'Yatır',
			'dashboard.deposit.amount_label' => 'Yatırma Tutarı',
			'dashboard.deposit.enter_amount' => 'Tutar Girin',
			'dashboard.deposit.min_max_limit' => '0.01 USD - 50000 USD',
			'dashboard.deposit.button' => 'Para Gönder',
			'dashboard.deposit.get_code' => 'Kod Al',
			'dashboard.deposit.code_subtitle' => 'Yatırmak için QR kodunu tarayın',
			'dashboard.deposit.copy_address' => 'Adresi Kopyala',
			'dashboard.deposit.save_image' => 'Resmi Kaydet',
			'dashboard.deposit.deposit_code_title' => 'Yatırma Kodu',
			'dashboard.deposit.enter_code_label' => 'Yatırma Kodunu Girin',
			'dashboard.deposit.code_hint' => 'kod',
			'dashboard.deposit.coming_soon' => 'Yakında',
			'dashboard.deposit.select_currency.title' => 'Para Birimi Seçin',
			'dashboard.deposit.select_currency.tabs.all' => 'Tümü',
			'dashboard.deposit.select_currency.tabs.crypto' => 'Kripto',
			'dashboard.deposit.select_currency.tabs.local' => 'Yerel Para Birimi',
			'dashboard.deposit.select_currency.local_desc.sort_code' => 'Sıralama Kodu ve Hesap Numarası',
			'dashboard.deposit.select_currency.local_desc.iban' => 'IBAN ve Swift/BIC',
			'dashboard.send.title' => 'Blonix Kullanıcısına Gönderildi',
			'dashboard.send.new_recipient' => 'Yeni Alıcı',
			'dashboard.send.recent_recipient' => 'Son Alıcı',
			'dashboard.send.no_data' => 'Veri Yok',
			'dashboard.send.next' => 'İleri',
			'dashboard.send.receive' => 'Al',
			'dashboard.send.transfer_amount.title' => 'Transfer Tutarı',
			'dashboard.send.transfer_amount.available' => 'Kullanılabilir Bakiye',
			'dashboard.send.transfer_amount.add_note' => 'Not Ekle',
			'dashboard.send.transfer_amount.confirm' => 'Onayla',
			'dashboard.send.recipient' => 'Alıcı',
			'dashboard.send.success_title' => 'Başarıyla gönderildi',
			'dashboard.send.send_to_blonix_user.title' => 'Blonix Kullanıcısına Gönder',
			'dashboard.send.send_to_blonix_user.subtitle' => 'Hızlı dahili transfer, UID/E-posta/Telefon ile gönder',
			'dashboard.send.payout.title' => 'Fiat Ödeme',
			'dashboard.send.payout.subtitle' => 'Kripto gönderin ve banka hesabınıza veya elektronik cüzdanınıza fiat alın',
			'dashboard.send.payout.amount_label' => 'Gönderilecek Tutar',
			'dashboard.send.payout.recipient_label' => 'Alıcı Alır',
			'dashboard.send.payout.receive_with' => 'ile Al',
			'dashboard.send.payout.select_recipient' => 'Alıcı seç/ekle',
			'dashboard.send.payout.fee' => 'Ücret',
			'dashboard.send.payout.estimated_arrival' => 'Tahmini Varış ',
			'dashboard.send.payout.check_recipient' => 'Kontrol etmek için alıcı seç',
			'dashboard.send.payout.error_amount' => 'Lütfen geçerli bir tutar girin',
			'dashboard.send.payout.available' => 'Kullanılabilir 0 USDT',
			'dashboard.send.add_recipient' => 'Alıcı Ekle',
			'dashboard.send.recipient_name' => 'Alıcı Adı',
			'dashboard.send.enter_name' => 'Ad Girin',
			'dashboard.send.bank_name' => 'Banka Adı',
			'dashboard.send.enter_bank_name' => 'Banka Adını Girin',
			'dashboard.send.swift_code' => 'SWIFT Kodu',
			'dashboard.send.enter_swift_code' => 'SWIFT Kodunu Girin',
			'dashboard.send.account_number' => 'Hesap Numarası',
			'dashboard.send.enter_account_number' => 'Hesap Numarasını Girin',
			'earn.withdraw.title' => 'Çek',
			'earn.withdraw.enter_amount' => 'Tutar Girin',
			'earn.withdraw.select_network' => 'Ağ Seçin',
			'earn.withdraw.success_title' => 'Çekim Başarılı',
			'earn.withdraw.success_subtitle' => 'Çekim talebiniz başarıyla işlendi.',
			'earn.withdraw.on_chain.title' => 'On-chain Çekim',
			'earn.withdraw.on_chain.subtitle' => 'Kriptoyu harici cüzdan adresine transfer et',
			'earn.withdraw.fiat.title' => 'Fiat Ödeme',
			'earn.withdraw.fiat.subtitle' => 'Kripto çekin ve banka hesabınıza fiat alın',
			'profile.title' => 'Profil',
			'profile.loading' => 'Yükleniyor...',
			'profile.referral.title' => 'Referans',
			'profile.referral.subtitle' => 'Tavsiye Et ve %40\'a Varan Komisyon Kazan.',
			'profile.security.header' => 'Güvenlik Ayarları',
			'profile.security.title' => 'Güvenlik',
			'profile.security.status' => 'Orta',
			'profile.security.app_lock_desc' => 'Uygulama Kilidi biyometrik kilidi açmayı ve jest şifresini destekler. İzinlerinizi doğrulamak için etkinleştirdiğiniz kilidi açma yöntemini kullanacağız.',
			'profile.payment.header' => 'Ödeme Ayarları',
			'profile.payment.priority' => 'Ödeme Önceliği',
			'profile.payment.account_priority' => 'Hesap Önceliği',
			'profile.payment.low_balance' => 'Düşük Bakiye Uyarısı',
			'profile.general.header' => 'Genel',
			'profile.general.settings' => 'Ayarlar',
			'profile.general.language' => 'Dil',
			'profile.general.support' => 'Destek Merkezi',
			'profile.general.community' => 'Topluluk',
			'profile.general.share' => 'Paylaş',
			'profile.general.about' => 'Hakkımızda',
			'profile.general.terms_and_conditions' => 'Şartlar ve Koşullar',
			'profile.general.privacy_policy' => 'Gizlilik Politikası',
			'profile.action.logout' => 'Çıkış Yap',
			'profile.change_email' => 'E-postayı Değiştir',
			'profile.new_email_address' => 'Yeni E-posta Adresi',
			'profile.enter_new_email' => 'Yeni e-posta girin',
			'profile.otp_code' => 'OTP Kodu',
			'profile.send_otp' => 'OTP Gönder',
			'profile.verify_update' => 'Doğrula ve Güncelle',
			'profile.uid' => 'UID',
			'profile.set_nickname' => 'Takma Ad Belirle',
			'profile.enter_nickname' => 'Takma ad girin',
			'profile.identity_verification' => 'Kimlik Doğrulama',
			'profile.account_verification' => 'Hesap Doğrulama',
			'profile.save' => 'Kaydet',
			'profile.delete_account' => 'Hesabı Sil',
			'profile.profile' => 'Profil',
			'profile.no_nickname' => 'Takma Ad Yok',
			'profile.uid_label' => 'UID :',
			'profile.uid_copied' => 'UID panoya kopyalandı',
			'verification.title' => 'Hesap Doğrulama',
			'verification.intro.title' => 'Kimlik, Yüz Taraması,\nBelge Doğrulaması\niçin Hazırlanın',
			'verification.intro.id_scan_title' => 'Kimlik Taraması',
			'verification.intro.id_scan_desc' => 'Lütfen net ve eksiksiz bir görüntü yakalayın',
			'verification.intro.face_scan_title' => 'Yüz Taraması',
			'verification.intro.face_scan_desc' => 'Selfie\'nizin kimlik fotoğrafınızla net bir şekilde eşleştiğinden emin olun',
			'verification.intro.button' => 'Doğrulamayı Başlat',
			'verification.form.title' => 'Kimlik Tara',
			'verification.form.subtitle' => 'Lütfen aşağıdaki bilgileri girin',
			'verification.form.first_name' => 'Ad',
			'verification.form.last_name' => 'Soyad',
			'verification.form.dob' => 'Doğum Tarihi',
			'verification.form.nationality' => 'Uyruk',
			'verification.form.id_type' => 'Kimlik Türü',
			'verification.form.id_number' => 'Kimlik Numarası',
			'verification.form.address' => 'Adres',
			'verification.form.city' => 'Şehir',
			'verification.form.country' => 'Ülke',
			'verification.form.post_code' => 'Posta Kodu',
			'verification.form.hint.first_name' => 'Ad Girin',
			'verification.form.hint.last_name' => 'Soyad Girin',
			'verification.form.hint.date' => 'Tarih Seçin',
			'verification.form.hint.nationality' => 'Uyruk Seçin',
			'verification.form.hint.id_type' => 'Kimlik Türü Seçin',
			'verification.form.hint.id_number' => 'Kimlik Numarası Girin',
			'verification.form.hint.address' => 'Adres Girin',
			'verification.form.hint.city' => 'Şehir Girin',
			'verification.form.hint.country' => 'Ülke Girin',
			'verification.form.hint.post_code' => 'Posta Kodu Girin',
			'verification.form.button' => 'Devam Et',
			'verification.scan.title_id' => 'Kimlik Tara',
			'verification.scan.desc_id' => 'Lütfen net ve eksiksiz bir görüntü yakalayın',
			'verification.scan.title_face' => 'Yüz Taraması',
			'verification.scan.desc_face' => 'Selfie\'nizin kimlik fotoğrafınızla net bir şekilde eşleştiğinden emin olun',
			'verification.scan.step_front' => 'Ön Yüz',
			'verification.scan.step_back' => 'Arka Yüz',
			'verification.scan.upload_hint' => 'Kimliğinizin net bir ön yüz fotoğrafını yükleyin',
			'verification.scan.confirm' => 'Görüntü ile devam etmek istiyor musunuz?',
			'verification.scan.capture_image' => 'Görüntü Yakala',
			'verification.scan.capture_face' => 'Yüz Yakala',
			'verification.scan.take_again' => 'Tekrar Çek',
			'verification.scan.continue_action' => 'Devam Et',
			'verification.scan.upload_id_back' => 'Lütfen kimliğin arka yüz görüntüsünü yükleyin',
			'verification.scan.upload_id_front' => 'Lütfen kimliğin ön yüz görüntüsünü yükleyin',
			'verification.steps.follow_steps' => 'Hesabınızı doğrulamak için adımları takip edin',
			'verification.steps.personal_information' => 'Kişisel bilgiler',
			'verification.steps.kContinue' => 'Devam et',
			'verification.steps.start_over' => 'Baştan başla',
			'verification.steps.go_to_home' => 'Ana Sayfaya Git',
			'verification.steps.liveness_check' => 'Canlılık Kontrolü',
			'verification.steps.follow_instructions' => 'Lütfen ekrandaki talimatları takip edin.',
			'verification.steps.camera' => 'Kamera',
			'verification.steps.gallery' => 'Galeri',
			'verification.steps.coming_soon' => 'Yakında',
			'verification.steps.step_coming_soon' => 'Adım {currentStep} Yakında',
			'verification.steps.verified' => 'Doğrulandı',
			'verification.steps.in_progress' => 'İşlemde',
			'verification.steps.rejected' => 'Reddedildi',
			'verification.steps.verified_success' => 'Kimliğiniz başarıyla doğrulandı.',
			'verification.steps.verification_under_process' => 'Doğrulama işlemde, yakında size bildireceğiz',
			'verification.steps.verification_rejected' => 'Doğrulamanız reddedildi. Yardım için lütfen destek ile iletişime geçin.',
			'verification.steps.facial_recognition' => 'Yüz Tanıma',
			'verification.steps.continue_action' => 'Devam et',
			'verification.steps.kyc_submitted_successfully' => 'KYC başarıyla gönderildi',
			'card_detail.expiry_date' => 'Son Kullanma Tarihi',
			'card_detail.card_holder' => 'Kart Sahibi',
			'card_detail.cvv_code' => 'CVV Kodu',
			'card_detail.virtual_card' => 'Sanal Kart',
			'card_detail.physical_card' => 'Fiziksel Kart',
			'card_settings.title' => 'Ayarlar',
			'card_settings.virtual_card' => 'Sanal Kart',
			'card_settings.physical_card' => 'Fiziksel Kart',
			'card_settings.card_number_cvv' => 'Kart Numarası ve CVV',
			'card_settings.pin_atm' => 'PIN / ATM Çekim Şifresi',
			'card_settings.freeze_card' => 'Kartı Dondur',
			'card_settings.limit' => 'Limit',
			'card_settings.change_card_name' => 'Kart İsmini Değiştir',
			'card_settings.close_card' => 'Kartı Kapat',
			'limits.title' => 'Limitler',
			'limits.non_atm' => 'ATM Dışı İşlemler',
			'limits.per_transaction' => 'İşlem Başına Limit',
			'limits.daily' => 'Günlük Limit',
			'limits.monthly' => 'Aylık Limit',
			'limits.yearly_limit' => 'Yıllık Limit',
			'limits.failed_to_load' => 'Limitler yüklenemedi',
			'close_card.title' => 'Kartınızı Kapatın',
			'close_card.attention' => 'Dikkat:',
			'close_card.point_1' => '1. Kart kapatma işlemi geri alınamaz',
			'close_card.point_2' => '2. Kartı kapatmak için 2 USD işlem ücreti alınacaktır',
			'close_card.point_3' => '3. Kartı kapatmadan önce, ücreti ödemek için kart bakiyesinin 2 USD olması gerektiğini lütfen unutmayın, aksi takdirde kart kapatma başarısız olur',
			'close_card.confirm' => 'Onayla',
			'close_card.closed_successfully' => 'Kart başarıyla kapatıldı',
			'change_card_name.title' => 'Kart İsmini Değiştir',
			'change_card_name.description' => 'Bu kartın ismini düzenleyebilirsiniz, lütfen aşağıya girin',
			'change_card_name.label' => 'Kart İsmi',
			'change_card_name.confirm' => 'Onayla',
			'change_card_name.cancel' => 'İptal',
			'bind_card.title' => 'Kartınızı Bağlayın',
			'bind_card.activation_code' => 'Aktivasyon Kodu',
			'bind_card.activation_code_hint' => 'Lütfen Girin',
			'bind_card.last_four_digits' => 'Kartın son dört hanesi',
			'bind_card.last_four_digits_hint' => 'Lütfen Girin',
			'bind_card.attention' => 'Dikkat',
			'bind_card.points.p1' => '1. Kartı bağladıktan sonra otomatik olarak aktif olacaktır. Yetersiz bakiye ve risk kontrolü tetiklemesi nedeniyle işlem başarısızlığını önlemek için kullanmadan önce lütfen yükleme yapın.',
			'bind_card.points.p2' => '2. Lütfen bilgilerin doğru olduğunu onaylayın. Kartı başarıyla ekledikten sonra, doğrulama bilgileriniz bu karta bağlanacaktır.',
			'bind_card.points.p3' => '3. Aktivasyon kodu paketin üzerindedir. Lütfen aktivasyondan önce paketi atmayın!',
			'bind_card.next' => 'İleri',
			'bind_card.confirm_title' => 'Kart Bağlamayı Onayla',
			'bind_card.card_details' => 'Kart Detayları',
			'bind_card.card_number' => 'Kart Numarası',
			'bind_card.contact_info' => 'İletişim Bilgileri',
			'bind_card.verify_info' => 'Lütfen tüm bilgilerin doğru olduğunu doğrulayın. Kartı başarıyla bağladıktan sonra, bilgileriniz bu karta bağlanacaktır.',
			'bind_card.bind_btn' => 'Kartı Bağla',
			'bind_card.bound_success' => 'Kart başarıyla bağlandı ve etkinleştirildi!',
			'bind_card.failed_card_id' => 'Kart ID\'si alınamadı',
			'bind_card.dont_go_back' => 'Lütfen kart işleminiz tamamlanana kadar geri dönmeyin',
			'bind_card.exact_4_digits' => 'Tam olarak 4 haneli olmalıdır',
			'bind_card.billing_req' => 'Fatura adresi gereklidir',
			'security.title' => 'Güvenlik',
			'security.security_level.title' => 'Güvenlik Seviyesi',
			'security.security_level.subtitle' => 'Hesap güvenliğinizi artırın',
			'security.authentication_methods.title' => 'Kimlik Doğrulama Yöntemleri',
			'security.authentication_methods.passkey' => 'Geçiş Anahtarı',
			'security.authentication_methods.google_authenticator' => 'Google Authenticator',
			'security.authentication_methods.email' => 'E-posta',
			'security.authentication_methods.phone' => 'Telefon',
			'security.phone_authentication.add_phone_number' => 'Telefon numarası ekle',
			'security.phone_authentication.change_phone_number' => 'Telefon numarasını değiştir',
			'security.phone_authentication.no_phone_number' => 'Telefon numarası eklenmedi',
			'security.phone_authentication.phone_number_label' => 'Telefon Numarası',
			'security.phone_authentication.phone_number_hint' => 'Telefon numarasını girin',
			'security.phone_authentication.phone_required' => 'Lütfen telefon numaranızı girin',
			'security.phone_authentication.phone_invalid' => 'Lütfen geçerli bir telefon numarası girin',
			'security.phone_authentication.verify_update' => 'Doğrula ve Güncelle',
			'security.advanced_security.title' => 'Gelişmiş Güvenlik',
			'security.advanced_security.devices' => 'Cihazlar',
			'security.advanced_security.change_password' => 'Şifreyi Değiştir',
			'security.advanced_security.app_lock' => 'Uygulama Kilidi',
			'security.advanced_security.card_privacy_control' => 'Kart Gizlilik Kontrolü',
			'security.advanced_security.device' => 'Cihaz',
			'security.advanced_security.no_devices_found' => 'Cihaz bulunamadı',
			'security.advanced_security.device_warning' => 'Olağandışı bir aktivite tespit ederseniz, hesap güvenliğini sağlamak için hemen şifrenizi güncelleyin. Güncellemeden sonra tüm cihazlardan çıkış yapılacaksınız.',
			'security.advanced_security.remove_device_confirm' => 'Bu cihazı kaldırmak istediğinizden emin misiniz? Bu işlem geri alınamaz.',
			'security.advanced_security.remove_device' => 'Cihazı Kaldır',
			'security.advanced_security.removing' => 'Kaldırılıyor...',
			'security.advanced_security.remove' => 'Kaldır',
			'security.advanced_security.logout_from_all_devices' => 'Tüm cihazlardan çıkış yap',
			'security.advanced_security.app_lock_desc' => 'Uygulama kilidi biyometrik kilidi açmayı ve jest şifresini destekler. İzinlerinizi doğrulamak için etkinleştirdiğiniz kilidi açma yöntemini kullanacağız.',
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
			'security.account_management.title' => 'Hesap Yönetimi',
			'security.account_management.account_enabled' => 'Hesap Etkin',
			'security.account_management.delete_account' => 'Hesabı Sil',
			'create_passkey.title' => 'Geçiş Anahtarı Oluştur',
			'create_passkey.no_password_title' => 'Şifre veya doğrulama kodu gerekmez',
			'create_passkey.no_password_subtitle' => 'Hesabınıza yalnızca yüz tanıma veya parmak izi ile erişin.',
			'create_passkey.more_secure_title' => 'Şifreden daha güvenli',
			'create_passkey.more_secure_subtitle' => 'Cihazınıza dayalı varlık güvenliğini sağlayın',
			'create_passkey.cross_device_title' => 'Cihazlar arası kullanım',
			'create_passkey.cross_device_subtitle' => 'Senkronize edilmiş cihazlarınızda aynı geçiş anahtarını kullanın.',
			'create_passkey.add_new_passkey' => 'Yeni Geçiş Anahtarı Ekle',
			'cards.title' => 'Kartlar',
			'cards.virtual_card' => 'Sanal Kart',
			'cards.physical_card' => 'Fiziksel Kart',
			'cards.card_balance' => 'KART BAKİYESİ',
			'cards.no_transactions' => 'Henüz işlem yok',
			'cards.load_more' => 'Daha Fazla Yükle',
			'cards.transaction_history' => 'İşlem Geçmişi',
			'cards.yearly' => 'Yıllık',
			'cards.actions.top_up' => 'Yükle',
			'cards.actions.view' => 'Görüntüle',
			'cards.actions.settings' => 'Ayarlar',
			'cards.actions.new_card' => 'Yeni Kart',
			'cards.top_up.title' => 'Yükle',
			'cards.top_up.amount_label' => 'Yükleme Tutarı',
			'cards.top_up.min_amount' => 'Min. 10 USD',
			'cards.top_up.fees' => 'Ücretler',
			'cards.top_up.received_amount' => 'Alınan Tutar',
			'cards.top_up.confirm' => 'Onayla',
			'cards.top_up.max' => 'Maks',
			'cards.top_up.success' => 'Para Yatırma Başarılı',
			'cards.top_up.error_generic' => 'Bir şeyler yanlış gitti',
			'cards.details.title' => 'Kart Detayları',
			'cards.details.security_info_title' => 'Güvenlik Bilgileri',
			'cards.details.security_info_desc' => 'Bu detaylar güvenli bir şekilde alınır ve bu ekrandan ayrılana kadar görünür.',
			'cards.details.copy_number' => 'Kart Numarası',
			'cards.details.copy_expiry' => 'Son Kullanma Tarihi',
			'cards.details.copy_cvv' => 'CVV Kodu',
			'cards.details.copied_success' => ({required Object label}) => '${label} panoya kopyalandı',
			'cards.days.monday' => 'Pazartesi',
			'cards.days.tuesday' => 'Salı',
			'cards.days.wednesday' => 'Çarşamba',
			'cards.days.thursday' => 'Perşembe',
			'cards.days.friday' => 'Cuma',
			'cards.days.saturday' => 'Cumartesi',
			'cards.days.sunday' => 'Pazar',
			'cards.months.jan' => 'Oca',
			'cards.months.feb' => 'Şub',
			'cards.months.mar' => 'Mar',
			'cards.months.apr' => 'Nis',
			'cards.months.may' => 'May',
			'cards.months.jun' => 'Haz',
			'cards.months.jul' => 'Tem',
			'cards.months.aug' => 'Ağu',
			'cards.months.sep' => 'Eyl',
			'cards.months.oct' => 'Eki',
			'cards.months.nov' => 'Kas',
			'cards.months.dec' => 'Ara',
			'cards.transaction_status.authorization' => 'Yetkilendirme',
			'cards.transaction_status.completed' => 'Tamamlandı',
			'cards.transaction_status.refunded' => 'İade Edildi',
			'cards.transaction_status.failed' => 'Başarısız',
			'cards.card_pin.title' => 'Kart PIN',
			'cards.card_pin.error_loading' => 'PIN yükleme hatası',
			'cards.card_pin.attention' => 'Dikkat',
			'cards.card_pin.pin_required' => 'ATM çekimleri veya çevrimdışı işlemler için PIN gereklidir.',
			'cards.card_pin.do_not_share' => 'Kart güvenliğinizi korumak için PIN\'inizi başkalarıyla paylaşmayın.',
			'cards.card_pin.change_limit' => 'PIN Kodu 6 ayda bir kez değiştirilebilir.',
			'cards.card_pin.change_pin' => 'PIN Değiştir',
			'cards.transaction_detail.title' => 'İşlem Detayları',
			'cards.transaction_detail.no_details' => 'İşlem detayı mevcut değil',
			'cards.transaction_detail.retry' => 'Tekrar dene',
			'cards.transaction_detail.session_expired' => 'Oturum süresi doldu',
			'cards.transaction_detail.payment_account' => 'Ödeme Hesabı',
			'cards.transaction_detail.payment_method' => 'Ödeme Yöntemi',
			'cards.transaction_detail.credit_account' => 'Kredi Hesabı',
			'cards.transaction_detail.transaction_events' => 'İşlem Olayları',
			'cards.transaction_detail.date' => 'Tarih',
			'cards.transaction_detail.card_number' => 'Kart Numarası',
			'cards.transaction_detail.mcc' => 'MCC',
			'cards.transaction_detail.eating_place' => 'Yemek Yeri',
			'cards.transaction_detail.type' => 'Tür',
			'cards.transaction_detail.channel' => 'Kanal',
			'cards.transaction_detail.merchant_country' => 'Satıcı Ülkesi',
			'cards.transaction_detail.transaction_id' => 'İşlem ID',
			'cards.transaction_detail.principal' => 'Ana Para',
			'cards.transaction_detail.reversal' => 'İptal',
			'cards.transaction_detail.refund' => 'İade',
			'cards.card_actions.apply_physical' => 'Fiziksel Kart Başvurusu',
			'cards.card_actions.apply_physical_subtitle' => 'Fiziksel kartınızı çevrimiçi olarak kaydedin\nATM çekimleri ve POS\nişlemlerini destekler',
			'cards.card_actions.apply_virtual' => 'Sanal Kart Başvurusu',
			'cards.card_actions.apply_virtual_subtitle' => 'Sanal kart için çevrimiçi başvurun',
			'cards.card_actions.bind_physical' => 'Fiziksel Kartı Bağla',
			'cards.card_actions.bind_physical_subtitle' => 'Çevrimdışı bir acenteden alınan\nkartı etkinleştirin',
			'bottom_nav.home' => 'Ana Sayfa',
			'bottom_nav.card' => 'Kart',
			'bottom_nav.benefits' => 'Avantajlar',
			'bottom_nav.hub' => 'Merkez',
			'hub.categories.popular' => 'Popüler',
			'hub.categories.card' => 'Kart',
			'hub.categories.transaction' => 'İşlem',
			'hub.categories.support' => 'Destek',
			'hub.items.p2p' => 'P2P',
			'hub.items.referral' => 'Referans',
			'hub.items.gift' => 'Hediye',
			'hub.items.vouchers' => 'Kuponlar',
			'hub.items.credit' => 'Kredi',
			'hub.items.withdraw' => 'Çek',
			'hub.items.apply' => 'Başvur',
			'hub.items.priority' => 'Öncelik',
			'hub.items.deposit' => 'Yatır',
			'hub.items.earn' => 'Kazan',
			'hub.items.send' => 'Gönder',
			'hub.items.receive' => 'Al',
			'hub.items.scan' => 'Tara',
			'hub.items.convert' => 'Dönüştür',
			'hub.items.alert' => 'Uyarı',
			'hub.items.help' => 'Yardım',
			'hub.items.community' => 'Topluluk',
			'hub.items.chat' => 'Sohbet',
			'hub.coming_soon' => 'Yakında',
			'hub.got_it' => 'Anladım',
			'hub.working_hard' => 'Bu özelliği size yakında sunmak için çok çalışıyoruz. Güncellemeler için bizi takip edin!',
			_ => null,
		} ?? switch (path) {
			'success_screen.payment_to' => 'Ödeme',
			'success_screen.amount' => 'Tutar',
			'success_screen.transition_info' => 'Geçiş Bilgileri',
			'success_screen.view_details' => 'Geçiş detaylarınızı görüntüleyin',
			'success_screen.back_home' => 'Ana Sayfaya Dön',
			'benefits.title' => 'Avantajlar',
			'benefits.send_amount' => 'Gönderilecek Tutar',
			'benefits.share_qr' => 'QR Kodu Paylaş',
			'benefits.hot_picks' => 'Popüler Seçimler',
			'benefits.refer_earn' => 'Tavsiye Et\n& Kazan',
			'benefits.commission' => '%40\'a Kadar\nKomisyon!',
			'benefits.total_earned' => 'Toplam Kazanç (USDT)',
			'benefits.friends_referred' => 'Tavsiye Edilen Arkadaşlar',
			'benefits.exclusive_offers' => 'Özel Teklifler',
			'benefits.limited_sale' => 'Sınırlı Satış \n%30 indirim',
			'benefits.lets_invite' => 'Davet Edelim',
			'benefits.referral_challenge' => 'Tavsiye\nMeydan Okuması',
			'benefits.limited_offer' => 'Sınırlı Teklif',
			'benefits.use_p2p' => 'P2P Kullan',
			'benefits.get_free' => 'Ücretsiz Al',
			'benefits.card' => 'Kart',
			'benefits.p2p_desc' => 'Blonix Kartımızı ÜCRETSİZ\nalmak için sınırlı süreli teklif!',
			'benefits.last_period' => 'Son Dönem: 25 - 12 - 2025',
			'apply_card.title' => 'Kart Başvuru Siparişi',
			'apply_card.in_progress' => 'Devam Ediyor',
			'apply_card.in_progress_desc' => 'Başvurunuz işlem aşamasında, yakında bir güncelleme alacaksınız',
			'apply_card.back_home' => 'Ana Sayfaya Dön',
			'apply_card.success' => 'Başvuru Başarılı',
			'apply_card.success_desc' => 'Başvurunuz başarıyla tamamlandı,\nBLONIX Kartınızı kullanmaya başlayabilirsiniz',
			'apply_card.view_card' => 'Kartı Görüntüle',
			'apply_card.billing_address' => 'Fatura Adresi',
			'apply_card.postal_address' => 'Posta Adresi',
			'apply_card.country_region' => 'Ülke veya Bölge',
			'apply_card.search' => 'Ara',
			'apply_card.start_typing' => 'Aramak için yazmaya başlayın',
			'apply_card.title_label' => 'Ünvan',
			'apply_card.first_name' => 'Ad',
			'apply_card.last_name' => 'Soyad',
			'apply_card.city' => 'Şehir (İngilizce)',
			'apply_card.province' => 'İl/Eyalet',
			'apply_card.email' => 'Email',
			'apply_card.required' => 'Gerekli',
			'apply_card.invalid_email' => 'Geçersiz email',
			'apply_card.address_label' => 'Adres (İngilizce)',
			'apply_card.postal_code' => 'Posta Kodu',
			'apply_card.phone_number' => 'Telefon Numarası',
			'apply_card.continue_btn' => 'Devam Et',
			'apply_card.pay' => 'Öde',
			'apply_card.type' => 'Tür',
			'apply_card.virtual_card' => 'Sanal Kart',
			'apply_card.physical_card' => 'Fiziksel Kart',
			'apply_card.subtotal' => 'Ara Toplam',
			'apply_card.promo_code' => 'Promosyon Kodu',
			'apply_card.enter_promo' => 'Promosyon kodunu girin',
			'apply_card.discount' => 'İndirim',
			'apply_card.total' => 'Toplam',
			'apply_card.add_billing_err' => 'Lütfen fatura adresini ekleyin',
			'apply_card.add_postal_err' => 'Lütfen posta adresini ekleyin',
			'apply_card.success_msg' => 'Kart başvurusu başarıyla gönderildi',
			'apply_card.add_billing_address' => 'Lütfen fatura adresini ekleyin',
			'apply_card.add_postal_address' => 'Lütfen posta adresini ekleyin',
			'apply_card.auth_token_missing' => 'Kimlik doğrulama token\'ı eksik',
			'apply_card.user_email_missing' => 'Kullanıcı email\'i eksik. Lütfen profili güncelleyin veya fatura adresine girin.',
			'apply_card.something_went_wrong' => 'Bir şeyler yanlış gitti',
			'common.retry' => 'Tekrar dene',
			'common.unknown' => 'Bilinmeyen',
			'common.copied_to_clipboard' => 'Panoya kopyalandı',
			'common.error' => 'Hata',
			'common.ok' => 'Tamam',
			'common.gallery' => 'Galeri',
			'common.camera' => 'Kamera',
			'common.share' => 'Paylaş',
			'common.save' => 'Kaydet',
			'common.more' => 'Daha fazla',
			'common.failed_to_pick_image' => 'Görüntü seçilemedi',
			'common.email_not_found' => 'E-posta bulunamadı',
			'common.email_session_lost' => 'E-posta oturumu kayboldu',
			'common.please_enter_email' => 'Lütfen e-postanızı girin',
			'common.error_prefix' => 'Hata',
			'common.image_saved_to_gallery' => 'Görüntü galeriye kaydedildi',
			'common.failed_to_save_image' => 'Görüntü kaydedilemedi',
			'common.passwords_do_not_match' => 'Şifreler eşleşmiyor',
			'common.session_expired' => 'Oturum süresi doldu',
			'common.nickname_cannot_be_empty' => 'Takma ad boş olamaz',
			'common.approved' => 'Onaylandı',
			'common.new_password_length' => 'Yeni şifre en az 6 karakter olmalıdır',
			'deposit.deposit_usd' => 'USD Yatır',
			'deposit.select_method' => 'Bir Yöntem Seçin',
			'deposit.deposited_note' => 'Yatırılan USD çekim için mevcut değil',
			'deposit.on_chain_deposit' => 'On-Chain Yatırma',
			'deposit.binance_pay' => 'Binance Pay',
			'deposit.network' => 'Ağ',
			'deposit.share' => 'Paylaş',
			'deposit.select_network' => 'Ağ Seç',
			'deposit.fee' => 'Ücret',
			'deposit.est_arrival' => 'Tahmini varış',
			'deposit.address' => 'Adres',
			'deposit.address_copied' => 'Adres panoya kopyalandı',
			'deposit.minimum_deposit' => 'Minimum Yatırım',
			'deposit.contract_address' => 'Sözleşme Adresi',
			'deposit.send_only_network' => 'Bu adrese yalnızca {network} varlıklarını gönderin. Diğer varlıkları göndermek kalıcı kayba neden olabilir.',
			'send.scan_qr_code' => 'QR Kodu Tara',
			'send.scan_qr_to_transfer' => 'Transfer etmek için QR kodunu tara',
			'send.receive' => 'Al',
			'send.gallery' => 'Galeri',
			'send.select_country' => 'Ülke Seç',
			'send.bank_account' => 'Banka Hesabı',
			'send.country_region' => 'Ülke/Bölge',
			'send.next' => 'İleri',
			'send.set_amount' => 'Tutar Belirle',
			'send.continue_action' => 'Devam et',
			'send.share_qr_code' => 'QR Kodu Paylaş',
			'send.scan_to_pay' => 'Ödemek için Blonix uygulamasıyla tara',
			'send.receive_crypto_wallet' => 'Blonix kullanıcılarından cüzdanınıza kripto alın',
			'send.receive_crypto_pay' => 'Ödemek için Blonix uygulamasından kripto alın',
			'send.edit_amount' => 'Tutarı Düzenle',
			'send.add_recipient' => 'Alıcı Ekle',
			'send.recipient_name' => 'Alıcı Adı',
			'send.enter_name' => 'Ad Girin',
			'send.bank_name' => 'Banka Adı',
			'send.enter_bank_name' => 'Banka Adını Girin',
			'send.swift_code' => 'SWIFT Kodu',
			'send.enter_swift_code' => 'SWIFT Kodunu Girin',
			'send.account_number' => 'Hesap Numarası',
			'send.enter_account_number' => 'Hesap Numarasını Girin',
			'send.share_labels.save' => 'Kaydet',
			'send.share_labels.x' => 'X',
			'send.share_labels.telegram' => 'Telegram',
			'send.share_labels.whatsapp' => 'WhatsApp',
			'send.share_labels.more' => 'Daha fazla',
			'send.qr_default_title' => 'BLONIX',
			'send.qr_default_subtitle' => 'Kaydet',
			'send.payment_qr_code_subject' => 'BLONIX Ödeme QR Kodu',
			'send.pay_me_via_blonix' => 'BLONIX üzerinden bana {amount} {tokenSymbol} öde',
			'referral.invite_friends' => 'Arkadaşları Davet Et',
			'referral.invite_now' => 'Şimdi Davet Et',
			'referral.how_to_refer' => 'Nasıl Tavsiye Edilir',
			'referral.refer_earn_up_to' => 'Tavsiye Et ve Kazan \n',
			'referral.commission_label' => 'Komisyon',
			'referral.share_referral_link' => 'Tavsiye bağlantınızı paylaşın ve USDT ödülleri kazanmaya başlayın',
			'referral.claim' => 'Talep Et',
			'referral.ready_to_claim' => 'Talep Etmeye Hazır',
			'referral.referral_code' => 'Tavsiye Kodu',
			'referral.referral_link' => 'Tavsiye Bağlantısı',
			'referral.referral_rules' => 'Tavsiye Kuralları',
			'referral.rules.how_to_refer_title' => 'Başarılı bir şekilde nasıl tavsiye edilir',
			'referral.rules.how_to_refer_content' => 'Arkadaşlarınızın başarılı bir tavsiye oluşturmak için kayıt sırasında benzersiz tavsiye bağlantınızı kullanması veya tavsiye kimliğinizi girmesi gerekir. Tavsiye yapıldıktan sonra değiştirilemez. Kullanıcılar zaten kayıtlı olduktan sonra tavsiye ilişkisi kurulamaz.',
			'referral.rules.how_to_earn_title' => 'Komisyon nasıl kazanılır',
			'referral.rules.how_to_earn_content' => 'Bir arkadaşınızı tavsiye edin ve kartlarını etkinleştirdiklerinde hemen komisyon alacaksınız. Ayrıca 30 gün sonra ödenen işlemlerinden sürekli komisyon kazanacaksınız.\n\nEk olarak, 2. Kademe tavsiye programı sunuyoruz. Arkadaşınız başkalarını tavsiye ettiğinde, kazançlarını etkilemeden arkadaşınızın kazandığı komisyondan daha fazlasını alacaksınız.',
			'referral.rules.how_to_earn_more_title' => 'Daha fazla komisyon nasıl kazanılır',
			'referral.rules.how_to_earn_more_content' => 'Daha fazla komisyon kazanmak için ödül seviyenizi artırın.\n\nArkadaşlarınızı kartlarını etkinleştirmeye davet edin ve Tavsiye sayfasında istediğiniz zaman seviyenizi kontrol edin.',
			'referral.rules.related_statement_title' => 'İlgili beyan',
			'referral.rules.related_statement_content' => 'Tavsiye programının şartlarını ve koşullarını istediğimiz zaman değiştirebiliriz, lütfen düzenli olarak kontrol ettiğinizden emin olun. Şartlar ve koşullarda değişiklik yaptıktan sonra arkadaşlarınızı tavsiye etmeye devam ederseniz, yeni şartları kabul etmiş sayılırsınız.',
			_ => null,
		};
	}
}
