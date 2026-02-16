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
class TranslationsAr with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsAr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ar,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ar>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsAr _root = this; // ignore: unused_field

	@override 
	TranslationsAr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsAr(meta: meta ?? this.$meta);

	// Translations
	@override late final _TranslationsWelcomeAr welcome = _TranslationsWelcomeAr._(_root);
	@override late final _TranslationsOnboardingAr onboarding = _TranslationsOnboardingAr._(_root);
	@override late final _TranslationsButtonsAr buttons = _TranslationsButtonsAr._(_root);
	@override late final _TranslationsAuthAr auth = _TranslationsAuthAr._(_root);
	@override late final _TranslationsDashboardAr dashboard = _TranslationsDashboardAr._(_root);
	@override late final _TranslationsEarnAr earn = _TranslationsEarnAr._(_root);
	@override late final _TranslationsProfileAr profile = _TranslationsProfileAr._(_root);
	@override late final _TranslationsVerificationAr verification = _TranslationsVerificationAr._(_root);
	@override late final _TranslationsCardDetailAr card_detail = _TranslationsCardDetailAr._(_root);
	@override late final _TranslationsCardSettingsAr card_settings = _TranslationsCardSettingsAr._(_root);
	@override late final _TranslationsLimitsAr limits = _TranslationsLimitsAr._(_root);
	@override late final _TranslationsCloseCardAr close_card = _TranslationsCloseCardAr._(_root);
	@override late final _TranslationsChangeCardNameAr change_card_name = _TranslationsChangeCardNameAr._(_root);
	@override late final _TranslationsBindCardAr bind_card = _TranslationsBindCardAr._(_root);
	@override late final _TranslationsSecurityAr security = _TranslationsSecurityAr._(_root);
	@override late final _TranslationsCreatePasskeyAr create_passkey = _TranslationsCreatePasskeyAr._(_root);
	@override late final _TranslationsCardsAr cards = _TranslationsCardsAr._(_root);
	@override late final _TranslationsBottomNavAr bottom_nav = _TranslationsBottomNavAr._(_root);
	@override late final _TranslationsHubAr hub = _TranslationsHubAr._(_root);
	@override late final _TranslationsSuccessScreenAr success_screen = _TranslationsSuccessScreenAr._(_root);
	@override late final _TranslationsBenefitsAr benefits = _TranslationsBenefitsAr._(_root);
	@override late final _TranslationsApplyCardAr apply_card = _TranslationsApplyCardAr._(_root);
	@override late final _TranslationsCommonAr common = _TranslationsCommonAr._(_root);
	@override late final _TranslationsDepositAr deposit = _TranslationsDepositAr._(_root);
	@override late final _TranslationsSendAr send = _TranslationsSendAr._(_root);
	@override late final _TranslationsReferralAr referral = _TranslationsReferralAr._(_root);
}

// Path: welcome
class _TranslationsWelcomeAr implements TranslationsWelcomeEn {
	_TranslationsWelcomeAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'مرحبا بكم في Blonix';
}

// Path: onboarding
class _TranslationsOnboardingAr implements TranslationsOnboardingEn {
	_TranslationsOnboardingAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsOnboardingPage1Ar page1 = _TranslationsOnboardingPage1Ar._(_root);
	@override late final _TranslationsOnboardingPage2Ar page2 = _TranslationsOnboardingPage2Ar._(_root);
	@override late final _TranslationsOnboardingPage3Ar page3 = _TranslationsOnboardingPage3Ar._(_root);
}

// Path: buttons
class _TranslationsButtonsAr implements TranslationsButtonsEn {
	_TranslationsButtonsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get get_started => 'البدء';
	@override String get login => 'تسجيل الدخول';
	@override String get continue_action => 'استمرار';
	@override String get sign_up => 'اشتراك';
	@override String get register => 'تسجيل';
	@override String get send => 'إرسال';
	@override String get deposit => 'إيداع';
	@override String get scan => 'مسح';
	@override String get earn => 'كسب';
	@override String get more => 'المزيد';
	@override String get apply_now => 'قدم الآن';
	@override String get go_referral => 'الذهاب للإحالة';
	@override String get cancel => 'إلغاء';
	@override String get logout => 'تسجيل الخروج';
	@override String get withdraw => 'سحب';
}

// Path: auth
class _TranslationsAuthAr implements TranslationsAuthEn {
	_TranslationsAuthAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsAuthSignInAr sign_in = _TranslationsAuthSignInAr._(_root);
	@override late final _TranslationsAuthSignUpAr sign_up = _TranslationsAuthSignUpAr._(_root);
	@override late final _TranslationsAuthLogoutDialogAr logout_dialog = _TranslationsAuthLogoutDialogAr._(_root);
	@override late final _TranslationsAuthBiometricAr biometric = _TranslationsAuthBiometricAr._(_root);
	@override late final _TranslationsAuthForgotPasswordAr forgot_password = _TranslationsAuthForgotPasswordAr._(_root);
	@override late final _TranslationsAuthOtpAr otp = _TranslationsAuthOtpAr._(_root);
	@override late final _TranslationsAuthResetPasswordAr reset_password = _TranslationsAuthResetPasswordAr._(_root);
	@override late final _TranslationsAuthMpinAr mpin = _TranslationsAuthMpinAr._(_root);
	@override late final _TranslationsAuthEnterMpinAr enter_mpin = _TranslationsAuthEnterMpinAr._(_root);
	@override late final _TranslationsAuthForgotMpinAr forgot_mpin = _TranslationsAuthForgotMpinAr._(_root);
	@override late final _TranslationsAuthPhoneLoginAr phone_login = _TranslationsAuthPhoneLoginAr._(_root);
}

// Path: dashboard
class _TranslationsDashboardAr implements TranslationsDashboardEn {
	_TranslationsDashboardAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'لوحة التحكم';
	@override String get total_balance => 'إجمالي الرصيد';
	@override String get transaction_history => 'سجل المعاملات';
	@override String get monthly => 'شهري';
	@override late final _TranslationsDashboardApplyCardAr apply_card = _TranslationsDashboardApplyCardAr._(_root);
	@override late final _TranslationsDashboardPhysicalCardAr physical_card = _TranslationsDashboardPhysicalCardAr._(_root);
	@override late final _TranslationsDashboardTeamUpAr team_up = _TranslationsDashboardTeamUpAr._(_root);
	@override late final _TranslationsDashboardDepositAr deposit = _TranslationsDashboardDepositAr._(_root);
	@override late final _TranslationsDashboardSendAr send = _TranslationsDashboardSendAr._(_root);
}

// Path: earn
class _TranslationsEarnAr implements TranslationsEarnEn {
	_TranslationsEarnAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsEarnWithdrawAr withdraw = _TranslationsEarnWithdrawAr._(_root);
}

// Path: profile
class _TranslationsProfileAr implements TranslationsProfileEn {
	_TranslationsProfileAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'الملف الشخصي';
	@override String get loading => 'جار التحميل...';
	@override late final _TranslationsProfileReferralAr referral = _TranslationsProfileReferralAr._(_root);
	@override late final _TranslationsProfileSecurityAr security = _TranslationsProfileSecurityAr._(_root);
	@override late final _TranslationsProfilePaymentAr payment = _TranslationsProfilePaymentAr._(_root);
	@override late final _TranslationsProfileGeneralAr general = _TranslationsProfileGeneralAr._(_root);
	@override late final _TranslationsProfileActionAr action = _TranslationsProfileActionAr._(_root);
	@override String get change_email => 'تغيير البريد الإلكتروني';
	@override String get new_email_address => 'عنوان بريد إلكتروني جديد';
	@override String get enter_new_email => 'أدخل بريدًا إلكترونيًا جديدًا';
	@override String get otp_code => 'رمز OTP';
	@override String get send_otp => 'إرسال OTP';
	@override String get verify_update => 'التحقق والتحديث';
	@override String get uid => 'UID';
	@override String get set_nickname => 'تعيين لقب';
	@override String get enter_nickname => 'أدخل اللقب';
	@override String get identity_verification => 'التحقق من الهوية';
	@override String get account_verification => 'التحقق من الحساب';
	@override String get save => 'حفظ';
	@override String get delete_account => 'حذف الحساب';
	@override String get profile => 'الملف الشخصي';
	@override String get no_nickname => 'لا يوجد لقب';
	@override String get uid_label => 'UID :';
	@override String get uid_copied => 'تم نسخ UID إلى الحافظة';
}

// Path: verification
class _TranslationsVerificationAr implements TranslationsVerificationEn {
	_TranslationsVerificationAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'التحقق من الحساب';
	@override late final _TranslationsVerificationIntroAr intro = _TranslationsVerificationIntroAr._(_root);
	@override late final _TranslationsVerificationFormAr form = _TranslationsVerificationFormAr._(_root);
	@override late final _TranslationsVerificationScanAr scan = _TranslationsVerificationScanAr._(_root);
	@override late final _TranslationsVerificationStepsAr steps = _TranslationsVerificationStepsAr._(_root);
}

// Path: card_detail
class _TranslationsCardDetailAr implements TranslationsCardDetailEn {
	_TranslationsCardDetailAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get expiry_date => 'تاريخ الانتهاء';
	@override String get card_holder => 'حامل البطاقة';
	@override String get cvv_code => 'رمز CVV';
	@override String get virtual_card => 'بطاقة افتراضية';
	@override String get physical_card => 'بطاقة فعلية';
}

// Path: card_settings
class _TranslationsCardSettingsAr implements TranslationsCardSettingsEn {
	_TranslationsCardSettingsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'الإعدادات';
	@override String get virtual_card => 'بطاقة افتراضية';
	@override String get physical_card => 'بطاقة فعلية';
	@override String get card_number_cvv => 'رقم البطاقة و CVV';
	@override String get pin_atm => 'PIN / كلمة سر سحب الصراف الآلي';
	@override String get freeze_card => 'تجميد البطاقة';
	@override String get limit => 'الحد';
	@override String get change_card_name => 'تغيير اسم البطاقة';
	@override String get close_card => 'إغلاق البطاقة';
}

// Path: limits
class _TranslationsLimitsAr implements TranslationsLimitsEn {
	_TranslationsLimitsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'الحدود';
	@override String get non_atm => 'معاملات غير الصراف الآلي';
	@override String get per_transaction => 'حد المعاملة الواحدة';
	@override String get daily => 'الحد اليومي';
	@override String get monthly => 'الحد الشهري';
	@override String get yearly_limit => 'الحد السنوي';
	@override String get failed_to_load => 'فشل تحميل الحدود';
}

// Path: close_card
class _TranslationsCloseCardAr implements TranslationsCloseCardEn {
	_TranslationsCloseCardAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'إغلاق بطاقتك';
	@override String get attention => 'انتباه:';
	@override String get point_1 => '1. عملية إغلاق البطاقة لا رجعة فيها';
	@override String get point_2 => '2. سيتم فرض رسوم معالجة قدرها 2 دولار لإغلاق البطاقة';
	@override String get point_3 => '3. يرجى ملاحظة أنه قبل إغلاق البطاقة، يجب الحفاظ على رصيد البطاقة عند 2 دولار لدفع الرسوم، وإلا ستفشل عملية إغلاق البطاقة';
	@override String get confirm => 'تأكيد';
	@override String get closed_successfully => 'تم إغلاق البطاقة بنجاح';
}

// Path: change_card_name
class _TranslationsChangeCardNameAr implements TranslationsChangeCardNameEn {
	_TranslationsChangeCardNameAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'تغيير اسم البطاقة';
	@override String get description => 'يمكنك تعديل اسم هذه البطاقة، يرجى الإدخال أدناه';
	@override String get label => 'اسم البطاقة';
	@override String get confirm => 'تأكيد';
	@override String get cancel => 'إلغاء';
}

// Path: bind_card
class _TranslationsBindCardAr implements TranslationsBindCardEn {
	_TranslationsBindCardAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'ربط بطاقتك';
	@override String get activation_code => 'رمز التفعيل';
	@override String get activation_code_hint => 'يرجى الإدخال';
	@override String get last_four_digits => 'آخر أربعة أرقام من البطاقة';
	@override String get last_four_digits_hint => 'يرجى الإدخال';
	@override String get attention => 'انتباه';
	@override late final _TranslationsBindCardPointsAr points = _TranslationsBindCardPointsAr._(_root);
	@override String get next => 'التالي';
	@override String get confirm_title => 'تأكيد ربط البطاقة';
	@override String get card_details => 'تفاصيل البطاقة';
	@override String get card_number => 'رقم البطاقة';
	@override String get contact_info => 'معلومات الاتصال';
	@override String get verify_info => 'يرجى التحقق من صحة جميع المعلومات. بعد ربط البطاقة بنجاح، سيتم ربط معلوماتك بهذه البطاقة.';
	@override String get bind_btn => 'ربط البطاقة';
	@override String get bound_success => 'تم ربط البطاقة وتفعيلها بنجاح!';
	@override String get failed_card_id => 'فشل في استرداد معرف البطاقة';
	@override String get dont_go_back => 'يرجى عدم العودة حتى اكتمال عملية البطاقة';
	@override String get exact_4_digits => 'يجب أن يكون بالضبط 4 أرقام';
	@override String get billing_req => 'عنوان الفواتير مطلوب';
}

// Path: security
class _TranslationsSecurityAr implements TranslationsSecurityEn {
	_TranslationsSecurityAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'الأمان';
	@override late final _TranslationsSecuritySecurityLevelAr security_level = _TranslationsSecuritySecurityLevelAr._(_root);
	@override late final _TranslationsSecurityAuthenticationMethodsAr authentication_methods = _TranslationsSecurityAuthenticationMethodsAr._(_root);
	@override late final _TranslationsSecurityPhoneAuthenticationAr phone_authentication = _TranslationsSecurityPhoneAuthenticationAr._(_root);
	@override late final _TranslationsSecurityAdvancedSecurityAr advanced_security = _TranslationsSecurityAdvancedSecurityAr._(_root);
	@override late final _TranslationsSecurityAccountManagementAr account_management = _TranslationsSecurityAccountManagementAr._(_root);
}

// Path: create_passkey
class _TranslationsCreatePasskeyAr implements TranslationsCreatePasskeyEn {
	_TranslationsCreatePasskeyAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'إنشاء مفتاح مرور';
	@override String get no_password_title => 'لا يلزم كلمة مرور أو رمز تحقق';
	@override String get no_password_subtitle => 'الوصول إلى حسابك فقط من خلال التعرف على الوجه أو بصمة الإصبع.';
	@override String get more_secure_title => 'أكثر أمانًا من كلمة المرور';
	@override String get more_secure_subtitle => 'ضمان أمان الأصول بناءً على جهازك';
	@override String get cross_device_title => 'الاستخدام عبر الأجهزة';
	@override String get cross_device_subtitle => 'استخدم نفس مفتاح المرور عبر أجهزتك المتزامنة.';
	@override String get add_new_passkey => 'إضافة مفتاح مرور جديد';
}

// Path: cards
class _TranslationsCardsAr implements TranslationsCardsEn {
	_TranslationsCardsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'البطاقات';
	@override String get virtual_card => 'بطاقة افتراضية';
	@override String get physical_card => 'بطاقة مادية';
	@override String get card_balance => 'رصيد البطاقة';
	@override String get no_transactions => 'لا توجد معاملات حتى الآن';
	@override String get load_more => 'تحميل المزيد';
	@override String get transaction_history => 'سجل المعاملات';
	@override String get yearly => 'سنوي';
	@override late final _TranslationsCardsActionsAr actions = _TranslationsCardsActionsAr._(_root);
	@override late final _TranslationsCardsTopUpAr top_up = _TranslationsCardsTopUpAr._(_root);
	@override late final _TranslationsCardsDetailsAr details = _TranslationsCardsDetailsAr._(_root);
	@override late final _TranslationsCardsDaysAr days = _TranslationsCardsDaysAr._(_root);
	@override late final _TranslationsCardsMonthsAr months = _TranslationsCardsMonthsAr._(_root);
	@override late final _TranslationsCardsTransactionStatusAr transaction_status = _TranslationsCardsTransactionStatusAr._(_root);
	@override late final _TranslationsCardsCardPinAr card_pin = _TranslationsCardsCardPinAr._(_root);
	@override late final _TranslationsCardsTransactionDetailAr transaction_detail = _TranslationsCardsTransactionDetailAr._(_root);
	@override late final _TranslationsCardsCardActionsAr card_actions = _TranslationsCardsCardActionsAr._(_root);
}

// Path: bottom_nav
class _TranslationsBottomNavAr implements TranslationsBottomNavEn {
	_TranslationsBottomNavAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get home => 'الرئيسية';
	@override String get card => 'البطاقة';
	@override String get benefits => 'المزايا';
	@override String get hub => 'المحور';
}

// Path: hub
class _TranslationsHubAr implements TranslationsHubEn {
	_TranslationsHubAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsHubCategoriesAr categories = _TranslationsHubCategoriesAr._(_root);
	@override late final _TranslationsHubItemsAr items = _TranslationsHubItemsAr._(_root);
	@override String get coming_soon => 'قريباً';
	@override String get got_it => 'فهمت';
	@override String get working_hard => 'نحن نعمل بجد لجلب هذه الميزة لك قريباً. ترقبوا التحديثات!';
}

// Path: success_screen
class _TranslationsSuccessScreenAr implements TranslationsSuccessScreenEn {
	_TranslationsSuccessScreenAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get payment_to => 'الدفع إلى';
	@override String get amount => 'المبلغ';
	@override String get transition_info => 'معلومات التحويل';
	@override String get view_details => 'عرض تفاصيل التحويل';
	@override String get back_home => 'العودة للرئيسية';
}

// Path: benefits
class _TranslationsBenefitsAr implements TranslationsBenefitsEn {
	_TranslationsBenefitsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'المزايا';
	@override String get send_amount => 'مبلغ الإرسال';
	@override String get share_qr => 'مشاركة رمز QR';
	@override String get hot_picks => 'الاختيارات الساخنة';
	@override String get refer_earn => 'أحل\nواكسب';
	@override String get commission => 'حتى 40%\nعمولة!';
	@override String get total_earned => 'إجمالي الأرباح (USDT)';
	@override String get friends_referred => 'الأصدقاء المحالون';
	@override String get exclusive_offers => 'عروض حصرية';
	@override String get limited_sale => 'بيع محدود\nخصم 30%';
	@override String get lets_invite => 'دعنا ندعو';
	@override String get referral_challenge => 'تحدي\nالإحالة';
	@override String get limited_offer => 'عرض محدود';
	@override String get use_p2p => 'استخدم P2P';
	@override String get get_free => 'احصل مجاناً';
	@override String get card => 'البطاقة';
	@override String get p2p_desc => 'عرض محدود الوقت للحصول على\nبطاقة Blonix مجاناً!';
	@override String get last_period => 'الفترة الأخيرة: 25 - 12 - 2025';
}

// Path: apply_card
class _TranslationsApplyCardAr implements TranslationsApplyCardEn {
	_TranslationsApplyCardAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'طلب تطبيق البطاقة';
	@override String get in_progress => 'قيد المعالجة';
	@override String get in_progress_desc => 'طلبك قيد المعالجة، سوف تتلقى تحديثاً قريباً';
	@override String get back_home => 'العودة للرئيسية';
	@override String get success => 'نجح الطلب';
	@override String get success_desc => 'تم إكمال طلبك بنجاح،\nيمكنك البدء في استخدام بطاقة BLONIX الخاصة بك';
	@override String get view_card => 'عرض البطاقة';
	@override String get billing_address => 'عنوان الفواتير';
	@override String get postal_address => 'العنوان البريدي';
	@override String get country_region => 'البلد أو المنطقة';
	@override String get search => 'بحث';
	@override String get start_typing => 'ابدأ الكتابة للبحث';
	@override String get title_label => 'اللقب';
	@override String get first_name => 'الاسم الأول';
	@override String get last_name => 'اسم العائلة';
	@override String get city => 'المدينة (بالإنجليزية)';
	@override String get province => 'المحافظة/الولاية';
	@override String get email => 'البريد الإلكتروني';
	@override String get required => 'مطلوب';
	@override String get invalid_email => 'بريد إلكتروني غير صالح';
	@override String get address_label => 'العنوان (بالإنجليزية)';
	@override String get postal_code => 'الرمز البريدي';
	@override String get phone_number => 'رقم الهاتف';
	@override String get continue_btn => 'متابعة';
	@override String get pay => 'دفع';
	@override String get type => 'النوع';
	@override String get virtual_card => 'بطاقة افتراضية';
	@override String get physical_card => 'بطاقة مادية';
	@override String get subtotal => 'المجموع الفرعي';
	@override String get promo_code => 'رمز ترويجي';
	@override String get enter_promo => 'أدخل الرمز الترويجي';
	@override String get discount => 'خصم';
	@override String get total => 'الإجمالي';
	@override String get add_billing_err => 'يرجى إضافة عنوان الفواتير';
	@override String get add_postal_err => 'يرجى إضافة العنوان البريدي';
	@override String get success_msg => 'تم تقديم طلب البطاقة بنجاح';
	@override String get add_billing_address => 'يرجى إضافة عنوان الفواتير';
	@override String get add_postal_address => 'يرجى إضافة العنوان البريدي';
	@override String get auth_token_missing => 'رمز المصادقة مفقود';
	@override String get user_email_missing => 'بريد المستخدم الإلكتروني مفقود. يرجى تحديث الملف الشخصي أو إدخاله في عنوان الفواتير.';
	@override String get something_went_wrong => 'حدث خطأ ما';
}

// Path: common
class _TranslationsCommonAr implements TranslationsCommonEn {
	_TranslationsCommonAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get retry => 'إعادة المحاولة';
	@override String get unknown => 'غير معروف';
	@override String get copied_to_clipboard => 'تم النسخ إلى الحافظة';
	@override String get error => 'خطأ';
	@override String get ok => 'موافق';
	@override String get gallery => 'المعرض';
	@override String get camera => 'الكاميرا';
	@override String get share => 'مشاركة';
	@override String get save => 'حفظ';
	@override String get more => 'المزيد';
	@override String get failed_to_pick_image => 'فشل في اختيار الصورة';
	@override String get email_not_found => 'البريد الإلكتروني غير موجود';
	@override String get email_session_lost => 'فقدت جلسة البريد الإلكتروني';
	@override String get please_enter_email => 'الرجاء إدخال بريدك الإلكتروني';
	@override String get error_prefix => 'خطأ';
	@override String get image_saved_to_gallery => 'تم حفظ الصورة في المعرض';
	@override String get failed_to_save_image => 'فشل حفظ الصورة';
	@override String get passwords_do_not_match => 'كلمات المرور غير متطابقة';
	@override String get session_expired => 'انتهت الجلسة';
	@override String get nickname_cannot_be_empty => 'لا يمكن أن يكون اللقب فارغًا';
	@override String get approved => 'موافق عليه';
	@override String get new_password_length => 'يجب أن يكون كلمة المرور الجديدة 6 أحرف على الأقل';
}

// Path: deposit
class _TranslationsDepositAr implements TranslationsDepositEn {
	_TranslationsDepositAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get deposit_usd => 'إيداع USD';
	@override String get select_method => 'اختر طريقة';
	@override String get deposited_note => 'USD المودع غير متاح للسحب';
	@override String get on_chain_deposit => 'إيداع على السلسلة';
	@override String get binance_pay => 'Binance Pay';
	@override String get network => 'الشبكة';
	@override String get share => 'مشاركة';
	@override String get select_network => 'اختر الشبكة';
	@override String get fee => 'الرسوم';
	@override String get est_arrival => 'الوصول المقدر';
	@override String get address => 'العنوان';
	@override String get address_copied => 'تم نسخ العنوان إلى الحافظة';
	@override String get minimum_deposit => 'الحد الأدنى للإيداع';
	@override String get contract_address => 'عنوان العقد';
	@override String get send_only_network => 'أرسل فقط أصول {network} إلى هذا العنوان. قد يؤدي إرسال أصول أخرى إلى خسارة دائمة.';
}

// Path: send
class _TranslationsSendAr implements TranslationsSendEn {
	_TranslationsSendAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get scan_qr_code => 'مسح رمز QR';
	@override String get scan_qr_to_transfer => 'امسح رمز QR للتحويل';
	@override String get receive => 'استلام';
	@override String get gallery => 'المعرض';
	@override String get select_country => 'اختر البلد';
	@override String get bank_account => 'الحساب المصرفي';
	@override String get country_region => 'البلد/المنطقة';
	@override String get next => 'التالي';
	@override String get set_amount => 'تعيين المبلغ';
	@override String get continue_action => 'متابعة';
	@override String get share_qr_code => 'مشاركة رمز QR';
	@override String get scan_to_pay => 'امسح باستخدام تطبيق Blonix للدفع';
	@override String get receive_crypto_wallet => 'استلم العملات المشفرة من مستخدمي Blonix في محفظتك';
	@override String get receive_crypto_pay => 'استلم العملات المشفرة من تطبيق Blonix للدفع';
	@override String get edit_amount => 'تعديل المبلغ';
	@override String get add_recipient => 'إضافة مستلم';
	@override String get recipient_name => 'اسم المستلم';
	@override String get enter_name => 'أدخل الاسم';
	@override String get bank_name => 'اسم البنك';
	@override String get enter_bank_name => 'أدخل اسم البنك';
	@override String get swift_code => 'رمز SWIFT';
	@override String get enter_swift_code => 'أدخل رمز SWIFT';
	@override String get account_number => 'رقم الحساب';
	@override String get enter_account_number => 'أدخل رقم الحساب';
	@override late final _TranslationsSendShareLabelsAr share_labels = _TranslationsSendShareLabelsAr._(_root);
	@override String get qr_default_title => 'BLONIX';
	@override String get qr_default_subtitle => 'حفظ';
	@override String get payment_qr_code_subject => 'رمز QR لدفع BLONIX';
	@override String get pay_me_via_blonix => 'ادفع لي {amount} {tokenSymbol} عبر BLONIX';
}

// Path: referral
class _TranslationsReferralAr implements TranslationsReferralEn {
	_TranslationsReferralAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get invite_friends => 'دعوة الأصدقاء';
	@override String get invite_now => 'ادع الآن';
	@override String get how_to_refer => 'كيفية الإحالة';
	@override String get refer_earn_up_to => 'أحل واكسب حتى \n';
	@override String get commission_label => 'العمولة';
	@override String get share_referral_link => 'شارك رابط الإحالة الخاص بك وابدأ في كسب مكافآت USDT';
	@override String get claim => 'المطالبة';
	@override String get ready_to_claim => 'جاهز للمطالبة';
	@override String get referral_code => 'رمز الإحالة';
	@override String get referral_link => 'رابط الإحالة';
	@override String get referral_rules => 'قواعد الإحالة';
	@override late final _TranslationsReferralRulesAr rules = _TranslationsReferralRulesAr._(_root);
}

// Path: onboarding.page1
class _TranslationsOnboardingPage1Ar implements TranslationsOnboardingPage1En {
	_TranslationsOnboardingPage1Ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'حل دفع كريبتو\nسريع وسهل.';
	@override String get description => 'طرق الإنفاق والإدارة المالية\nمن خلال البنوك الرقمية';
}

// Path: onboarding.page2
class _TranslationsOnboardingPage2Ar implements TranslationsOnboardingPage2En {
	_TranslationsOnboardingPage2Ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'معاملات آمنة\nفي متناول يدك';
	@override String get description => 'طرق الإنفاق والإدارة المالية\nمن خلال البنوك الرقمية';
}

// Path: onboarding.page3
class _TranslationsOnboardingPage3Ar implements TranslationsOnboardingPage3En {
	_TranslationsOnboardingPage3Ar._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'إدارة محفظة\nالكريبتو الخاصة بك بسهولة';
	@override String get description => 'طرق الإنفاق والإدارة المالية\nمن خلال البنوك الرقمية';
}

// Path: auth.sign_in
class _TranslationsAuthSignInAr implements TranslationsAuthSignInEn {
	_TranslationsAuthSignInAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'سجّل الدخول إلى حسابك';
	@override String get subtitle => 'أدخل بريدك الإلكتروني وكلمة المرور لتسجيل الدخول';
	@override String get email_hint => 'mailali@gmail.com';
	@override String get email_label => 'البريد الإلكتروني';
	@override String get password_hint => '***********';
	@override String get password_label => 'كلمة المرور';
	@override String get forgot_password => 'نسيت كلمة المرور؟';
	@override String get no_account => 'ليس لديك حساب؟  ';
	@override String get or_login_with => 'أو سجل الدخول بـ';
	@override String get google_title => 'جوجل';
	@override String get phone_title => 'رقم الهاتف';
	@override late final _TranslationsAuthSignInValidatorsAr validators = _TranslationsAuthSignInValidatorsAr._(_root);
}

// Path: auth.sign_up
class _TranslationsAuthSignUpAr implements TranslationsAuthSignUpEn {
	_TranslationsAuthSignUpAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'اشتراك';
	@override String get subtitle => 'أنشئ حساباً للمتابعة!';
	@override String get repeat_password_hint => '***********';
	@override String get repeat_password_label => 'تكرار كلمة المرور';
	@override String get already_account => 'لديك حساب بالفعل؟ ';
	@override String get any_referral => 'أي إحالة؟ ';
	@override String get apply_code => 'تطبيق الكود';
	@override late final _TranslationsAuthSignUpReferalAr referal = _TranslationsAuthSignUpReferalAr._(_root);
	@override String get or_sign_up_with => 'أو اشترك بـ';
	@override late final _TranslationsAuthSignUpValidatorsAr validators = _TranslationsAuthSignUpValidatorsAr._(_root);
}

// Path: auth.logout_dialog
class _TranslationsAuthLogoutDialogAr implements TranslationsAuthLogoutDialogEn {
	_TranslationsAuthLogoutDialogAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'تسجيل الخروج';
	@override String get content => 'هل أنت متأكد أنك تريد تسجيل الخروج؟';
}

// Path: auth.biometric
class _TranslationsAuthBiometricAr implements TranslationsAuthBiometricEn {
	_TranslationsAuthBiometricAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'فتح Blonix';
	@override String subtitle({required Object biometricType}) => 'استخدم ${biometricType} للوصول إلى حسابك';
	@override late final _TranslationsAuthBiometricTypesAr types = _TranslationsAuthBiometricTypesAr._(_root);
	@override String get error_auth => 'فشلت المصادقة. يرجى المحاولة مرة أخرى.';
	@override String get error_generic => 'حدث خطأ. يرجى المحاولة مرة أخرى.';
	@override String get try_again => 'حاول مرة أخرى';
}

// Path: auth.forgot_password
class _TranslationsAuthForgotPasswordAr implements TranslationsAuthForgotPasswordEn {
	_TranslationsAuthForgotPasswordAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'نسيت كلمة المرور';
	@override String get subtitle => 'أدخل بريدك الإلكتروني لاستلام رمز OTP لإعادة تعيين كلمة المرور';
	@override String get send_otp => 'إرسال OTP';
}

// Path: auth.otp
class _TranslationsAuthOtpAr implements TranslationsAuthOtpEn {
	_TranslationsAuthOtpAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'التحقق';
	@override String get subtitle => 'لقد أرسلنا رمز التحقق إلى بريدك الإلكتروني';
	@override String get validator => 'يرجى إدخال رمز صالح من 6 أرقام';
	@override String get error_missing_password => 'كلمة المرور مفقودة للتسجيل';
}

// Path: auth.reset_password
class _TranslationsAuthResetPasswordAr implements TranslationsAuthResetPasswordEn {
	_TranslationsAuthResetPasswordAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'إعادة تعيين كلمة المرور';
	@override String get subtitle => 'أدخل كلمة مرور جديدة وقم بتسجيل الدخول';
	@override String get new_password_label => 'كلمة مرور جديدة';
	@override String get confirm_password_label => '*تأكيد كلمة المرور الجديدة';
	@override String get change_button => 'تغيير كلمة المرور';
	@override late final _TranslationsAuthResetPasswordValidatorsAr validators = _TranslationsAuthResetPasswordValidatorsAr._(_root);
}

// Path: auth.mpin
class _TranslationsAuthMpinAr implements TranslationsAuthMpinEn {
	_TranslationsAuthMpinAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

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
class _TranslationsAuthEnterMpinAr implements TranslationsAuthEnterMpinEn {
	_TranslationsAuthEnterMpinAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enter mPin';
	@override String get subtitle => 'Enter mPin to get into the app';
	@override String get enter_mpin_label => 'Enter mPin';
	@override String get forgot_mpin => 'Forgot mPin?';
	@override String get pin_required => 'Please enter your 4-digit PIN';
	@override String get invalid_pin => 'Invalid PIN. Please try again.';
}

// Path: auth.forgot_mpin
class _TranslationsAuthForgotMpinAr implements TranslationsAuthForgotMpinEn {
	_TranslationsAuthForgotMpinAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Forgot mPin';
	@override String get subtitle => 'Reset your security PIN using OTP verification';
	@override String get send_otp => 'Send OTP';
	@override String get send_otp_description => 'We\'ll send an OTP to your registered email to reset your PIN';
	@override String get reset_pin => 'Reset Pin';
}

// Path: auth.phone_login
class _TranslationsAuthPhoneLoginAr implements TranslationsAuthPhoneLoginEn {
	_TranslationsAuthPhoneLoginAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Log In via Phone Number';
	@override String get subtitle => 'Enter your phone number to log in to your account';
	@override String get phone_label => 'Phone Number';
	@override String get phone_hint => 'Enter phone number';
	@override String get send_otp => 'Send OTP';
	@override String get no_account => 'Don\'t have an account? ';
	@override String get otp_subtitle => 'We\'ve sent you the verification code on your phone';
	@override late final _TranslationsAuthPhoneLoginValidatorsAr validators = _TranslationsAuthPhoneLoginValidatorsAr._(_root);
}

// Path: dashboard.apply_card
class _TranslationsDashboardApplyCardAr implements TranslationsDashboardApplyCardEn {
	_TranslationsDashboardApplyCardAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get apply_for => 'تقديم بطلب لـ';
	@override String get card_today => 'بطاقة اليوم!';
	@override String get subtitle => 'ابدأ رحلة إنفاق الكريبتو اليوم';
	@override String get title => 'اختر البطاقة';
	@override late final _TranslationsDashboardApplyCardVirtualCardAr virtual_card = _TranslationsDashboardApplyCardVirtualCardAr._(_root);
	@override late final _TranslationsDashboardApplyCardPhysicalCardAr physical_card = _TranslationsDashboardApplyCardPhysicalCardAr._(_root);
	@override String get apply_button => 'طلب بطاقة • ';
	@override String get price => '10 USD';
	@override late final _TranslationsDashboardApplyCardErrorsAr errors = _TranslationsDashboardApplyCardErrorsAr._(_root);
}

// Path: dashboard.physical_card
class _TranslationsDashboardPhysicalCardAr implements TranslationsDashboardPhysicalCardEn {
	_TranslationsDashboardPhysicalCardAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'احصل على بطاقتك الفعلية الآن!';
	@override String get subtitle => 'لدينا أكثر من 20 بطاقة لتختار منها. اختر بطاقتك الآن!';
}

// Path: dashboard.team_up
class _TranslationsDashboardTeamUpAr implements TranslationsDashboardTeamUpEn {
	_TranslationsDashboardTeamUpAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get deal => 'صفقة الفريق';
	@override String get title => 'تعاون للحصول على\nخصم 30٪';
	@override String get subtitle => 'انضم مع أصدقائك واستمتعوا بالخصومات معًا';
}

// Path: dashboard.deposit
class _TranslationsDashboardDepositAr implements TranslationsDashboardDepositEn {
	_TranslationsDashboardDepositAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'إيداع';
	@override String get amount_label => 'مبلغ الإيداع';
	@override String get enter_amount => 'أدخل المبلغ';
	@override String get min_max_limit => '0.01 USD - 50000 USD';
	@override String get button => 'إرسال المال';
	@override String get get_code => 'احصل على الرمز';
	@override String get code_subtitle => 'امسح رمز الاستجابة السريعة للإيداع';
	@override String get copy_address => 'نسخ العنوان';
	@override String get save_image => 'حفظ الصورة';
	@override String get deposit_code_title => 'رمز الإيداع';
	@override String get enter_code_label => 'أدخل رمز الإيداع';
	@override String get code_hint => 'رمز';
	@override String get coming_soon => 'قريباً';
	@override late final _TranslationsDashboardDepositSelectCurrencyAr select_currency = _TranslationsDashboardDepositSelectCurrencyAr._(_root);
}

// Path: dashboard.send
class _TranslationsDashboardSendAr implements TranslationsDashboardSendEn {
	_TranslationsDashboardSendAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'أرسل إلى مستخدم Blonix';
	@override String get new_recipient => 'مستلم جديد';
	@override String get recent_recipient => 'مستلم حديث';
	@override String get no_data => 'لا توجد بيانات';
	@override String get next => 'التالي';
	@override String get receive => 'استلام';
	@override late final _TranslationsDashboardSendTransferAmountAr transfer_amount = _TranslationsDashboardSendTransferAmountAr._(_root);
	@override String get recipient => 'المستلم';
	@override String get success_title => 'تم الإرسال بنجاح';
	@override late final _TranslationsDashboardSendSendToBlonixUserAr send_to_blonix_user = _TranslationsDashboardSendSendToBlonixUserAr._(_root);
	@override late final _TranslationsDashboardSendPayoutAr payout = _TranslationsDashboardSendPayoutAr._(_root);
	@override String get add_recipient => 'إضافة مستلم';
	@override String get recipient_name => 'اسم المستلم';
	@override String get enter_name => 'أدخل الاسم';
	@override String get bank_name => 'اسم البنك';
	@override String get enter_bank_name => 'أدخل اسم البنك';
	@override String get swift_code => 'رمز SWIFT';
	@override String get enter_swift_code => 'أدخل رمز SWIFT';
	@override String get account_number => 'رقم الحساب';
	@override String get enter_account_number => 'أدخل رقم الحساب';
}

// Path: earn.withdraw
class _TranslationsEarnWithdrawAr implements TranslationsEarnWithdrawEn {
	_TranslationsEarnWithdrawAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'سحب';
	@override String get enter_amount => 'أدخل المبلغ';
	@override String get select_network => 'اختر الشبكة';
	@override String get success_title => 'تم السحب بنجاح';
	@override String get success_subtitle => 'تمت معالجة طلب السحب الخاص بك بنجاح.';
	@override late final _TranslationsEarnWithdrawOnChainAr on_chain = _TranslationsEarnWithdrawOnChainAr._(_root);
	@override late final _TranslationsEarnWithdrawFiatAr fiat = _TranslationsEarnWithdrawFiatAr._(_root);
}

// Path: profile.referral
class _TranslationsProfileReferralAr implements TranslationsProfileReferralEn {
	_TranslationsProfileReferralAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'إحالة';
	@override String get subtitle => 'أحل واكسب ما يصل إلى 40٪ عمولة.';
}

// Path: profile.security
class _TranslationsProfileSecurityAr implements TranslationsProfileSecurityEn {
	_TranslationsProfileSecurityAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get header => 'إعدادات الأمان';
	@override String get title => 'الأمان';
	@override String get status => 'متوسط';
	@override String get app_lock_desc => 'يدعم قفل التطبيق فتح القفل البيومتري وكلمة مرور الإيماءة. سنستخدم طريقة فتح القفل التي تمكنها للتحقق من أذوناتك.';
}

// Path: profile.payment
class _TranslationsProfilePaymentAr implements TranslationsProfilePaymentEn {
	_TranslationsProfilePaymentAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get header => 'إعدادات الدفع';
	@override String get priority => 'أولوية الدفع';
	@override String get account_priority => 'أولوية الحساب';
	@override String get low_balance => 'تنبيه الرصيد المنخفض';
}

// Path: profile.general
class _TranslationsProfileGeneralAr implements TranslationsProfileGeneralEn {
	_TranslationsProfileGeneralAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get header => 'عام';
	@override String get settings => 'الإعدادات';
	@override String get language => 'اللغة';
	@override String get support => 'مركز الدعم';
	@override String get community => 'المجتمع';
	@override String get share => 'مشاركة';
	@override String get about => 'معلومات عنا';
	@override String get terms_and_conditions => 'الشروط والأحكام';
	@override String get privacy_policy => 'سياسة الخصوصية';
}

// Path: profile.action
class _TranslationsProfileActionAr implements TranslationsProfileActionEn {
	_TranslationsProfileActionAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get logout => 'تسجيل الخروج';
}

// Path: verification.intro
class _TranslationsVerificationIntroAr implements TranslationsVerificationIntroEn {
	_TranslationsVerificationIntroAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'استعد للهوية،\nمسح الوجه، التحقق\nمن المستندات';
	@override String get id_scan_title => 'مسح الهوية';
	@override String get id_scan_desc => 'يرجى التقاط صورة واضحة وكاملة';
	@override String get face_scan_title => 'مسح الوجه';
	@override String get face_scan_desc => 'تأكد من أن صورتك الذاتية تطابق صورة هويتك بوضوح';
	@override String get button => 'بدء التحقق';
}

// Path: verification.form
class _TranslationsVerificationFormAr implements TranslationsVerificationFormEn {
	_TranslationsVerificationFormAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'مسح الهوية';
	@override String get subtitle => 'يرجى إدخال التفاصيل التالية';
	@override String get first_name => 'الاسم الأول';
	@override String get last_name => 'اسم العائلة';
	@override String get dob => 'تاريخ الميلاد';
	@override String get nationality => 'الجنسية';
	@override String get id_type => 'نوع الهوية';
	@override String get id_number => 'رقم الهوية';
	@override String get address => 'العنوان';
	@override String get city => 'المدينة';
	@override String get country => 'البلد';
	@override String get post_code => 'الرمز البريدي';
	@override late final _TranslationsVerificationFormHintAr hint = _TranslationsVerificationFormHintAr._(_root);
	@override String get button => 'متابعة';
}

// Path: verification.scan
class _TranslationsVerificationScanAr implements TranslationsVerificationScanEn {
	_TranslationsVerificationScanAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title_id => 'مسح الهوية';
	@override String get desc_id => 'يرجى التقاط صورة واضحة وكاملة';
	@override String get title_face => 'مسح الوجه';
	@override String get desc_face => 'تأكد من أن صورتك الذاتية تطابق صورة هويتك بوضوح';
	@override String get step_front => 'الجانب الأمامي';
	@override String get step_back => 'الجانب الخلفي';
	@override String get upload_hint => 'حمل صورة أمامية واضحة لهويتك';
	@override String get confirm => 'هل تود المتابعة بالصورة؟';
	@override String get capture_image => 'التقاط صورة';
	@override String get capture_face => 'التقاط وجه';
	@override String get take_again => 'التقاط مرة أخرى';
	@override String get continue_action => 'متابعة';
	@override String get upload_id_back => 'الرجاء تحميل صورة ظهر الهوية';
	@override String get upload_id_front => 'الرجاء تحميل صورة وجه الهوية';
}

// Path: verification.steps
class _TranslationsVerificationStepsAr implements TranslationsVerificationStepsEn {
	_TranslationsVerificationStepsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get follow_steps => 'اتبع الخطوات للتحقق من حسابك';
	@override String get personal_information => 'المعلومات الشخصية';
	@override String get kContinue => 'متابعة';
	@override String get start_over => 'ابدأ من جديد';
	@override String get go_to_home => 'الذهاب للرئيسية';
	@override String get liveness_check => 'فحص الحياة';
	@override String get follow_instructions => 'يرجى اتباع التعليمات على الشاشة.';
	@override String get camera => 'الكاميرا';
	@override String get gallery => 'المعرض';
	@override String get coming_soon => 'قريباً';
	@override String get step_coming_soon => 'الخطوة {currentStep} قريباً';
	@override String get verified => 'تم التحقق';
	@override String get in_progress => 'قيد المعالجة';
	@override String get rejected => 'مرفوض';
	@override String get verified_success => 'تم التحقق من هويتك بنجاح.';
	@override String get verification_under_process => 'التحقق قيد المعالجة، سنخطرك قريباً';
	@override String get verification_rejected => 'تم رفض التحقق الخاص بك. يرجى الاتصال بالدعم للحصول على المساعدة.';
	@override String get facial_recognition => 'التعرف على الوجه';
	@override String get continue_action => 'متابعة';
	@override String get kyc_submitted_successfully => 'تم إرسال KYC بنجاح';
}

// Path: bind_card.points
class _TranslationsBindCardPointsAr implements TranslationsBindCardPointsEn {
	_TranslationsBindCardPointsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get p1 => '1. بعد ربط البطاقة، سيتم تفعيلها تلقائيًا. يرجى شحن الرصيد قبل الاستخدام لتجنب فشل المعاملة بسبب عدم كفاية الرصيد وتفعيل مراقبة المخاطر.';
	@override String get p2 => '2. يرجى التأكد من صحة المعلومات. بعد إضافة البطاقة بنجاح، سيتم ربط معلومات التحقق الخاصة بك بهذه البطاقة.';
	@override String get p3 => '3. رمز التفعيل موجود على العبوة. يرجى عدم التخلص من العبوة قبل التفعيل!';
}

// Path: security.security_level
class _TranslationsSecuritySecurityLevelAr implements TranslationsSecuritySecurityLevelEn {
	_TranslationsSecuritySecurityLevelAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'مستوى الأمان';
	@override String get subtitle => 'عزز أمان حسابك';
}

// Path: security.authentication_methods
class _TranslationsSecurityAuthenticationMethodsAr implements TranslationsSecurityAuthenticationMethodsEn {
	_TranslationsSecurityAuthenticationMethodsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'طرق المصادقة';
	@override String get passkey => 'مفتاح المرور';
	@override String get google_authenticator => 'Google Authenticator';
	@override String get email => 'البريد الإلكتروني';
	@override String get phone => 'الهاتف';
}

// Path: security.phone_authentication
class _TranslationsSecurityPhoneAuthenticationAr implements TranslationsSecurityPhoneAuthenticationEn {
	_TranslationsSecurityPhoneAuthenticationAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get add_phone_number => 'إضافة رقم الهاتف';
	@override String get change_phone_number => 'تغيير رقم الهاتف';
	@override String get no_phone_number => 'لم يتم إضافة رقم هاتف';
	@override String get phone_number_label => 'رقم الهاتف';
	@override String get phone_number_hint => 'أدخل رقم الهاتف';
	@override String get phone_required => 'يرجى إدخال رقم هاتفك';
	@override String get phone_invalid => 'يرجى إدخال رقم هاتف صالح';
	@override String get verify_update => 'التحقق والتحديث';
}

// Path: security.advanced_security
class _TranslationsSecurityAdvancedSecurityAr implements TranslationsSecurityAdvancedSecurityEn {
	_TranslationsSecurityAdvancedSecurityAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'أمان متقدم';
	@override String get devices => 'الأجهزة';
	@override String get change_password => 'تغيير كلمة المرور';
	@override String get change_password_security_warning => 'للمزيد من الأمان، سيتم تعطيل السحب والتحويل الداخلي وستتم تعيين حد معاملة بقيمة 1000 دولار لمدة 24 ساعة.';
	@override String get old_password => 'كلمة المرور القديمة';
	@override String get new_password => 'كلمة المرور الجديدة';
	@override String get new_password_confirmed => 'تأكيد كلمة المرور الجديدة';
	@override String get old_password_required => 'كلمة المرور مطلوبة';
	@override String get new_password_required => 'كلمة المرور مطلوبة';
	@override String get confirm_password_required => 'تأكيد كلمة المرور مطلوب';
	@override String get password_min_length => 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';
	@override String get passwords_do_not_match => 'كلمات المرور غير متطابقة';
	@override String get please_fill_all_fields => 'يرجى ملء جميع الحقول';
	@override String get app_lock => 'قفل التطبيق';
	@override String get card_privacy_control => 'التحكم في خصوصية البطاقة';
	@override String get device => 'الجهاز';
	@override String get no_devices_found => 'لم يتم العثور على أجهزة';
	@override String get device_warning => 'إذا اكتشفت أي نشاط غير عادي، قم بتحديث كلمة المرور الخاصة بك على الفور لضمان أمان الحساب. بعد التحديث، سيتم تسجيل خروجك من جميع الأجهزة.';
	@override String get remove_device_confirm => 'هل أنت متأكد من أنك تريد إزالة هذا الجهاز؟ لا يمكن التراجع عن هذا الإجراء.';
	@override String get remove_device => 'إزالة الجهاز';
	@override String get removing => 'جارٍ الإزالة...';
	@override String get remove => 'إزالة';
	@override String get logout_from_all_devices => 'تسجيل الخروج من جميع الأجهزة';
	@override String get app_lock_desc => 'قفل التطبيق يدعم فتح القفل البيومتري وكلمة مرور الإيماءة. سنستخدم طريقة فتح القفل التي تمكنها للتحقق من أذوناتك.';
	@override String get logout_all_devices_confirm => 'This will log you out from all devices except the current one. You will need to log in again on those devices. Are you sure?';
}

// Path: security.account_management
class _TranslationsSecurityAccountManagementAr implements TranslationsSecurityAccountManagementEn {
	_TranslationsSecurityAccountManagementAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'إدارة الحساب';
	@override String get account_enabled => 'الحساب مفعل';
	@override String get delete_account => 'حذف الحساب';
}

// Path: cards.actions
class _TranslationsCardsActionsAr implements TranslationsCardsActionsEn {
	_TranslationsCardsActionsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get top_up => 'شحن';
	@override String get view => 'عرض';
	@override String get settings => 'الإعدادات';
	@override String get new_card => 'بطاقة جديدة';
}

// Path: cards.top_up
class _TranslationsCardsTopUpAr implements TranslationsCardsTopUpEn {
	_TranslationsCardsTopUpAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'شحن';
	@override String get amount_label => 'مبلغ الشحن';
	@override String get min_amount => 'الحد الأدنى 10 USD';
	@override String get fees => 'الرسوم';
	@override String get received_amount => 'المبلغ المستلم';
	@override String get confirm => 'تأكيد';
	@override String get max => 'الحد الأقصى';
	@override String get success => 'تم الإيداع بنجاح';
	@override String get error_generic => 'حدث خطأ ما';
}

// Path: cards.details
class _TranslationsCardsDetailsAr implements TranslationsCardsDetailsEn {
	_TranslationsCardsDetailsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'تفاصيل البطاقة';
	@override String get security_info_title => 'معلومات الأمان';
	@override String get security_info_desc => 'يتم استرداد هذه التفاصيل بأمان وهي مرئية فقط حتى تغادر هذه الشاشة.';
	@override String get copy_number => 'رقم البطاقة';
	@override String get copy_expiry => 'تاريخ انتهاء الصلاحية';
	@override String get copy_cvv => 'رمز CVV';
	@override String copied_success({required Object label}) => 'تم نسخ ${label} إلى الحافظة';
}

// Path: cards.days
class _TranslationsCardsDaysAr implements TranslationsCardsDaysEn {
	_TranslationsCardsDaysAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get monday => 'الاثنين';
	@override String get tuesday => 'الثلاثاء';
	@override String get wednesday => 'الأربعاء';
	@override String get thursday => 'الخميس';
	@override String get friday => 'الجمعة';
	@override String get saturday => 'السبت';
	@override String get sunday => 'الأحد';
}

// Path: cards.months
class _TranslationsCardsMonthsAr implements TranslationsCardsMonthsEn {
	_TranslationsCardsMonthsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get jan => 'يناير';
	@override String get feb => 'فبراير';
	@override String get mar => 'مارس';
	@override String get apr => 'أبريل';
	@override String get may => 'مايو';
	@override String get jun => 'يونيو';
	@override String get jul => 'يوليو';
	@override String get aug => 'أغسطس';
	@override String get sep => 'سبتمبر';
	@override String get oct => 'أكتوبر';
	@override String get nov => 'نوفمبر';
	@override String get dec => 'ديسمبر';
}

// Path: cards.transaction_status
class _TranslationsCardsTransactionStatusAr implements TranslationsCardsTransactionStatusEn {
	_TranslationsCardsTransactionStatusAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get authorization => 'التفويض';
	@override String get completed => 'مكتمل';
	@override String get refunded => 'مسترد';
	@override String get failed => 'فشل';
}

// Path: cards.card_pin
class _TranslationsCardsCardPinAr implements TranslationsCardsCardPinEn {
	_TranslationsCardsCardPinAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'رمز PIN للبطاقة';
	@override String get error_loading => 'خطأ في تحميل PIN';
	@override String get attention => 'انتباه';
	@override String get pin_required => 'PIN مطلوب لعمليات السحب من أجهزة الصراف الآلي أو المعاملات غير المتصلة.';
	@override String get do_not_share => 'لحماية أمان بطاقتك، لا تشارك PIN الخاص بك مع الآخرين.';
	@override String get change_limit => 'يمكن تغيير رمز PIN مرة واحدة كل 6 أشهر.';
	@override String get change_pin => 'تغيير PIN';
}

// Path: cards.transaction_detail
class _TranslationsCardsTransactionDetailAr implements TranslationsCardsTransactionDetailEn {
	_TranslationsCardsTransactionDetailAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'تفاصيل المعاملة';
	@override String get no_details => 'لا توجد تفاصيل معاملة متاحة';
	@override String get retry => 'إعادة المحاولة';
	@override String get session_expired => 'انتهت الجلسة';
	@override String get payment_account => 'حساب الدفع';
	@override String get payment_method => 'طريقة الدفع';
	@override String get credit_account => 'حساب الائتمان';
	@override String get transaction_events => 'أحداث المعاملة';
	@override String get date => 'التاريخ';
	@override String get card_number => 'رقم البطاقة';
	@override String get mcc => 'MCC';
	@override String get eating_place => 'مكان الطعام';
	@override String get type => 'النوع';
	@override String get channel => 'القناة';
	@override String get merchant_country => 'دولة التاجر';
	@override String get transaction_id => 'معرف المعاملة';
	@override String get principal => 'الأصل';
	@override String get reversal => 'التراجع';
	@override String get refund => 'استرداد';
}

// Path: cards.card_actions
class _TranslationsCardsCardActionsAr implements TranslationsCardsCardActionsEn {
	_TranslationsCardsCardActionsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get apply_physical => 'التقدم للحصول على بطاقة مادية';
	@override String get apply_physical_subtitle => 'قم بتسجيل بطاقتك المادية عبر الإنترنت\nيدعم عمليات السحب من أجهزة الصراف الآلي ومعاملات نقاط البيع';
	@override String get apply_virtual => 'التقدم للحصول على بطاقة افتراضية';
	@override String get apply_virtual_subtitle => 'التقدم للحصول على بطاقة افتراضية عبر الإنترنت';
	@override String get bind_physical => 'ربط البطاقة المادية';
	@override String get bind_physical_subtitle => 'تفعيل بطاقة تم الحصول عليها من\nوكيل غير متصل بالإنترنت';
}

// Path: hub.categories
class _TranslationsHubCategoriesAr implements TranslationsHubCategoriesEn {
	_TranslationsHubCategoriesAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get popular => 'شائع';
	@override String get card => 'البطاقة';
	@override String get transaction => 'المعاملة';
	@override String get support => 'الدعم';
}

// Path: hub.items
class _TranslationsHubItemsAr implements TranslationsHubItemsEn {
	_TranslationsHubItemsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get p2p => 'P2P';
	@override String get referral => 'الإحالة';
	@override String get gift => 'هدية';
	@override String get vouchers => 'قسائم';
	@override String get credit => 'ائتمان';
	@override String get withdraw => 'سحب';
	@override String get apply => 'تطبيق';
	@override String get priority => 'أولوية';
	@override String get deposit => 'إيداع';
	@override String get earn => 'كسب';
	@override String get send => 'إرسال';
	@override String get receive => 'استلام';
	@override String get scan => 'مسح';
	@override String get convert => 'تحويل';
	@override String get alert => 'تنبيه';
	@override String get help => 'مساعدة';
	@override String get community => 'المجتمع';
	@override String get chat => 'دردشة';
}

// Path: send.share_labels
class _TranslationsSendShareLabelsAr implements TranslationsSendShareLabelsEn {
	_TranslationsSendShareLabelsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get save => 'حفظ';
	@override String get x => 'X';
	@override String get telegram => 'تيليجرام';
	@override String get whatsapp => 'واتساب';
	@override String get more => 'المزيد';
}

// Path: referral.rules
class _TranslationsReferralRulesAr implements TranslationsReferralRulesEn {
	_TranslationsReferralRulesAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get how_to_refer_title => 'كيفية الإحالة بنجاح';
	@override String get how_to_refer_content => 'يجب على أصدقائك استخدام رابط الإحالة الفريد الخاص بك أو إدخال معرف الإحالة الخاص بك أثناء التسجيل لإنشاء إحالة ناجحة. بمجرد إتمام الإحالة، لا يمكن تغييرها. لا يمكن إنشاء علاقة إحالة بعد تسجيل المستخدمين بالفعل.';
	@override String get how_to_earn_title => 'كيفية كسب العمولة';
	@override String get how_to_earn_content => 'قم بإحالة صديق وستحصل فورًا على عمولة عندما يقوم بتفعيل بطاقته. ستكسب أيضًا عمولات مستمرة على معاملاته، تُسوى بعد 30 يومًا.\n\nبالإضافة إلى ذلك، نقدم برنامج إحالة من المستوى الثاني. ستحصل على المزيد من العمولة التي يكسبها صديقك عندما يحيل آخرين دون التأثير على أرباحه.';
	@override String get how_to_earn_more_title => 'كيفية كسب المزيد من العمولات';
	@override String get how_to_earn_more_content => 'قم بزيادة مستوى مكافآتك لكسب المزيد من العمولة.\n\nادعُ الأصدقاء لتفعيل بطاقاتهم وتحقق من مستواك في أي وقت على صفحة الإحالة.';
	@override String get related_statement_title => 'بيان ذو صلة';
	@override String get related_statement_content => 'قد نغير شروط وأحكام برنامج الإحالة في أي وقت، يرجى التأكد من مراجعتها بانتظام. إذا استمررت في إحالة الأصدقاء بعد إجراء تغييرات على الشروط والأحكام، فهذا يعني أنك قبلت الشروط الجديدة.';
}

// Path: auth.sign_in.validators
class _TranslationsAuthSignInValidatorsAr implements TranslationsAuthSignInValidatorsEn {
	_TranslationsAuthSignInValidatorsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get email_required => 'يرجى إدخال بريدك الإلكتروني';
	@override String get email_invalid => 'يرجى إدخال بريد إلكتروني صالح';
	@override String get password_required => 'يرجى إدخال كلمة المرور';
}

// Path: auth.sign_up.referal
class _TranslationsAuthSignUpReferalAr implements TranslationsAuthSignUpReferalEn {
	_TranslationsAuthSignUpReferalAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get do_you_have_a_referral_code => 'هل لديك رمز إحالة؟';
	@override String get enter_your_referral_code => 'أدخل رمز الإحالة الخاص بك لكسب المكافآت';
	@override String get enter_referral_code => 'أدخل رمز الإحالة ';
	@override String get kContinue => 'متابعة';
	@override String get congratulations => 'تهانينا!';
	@override String get you_have_earned => 'لقد ربحت';
}

// Path: auth.sign_up.validators
class _TranslationsAuthSignUpValidatorsAr implements TranslationsAuthSignUpValidatorsEn {
	_TranslationsAuthSignUpValidatorsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get password_length => 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';
	@override String get repeat_password_required => 'يرجى تكرار كلمة المرور';
	@override String get password_mismatch => 'كلمات المرور غير متطابقة';
}

// Path: auth.biometric.types
class _TranslationsAuthBiometricTypesAr implements TranslationsAuthBiometricTypesEn {
	_TranslationsAuthBiometricTypesAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get face_id => 'بصمة الوجه';
	@override String get fingerprint => 'بصمة الإصبع';
	@override String get biometric => 'بيوميتري';
}

// Path: auth.reset_password.validators
class _TranslationsAuthResetPasswordValidatorsAr implements TranslationsAuthResetPasswordValidatorsEn {
	_TranslationsAuthResetPasswordValidatorsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get required => 'يرجى إدخال كلمة المرور الجديدة';
	@override String get confirm_required => 'يرجى تأكيد كلمة المرور';
	@override String get mismatch => 'كلمات المرور غير متطابقة';
}

// Path: auth.phone_login.validators
class _TranslationsAuthPhoneLoginValidatorsAr implements TranslationsAuthPhoneLoginValidatorsEn {
	_TranslationsAuthPhoneLoginValidatorsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get phone_required => 'Please enter your phone number';
	@override String get phone_invalid => 'Please enter a valid phone number';
}

// Path: dashboard.apply_card.virtual_card
class _TranslationsDashboardApplyCardVirtualCardAr implements TranslationsDashboardApplyCardVirtualCardEn {
	_TranslationsDashboardApplyCardVirtualCardAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'بطاقة افتراضية';
	@override String get subtitle => 'دفع بدون تلامس عبر الإنترنت أو في المتجر';
}

// Path: dashboard.apply_card.physical_card
class _TranslationsDashboardApplyCardPhysicalCardAr implements TranslationsDashboardApplyCardPhysicalCardEn {
	_TranslationsDashboardApplyCardPhysicalCardAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'بطاقة فعلية';
	@override String get subtitle => 'انقر وادفع • سحب صراف آلي';
}

// Path: dashboard.apply_card.errors
class _TranslationsDashboardApplyCardErrorsAr implements TranslationsDashboardApplyCardErrorsEn {
	_TranslationsDashboardApplyCardErrorsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get virtual_limit => 'يمكنك امتلاك ما يصل إلى 2 بطاقات افتراضية فقط.';
	@override String get physical_limit => 'يمكنك امتلاك ما يصل إلى 3 بطاقات فعلية فقط.';
	@override String get kyc_required => 'يرجى إكمال التحقق من الهوية (KYC) للتقدم بطلب الحصول على بطاقة.';
}

// Path: dashboard.deposit.select_currency
class _TranslationsDashboardDepositSelectCurrencyAr implements TranslationsDashboardDepositSelectCurrencyEn {
	_TranslationsDashboardDepositSelectCurrencyAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'اختر العملة';
	@override late final _TranslationsDashboardDepositSelectCurrencyTabsAr tabs = _TranslationsDashboardDepositSelectCurrencyTabsAr._(_root);
	@override late final _TranslationsDashboardDepositSelectCurrencyLocalDescAr local_desc = _TranslationsDashboardDepositSelectCurrencyLocalDescAr._(_root);
}

// Path: dashboard.send.transfer_amount
class _TranslationsDashboardSendTransferAmountAr implements TranslationsDashboardSendTransferAmountEn {
	_TranslationsDashboardSendTransferAmountAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'مبلغ التحويل';
	@override String get available => 'الرصيد المتاح';
	@override String get add_note => 'إضافة ملاحظة';
	@override String get confirm => 'تأكيد';
}

// Path: dashboard.send.send_to_blonix_user
class _TranslationsDashboardSendSendToBlonixUserAr implements TranslationsDashboardSendSendToBlonixUserEn {
	_TranslationsDashboardSendSendToBlonixUserAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'إرسال إلى مستخدم Blonix';
	@override String get subtitle => 'تحويل داخلي سريع، أرسل عبر UID/البريد الإلكتروني/الهاتف';
}

// Path: dashboard.send.payout
class _TranslationsDashboardSendPayoutAr implements TranslationsDashboardSendPayoutEn {
	_TranslationsDashboardSendPayoutAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'دفع نقدي';
	@override String get subtitle => 'أرسل العملات المشفرة واحصل على العملات النقدية في حسابك المصرفي أو محفظتك الإلكترونية';
	@override String get amount_label => 'المبلغ المرسل';
	@override String get recipient_label => 'ما يحصل عليه المستلم';
	@override String get receive_with => 'استلام مع';
	@override String get select_recipient => 'اختر/أضف مستلماً';
	@override String get fee => 'الرسوم';
	@override String get estimated_arrival => 'الوصول المتوقع ';
	@override String get check_recipient => 'اختر مستلماً للتحقق';
	@override String get error_amount => 'يرجى إدخال مبلغ صالح';
	@override String get available => 'متاح 0 USDT';
}

// Path: earn.withdraw.on_chain
class _TranslationsEarnWithdrawOnChainAr implements TranslationsEarnWithdrawOnChainEn {
	_TranslationsEarnWithdrawOnChainAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'سحب على السلسلة';
	@override String get subtitle => 'تحويل الكريبتو إلى عنوان محفظة خارجية';
}

// Path: earn.withdraw.fiat
class _TranslationsEarnWithdrawFiatAr implements TranslationsEarnWithdrawFiatEn {
	_TranslationsEarnWithdrawFiatAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'دفع نقدي';
	@override String get subtitle => 'سحب الكريبتو واستلام النقد في حسابك المصرفي';
}

// Path: verification.form.hint
class _TranslationsVerificationFormHintAr implements TranslationsVerificationFormHintEn {
	_TranslationsVerificationFormHintAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get first_name => 'أدخل الاسم الأول';
	@override String get last_name => 'أدخل اسم العائلة';
	@override String get date => 'اختر التاريخ';
	@override String get nationality => 'اختر الجنسية';
	@override String get id_type => 'اختر نوع الهوية';
	@override String get id_number => 'أدخل رقم الهوية';
	@override String get address => 'أدخل العنوان';
	@override String get city => 'أدخل المدينة';
	@override String get country => 'أدخل البلد';
	@override String get post_code => 'أدخل الرمز البريدي';
}

// Path: dashboard.deposit.select_currency.tabs
class _TranslationsDashboardDepositSelectCurrencyTabsAr implements TranslationsDashboardDepositSelectCurrencyTabsEn {
	_TranslationsDashboardDepositSelectCurrencyTabsAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get all => 'الكل';
	@override String get crypto => 'كريبتو';
	@override String get local => 'العملة المحلية';
}

// Path: dashboard.deposit.select_currency.local_desc
class _TranslationsDashboardDepositSelectCurrencyLocalDescAr implements TranslationsDashboardDepositSelectCurrencyLocalDescEn {
	_TranslationsDashboardDepositSelectCurrencyLocalDescAr._(this._root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get sort_code => 'رمز الفرز ورقم الحساب';
	@override String get iban => 'IBAN و Swift/BIC';
}

/// The flat map containing all translations for locale <ar>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsAr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'welcome.title' => 'مرحبا بكم في Blonix',
			'onboarding.page1.title' => 'حل دفع كريبتو\nسريع وسهل.',
			'onboarding.page1.description' => 'طرق الإنفاق والإدارة المالية\nمن خلال البنوك الرقمية',
			'onboarding.page2.title' => 'معاملات آمنة\nفي متناول يدك',
			'onboarding.page2.description' => 'طرق الإنفاق والإدارة المالية\nمن خلال البنوك الرقمية',
			'onboarding.page3.title' => 'إدارة محفظة\nالكريبتو الخاصة بك بسهولة',
			'onboarding.page3.description' => 'طرق الإنفاق والإدارة المالية\nمن خلال البنوك الرقمية',
			'buttons.get_started' => 'البدء',
			'buttons.login' => 'تسجيل الدخول',
			'buttons.continue_action' => 'استمرار',
			'buttons.sign_up' => 'اشتراك',
			'buttons.register' => 'تسجيل',
			'buttons.send' => 'إرسال',
			'buttons.deposit' => 'إيداع',
			'buttons.scan' => 'مسح',
			'buttons.earn' => 'كسب',
			'buttons.more' => 'المزيد',
			'buttons.apply_now' => 'قدم الآن',
			'buttons.go_referral' => 'الذهاب للإحالة',
			'buttons.cancel' => 'إلغاء',
			'buttons.logout' => 'تسجيل الخروج',
			'buttons.withdraw' => 'سحب',
			'auth.sign_in.title' => 'سجّل الدخول إلى حسابك',
			'auth.sign_in.subtitle' => 'أدخل بريدك الإلكتروني وكلمة المرور لتسجيل الدخول',
			'auth.sign_in.email_hint' => 'mailali@gmail.com',
			'auth.sign_in.email_label' => 'البريد الإلكتروني',
			'auth.sign_in.password_hint' => '***********',
			'auth.sign_in.password_label' => 'كلمة المرور',
			'auth.sign_in.forgot_password' => 'نسيت كلمة المرور؟',
			'auth.sign_in.no_account' => 'ليس لديك حساب؟  ',
			'auth.sign_in.or_login_with' => 'أو سجل الدخول بـ',
			'auth.sign_in.google_title' => 'جوجل',
			'auth.sign_in.phone_title' => 'رقم الهاتف',
			'auth.sign_in.validators.email_required' => 'يرجى إدخال بريدك الإلكتروني',
			'auth.sign_in.validators.email_invalid' => 'يرجى إدخال بريد إلكتروني صالح',
			'auth.sign_in.validators.password_required' => 'يرجى إدخال كلمة المرور',
			'auth.sign_up.title' => 'اشتراك',
			'auth.sign_up.subtitle' => 'أنشئ حساباً للمتابعة!',
			'auth.sign_up.repeat_password_hint' => '***********',
			'auth.sign_up.repeat_password_label' => 'تكرار كلمة المرور',
			'auth.sign_up.already_account' => 'لديك حساب بالفعل؟ ',
			'auth.sign_up.any_referral' => 'أي إحالة؟ ',
			'auth.sign_up.apply_code' => 'تطبيق الكود',
			'auth.sign_up.referal.do_you_have_a_referral_code' => 'هل لديك رمز إحالة؟',
			'auth.sign_up.referal.enter_your_referral_code' => 'أدخل رمز الإحالة الخاص بك لكسب المكافآت',
			'auth.sign_up.referal.enter_referral_code' => 'أدخل رمز الإحالة ',
			'auth.sign_up.referal.kContinue' => 'متابعة',
			'auth.sign_up.referal.congratulations' => 'تهانينا!',
			'auth.sign_up.referal.you_have_earned' => 'لقد ربحت',
			'auth.sign_up.or_sign_up_with' => 'أو اشترك بـ',
			'auth.sign_up.validators.password_length' => 'يجب أن تكون كلمة المرور 6 أحرف على الأقل',
			'auth.sign_up.validators.repeat_password_required' => 'يرجى تكرار كلمة المرور',
			'auth.sign_up.validators.password_mismatch' => 'كلمات المرور غير متطابقة',
			'auth.logout_dialog.title' => 'تسجيل الخروج',
			'auth.logout_dialog.content' => 'هل أنت متأكد أنك تريد تسجيل الخروج؟',
			'auth.biometric.title' => 'فتح Blonix',
			'auth.biometric.subtitle' => ({required Object biometricType}) => 'استخدم ${biometricType} للوصول إلى حسابك',
			'auth.biometric.types.face_id' => 'بصمة الوجه',
			'auth.biometric.types.fingerprint' => 'بصمة الإصبع',
			'auth.biometric.types.biometric' => 'بيوميتري',
			'auth.biometric.error_auth' => 'فشلت المصادقة. يرجى المحاولة مرة أخرى.',
			'auth.biometric.error_generic' => 'حدث خطأ. يرجى المحاولة مرة أخرى.',
			'auth.biometric.try_again' => 'حاول مرة أخرى',
			'auth.forgot_password.title' => 'نسيت كلمة المرور',
			'auth.forgot_password.subtitle' => 'أدخل بريدك الإلكتروني لاستلام رمز OTP لإعادة تعيين كلمة المرور',
			'auth.forgot_password.send_otp' => 'إرسال OTP',
			'auth.otp.title' => 'التحقق',
			'auth.otp.subtitle' => 'لقد أرسلنا رمز التحقق إلى بريدك الإلكتروني',
			'auth.otp.validator' => 'يرجى إدخال رمز صالح من 6 أرقام',
			'auth.otp.error_missing_password' => 'كلمة المرور مفقودة للتسجيل',
			'auth.reset_password.title' => 'إعادة تعيين كلمة المرور',
			'auth.reset_password.subtitle' => 'أدخل كلمة مرور جديدة وقم بتسجيل الدخول',
			'auth.reset_password.new_password_label' => 'كلمة مرور جديدة',
			'auth.reset_password.confirm_password_label' => '*تأكيد كلمة المرور الجديدة',
			'auth.reset_password.change_button' => 'تغيير كلمة المرور',
			'auth.reset_password.validators.required' => 'يرجى إدخال كلمة المرور الجديدة',
			'auth.reset_password.validators.confirm_required' => 'يرجى تأكيد كلمة المرور',
			'auth.reset_password.validators.mismatch' => 'كلمات المرور غير متطابقة',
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
			'dashboard.title' => 'لوحة التحكم',
			'dashboard.total_balance' => 'إجمالي الرصيد',
			'dashboard.transaction_history' => 'سجل المعاملات',
			'dashboard.monthly' => 'شهري',
			'dashboard.apply_card.apply_for' => 'تقديم بطلب لـ',
			'dashboard.apply_card.card_today' => 'بطاقة اليوم!',
			'dashboard.apply_card.subtitle' => 'ابدأ رحلة إنفاق الكريبتو اليوم',
			'dashboard.apply_card.title' => 'اختر البطاقة',
			'dashboard.apply_card.virtual_card.title' => 'بطاقة افتراضية',
			'dashboard.apply_card.virtual_card.subtitle' => 'دفع بدون تلامس عبر الإنترنت أو في المتجر',
			'dashboard.apply_card.physical_card.title' => 'بطاقة فعلية',
			'dashboard.apply_card.physical_card.subtitle' => 'انقر وادفع • سحب صراف آلي',
			'dashboard.apply_card.apply_button' => 'طلب بطاقة • ',
			'dashboard.apply_card.price' => '10 USD',
			'dashboard.apply_card.errors.virtual_limit' => 'يمكنك امتلاك ما يصل إلى 2 بطاقات افتراضية فقط.',
			'dashboard.apply_card.errors.physical_limit' => 'يمكنك امتلاك ما يصل إلى 3 بطاقات فعلية فقط.',
			'dashboard.apply_card.errors.kyc_required' => 'يرجى إكمال التحقق من الهوية (KYC) للتقدم بطلب الحصول على بطاقة.',
			'dashboard.physical_card.title' => 'احصل على بطاقتك الفعلية الآن!',
			'dashboard.physical_card.subtitle' => 'لدينا أكثر من 20 بطاقة لتختار منها. اختر بطاقتك الآن!',
			'dashboard.team_up.deal' => 'صفقة الفريق',
			'dashboard.team_up.title' => 'تعاون للحصول على\nخصم 30٪',
			'dashboard.team_up.subtitle' => 'انضم مع أصدقائك واستمتعوا بالخصومات معًا',
			'dashboard.deposit.title' => 'إيداع',
			'dashboard.deposit.amount_label' => 'مبلغ الإيداع',
			'dashboard.deposit.enter_amount' => 'أدخل المبلغ',
			'dashboard.deposit.min_max_limit' => '0.01 USD - 50000 USD',
			'dashboard.deposit.button' => 'إرسال المال',
			'dashboard.deposit.get_code' => 'احصل على الرمز',
			'dashboard.deposit.code_subtitle' => 'امسح رمز الاستجابة السريعة للإيداع',
			'dashboard.deposit.copy_address' => 'نسخ العنوان',
			'dashboard.deposit.save_image' => 'حفظ الصورة',
			'dashboard.deposit.deposit_code_title' => 'رمز الإيداع',
			'dashboard.deposit.enter_code_label' => 'أدخل رمز الإيداع',
			'dashboard.deposit.code_hint' => 'رمز',
			'dashboard.deposit.coming_soon' => 'قريباً',
			'dashboard.deposit.select_currency.title' => 'اختر العملة',
			'dashboard.deposit.select_currency.tabs.all' => 'الكل',
			'dashboard.deposit.select_currency.tabs.crypto' => 'كريبتو',
			'dashboard.deposit.select_currency.tabs.local' => 'العملة المحلية',
			'dashboard.deposit.select_currency.local_desc.sort_code' => 'رمز الفرز ورقم الحساب',
			'dashboard.deposit.select_currency.local_desc.iban' => 'IBAN و Swift/BIC',
			'dashboard.send.title' => 'أرسل إلى مستخدم Blonix',
			'dashboard.send.new_recipient' => 'مستلم جديد',
			'dashboard.send.recent_recipient' => 'مستلم حديث',
			'dashboard.send.no_data' => 'لا توجد بيانات',
			'dashboard.send.next' => 'التالي',
			'dashboard.send.receive' => 'استلام',
			'dashboard.send.transfer_amount.title' => 'مبلغ التحويل',
			'dashboard.send.transfer_amount.available' => 'الرصيد المتاح',
			'dashboard.send.transfer_amount.add_note' => 'إضافة ملاحظة',
			'dashboard.send.transfer_amount.confirm' => 'تأكيد',
			'dashboard.send.recipient' => 'المستلم',
			'dashboard.send.success_title' => 'تم الإرسال بنجاح',
			'dashboard.send.send_to_blonix_user.title' => 'إرسال إلى مستخدم Blonix',
			'dashboard.send.send_to_blonix_user.subtitle' => 'تحويل داخلي سريع، أرسل عبر UID/البريد الإلكتروني/الهاتف',
			'dashboard.send.payout.title' => 'دفع نقدي',
			'dashboard.send.payout.subtitle' => 'أرسل العملات المشفرة واحصل على العملات النقدية في حسابك المصرفي أو محفظتك الإلكترونية',
			'dashboard.send.payout.amount_label' => 'المبلغ المرسل',
			'dashboard.send.payout.recipient_label' => 'ما يحصل عليه المستلم',
			'dashboard.send.payout.receive_with' => 'استلام مع',
			'dashboard.send.payout.select_recipient' => 'اختر/أضف مستلماً',
			'dashboard.send.payout.fee' => 'الرسوم',
			'dashboard.send.payout.estimated_arrival' => 'الوصول المتوقع ',
			'dashboard.send.payout.check_recipient' => 'اختر مستلماً للتحقق',
			'dashboard.send.payout.error_amount' => 'يرجى إدخال مبلغ صالح',
			'dashboard.send.payout.available' => 'متاح 0 USDT',
			'dashboard.send.add_recipient' => 'إضافة مستلم',
			'dashboard.send.recipient_name' => 'اسم المستلم',
			'dashboard.send.enter_name' => 'أدخل الاسم',
			'dashboard.send.bank_name' => 'اسم البنك',
			'dashboard.send.enter_bank_name' => 'أدخل اسم البنك',
			'dashboard.send.swift_code' => 'رمز SWIFT',
			'dashboard.send.enter_swift_code' => 'أدخل رمز SWIFT',
			'dashboard.send.account_number' => 'رقم الحساب',
			'dashboard.send.enter_account_number' => 'أدخل رقم الحساب',
			'earn.withdraw.title' => 'سحب',
			'earn.withdraw.enter_amount' => 'أدخل المبلغ',
			'earn.withdraw.select_network' => 'اختر الشبكة',
			'earn.withdraw.success_title' => 'تم السحب بنجاح',
			'earn.withdraw.success_subtitle' => 'تمت معالجة طلب السحب الخاص بك بنجاح.',
			'earn.withdraw.on_chain.title' => 'سحب على السلسلة',
			'earn.withdraw.on_chain.subtitle' => 'تحويل الكريبتو إلى عنوان محفظة خارجية',
			'earn.withdraw.fiat.title' => 'دفع نقدي',
			'earn.withdraw.fiat.subtitle' => 'سحب الكريبتو واستلام النقد في حسابك المصرفي',
			'profile.title' => 'الملف الشخصي',
			'profile.loading' => 'جار التحميل...',
			'profile.referral.title' => 'إحالة',
			'profile.referral.subtitle' => 'أحل واكسب ما يصل إلى 40٪ عمولة.',
			'profile.security.header' => 'إعدادات الأمان',
			'profile.security.title' => 'الأمان',
			'profile.security.status' => 'متوسط',
			'profile.security.app_lock_desc' => 'يدعم قفل التطبيق فتح القفل البيومتري وكلمة مرور الإيماءة. سنستخدم طريقة فتح القفل التي تمكنها للتحقق من أذوناتك.',
			'profile.payment.header' => 'إعدادات الدفع',
			'profile.payment.priority' => 'أولوية الدفع',
			'profile.payment.account_priority' => 'أولوية الحساب',
			'profile.payment.low_balance' => 'تنبيه الرصيد المنخفض',
			'profile.general.header' => 'عام',
			'profile.general.settings' => 'الإعدادات',
			'profile.general.language' => 'اللغة',
			'profile.general.support' => 'مركز الدعم',
			'profile.general.community' => 'المجتمع',
			'profile.general.share' => 'مشاركة',
			'profile.general.about' => 'معلومات عنا',
			'profile.general.terms_and_conditions' => 'الشروط والأحكام',
			'profile.general.privacy_policy' => 'سياسة الخصوصية',
			'profile.action.logout' => 'تسجيل الخروج',
			'profile.change_email' => 'تغيير البريد الإلكتروني',
			'profile.new_email_address' => 'عنوان بريد إلكتروني جديد',
			'profile.enter_new_email' => 'أدخل بريدًا إلكترونيًا جديدًا',
			'profile.otp_code' => 'رمز OTP',
			'profile.send_otp' => 'إرسال OTP',
			'profile.verify_update' => 'التحقق والتحديث',
			'profile.uid' => 'UID',
			'profile.set_nickname' => 'تعيين لقب',
			'profile.enter_nickname' => 'أدخل اللقب',
			'profile.identity_verification' => 'التحقق من الهوية',
			'profile.account_verification' => 'التحقق من الحساب',
			'profile.save' => 'حفظ',
			'profile.delete_account' => 'حذف الحساب',
			'profile.profile' => 'الملف الشخصي',
			'profile.no_nickname' => 'لا يوجد لقب',
			'profile.uid_label' => 'UID :',
			'profile.uid_copied' => 'تم نسخ UID إلى الحافظة',
			'verification.title' => 'التحقق من الحساب',
			'verification.intro.title' => 'استعد للهوية،\nمسح الوجه، التحقق\nمن المستندات',
			'verification.intro.id_scan_title' => 'مسح الهوية',
			'verification.intro.id_scan_desc' => 'يرجى التقاط صورة واضحة وكاملة',
			'verification.intro.face_scan_title' => 'مسح الوجه',
			'verification.intro.face_scan_desc' => 'تأكد من أن صورتك الذاتية تطابق صورة هويتك بوضوح',
			'verification.intro.button' => 'بدء التحقق',
			'verification.form.title' => 'مسح الهوية',
			'verification.form.subtitle' => 'يرجى إدخال التفاصيل التالية',
			'verification.form.first_name' => 'الاسم الأول',
			'verification.form.last_name' => 'اسم العائلة',
			'verification.form.dob' => 'تاريخ الميلاد',
			'verification.form.nationality' => 'الجنسية',
			'verification.form.id_type' => 'نوع الهوية',
			'verification.form.id_number' => 'رقم الهوية',
			'verification.form.address' => 'العنوان',
			'verification.form.city' => 'المدينة',
			'verification.form.country' => 'البلد',
			'verification.form.post_code' => 'الرمز البريدي',
			'verification.form.hint.first_name' => 'أدخل الاسم الأول',
			'verification.form.hint.last_name' => 'أدخل اسم العائلة',
			'verification.form.hint.date' => 'اختر التاريخ',
			'verification.form.hint.nationality' => 'اختر الجنسية',
			'verification.form.hint.id_type' => 'اختر نوع الهوية',
			'verification.form.hint.id_number' => 'أدخل رقم الهوية',
			'verification.form.hint.address' => 'أدخل العنوان',
			'verification.form.hint.city' => 'أدخل المدينة',
			'verification.form.hint.country' => 'أدخل البلد',
			'verification.form.hint.post_code' => 'أدخل الرمز البريدي',
			'verification.form.button' => 'متابعة',
			'verification.scan.title_id' => 'مسح الهوية',
			'verification.scan.desc_id' => 'يرجى التقاط صورة واضحة وكاملة',
			'verification.scan.title_face' => 'مسح الوجه',
			'verification.scan.desc_face' => 'تأكد من أن صورتك الذاتية تطابق صورة هويتك بوضوح',
			'verification.scan.step_front' => 'الجانب الأمامي',
			'verification.scan.step_back' => 'الجانب الخلفي',
			'verification.scan.upload_hint' => 'حمل صورة أمامية واضحة لهويتك',
			'verification.scan.confirm' => 'هل تود المتابعة بالصورة؟',
			'verification.scan.capture_image' => 'التقاط صورة',
			'verification.scan.capture_face' => 'التقاط وجه',
			'verification.scan.take_again' => 'التقاط مرة أخرى',
			'verification.scan.continue_action' => 'متابعة',
			'verification.scan.upload_id_back' => 'الرجاء تحميل صورة ظهر الهوية',
			'verification.scan.upload_id_front' => 'الرجاء تحميل صورة وجه الهوية',
			'verification.steps.follow_steps' => 'اتبع الخطوات للتحقق من حسابك',
			'verification.steps.personal_information' => 'المعلومات الشخصية',
			'verification.steps.kContinue' => 'متابعة',
			'verification.steps.start_over' => 'ابدأ من جديد',
			'verification.steps.go_to_home' => 'الذهاب للرئيسية',
			'verification.steps.liveness_check' => 'فحص الحياة',
			'verification.steps.follow_instructions' => 'يرجى اتباع التعليمات على الشاشة.',
			'verification.steps.camera' => 'الكاميرا',
			'verification.steps.gallery' => 'المعرض',
			'verification.steps.coming_soon' => 'قريباً',
			'verification.steps.step_coming_soon' => 'الخطوة {currentStep} قريباً',
			'verification.steps.verified' => 'تم التحقق',
			'verification.steps.in_progress' => 'قيد المعالجة',
			'verification.steps.rejected' => 'مرفوض',
			'verification.steps.verified_success' => 'تم التحقق من هويتك بنجاح.',
			'verification.steps.verification_under_process' => 'التحقق قيد المعالجة، سنخطرك قريباً',
			'verification.steps.verification_rejected' => 'تم رفض التحقق الخاص بك. يرجى الاتصال بالدعم للحصول على المساعدة.',
			'verification.steps.facial_recognition' => 'التعرف على الوجه',
			'verification.steps.continue_action' => 'متابعة',
			'verification.steps.kyc_submitted_successfully' => 'تم إرسال KYC بنجاح',
			'card_detail.expiry_date' => 'تاريخ الانتهاء',
			'card_detail.card_holder' => 'حامل البطاقة',
			'card_detail.cvv_code' => 'رمز CVV',
			'card_detail.virtual_card' => 'بطاقة افتراضية',
			'card_detail.physical_card' => 'بطاقة فعلية',
			'card_settings.title' => 'الإعدادات',
			'card_settings.virtual_card' => 'بطاقة افتراضية',
			'card_settings.physical_card' => 'بطاقة فعلية',
			'card_settings.card_number_cvv' => 'رقم البطاقة و CVV',
			'card_settings.pin_atm' => 'PIN / كلمة سر سحب الصراف الآلي',
			'card_settings.freeze_card' => 'تجميد البطاقة',
			'card_settings.limit' => 'الحد',
			'card_settings.change_card_name' => 'تغيير اسم البطاقة',
			'card_settings.close_card' => 'إغلاق البطاقة',
			'limits.title' => 'الحدود',
			'limits.non_atm' => 'معاملات غير الصراف الآلي',
			'limits.per_transaction' => 'حد المعاملة الواحدة',
			'limits.daily' => 'الحد اليومي',
			'limits.monthly' => 'الحد الشهري',
			'limits.yearly_limit' => 'الحد السنوي',
			'limits.failed_to_load' => 'فشل تحميل الحدود',
			'close_card.title' => 'إغلاق بطاقتك',
			'close_card.attention' => 'انتباه:',
			'close_card.point_1' => '1. عملية إغلاق البطاقة لا رجعة فيها',
			'close_card.point_2' => '2. سيتم فرض رسوم معالجة قدرها 2 دولار لإغلاق البطاقة',
			'close_card.point_3' => '3. يرجى ملاحظة أنه قبل إغلاق البطاقة، يجب الحفاظ على رصيد البطاقة عند 2 دولار لدفع الرسوم، وإلا ستفشل عملية إغلاق البطاقة',
			'close_card.confirm' => 'تأكيد',
			'close_card.closed_successfully' => 'تم إغلاق البطاقة بنجاح',
			'change_card_name.title' => 'تغيير اسم البطاقة',
			'change_card_name.description' => 'يمكنك تعديل اسم هذه البطاقة، يرجى الإدخال أدناه',
			'change_card_name.label' => 'اسم البطاقة',
			'change_card_name.confirm' => 'تأكيد',
			'change_card_name.cancel' => 'إلغاء',
			'bind_card.title' => 'ربط بطاقتك',
			'bind_card.activation_code' => 'رمز التفعيل',
			'bind_card.activation_code_hint' => 'يرجى الإدخال',
			'bind_card.last_four_digits' => 'آخر أربعة أرقام من البطاقة',
			'bind_card.last_four_digits_hint' => 'يرجى الإدخال',
			'bind_card.attention' => 'انتباه',
			'bind_card.points.p1' => '1. بعد ربط البطاقة، سيتم تفعيلها تلقائيًا. يرجى شحن الرصيد قبل الاستخدام لتجنب فشل المعاملة بسبب عدم كفاية الرصيد وتفعيل مراقبة المخاطر.',
			'bind_card.points.p2' => '2. يرجى التأكد من صحة المعلومات. بعد إضافة البطاقة بنجاح، سيتم ربط معلومات التحقق الخاصة بك بهذه البطاقة.',
			'bind_card.points.p3' => '3. رمز التفعيل موجود على العبوة. يرجى عدم التخلص من العبوة قبل التفعيل!',
			'bind_card.next' => 'التالي',
			'bind_card.confirm_title' => 'تأكيد ربط البطاقة',
			'bind_card.card_details' => 'تفاصيل البطاقة',
			'bind_card.card_number' => 'رقم البطاقة',
			'bind_card.contact_info' => 'معلومات الاتصال',
			'bind_card.verify_info' => 'يرجى التحقق من صحة جميع المعلومات. بعد ربط البطاقة بنجاح، سيتم ربط معلوماتك بهذه البطاقة.',
			'bind_card.bind_btn' => 'ربط البطاقة',
			'bind_card.bound_success' => 'تم ربط البطاقة وتفعيلها بنجاح!',
			'bind_card.failed_card_id' => 'فشل في استرداد معرف البطاقة',
			'bind_card.dont_go_back' => 'يرجى عدم العودة حتى اكتمال عملية البطاقة',
			'bind_card.exact_4_digits' => 'يجب أن يكون بالضبط 4 أرقام',
			'bind_card.billing_req' => 'عنوان الفواتير مطلوب',
			'security.title' => 'الأمان',
			'security.security_level.title' => 'مستوى الأمان',
			'security.security_level.subtitle' => 'عزز أمان حسابك',
			'security.authentication_methods.title' => 'طرق المصادقة',
			'security.authentication_methods.passkey' => 'مفتاح المرور',
			'security.authentication_methods.google_authenticator' => 'Google Authenticator',
			'security.authentication_methods.email' => 'البريد الإلكتروني',
			'security.authentication_methods.phone' => 'الهاتف',
			'security.phone_authentication.add_phone_number' => 'إضافة رقم الهاتف',
			'security.phone_authentication.change_phone_number' => 'تغيير رقم الهاتف',
			'security.phone_authentication.no_phone_number' => 'لم يتم إضافة رقم هاتف',
			'security.phone_authentication.phone_number_label' => 'رقم الهاتف',
			'security.phone_authentication.phone_number_hint' => 'أدخل رقم الهاتف',
			'security.phone_authentication.phone_required' => 'يرجى إدخال رقم هاتفك',
			'security.phone_authentication.phone_invalid' => 'يرجى إدخال رقم هاتف صالح',
			'security.phone_authentication.verify_update' => 'التحقق والتحديث',
			'security.advanced_security.title' => 'أمان متقدم',
			'security.advanced_security.devices' => 'الأجهزة',
			'security.advanced_security.change_password' => 'تغيير كلمة المرور',
			'security.advanced_security.change_password_security_warning' => 'للمزيد من الأمان، سيتم تعطيل السحب والتحويل الداخلي وستتم تعيين حد معاملة بقيمة 1000 دولار لمدة 24 ساعة.',
			'security.advanced_security.old_password' => 'كلمة المرور القديمة',
			'security.advanced_security.new_password' => 'كلمة المرور الجديدة',
			'security.advanced_security.new_password_confirmed' => 'تأكيد كلمة المرور الجديدة',
			'security.advanced_security.old_password_required' => 'كلمة المرور مطلوبة',
			'security.advanced_security.new_password_required' => 'كلمة المرور مطلوبة',
			'security.advanced_security.confirm_password_required' => 'تأكيد كلمة المرور مطلوب',
			'security.advanced_security.password_min_length' => 'يجب أن تكون كلمة المرور 6 أحرف على الأقل',
			'security.advanced_security.passwords_do_not_match' => 'كلمات المرور غير متطابقة',
			'security.advanced_security.please_fill_all_fields' => 'يرجى ملء جميع الحقول',
			'security.advanced_security.app_lock' => 'قفل التطبيق',
			'security.advanced_security.card_privacy_control' => 'التحكم في خصوصية البطاقة',
			'security.advanced_security.device' => 'الجهاز',
			'security.advanced_security.no_devices_found' => 'لم يتم العثور على أجهزة',
			'security.advanced_security.device_warning' => 'إذا اكتشفت أي نشاط غير عادي، قم بتحديث كلمة المرور الخاصة بك على الفور لضمان أمان الحساب. بعد التحديث، سيتم تسجيل خروجك من جميع الأجهزة.',
			'security.advanced_security.remove_device_confirm' => 'هل أنت متأكد من أنك تريد إزالة هذا الجهاز؟ لا يمكن التراجع عن هذا الإجراء.',
			'security.advanced_security.remove_device' => 'إزالة الجهاز',
			'security.advanced_security.removing' => 'جارٍ الإزالة...',
			'security.advanced_security.remove' => 'إزالة',
			'security.advanced_security.logout_from_all_devices' => 'تسجيل الخروج من جميع الأجهزة',
			'security.advanced_security.app_lock_desc' => 'قفل التطبيق يدعم فتح القفل البيومتري وكلمة مرور الإيماءة. سنستخدم طريقة فتح القفل التي تمكنها للتحقق من أذوناتك.',
			'security.advanced_security.logout_all_devices_confirm' => 'This will log you out from all devices except the current one. You will need to log in again on those devices. Are you sure?',
			'security.account_management.title' => 'إدارة الحساب',
			'security.account_management.account_enabled' => 'الحساب مفعل',
			'security.account_management.delete_account' => 'حذف الحساب',
			'create_passkey.title' => 'إنشاء مفتاح مرور',
			'create_passkey.no_password_title' => 'لا يلزم كلمة مرور أو رمز تحقق',
			'create_passkey.no_password_subtitle' => 'الوصول إلى حسابك فقط من خلال التعرف على الوجه أو بصمة الإصبع.',
			'create_passkey.more_secure_title' => 'أكثر أمانًا من كلمة المرور',
			'create_passkey.more_secure_subtitle' => 'ضمان أمان الأصول بناءً على جهازك',
			'create_passkey.cross_device_title' => 'الاستخدام عبر الأجهزة',
			'create_passkey.cross_device_subtitle' => 'استخدم نفس مفتاح المرور عبر أجهزتك المتزامنة.',
			'create_passkey.add_new_passkey' => 'إضافة مفتاح مرور جديد',
			'cards.title' => 'البطاقات',
			'cards.virtual_card' => 'بطاقة افتراضية',
			'cards.physical_card' => 'بطاقة مادية',
			'cards.card_balance' => 'رصيد البطاقة',
			'cards.no_transactions' => 'لا توجد معاملات حتى الآن',
			'cards.load_more' => 'تحميل المزيد',
			'cards.transaction_history' => 'سجل المعاملات',
			'cards.yearly' => 'سنوي',
			'cards.actions.top_up' => 'شحن',
			'cards.actions.view' => 'عرض',
			'cards.actions.settings' => 'الإعدادات',
			'cards.actions.new_card' => 'بطاقة جديدة',
			'cards.top_up.title' => 'شحن',
			'cards.top_up.amount_label' => 'مبلغ الشحن',
			'cards.top_up.min_amount' => 'الحد الأدنى 10 USD',
			'cards.top_up.fees' => 'الرسوم',
			'cards.top_up.received_amount' => 'المبلغ المستلم',
			'cards.top_up.confirm' => 'تأكيد',
			'cards.top_up.max' => 'الحد الأقصى',
			'cards.top_up.success' => 'تم الإيداع بنجاح',
			'cards.top_up.error_generic' => 'حدث خطأ ما',
			'cards.details.title' => 'تفاصيل البطاقة',
			'cards.details.security_info_title' => 'معلومات الأمان',
			'cards.details.security_info_desc' => 'يتم استرداد هذه التفاصيل بأمان وهي مرئية فقط حتى تغادر هذه الشاشة.',
			'cards.details.copy_number' => 'رقم البطاقة',
			'cards.details.copy_expiry' => 'تاريخ انتهاء الصلاحية',
			'cards.details.copy_cvv' => 'رمز CVV',
			'cards.details.copied_success' => ({required Object label}) => 'تم نسخ ${label} إلى الحافظة',
			'cards.days.monday' => 'الاثنين',
			'cards.days.tuesday' => 'الثلاثاء',
			'cards.days.wednesday' => 'الأربعاء',
			'cards.days.thursday' => 'الخميس',
			'cards.days.friday' => 'الجمعة',
			'cards.days.saturday' => 'السبت',
			'cards.days.sunday' => 'الأحد',
			'cards.months.jan' => 'يناير',
			'cards.months.feb' => 'فبراير',
			'cards.months.mar' => 'مارس',
			'cards.months.apr' => 'أبريل',
			'cards.months.may' => 'مايو',
			'cards.months.jun' => 'يونيو',
			'cards.months.jul' => 'يوليو',
			'cards.months.aug' => 'أغسطس',
			'cards.months.sep' => 'سبتمبر',
			'cards.months.oct' => 'أكتوبر',
			'cards.months.nov' => 'نوفمبر',
			'cards.months.dec' => 'ديسمبر',
			'cards.transaction_status.authorization' => 'التفويض',
			'cards.transaction_status.completed' => 'مكتمل',
			'cards.transaction_status.refunded' => 'مسترد',
			'cards.transaction_status.failed' => 'فشل',
			'cards.card_pin.title' => 'رمز PIN للبطاقة',
			'cards.card_pin.error_loading' => 'خطأ في تحميل PIN',
			'cards.card_pin.attention' => 'انتباه',
			'cards.card_pin.pin_required' => 'PIN مطلوب لعمليات السحب من أجهزة الصراف الآلي أو المعاملات غير المتصلة.',
			'cards.card_pin.do_not_share' => 'لحماية أمان بطاقتك، لا تشارك PIN الخاص بك مع الآخرين.',
			'cards.card_pin.change_limit' => 'يمكن تغيير رمز PIN مرة واحدة كل 6 أشهر.',
			'cards.card_pin.change_pin' => 'تغيير PIN',
			'cards.transaction_detail.title' => 'تفاصيل المعاملة',
			'cards.transaction_detail.no_details' => 'لا توجد تفاصيل معاملة متاحة',
			'cards.transaction_detail.retry' => 'إعادة المحاولة',
			'cards.transaction_detail.session_expired' => 'انتهت الجلسة',
			'cards.transaction_detail.payment_account' => 'حساب الدفع',
			'cards.transaction_detail.payment_method' => 'طريقة الدفع',
			'cards.transaction_detail.credit_account' => 'حساب الائتمان',
			'cards.transaction_detail.transaction_events' => 'أحداث المعاملة',
			'cards.transaction_detail.date' => 'التاريخ',
			'cards.transaction_detail.card_number' => 'رقم البطاقة',
			'cards.transaction_detail.mcc' => 'MCC',
			'cards.transaction_detail.eating_place' => 'مكان الطعام',
			'cards.transaction_detail.type' => 'النوع',
			'cards.transaction_detail.channel' => 'القناة',
			'cards.transaction_detail.merchant_country' => 'دولة التاجر',
			'cards.transaction_detail.transaction_id' => 'معرف المعاملة',
			'cards.transaction_detail.principal' => 'الأصل',
			'cards.transaction_detail.reversal' => 'التراجع',
			'cards.transaction_detail.refund' => 'استرداد',
			'cards.card_actions.apply_physical' => 'التقدم للحصول على بطاقة مادية',
			'cards.card_actions.apply_physical_subtitle' => 'قم بتسجيل بطاقتك المادية عبر الإنترنت\nيدعم عمليات السحب من أجهزة الصراف الآلي ومعاملات نقاط البيع',
			'cards.card_actions.apply_virtual' => 'التقدم للحصول على بطاقة افتراضية',
			'cards.card_actions.apply_virtual_subtitle' => 'التقدم للحصول على بطاقة افتراضية عبر الإنترنت',
			'cards.card_actions.bind_physical' => 'ربط البطاقة المادية',
			'cards.card_actions.bind_physical_subtitle' => 'تفعيل بطاقة تم الحصول عليها من\nوكيل غير متصل بالإنترنت',
			'bottom_nav.home' => 'الرئيسية',
			'bottom_nav.card' => 'البطاقة',
			'bottom_nav.benefits' => 'المزايا',
			'bottom_nav.hub' => 'المحور',
			'hub.categories.popular' => 'شائع',
			'hub.categories.card' => 'البطاقة',
			'hub.categories.transaction' => 'المعاملة',
			'hub.categories.support' => 'الدعم',
			'hub.items.p2p' => 'P2P',
			'hub.items.referral' => 'الإحالة',
			'hub.items.gift' => 'هدية',
			'hub.items.vouchers' => 'قسائم',
			'hub.items.credit' => 'ائتمان',
			'hub.items.withdraw' => 'سحب',
			'hub.items.apply' => 'تطبيق',
			'hub.items.priority' => 'أولوية',
			'hub.items.deposit' => 'إيداع',
			'hub.items.earn' => 'كسب',
			'hub.items.send' => 'إرسال',
			'hub.items.receive' => 'استلام',
			'hub.items.scan' => 'مسح',
			'hub.items.convert' => 'تحويل',
			'hub.items.alert' => 'تنبيه',
			'hub.items.help' => 'مساعدة',
			'hub.items.community' => 'المجتمع',
			'hub.items.chat' => 'دردشة',
			'hub.coming_soon' => 'قريباً',
			'hub.got_it' => 'فهمت',
			'hub.working_hard' => 'نحن نعمل بجد لجلب هذه الميزة لك قريباً. ترقبوا التحديثات!',
			_ => null,
		} ?? switch (path) {
			'success_screen.payment_to' => 'الدفع إلى',
			'success_screen.amount' => 'المبلغ',
			'success_screen.transition_info' => 'معلومات التحويل',
			'success_screen.view_details' => 'عرض تفاصيل التحويل',
			'success_screen.back_home' => 'العودة للرئيسية',
			'benefits.title' => 'المزايا',
			'benefits.send_amount' => 'مبلغ الإرسال',
			'benefits.share_qr' => 'مشاركة رمز QR',
			'benefits.hot_picks' => 'الاختيارات الساخنة',
			'benefits.refer_earn' => 'أحل\nواكسب',
			'benefits.commission' => 'حتى 40%\nعمولة!',
			'benefits.total_earned' => 'إجمالي الأرباح (USDT)',
			'benefits.friends_referred' => 'الأصدقاء المحالون',
			'benefits.exclusive_offers' => 'عروض حصرية',
			'benefits.limited_sale' => 'بيع محدود\nخصم 30%',
			'benefits.lets_invite' => 'دعنا ندعو',
			'benefits.referral_challenge' => 'تحدي\nالإحالة',
			'benefits.limited_offer' => 'عرض محدود',
			'benefits.use_p2p' => 'استخدم P2P',
			'benefits.get_free' => 'احصل مجاناً',
			'benefits.card' => 'البطاقة',
			'benefits.p2p_desc' => 'عرض محدود الوقت للحصول على\nبطاقة Blonix مجاناً!',
			'benefits.last_period' => 'الفترة الأخيرة: 25 - 12 - 2025',
			'apply_card.title' => 'طلب تطبيق البطاقة',
			'apply_card.in_progress' => 'قيد المعالجة',
			'apply_card.in_progress_desc' => 'طلبك قيد المعالجة، سوف تتلقى تحديثاً قريباً',
			'apply_card.back_home' => 'العودة للرئيسية',
			'apply_card.success' => 'نجح الطلب',
			'apply_card.success_desc' => 'تم إكمال طلبك بنجاح،\nيمكنك البدء في استخدام بطاقة BLONIX الخاصة بك',
			'apply_card.view_card' => 'عرض البطاقة',
			'apply_card.billing_address' => 'عنوان الفواتير',
			'apply_card.postal_address' => 'العنوان البريدي',
			'apply_card.country_region' => 'البلد أو المنطقة',
			'apply_card.search' => 'بحث',
			'apply_card.start_typing' => 'ابدأ الكتابة للبحث',
			'apply_card.title_label' => 'اللقب',
			'apply_card.first_name' => 'الاسم الأول',
			'apply_card.last_name' => 'اسم العائلة',
			'apply_card.city' => 'المدينة (بالإنجليزية)',
			'apply_card.province' => 'المحافظة/الولاية',
			'apply_card.email' => 'البريد الإلكتروني',
			'apply_card.required' => 'مطلوب',
			'apply_card.invalid_email' => 'بريد إلكتروني غير صالح',
			'apply_card.address_label' => 'العنوان (بالإنجليزية)',
			'apply_card.postal_code' => 'الرمز البريدي',
			'apply_card.phone_number' => 'رقم الهاتف',
			'apply_card.continue_btn' => 'متابعة',
			'apply_card.pay' => 'دفع',
			'apply_card.type' => 'النوع',
			'apply_card.virtual_card' => 'بطاقة افتراضية',
			'apply_card.physical_card' => 'بطاقة مادية',
			'apply_card.subtotal' => 'المجموع الفرعي',
			'apply_card.promo_code' => 'رمز ترويجي',
			'apply_card.enter_promo' => 'أدخل الرمز الترويجي',
			'apply_card.discount' => 'خصم',
			'apply_card.total' => 'الإجمالي',
			'apply_card.add_billing_err' => 'يرجى إضافة عنوان الفواتير',
			'apply_card.add_postal_err' => 'يرجى إضافة العنوان البريدي',
			'apply_card.success_msg' => 'تم تقديم طلب البطاقة بنجاح',
			'apply_card.add_billing_address' => 'يرجى إضافة عنوان الفواتير',
			'apply_card.add_postal_address' => 'يرجى إضافة العنوان البريدي',
			'apply_card.auth_token_missing' => 'رمز المصادقة مفقود',
			'apply_card.user_email_missing' => 'بريد المستخدم الإلكتروني مفقود. يرجى تحديث الملف الشخصي أو إدخاله في عنوان الفواتير.',
			'apply_card.something_went_wrong' => 'حدث خطأ ما',
			'common.retry' => 'إعادة المحاولة',
			'common.unknown' => 'غير معروف',
			'common.copied_to_clipboard' => 'تم النسخ إلى الحافظة',
			'common.error' => 'خطأ',
			'common.ok' => 'موافق',
			'common.gallery' => 'المعرض',
			'common.camera' => 'الكاميرا',
			'common.share' => 'مشاركة',
			'common.save' => 'حفظ',
			'common.more' => 'المزيد',
			'common.failed_to_pick_image' => 'فشل في اختيار الصورة',
			'common.email_not_found' => 'البريد الإلكتروني غير موجود',
			'common.email_session_lost' => 'فقدت جلسة البريد الإلكتروني',
			'common.please_enter_email' => 'الرجاء إدخال بريدك الإلكتروني',
			'common.error_prefix' => 'خطأ',
			'common.image_saved_to_gallery' => 'تم حفظ الصورة في المعرض',
			'common.failed_to_save_image' => 'فشل حفظ الصورة',
			'common.passwords_do_not_match' => 'كلمات المرور غير متطابقة',
			'common.session_expired' => 'انتهت الجلسة',
			'common.nickname_cannot_be_empty' => 'لا يمكن أن يكون اللقب فارغًا',
			'common.approved' => 'موافق عليه',
			'common.new_password_length' => 'يجب أن يكون كلمة المرور الجديدة 6 أحرف على الأقل',
			'deposit.deposit_usd' => 'إيداع USD',
			'deposit.select_method' => 'اختر طريقة',
			'deposit.deposited_note' => 'USD المودع غير متاح للسحب',
			'deposit.on_chain_deposit' => 'إيداع على السلسلة',
			'deposit.binance_pay' => 'Binance Pay',
			'deposit.network' => 'الشبكة',
			'deposit.share' => 'مشاركة',
			'deposit.select_network' => 'اختر الشبكة',
			'deposit.fee' => 'الرسوم',
			'deposit.est_arrival' => 'الوصول المقدر',
			'deposit.address' => 'العنوان',
			'deposit.address_copied' => 'تم نسخ العنوان إلى الحافظة',
			'deposit.minimum_deposit' => 'الحد الأدنى للإيداع',
			'deposit.contract_address' => 'عنوان العقد',
			'deposit.send_only_network' => 'أرسل فقط أصول {network} إلى هذا العنوان. قد يؤدي إرسال أصول أخرى إلى خسارة دائمة.',
			'send.scan_qr_code' => 'مسح رمز QR',
			'send.scan_qr_to_transfer' => 'امسح رمز QR للتحويل',
			'send.receive' => 'استلام',
			'send.gallery' => 'المعرض',
			'send.select_country' => 'اختر البلد',
			'send.bank_account' => 'الحساب المصرفي',
			'send.country_region' => 'البلد/المنطقة',
			'send.next' => 'التالي',
			'send.set_amount' => 'تعيين المبلغ',
			'send.continue_action' => 'متابعة',
			'send.share_qr_code' => 'مشاركة رمز QR',
			'send.scan_to_pay' => 'امسح باستخدام تطبيق Blonix للدفع',
			'send.receive_crypto_wallet' => 'استلم العملات المشفرة من مستخدمي Blonix في محفظتك',
			'send.receive_crypto_pay' => 'استلم العملات المشفرة من تطبيق Blonix للدفع',
			'send.edit_amount' => 'تعديل المبلغ',
			'send.add_recipient' => 'إضافة مستلم',
			'send.recipient_name' => 'اسم المستلم',
			'send.enter_name' => 'أدخل الاسم',
			'send.bank_name' => 'اسم البنك',
			'send.enter_bank_name' => 'أدخل اسم البنك',
			'send.swift_code' => 'رمز SWIFT',
			'send.enter_swift_code' => 'أدخل رمز SWIFT',
			'send.account_number' => 'رقم الحساب',
			'send.enter_account_number' => 'أدخل رقم الحساب',
			'send.share_labels.save' => 'حفظ',
			'send.share_labels.x' => 'X',
			'send.share_labels.telegram' => 'تيليجرام',
			'send.share_labels.whatsapp' => 'واتساب',
			'send.share_labels.more' => 'المزيد',
			'send.qr_default_title' => 'BLONIX',
			'send.qr_default_subtitle' => 'حفظ',
			'send.payment_qr_code_subject' => 'رمز QR لدفع BLONIX',
			'send.pay_me_via_blonix' => 'ادفع لي {amount} {tokenSymbol} عبر BLONIX',
			'referral.invite_friends' => 'دعوة الأصدقاء',
			'referral.invite_now' => 'ادع الآن',
			'referral.how_to_refer' => 'كيفية الإحالة',
			'referral.refer_earn_up_to' => 'أحل واكسب حتى \n',
			'referral.commission_label' => 'العمولة',
			'referral.share_referral_link' => 'شارك رابط الإحالة الخاص بك وابدأ في كسب مكافآت USDT',
			'referral.claim' => 'المطالبة',
			'referral.ready_to_claim' => 'جاهز للمطالبة',
			'referral.referral_code' => 'رمز الإحالة',
			'referral.referral_link' => 'رابط الإحالة',
			'referral.referral_rules' => 'قواعد الإحالة',
			'referral.rules.how_to_refer_title' => 'كيفية الإحالة بنجاح',
			'referral.rules.how_to_refer_content' => 'يجب على أصدقائك استخدام رابط الإحالة الفريد الخاص بك أو إدخال معرف الإحالة الخاص بك أثناء التسجيل لإنشاء إحالة ناجحة. بمجرد إتمام الإحالة، لا يمكن تغييرها. لا يمكن إنشاء علاقة إحالة بعد تسجيل المستخدمين بالفعل.',
			'referral.rules.how_to_earn_title' => 'كيفية كسب العمولة',
			'referral.rules.how_to_earn_content' => 'قم بإحالة صديق وستحصل فورًا على عمولة عندما يقوم بتفعيل بطاقته. ستكسب أيضًا عمولات مستمرة على معاملاته، تُسوى بعد 30 يومًا.\n\nبالإضافة إلى ذلك، نقدم برنامج إحالة من المستوى الثاني. ستحصل على المزيد من العمولة التي يكسبها صديقك عندما يحيل آخرين دون التأثير على أرباحه.',
			'referral.rules.how_to_earn_more_title' => 'كيفية كسب المزيد من العمولات',
			'referral.rules.how_to_earn_more_content' => 'قم بزيادة مستوى مكافآتك لكسب المزيد من العمولة.\n\nادعُ الأصدقاء لتفعيل بطاقاتهم وتحقق من مستواك في أي وقت على صفحة الإحالة.',
			'referral.rules.related_statement_title' => 'بيان ذو صلة',
			'referral.rules.related_statement_content' => 'قد نغير شروط وأحكام برنامج الإحالة في أي وقت، يرجى التأكد من مراجعتها بانتظام. إذا استمررت في إحالة الأصدقاء بعد إجراء تغييرات على الشروط والأحكام، فهذا يعني أنك قبلت الشروط الجديدة.',
			_ => null,
		};
	}
}
