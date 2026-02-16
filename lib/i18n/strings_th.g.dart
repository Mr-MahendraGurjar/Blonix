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
class TranslationsTh with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsTh({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.th,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <th>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsTh _root = this; // ignore: unused_field

	@override 
	TranslationsTh $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTh(meta: meta ?? this.$meta);

	// Translations
	@override late final _TranslationsWelcomeTh welcome = _TranslationsWelcomeTh._(_root);
	@override late final _TranslationsOnboardingTh onboarding = _TranslationsOnboardingTh._(_root);
	@override late final _TranslationsButtonsTh buttons = _TranslationsButtonsTh._(_root);
	@override late final _TranslationsAuthTh auth = _TranslationsAuthTh._(_root);
	@override late final _TranslationsDashboardTh dashboard = _TranslationsDashboardTh._(_root);
	@override late final _TranslationsEarnTh earn = _TranslationsEarnTh._(_root);
	@override late final _TranslationsProfileTh profile = _TranslationsProfileTh._(_root);
	@override late final _TranslationsVerificationTh verification = _TranslationsVerificationTh._(_root);
	@override late final _TranslationsCardDetailTh card_detail = _TranslationsCardDetailTh._(_root);
	@override late final _TranslationsCardSettingsTh card_settings = _TranslationsCardSettingsTh._(_root);
	@override late final _TranslationsLimitsTh limits = _TranslationsLimitsTh._(_root);
	@override late final _TranslationsCloseCardTh close_card = _TranslationsCloseCardTh._(_root);
	@override late final _TranslationsChangeCardNameTh change_card_name = _TranslationsChangeCardNameTh._(_root);
	@override late final _TranslationsBindCardTh bind_card = _TranslationsBindCardTh._(_root);
	@override late final _TranslationsSecurityTh security = _TranslationsSecurityTh._(_root);
	@override late final _TranslationsCreatePasskeyTh create_passkey = _TranslationsCreatePasskeyTh._(_root);
	@override late final _TranslationsCardsTh cards = _TranslationsCardsTh._(_root);
	@override late final _TranslationsBottomNavTh bottom_nav = _TranslationsBottomNavTh._(_root);
	@override late final _TranslationsHubTh hub = _TranslationsHubTh._(_root);
	@override late final _TranslationsSuccessScreenTh success_screen = _TranslationsSuccessScreenTh._(_root);
	@override late final _TranslationsBenefitsTh benefits = _TranslationsBenefitsTh._(_root);
	@override late final _TranslationsApplyCardTh apply_card = _TranslationsApplyCardTh._(_root);
	@override late final _TranslationsCommonTh common = _TranslationsCommonTh._(_root);
	@override late final _TranslationsDepositTh deposit = _TranslationsDepositTh._(_root);
	@override late final _TranslationsSendTh send = _TranslationsSendTh._(_root);
	@override late final _TranslationsReferralTh referral = _TranslationsReferralTh._(_root);
}

// Path: welcome
class _TranslationsWelcomeTh implements TranslationsWelcomeEn {
	_TranslationsWelcomeTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ยินดีต้อนรับสู่ Blonix';
}

// Path: onboarding
class _TranslationsOnboardingTh implements TranslationsOnboardingEn {
	_TranslationsOnboardingTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsOnboardingPage1Th page1 = _TranslationsOnboardingPage1Th._(_root);
	@override late final _TranslationsOnboardingPage2Th page2 = _TranslationsOnboardingPage2Th._(_root);
	@override late final _TranslationsOnboardingPage3Th page3 = _TranslationsOnboardingPage3Th._(_root);
}

// Path: buttons
class _TranslationsButtonsTh implements TranslationsButtonsEn {
	_TranslationsButtonsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get get_started => 'เริ่มต้นใช้งาน';
	@override String get login => 'เข้าสู่ระบบ';
	@override String get continue_action => 'ดำเนินการต่อ';
	@override String get sign_up => 'สมัครสมาชิก';
	@override String get register => 'ลงทะเบียน';
	@override String get send => 'ส่ง';
	@override String get deposit => 'ฝาก';
	@override String get scan => 'สแกน';
	@override String get earn => 'รับรายได้';
	@override String get more => 'เพิ่มเติม';
	@override String get apply_now => 'สมัครเลย';
	@override String get go_referral => 'ไปที่การแนะนำ';
	@override String get cancel => 'ยกเลิก';
	@override String get logout => 'ออกจากระบบ';
	@override String get withdraw => 'ถอน';
}

// Path: auth
class _TranslationsAuthTh implements TranslationsAuthEn {
	_TranslationsAuthTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsAuthSignInTh sign_in = _TranslationsAuthSignInTh._(_root);
	@override late final _TranslationsAuthSignUpTh sign_up = _TranslationsAuthSignUpTh._(_root);
	@override late final _TranslationsAuthLogoutDialogTh logout_dialog = _TranslationsAuthLogoutDialogTh._(_root);
	@override late final _TranslationsAuthBiometricTh biometric = _TranslationsAuthBiometricTh._(_root);
	@override late final _TranslationsAuthForgotPasswordTh forgot_password = _TranslationsAuthForgotPasswordTh._(_root);
	@override late final _TranslationsAuthOtpTh otp = _TranslationsAuthOtpTh._(_root);
	@override late final _TranslationsAuthResetPasswordTh reset_password = _TranslationsAuthResetPasswordTh._(_root);
	@override late final _TranslationsAuthMpinTh mpin = _TranslationsAuthMpinTh._(_root);
	@override late final _TranslationsAuthEnterMpinTh enter_mpin = _TranslationsAuthEnterMpinTh._(_root);
	@override late final _TranslationsAuthForgotMpinTh forgot_mpin = _TranslationsAuthForgotMpinTh._(_root);
	@override late final _TranslationsAuthPhoneLoginTh phone_login = _TranslationsAuthPhoneLoginTh._(_root);
}

// Path: dashboard
class _TranslationsDashboardTh implements TranslationsDashboardEn {
	_TranslationsDashboardTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'แดชบอร์ดของฉัน';
	@override String get total_balance => 'ยอดเงินรวม';
	@override String get transaction_history => 'ประวัติธุรกรรม';
	@override String get monthly => 'รายเดือน';
	@override late final _TranslationsDashboardApplyCardTh apply_card = _TranslationsDashboardApplyCardTh._(_root);
	@override late final _TranslationsDashboardPhysicalCardTh physical_card = _TranslationsDashboardPhysicalCardTh._(_root);
	@override late final _TranslationsDashboardTeamUpTh team_up = _TranslationsDashboardTeamUpTh._(_root);
	@override late final _TranslationsDashboardDepositTh deposit = _TranslationsDashboardDepositTh._(_root);
	@override late final _TranslationsDashboardSendTh send = _TranslationsDashboardSendTh._(_root);
}

// Path: earn
class _TranslationsEarnTh implements TranslationsEarnEn {
	_TranslationsEarnTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsEarnWithdrawTh withdraw = _TranslationsEarnWithdrawTh._(_root);
}

// Path: profile
class _TranslationsProfileTh implements TranslationsProfileEn {
	_TranslationsProfileTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'โปรไฟล์';
	@override String get loading => 'กำลังโหลด...';
	@override late final _TranslationsProfileReferralTh referral = _TranslationsProfileReferralTh._(_root);
	@override late final _TranslationsProfileSecurityTh security = _TranslationsProfileSecurityTh._(_root);
	@override late final _TranslationsProfilePaymentTh payment = _TranslationsProfilePaymentTh._(_root);
	@override late final _TranslationsProfileGeneralTh general = _TranslationsProfileGeneralTh._(_root);
	@override late final _TranslationsProfileActionTh action = _TranslationsProfileActionTh._(_root);
	@override String get change_email => 'เปลี่ยนอีเมล';
	@override String get new_email_address => 'ที่อยู่อีเมลใหม่';
	@override String get enter_new_email => 'ป้อนอีเมลใหม่';
	@override String get otp_code => 'รหัส OTP';
	@override String get send_otp => 'ส่ง OTP';
	@override String get verify_update => 'ยืนยันและอัปเดต';
	@override String get uid => 'UID';
	@override String get set_nickname => 'ตั้งชื่อเล่น';
	@override String get enter_nickname => 'ป้อนชื่อเล่น';
	@override String get identity_verification => 'การยืนยันตัวตน';
	@override String get account_verification => 'การยืนยันบัญชี';
	@override String get save => 'บันทึก';
	@override String get delete_account => 'ลบบัญชี';
	@override String get profile => 'โปรไฟล์';
	@override String get no_nickname => 'ไม่มีชื่อเล่น';
	@override String get uid_label => 'UID :';
	@override String get uid_copied => 'คัดลอก UID ไปยังคลิปบอร์ดแล้ว';
}

// Path: verification
class _TranslationsVerificationTh implements TranslationsVerificationEn {
	_TranslationsVerificationTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'การตรวจสอบบัญชี';
	@override late final _TranslationsVerificationIntroTh intro = _TranslationsVerificationIntroTh._(_root);
	@override late final _TranslationsVerificationFormTh form = _TranslationsVerificationFormTh._(_root);
	@override late final _TranslationsVerificationScanTh scan = _TranslationsVerificationScanTh._(_root);
	@override late final _TranslationsVerificationStepsTh steps = _TranslationsVerificationStepsTh._(_root);
}

// Path: card_detail
class _TranslationsCardDetailTh implements TranslationsCardDetailEn {
	_TranslationsCardDetailTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get expiry_date => 'วันหมดอายุ';
	@override String get card_holder => 'ผู้ถือบัตร';
	@override String get cvv_code => 'รหัส CVV';
	@override String get virtual_card => 'บัตรเสมือน';
	@override String get physical_card => 'บัตรจริง';
}

// Path: card_settings
class _TranslationsCardSettingsTh implements TranslationsCardSettingsEn {
	_TranslationsCardSettingsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'การตั้งค่า';
	@override String get virtual_card => 'บัตรเสมือน';
	@override String get physical_card => 'บัตรจริง';
	@override String get card_number_cvv => 'หมายเลขบัตรและ CVV';
	@override String get pin_atm => 'รหัส PIN / รหัสผ่านถอนเงิน ATM';
	@override String get freeze_card => 'อายัดบัตร';
	@override String get limit => 'วงเงิน';
	@override String get change_card_name => 'เปลี่ยนชื่อบัตร';
	@override String get close_card => 'ปิดบัตร';
}

// Path: limits
class _TranslationsLimitsTh implements TranslationsLimitsEn {
	_TranslationsLimitsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'วงเงิน';
	@override String get non_atm => 'ธุรกรรมที่ไม่ใช่ ATM';
	@override String get per_transaction => 'วงเงินต่อรายการ';
	@override String get daily => 'วงเงินรายวัน';
	@override String get monthly => 'วงเงินรายเดือน';
	@override String get yearly_limit => 'ขีดจำกัดรายปี';
	@override String get failed_to_load => 'โหลดขีดจำกัดล้มเหลว';
}

// Path: close_card
class _TranslationsCloseCardTh implements TranslationsCloseCardEn {
	_TranslationsCloseCardTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ปิดบัตรของคุณ';
	@override String get attention => 'ข้อควรระวัง:';
	@override String get point_1 => '1. การดำเนินการปิดบัตรไม่สามารถย้อนกลับได้';
	@override String get point_2 => '2. จะมีค่าธรรมเนียมการดำเนินการ 2 USD สำหรับการปิดบัตร';
	@override String get point_3 => '3. โปรดทราบว่าก่อนปิดบัตร ยอดเงินในบัตรต้องมีอย่างน้อย 2 USD เพื่อชำระค่าธรรมเนียม มิฉะนั้นการปิดบัตรจะล้มเหลว';
	@override String get confirm => 'ยืนยัน';
	@override String get closed_successfully => 'ปิดการ์ดสำเร็จ';
}

// Path: change_card_name
class _TranslationsChangeCardNameTh implements TranslationsChangeCardNameEn {
	_TranslationsChangeCardNameTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'เปลี่ยนชื่อบัตร';
	@override String get description => 'คุณสามารถแก้ไขชื่อบัตรนี้ได้ กรุณาป้อนด้านล่าง';
	@override String get label => 'ชื่อบัตร';
	@override String get confirm => 'ยืนยัน';
	@override String get cancel => 'ยกเลิก';
}

// Path: bind_card
class _TranslationsBindCardTh implements TranslationsBindCardEn {
	_TranslationsBindCardTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ผูกบัตรของคุณ';
	@override String get activation_code => 'รหัสเปิดใช้งาน';
	@override String get activation_code_hint => 'กรุณาป้อน';
	@override String get last_four_digits => 'เลขท้าย 4 ตัวของบัตร';
	@override String get last_four_digits_hint => 'กรุณาป้อน';
	@override String get attention => 'ข้อควรระวัง';
	@override late final _TranslationsBindCardPointsTh points = _TranslationsBindCardPointsTh._(_root);
	@override String get next => 'ถัดไป';
	@override String get confirm_title => 'ยืนยันการผูกบัตร';
	@override String get card_details => 'รายละเอียดบัตร';
	@override String get card_number => 'หมายเลขบัตร';
	@override String get contact_info => 'ข้อมูลติดต่อ';
	@override String get verify_info => 'กรุณาตรวจสอบว่าข้อมูลทั้งหมดถูกต้อง หลังจากผูกบัตรสำเร็จแล้ว ข้อมูลของคุณจะถูกเชื่อมโยงกับบัตรนี้';
	@override String get bind_btn => 'ผูกบัตร';
	@override String get bound_success => 'บัตรถูกผูกและเปิดใช้งานสำเร็จแล้ว!';
	@override String get failed_card_id => 'ไม่สามารถดึง ID บัตรได้';
	@override String get dont_go_back => 'กรุณาอย่ากลับจนกว่ากระบวนการบัตรจะเสร็จสมบูรณ์';
	@override String get exact_4_digits => 'ต้องเป็นตัวเลข 4 หลักเท่านั้น';
	@override String get billing_req => 'ที่อยู่เรียกเก็บเงินจำเป็นต้องมี';
}

// Path: security
class _TranslationsSecurityTh implements TranslationsSecurityEn {
	_TranslationsSecurityTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ความปลอดภัย';
	@override late final _TranslationsSecuritySecurityLevelTh security_level = _TranslationsSecuritySecurityLevelTh._(_root);
	@override late final _TranslationsSecurityAuthenticationMethodsTh authentication_methods = _TranslationsSecurityAuthenticationMethodsTh._(_root);
	@override late final _TranslationsSecurityPhoneAuthenticationTh phone_authentication = _TranslationsSecurityPhoneAuthenticationTh._(_root);
	@override late final _TranslationsSecurityAdvancedSecurityTh advanced_security = _TranslationsSecurityAdvancedSecurityTh._(_root);
	@override late final _TranslationsSecurityAccountManagementTh account_management = _TranslationsSecurityAccountManagementTh._(_root);
}

// Path: create_passkey
class _TranslationsCreatePasskeyTh implements TranslationsCreatePasskeyEn {
	_TranslationsCreatePasskeyTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'สร้างพาสคีย์';
	@override String get no_password_title => 'ไม่ต้องใช้รหัสผ่านหรือรหัสยืนยัน';
	@override String get no_password_subtitle => 'เข้าถึงบัญชีของคุณด้วยการจดจำใบหน้าหรือลายนิ้วมือเท่านั้น';
	@override String get more_secure_title => 'ปลอดภัยกว่ารหัสผ่าน';
	@override String get more_secure_subtitle => 'รับรองความปลอดภัยของสินทรัพย์ตามอุปกรณ์ของคุณ';
	@override String get cross_device_title => 'การใช้งานข้ามอุปกรณ์';
	@override String get cross_device_subtitle => 'ใช้พาสคีย์เดียวกันบนอุปกรณ์ที่ซิงค์ของคุณ';
	@override String get add_new_passkey => 'เพิ่มพาสคีย์ใหม่';
}

// Path: cards
class _TranslationsCardsTh implements TranslationsCardsEn {
	_TranslationsCardsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'บัตร';
	@override String get virtual_card => 'บัตรเสมือน';
	@override String get physical_card => 'บัตรจริง';
	@override String get card_balance => 'ยอดเงินในบัตร';
	@override String get no_transactions => 'ยังไม่มีธุรกรรม';
	@override String get load_more => 'โหลดเพิ่มเติม';
	@override String get transaction_history => 'ประวัติธุรกรรม';
	@override String get yearly => 'รายปี';
	@override late final _TranslationsCardsActionsTh actions = _TranslationsCardsActionsTh._(_root);
	@override late final _TranslationsCardsTopUpTh top_up = _TranslationsCardsTopUpTh._(_root);
	@override late final _TranslationsCardsDetailsTh details = _TranslationsCardsDetailsTh._(_root);
	@override late final _TranslationsCardsDaysTh days = _TranslationsCardsDaysTh._(_root);
	@override late final _TranslationsCardsMonthsTh months = _TranslationsCardsMonthsTh._(_root);
	@override late final _TranslationsCardsTransactionStatusTh transaction_status = _TranslationsCardsTransactionStatusTh._(_root);
	@override late final _TranslationsCardsCardPinTh card_pin = _TranslationsCardsCardPinTh._(_root);
	@override late final _TranslationsCardsTransactionDetailTh transaction_detail = _TranslationsCardsTransactionDetailTh._(_root);
	@override late final _TranslationsCardsCardActionsTh card_actions = _TranslationsCardsCardActionsTh._(_root);
}

// Path: bottom_nav
class _TranslationsBottomNavTh implements TranslationsBottomNavEn {
	_TranslationsBottomNavTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get home => 'หน้าแรก';
	@override String get card => 'บัตร';
	@override String get benefits => 'สิทธิประโยชน์';
	@override String get hub => 'ศูนย์กลาง';
}

// Path: hub
class _TranslationsHubTh implements TranslationsHubEn {
	_TranslationsHubTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsHubCategoriesTh categories = _TranslationsHubCategoriesTh._(_root);
	@override late final _TranslationsHubItemsTh items = _TranslationsHubItemsTh._(_root);
	@override String get coming_soon => 'เร็วๆ นี้';
	@override String get got_it => 'เข้าใจแล้ว';
	@override String get working_hard => 'เรากำลังทำงานอย่างหนักเพื่อนำคุณสมบัตินี้มาให้คุณเร็วๆ นี้ ติดตามอัปเดต!';
}

// Path: success_screen
class _TranslationsSuccessScreenTh implements TranslationsSuccessScreenEn {
	_TranslationsSuccessScreenTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get payment_to => 'ชำระเงินให้';
	@override String get amount => 'จำนวนเงิน';
	@override String get transition_info => 'ข้อมูลการเปลี่ยนผ่าน';
	@override String get view_details => 'ดูรายละเอียดการเปลี่ยนผ่านของคุณ';
	@override String get back_home => 'กลับหน้าแรก';
}

// Path: benefits
class _TranslationsBenefitsTh implements TranslationsBenefitsEn {
	_TranslationsBenefitsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'สิทธิประโยชน์';
	@override String get send_amount => 'จำนวนเงินที่ส่ง';
	@override String get share_qr => 'แชร์ QR Code';
	@override String get hot_picks => 'ตัวเลือกยอดนิยม';
	@override String get refer_earn => 'แนะนำ\nและรับรายได้';
	@override String get commission => 'สูงสุด 40%\nค่าคอมมิชชั่น!';
	@override String get total_earned => 'รายได้รวม (USDT)';
	@override String get friends_referred => 'เพื่อนที่แนะนำ';
	@override String get exclusive_offers => 'ข้อเสนอพิเศษ';
	@override String get limited_sale => 'การขายจำกัด \nลด 30%';
	@override String get lets_invite => 'เชิญกันเลย';
	@override String get referral_challenge => 'การแนะนำ\nความท้าทาย';
	@override String get limited_offer => 'ข้อเสนอจำกัด';
	@override String get use_p2p => 'ใช้ P2P';
	@override String get get_free => 'รับฟรี';
	@override String get card => 'บัตร';
	@override String get p2p_desc => 'ข้อเสนอจำกัดเวลาสำหรับการรับ\nบัตร Blonix ของเราฟรี!';
	@override String get last_period => 'ระยะเวลาสุดท้าย: 25 - 12 - 2025';
}

// Path: apply_card
class _TranslationsApplyCardTh implements TranslationsApplyCardEn {
	_TranslationsApplyCardTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'คำสั่งสมัครบัตร';
	@override String get in_progress => 'กำลังดำเนินการ';
	@override String get in_progress_desc => 'การสมัครของคุณอยู่ระหว่างดำเนินการ คุณจะได้รับอัปเดตเร็วๆ นี้';
	@override String get back_home => 'กลับหน้าหลัก';
	@override String get success => 'สมัครสำเร็จ';
	@override String get success_desc => 'การสมัครของคุณเสร็จสมบูรณ์แล้ว\nคุณสามารถเริ่มใช้บัตร BLONIX ของคุณได้';
	@override String get view_card => 'ดูบัตร';
	@override String get billing_address => 'ที่อยู่เรียกเก็บเงิน';
	@override String get postal_address => 'ที่อยู่ไปรษณีย์';
	@override String get country_region => 'ประเทศหรือภูมิภาค';
	@override String get search => 'ค้นหา';
	@override String get start_typing => 'เริ่มพิมพ์เพื่อค้นหา';
	@override String get title_label => 'คำนำหน้า';
	@override String get first_name => 'ชื่อ';
	@override String get last_name => 'นามสกุล';
	@override String get city => 'เมือง (ภาษาอังกฤษ)';
	@override String get province => 'จังหวัด/รัฐ';
	@override String get email => 'อีเมล';
	@override String get required => 'จำเป็น';
	@override String get invalid_email => 'อีเมลไม่ถูกต้อง';
	@override String get address_label => 'ที่อยู่ (ภาษาอังกฤษ)';
	@override String get postal_code => 'รหัสไปรษณีย์';
	@override String get phone_number => 'เบอร์โทรศัพท์';
	@override String get continue_btn => 'ดำเนินการต่อ';
	@override String get pay => 'จ่าย';
	@override String get type => 'ประเภท';
	@override String get virtual_card => 'บัตรเสมือน';
	@override String get physical_card => 'บัตรจริง';
	@override String get subtotal => 'ยอดรวมย่อย';
	@override String get promo_code => 'รหัสโปรโมชัน';
	@override String get enter_promo => 'ใส่รหัสโปรโมชัน';
	@override String get discount => 'ส่วนลด';
	@override String get total => 'รวม';
	@override String get add_billing_err => 'กรุณาเพิ่มที่อยู่เรียกเก็บเงิน';
	@override String get add_postal_err => 'กรุณาเพิ่มที่อยู่ไปรษณีย์';
	@override String get success_msg => 'การสมัครบัตรส่งสำเร็จแล้ว';
	@override String get add_billing_address => 'กรุณาเพิ่มที่อยู่เรียกเก็บเงิน';
	@override String get add_postal_address => 'กรุณาเพิ่มที่อยู่ไปรษณีย์';
	@override String get auth_token_missing => 'ไม่พบโทเคนการยืนยันตัวตน';
	@override String get user_email_missing => 'ไม่พบอีเมลผู้ใช้ กรุณาอัปเดตโปรไฟล์หรือป้อนในที่อยู่เรียกเก็บเงิน';
	@override String get something_went_wrong => 'เกิดข้อผิดพลาด';
}

// Path: common
class _TranslationsCommonTh implements TranslationsCommonEn {
	_TranslationsCommonTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get retry => 'ลองอีกครั้ง';
	@override String get unknown => 'ไม่ทราบ';
	@override String get copied_to_clipboard => 'คัดลอกไปยังคลิปบอร์ดแล้ว';
	@override String get error => 'ข้อผิดพลาด';
	@override String get ok => 'ตกลง';
	@override String get gallery => 'แกลเลอรี';
	@override String get camera => 'กล้อง';
	@override String get share => 'แชร์';
	@override String get save => 'บันทึก';
	@override String get more => 'เพิ่มเติม';
	@override String get failed_to_pick_image => 'ไม่สามารถเลือกรูปภาพได้';
	@override String get email_not_found => 'ไม่พบอีเมล';
	@override String get email_session_lost => 'สูญเสียเซสชันอีเมล';
	@override String get please_enter_email => 'กรุณากรอกอีเมลของคุณ';
	@override String get error_prefix => 'ข้อผิดพลาด';
	@override String get image_saved_to_gallery => 'บันทึกรูปภาพในแกลเลอรีแล้ว';
	@override String get failed_to_save_image => 'บันทึกรูปภาพไม่สำเร็จ';
	@override String get passwords_do_not_match => 'รหัสผ่านไม่ตรงกัน';
	@override String get session_expired => 'เซสชันหมดอายุ';
	@override String get nickname_cannot_be_empty => 'ชื่อเล่นไม่สามารถว่างได้';
	@override String get approved => 'อนุมัติแล้ว';
	@override String get new_password_length => 'รหัสผ่านใหม่ต้องมีอย่างน้อย 6 ตัวอักษร';
}

// Path: deposit
class _TranslationsDepositTh implements TranslationsDepositEn {
	_TranslationsDepositTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get deposit_usd => 'ฝาก USD';
	@override String get select_method => 'เลือกวิธีการ';
	@override String get deposited_note => 'USD ที่ฝากไว้ไม่สามารถถอนได้';
	@override String get on_chain_deposit => 'ฝากบนเชน';
	@override String get binance_pay => 'Binance Pay';
	@override String get network => 'เครือข่าย';
	@override String get share => 'แชร์';
	@override String get select_network => 'เลือกเครือข่าย';
	@override String get fee => 'ค่าธรรมเนียม';
	@override String get est_arrival => 'เวลาที่คาดว่าจะถึง';
	@override String get address => 'ที่อยู่';
	@override String get address_copied => 'คัดลอกที่อยู่ไปยังคลิปบอร์ดแล้ว';
	@override String get minimum_deposit => 'เงินฝากขั้นต่ำ';
	@override String get contract_address => 'ที่อยู่สัญญา';
	@override String get send_only_network => 'ส่งเฉพาะสินทรัพย์ {network} ไปยังที่อยู่นี้ การส่งสินทรัพย์อื่นอาจส่งผลให้เกิดการสูญเสียถาวร';
}

// Path: send
class _TranslationsSendTh implements TranslationsSendEn {
	_TranslationsSendTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get scan_qr_code => 'สแกน QR Code';
	@override String get scan_qr_to_transfer => 'สแกน QR Code เพื่อโอน';
	@override String get receive => 'รับ';
	@override String get gallery => 'แกลเลอรี';
	@override String get select_country => 'เลือกประเทศ';
	@override String get bank_account => 'บัญชีธนาคาร';
	@override String get country_region => 'ประเทศ/ภูมิภาค';
	@override String get next => 'ถัดไป';
	@override String get set_amount => 'ตั้งจำนวนเงิน';
	@override String get continue_action => 'ดำเนินการต่อ';
	@override String get share_qr_code => 'แชร์ QR Code';
	@override String get scan_to_pay => 'สแกนด้วยแอป Blonix เพื่อชำระเงิน';
	@override String get receive_crypto_wallet => 'รับคริปโตจากผู้ใช้ Blonix ในกระเป๋าเงินของคุณ';
	@override String get receive_crypto_pay => 'รับคริปโตจากแอป Blonix เพื่อชำระเงิน';
	@override String get edit_amount => 'แก้ไขจำนวนเงิน';
	@override String get add_recipient => 'เพิ่มผู้รับ';
	@override String get recipient_name => 'ชื่อผู้รับ';
	@override String get enter_name => 'ป้อนชื่อ';
	@override String get bank_name => 'ชื่อธนาคาร';
	@override String get enter_bank_name => 'ป้อนชื่อธนาคาร';
	@override String get swift_code => 'รหัส SWIFT';
	@override String get enter_swift_code => 'ป้อนรหัส SWIFT';
	@override String get account_number => 'หมายเลขบัญชี';
	@override String get enter_account_number => 'ป้อนหมายเลขบัญชี';
	@override late final _TranslationsSendShareLabelsTh share_labels = _TranslationsSendShareLabelsTh._(_root);
	@override String get qr_default_title => 'BLONIX';
	@override String get qr_default_subtitle => 'บันทึก';
	@override String get payment_qr_code_subject => 'รหัส QR การชำระเงิน BLONIX';
	@override String get pay_me_via_blonix => 'จ่ายให้ฉัน {amount} {tokenSymbol} ผ่าน BLONIX';
}

// Path: referral
class _TranslationsReferralTh implements TranslationsReferralEn {
	_TranslationsReferralTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get invite_friends => 'เชิญเพื่อน';
	@override String get invite_now => 'เชิญตอนนี้';
	@override String get how_to_refer => 'วิธีแนะนำ';
	@override String get refer_earn_up_to => 'แนะนำและรับรายได้สูงสุด \n';
	@override String get commission_label => 'ค่าคอมมิชชั่น';
	@override String get share_referral_link => 'แชร์ลิงก์แนะนำของคุณและเริ่มรับรางวัล USDT';
	@override String get claim => 'เรียกร้อง';
	@override String get ready_to_claim => 'พร้อมเรียกร้อง';
	@override String get referral_code => 'รหัสแนะนำ';
	@override String get referral_link => 'ลิงก์แนะนำ';
	@override String get referral_rules => 'กฎการแนะนำ';
	@override late final _TranslationsReferralRulesTh rules = _TranslationsReferralRulesTh._(_root);
}

// Path: onboarding.page1
class _TranslationsOnboardingPage1Th implements TranslationsOnboardingPage1En {
	_TranslationsOnboardingPage1Th._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'โซลูชันการชำระเงิน\nคริปโตที่รวดเร็วและง่ายดาย';
	@override String get description => 'วิธีการใช้จ่ายและการจัดการทางการเงิน\nผ่านธนาคารดิจิทัล';
}

// Path: onboarding.page2
class _TranslationsOnboardingPage2Th implements TranslationsOnboardingPage2En {
	_TranslationsOnboardingPage2Th._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ธุรกรรมที่ปลอดภัย\nเพียงปลายนิ้วสัมผัส';
	@override String get description => 'วิธีการใช้จ่ายและการจัดการทางการเงิน\nผ่านธนาคารดิจิทัล';
}

// Path: onboarding.page3
class _TranslationsOnboardingPage3Th implements TranslationsOnboardingPage3En {
	_TranslationsOnboardingPage3Th._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'จัดการพอร์ตโฟลิโอ\nคริปโตของคุณอย่างง่ายดาย';
	@override String get description => 'วิธีการใช้จ่ายและการจัดการทางการเงิน\nผ่านธนาคารดิจิทัล';
}

// Path: auth.sign_in
class _TranslationsAuthSignInTh implements TranslationsAuthSignInEn {
	_TranslationsAuthSignInTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ลงชื่อเข้าใช้บัญชีของคุณ';
	@override String get subtitle => 'ป้อนอีเมลและรหัสผ่านของคุณเพื่อเข้าสู่ระบบ';
	@override String get email_hint => 'mailali@gmail.com';
	@override String get email_label => 'อีเมล';
	@override String get password_hint => '***********';
	@override String get password_label => 'รหัสผ่าน';
	@override String get forgot_password => 'ลืมรหัสผ่าน?';
	@override String get no_account => 'ยังไม่มีบัญชีใช่ไหม? ';
	@override String get or_login_with => 'หรือเข้าสู่ระบบด้วย';
	@override String get google_title => 'Google';
	@override String get phone_title => 'หมายเลขโทรศัพท์';
	@override late final _TranslationsAuthSignInValidatorsTh validators = _TranslationsAuthSignInValidatorsTh._(_root);
}

// Path: auth.sign_up
class _TranslationsAuthSignUpTh implements TranslationsAuthSignUpEn {
	_TranslationsAuthSignUpTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'สมัครสมาชิก';
	@override String get subtitle => 'สร้างบัญชีเพื่อดำเนินการต่อ!';
	@override String get repeat_password_hint => '***********';
	@override String get repeat_password_label => 'รหัสผ่านอีกครั้ง';
	@override String get already_account => 'มีบัญชีอยู่แล้วใช่ไหม? ';
	@override String get any_referral => 'มีการแนะนำหรือไม่? ';
	@override String get apply_code => 'ใช้รหัส';
	@override late final _TranslationsAuthSignUpReferalTh referal = _TranslationsAuthSignUpReferalTh._(_root);
	@override String get or_sign_up_with => 'หรือสมัครด้วย';
	@override late final _TranslationsAuthSignUpValidatorsTh validators = _TranslationsAuthSignUpValidatorsTh._(_root);
}

// Path: auth.logout_dialog
class _TranslationsAuthLogoutDialogTh implements TranslationsAuthLogoutDialogEn {
	_TranslationsAuthLogoutDialogTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ออกจากระบบ';
	@override String get content => 'คุณแน่ใจหรือไม่ว่าต้องการออกจากระบบ?';
}

// Path: auth.biometric
class _TranslationsAuthBiometricTh implements TranslationsAuthBiometricEn {
	_TranslationsAuthBiometricTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ปลดล็อก Blonix';
	@override String subtitle({required Object biometricType}) => 'ใช้ ${biometricType} เพื่อเข้าถึงบัญชีของคุณ';
	@override late final _TranslationsAuthBiometricTypesTh types = _TranslationsAuthBiometricTypesTh._(_root);
	@override String get error_auth => 'การตรวจสอบสิทธิ์ล้มเหลว กรุณาลองใหม่อีกครั้ง';
	@override String get error_generic => 'เกิดข้อผิดพลาด กรุณาลองใหม่อีกครั้ง';
	@override String get try_again => 'ลองใหม่อีกครั้ง';
}

// Path: auth.forgot_password
class _TranslationsAuthForgotPasswordTh implements TranslationsAuthForgotPasswordEn {
	_TranslationsAuthForgotPasswordTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ลืมรหัสผ่าน';
	@override String get subtitle => 'ป้อนอีเมลของคุณเพื่อรับ OTP สำหรับการรีเซ็ตรหัสผ่าน';
	@override String get send_otp => 'ส่ง OTP';
}

// Path: auth.otp
class _TranslationsAuthOtpTh implements TranslationsAuthOtpEn {
	_TranslationsAuthOtpTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'การตรวจสอบ';
	@override String get subtitle => 'เราได้ส่งรหัสตรวจสอบไปยังอีเมลของคุณแล้ว';
	@override String get validator => 'กรุณาป้อนรหัส 6 หลักที่ถูกต้อง';
	@override String get error_missing_password => 'รหัสผ่านสำหรับการลงทะเบียนหายไป';
}

// Path: auth.reset_password
class _TranslationsAuthResetPasswordTh implements TranslationsAuthResetPasswordEn {
	_TranslationsAuthResetPasswordTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'รีเซ็ตรหัสผ่าน';
	@override String get subtitle => 'ป้อนรหัสผ่านใหม่และเข้าสู่ระบบ';
	@override String get new_password_label => 'รหัสผ่านใหม่';
	@override String get confirm_password_label => '*ยืนยันรหัสผ่านใหม่';
	@override String get change_button => 'เปลี่ยนรหัสผ่าน';
	@override late final _TranslationsAuthResetPasswordValidatorsTh validators = _TranslationsAuthResetPasswordValidatorsTh._(_root);
}

// Path: auth.mpin
class _TranslationsAuthMpinTh implements TranslationsAuthMpinEn {
	_TranslationsAuthMpinTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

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
class _TranslationsAuthEnterMpinTh implements TranslationsAuthEnterMpinEn {
	_TranslationsAuthEnterMpinTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enter mPin';
	@override String get subtitle => 'Enter mPin to get into the app';
	@override String get enter_mpin_label => 'Enter mPin';
	@override String get forgot_mpin => 'Forgot mPin?';
	@override String get pin_required => 'Please enter your 4-digit PIN';
	@override String get invalid_pin => 'Invalid PIN. Please try again.';
}

// Path: auth.forgot_mpin
class _TranslationsAuthForgotMpinTh implements TranslationsAuthForgotMpinEn {
	_TranslationsAuthForgotMpinTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'Forgot mPin';
	@override String get subtitle => 'Reset your security PIN using OTP verification';
	@override String get send_otp => 'Send OTP';
	@override String get send_otp_description => 'We\'ll send an OTP to your registered email to reset your PIN';
	@override String get reset_pin => 'Reset Pin';
}

// Path: auth.phone_login
class _TranslationsAuthPhoneLoginTh implements TranslationsAuthPhoneLoginEn {
	_TranslationsAuthPhoneLoginTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'Log In via Phone Number';
	@override String get subtitle => 'Enter your phone number to log in to your account';
	@override String get phone_label => 'Phone Number';
	@override String get phone_hint => 'Enter phone number';
	@override String get send_otp => 'Send OTP';
	@override String get no_account => 'Don\'t have an account? ';
	@override String get otp_subtitle => 'We\'ve sent you the verification code on your phone';
	@override late final _TranslationsAuthPhoneLoginValidatorsTh validators = _TranslationsAuthPhoneLoginValidatorsTh._(_root);
}

// Path: dashboard.apply_card
class _TranslationsDashboardApplyCardTh implements TranslationsDashboardApplyCardEn {
	_TranslationsDashboardApplyCardTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get apply_for => 'สมัคร';
	@override String get card_today => 'บัตรวันนี้!';
	@override String get subtitle => 'เริ่มต้นการใช้จ่ายคริปโตของคุณวันนี้';
	@override String get title => 'เลือกบัตร';
	@override late final _TranslationsDashboardApplyCardVirtualCardTh virtual_card = _TranslationsDashboardApplyCardVirtualCardTh._(_root);
	@override late final _TranslationsDashboardApplyCardPhysicalCardTh physical_card = _TranslationsDashboardApplyCardPhysicalCardTh._(_root);
	@override String get apply_button => 'สมัครบัตร • ';
	@override String get price => '10 USD';
	@override late final _TranslationsDashboardApplyCardErrorsTh errors = _TranslationsDashboardApplyCardErrorsTh._(_root);
}

// Path: dashboard.physical_card
class _TranslationsDashboardPhysicalCardTh implements TranslationsDashboardPhysicalCardEn {
	_TranslationsDashboardPhysicalCardTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'รับบัตรจริงของคุณตอนนี้!';
	@override String get subtitle => 'เรามีบัตรมากกว่า 20 ใบให้คุณเลือก เลือกบัตรของคุณตอนนี้เลย!';
}

// Path: dashboard.team_up
class _TranslationsDashboardTeamUpTh implements TranslationsDashboardTeamUpEn {
	_TranslationsDashboardTeamUpTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get deal => 'ดีลทีม';
	@override String get title => 'รวมทีมเพื่อ\nรับส่วนลด 30%';
	@override String get subtitle => 'เข้าร่วมกับเพื่อนของคุณและเพลิดเพลินกับส่วนลดด้วยกัน';
}

// Path: dashboard.deposit
class _TranslationsDashboardDepositTh implements TranslationsDashboardDepositEn {
	_TranslationsDashboardDepositTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ฝาก';
	@override String get amount_label => 'จำนวนเงินฝาก';
	@override String get enter_amount => 'ป้อนจำนวนเงิน';
	@override String get min_max_limit => '0.01 USD - 50000 USD';
	@override String get button => 'ส่งเงิน';
	@override String get get_code => 'รับรหัส';
	@override String get code_subtitle => 'สแกนรหัส QR เพื่อฝากเงิน';
	@override String get copy_address => 'คัดลอกที่อยู่';
	@override String get save_image => 'บันทึกรูปภาพ';
	@override String get deposit_code_title => 'รหัสฝากเงิน';
	@override String get enter_code_label => 'ป้อนรหัสฝากเงิน';
	@override String get code_hint => 'รหัส';
	@override String get coming_soon => 'เร็วๆ นี้';
	@override late final _TranslationsDashboardDepositSelectCurrencyTh select_currency = _TranslationsDashboardDepositSelectCurrencyTh._(_root);
}

// Path: dashboard.send
class _TranslationsDashboardSendTh implements TranslationsDashboardSendEn {
	_TranslationsDashboardSendTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ส่งไปยังผู้ใช้ Blonix';
	@override String get new_recipient => 'ผู้รับใหม่';
	@override String get recent_recipient => 'ผู้รับล่าสุด';
	@override String get no_data => 'ไม่มีข้อมูล';
	@override String get next => 'ถัดไป';
	@override String get receive => 'รับ';
	@override late final _TranslationsDashboardSendTransferAmountTh transfer_amount = _TranslationsDashboardSendTransferAmountTh._(_root);
	@override String get recipient => 'ผู้รับ';
	@override String get success_title => 'ส่งสำเร็จ';
	@override late final _TranslationsDashboardSendSendToBlonixUserTh send_to_blonix_user = _TranslationsDashboardSendSendToBlonixUserTh._(_root);
	@override late final _TranslationsDashboardSendPayoutTh payout = _TranslationsDashboardSendPayoutTh._(_root);
	@override String get add_recipient => 'เพิ่มผู้รับ';
	@override String get recipient_name => 'ชื่อผู้รับ';
	@override String get enter_name => 'ป้อนชื่อ';
	@override String get bank_name => 'ชื่อธนาคาร';
	@override String get enter_bank_name => 'ป้อนชื่อธนาคาร';
	@override String get swift_code => 'รหัส SWIFT';
	@override String get enter_swift_code => 'ป้อนรหัส SWIFT';
	@override String get account_number => 'หมายเลขบัญชี';
	@override String get enter_account_number => 'ป้อนหมายเลขบัญชี';
}

// Path: earn.withdraw
class _TranslationsEarnWithdrawTh implements TranslationsEarnWithdrawEn {
	_TranslationsEarnWithdrawTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ถอน';
	@override String get enter_amount => 'ป้อนจำนวนเงิน';
	@override String get select_network => 'เลือกเครือข่าย';
	@override String get success_title => 'ถอนเงินสำเร็จ';
	@override String get success_subtitle => 'คำขอถอนเงินของคุณได้รับการดำเนินการสำเร็จแล้ว';
	@override late final _TranslationsEarnWithdrawOnChainTh on_chain = _TranslationsEarnWithdrawOnChainTh._(_root);
	@override late final _TranslationsEarnWithdrawFiatTh fiat = _TranslationsEarnWithdrawFiatTh._(_root);
}

// Path: profile.referral
class _TranslationsProfileReferralTh implements TranslationsProfileReferralEn {
	_TranslationsProfileReferralTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'แนะนำเพื่อน';
	@override String get subtitle => 'แนะนำและรับค่าคอมมิชชั่นสูงสุด 40%';
}

// Path: profile.security
class _TranslationsProfileSecurityTh implements TranslationsProfileSecurityEn {
	_TranslationsProfileSecurityTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get header => 'การตั้งค่าความปลอดภัย';
	@override String get title => 'ความปลอดภัย';
	@override String get status => 'ปานกลาง';
	@override String get app_lock_desc => 'App Lock รองรับการปลดล็อกด้วยไบโอเมตริกซ์และรหัสผ่านแบบท่าทาง เราจะใช้วิธีการปลดล็อกที่คุณเปิดใช้งานเพื่อตรวจสอบสิทธิ์ของคุณ';
}

// Path: profile.payment
class _TranslationsProfilePaymentTh implements TranslationsProfilePaymentEn {
	_TranslationsProfilePaymentTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get header => 'การตั้งค่าการชำระเงิน';
	@override String get priority => 'ลำดับความสำคัญการชำระเงิน';
	@override String get account_priority => 'ลำดับความสำคัญของบัญชี';
	@override String get low_balance => 'แจ้งเตือนยอดเงินต่ำ';
}

// Path: profile.general
class _TranslationsProfileGeneralTh implements TranslationsProfileGeneralEn {
	_TranslationsProfileGeneralTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get header => 'ทั่วไป';
	@override String get settings => 'การตั้งค่า';
	@override String get language => 'ภาษา';
	@override String get support => 'ศูนย์ช่วยเหลือ';
	@override String get community => 'ชุมชน';
	@override String get share => 'แชร์';
	@override String get about => 'เกี่ยวกับเรา';
	@override String get terms_and_conditions => 'ข้อกำหนดและเงื่อนไข';
	@override String get privacy_policy => 'นโยบายความเป็นส่วนตัว';
}

// Path: profile.action
class _TranslationsProfileActionTh implements TranslationsProfileActionEn {
	_TranslationsProfileActionTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get logout => 'ออกจากระบบ';
}

// Path: verification.intro
class _TranslationsVerificationIntroTh implements TranslationsVerificationIntroEn {
	_TranslationsVerificationIntroTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'เตรียมพร้อมสำหรับ ID,\nสแกนใบหน้า, ตรวจสอบ\nเอกสาร';
	@override String get id_scan_title => 'สแกน ID';
	@override String get id_scan_desc => 'กรุณาถ่ายภาพให้ชัดเจนและครบถ้วน';
	@override String get face_scan_title => 'สแกนใบหน้า';
	@override String get face_scan_desc => 'ตรวจสอบให้แน่ใจว่าเซลฟี่ของคุณตรงกับภาพถ่าย ID ของคุณอย่างชัดเจน';
	@override String get button => 'เริ่มการตรวจสอบ';
}

// Path: verification.form
class _TranslationsVerificationFormTh implements TranslationsVerificationFormEn {
	_TranslationsVerificationFormTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'สแกน ID';
	@override String get subtitle => 'กรุณาป้อนรายละเอียดต่อไปนี้';
	@override String get first_name => 'ชื่อจริง';
	@override String get last_name => 'นามสกุล';
	@override String get dob => 'วันเกิด';
	@override String get nationality => 'สัญชาติ';
	@override String get id_type => 'ประเภท ID';
	@override String get id_number => 'หมายเลข ID';
	@override String get address => 'ที่อยู่';
	@override String get city => 'เมือง';
	@override String get country => 'ประเทศ';
	@override String get post_code => 'รหัสไปรษณีย์';
	@override late final _TranslationsVerificationFormHintTh hint = _TranslationsVerificationFormHintTh._(_root);
	@override String get button => 'ดำเนินการต่อ';
}

// Path: verification.scan
class _TranslationsVerificationScanTh implements TranslationsVerificationScanEn {
	_TranslationsVerificationScanTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title_id => 'สแกน ID';
	@override String get desc_id => 'กรุณาถ่ายภาพให้ชัดเจนและครบถ้วน';
	@override String get title_face => 'สแกนใบหน้า';
	@override String get desc_face => 'ตรวจสอบให้แน่ใจว่าเซลฟี่ของคุณตรงกับภาพถ่าย ID ของคุณอย่างชัดเจน';
	@override String get step_front => 'ด้านหน้า';
	@override String get step_back => 'ด้านหลัง';
	@override String get upload_hint => 'อัปโหลดภาพด้านหน้า ID ของคุณที่ชัดเจน';
	@override String get confirm => 'คุณต้องการดำเนินการต่อด้วยภาพนี้หรือไม่?';
	@override String get capture_image => 'ถ่ายภาพ';
	@override String get capture_face => 'ถ่ายใบหน้า';
	@override String get take_again => 'ถ่ายใหม่';
	@override String get continue_action => 'ดำเนินการต่อ';
	@override String get upload_id_back => 'กรุณาอัปโหลดภาพด้านหลังบัตรประจำตัว';
	@override String get upload_id_front => 'กรุณาอัปโหลดภาพด้านหน้าบัตรประจำตัว';
}

// Path: verification.steps
class _TranslationsVerificationStepsTh implements TranslationsVerificationStepsEn {
	_TranslationsVerificationStepsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get follow_steps => 'ทำตามขั้นตอนเพื่อยืนยันบัญชีของคุณ';
	@override String get personal_information => 'ข้อมูลส่วนตัว';
	@override String get kContinue => 'ดำเนินการต่อ';
	@override String get start_over => 'เริ่มใหม่';
	@override String get go_to_home => 'ไปหน้าหลัก';
	@override String get liveness_check => 'ตรวจสอบความมีชีวิต';
	@override String get follow_instructions => 'กรุณาทำตามคำแนะนำบนหน้าจอ';
	@override String get camera => 'กล้อง';
	@override String get gallery => 'แกลเลอรี';
	@override String get coming_soon => 'เร็วๆ นี้';
	@override String get step_coming_soon => 'ขั้นตอน {currentStep} เร็วๆ นี้';
	@override String get verified => 'ยืนยันแล้ว';
	@override String get in_progress => 'กำลังดำเนินการ';
	@override String get rejected => 'ถูกปฏิเสธ';
	@override String get verified_success => 'ยืนยันตัวตนของคุณสำเร็จแล้ว';
	@override String get verification_under_process => 'การยืนยันอยู่ระหว่างดำเนินการ เราจะแจ้งให้คุณทราบเร็วๆ นี้';
	@override String get verification_rejected => 'การยืนยันของคุณถูกปฏิเสธ กรุณาติดต่อฝ่ายสนับสนุนเพื่อขอความช่วยเหลือ';
	@override String get facial_recognition => 'การจดจำใบหน้า';
	@override String get continue_action => 'ดำเนินการต่อ';
	@override String get kyc_submitted_successfully => 'ส่ง KYC สำเร็จแล้ว';
}

// Path: bind_card.points
class _TranslationsBindCardPointsTh implements TranslationsBindCardPointsEn {
	_TranslationsBindCardPointsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get p1 => '1. หลังจากผูกบัตรแล้ว บัตรจะเปิดใช้งานโดยอัตโนมัติ กรุณาเติมเงินก่อนใช้งานเพื่อหลีกเลี่ยงความล้มเหลวในการทำธุรกรรมเนื่องจากยอดเงินไม่เพียงพอและการเรียกใช้การควบคุมความเสี่ยง';
	@override String get p2 => '2. กรุณายืนยันว่าข้อมูลถูกต้อง หลังจากเพิ่มบัตรสำเร็จ ข้อมูลการตรวจสอบของคุณจะถูกผูกกับบัตรนี้';
	@override String get p3 => '3. รหัสเปิดใช้งานอยู่บนบรรจุภัณฑ์ กรุณาอย่าทิ้งบรรจุภัณฑ์ก่อนการเปิดใช้งาน!';
}

// Path: security.security_level
class _TranslationsSecuritySecurityLevelTh implements TranslationsSecuritySecurityLevelEn {
	_TranslationsSecuritySecurityLevelTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ระดับความปลอดภัย';
	@override String get subtitle => 'เพิ่มความปลอดภัยให้กับบัญชีของคุณ';
}

// Path: security.authentication_methods
class _TranslationsSecurityAuthenticationMethodsTh implements TranslationsSecurityAuthenticationMethodsEn {
	_TranslationsSecurityAuthenticationMethodsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'วิธีการตรวจสอบสิทธิ์';
	@override String get passkey => 'พาสคีย์';
	@override String get google_authenticator => 'Google Authenticator';
	@override String get email => 'อีเมล';
	@override String get phone => 'โทรศัพท์';
}

// Path: security.phone_authentication
class _TranslationsSecurityPhoneAuthenticationTh implements TranslationsSecurityPhoneAuthenticationEn {
	_TranslationsSecurityPhoneAuthenticationTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get add_phone_number => 'เพิ่มหมายเลขโทรศัพท์';
	@override String get change_phone_number => 'เปลี่ยนหมายเลขโทรศัพท์';
	@override String get no_phone_number => 'ไม่ได้เพิ่มหมายเลขโทรศัพท์';
	@override String get phone_number_label => 'หมายเลขโทรศัพท์';
	@override String get phone_number_hint => 'กรอกหมายเลขโทรศัพท์';
	@override String get phone_required => 'กรุณากรอกหมายเลขโทรศัพท์ของคุณ';
	@override String get phone_invalid => 'กรุณากรอกหมายเลขโทรศัพท์ที่ถูกต้อง';
	@override String get verify_update => 'ยืนยันและอัปเดต';
}

// Path: security.advanced_security
class _TranslationsSecurityAdvancedSecurityTh implements TranslationsSecurityAdvancedSecurityEn {
	_TranslationsSecurityAdvancedSecurityTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ความปลอดภัยขั้นสูง';
	@override String get devices => 'อุปกรณ์';
	@override String get change_password => 'เปลี่ยนรหัสผ่าน';
	@override String get app_lock => 'ล็อกแอป';
	@override String get card_privacy_control => 'การควบคุมความเป็นส่วนตัวของบัตร';
	@override String get device => 'อุปกรณ์';
	@override String get no_devices_found => 'ไม่พบอุปกรณ์';
	@override String get device_warning => 'หากคุณตรวจพบกิจกรรมผิดปกติ ให้อัปเดตรหัสผ่านทันทีเพื่อความปลอดภัยของบัญชี หลังจากอัปเดต คุณจะถูกออกจากระบบจากอุปกรณ์ทั้งหมด';
	@override String get remove_device_confirm => 'คุณแน่ใจหรือไม่ว่าต้องการลบอุปกรณ์นี้? การดำเนินการนี้ไม่สามารถยกเลิกได้';
	@override String get remove_device => 'ลบอุปกรณ์';
	@override String get removing => 'กำลังลบ...';
	@override String get remove => 'ลบ';
	@override String get logout_from_all_devices => 'ออกจากระบบจากอุปกรณ์ทั้งหมด';
	@override String get app_lock_desc => 'การล็อคแอปรองรับการปลดล็อคด้วยไบโอเมตริกซ์และรหัสผ่านแบบท่าทาง เราจะใช้วิธีการปลดล็อคที่คุณเปิดใช้งานเพื่อยืนยันสิทธิ์ของคุณ';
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
class _TranslationsSecurityAccountManagementTh implements TranslationsSecurityAccountManagementEn {
	_TranslationsSecurityAccountManagementTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'การจัดการบัญชี';
	@override String get account_enabled => 'บัญชีเปิดใช้งานแล้ว';
	@override String get delete_account => 'ลบบัญชี';
}

// Path: cards.actions
class _TranslationsCardsActionsTh implements TranslationsCardsActionsEn {
	_TranslationsCardsActionsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get top_up => 'เติมเงิน';
	@override String get view => 'ดู';
	@override String get settings => 'การตั้งค่า';
	@override String get new_card => 'บัตรใหม่';
}

// Path: cards.top_up
class _TranslationsCardsTopUpTh implements TranslationsCardsTopUpEn {
	_TranslationsCardsTopUpTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'เติมเงิน';
	@override String get amount_label => 'จำนวนเงินที่เติม';
	@override String get min_amount => 'ขั้นต่ำ 10 USD';
	@override String get fees => 'ค่าธรรมเนียม';
	@override String get received_amount => 'จำนวนเงินที่ได้รับ';
	@override String get confirm => 'ยืนยัน';
	@override String get max => 'สูงสุด';
	@override String get success => 'ฝากเงินสำเร็จ';
	@override String get error_generic => 'เกิดข้อผิดพลาด';
}

// Path: cards.details
class _TranslationsCardsDetailsTh implements TranslationsCardsDetailsEn {
	_TranslationsCardsDetailsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'รายละเอียดบัตร';
	@override String get security_info_title => 'ข้อมูลความปลอดภัย';
	@override String get security_info_desc => 'รายละเอียดเหล่านี้ถูกดึงมาอย่างปลอดภัยและจะมองเห็นได้เฉพาะเมื่อคุณออกจากหน้าจอนี้';
	@override String get copy_number => 'หมายเลขบัตร';
	@override String get copy_expiry => 'วันหมดอายุ';
	@override String get copy_cvv => 'รหัส CVV';
	@override String copied_success({required Object label}) => 'คัดลอก ${label} ไปยังคลิปบอร์ดแล้ว';
}

// Path: cards.days
class _TranslationsCardsDaysTh implements TranslationsCardsDaysEn {
	_TranslationsCardsDaysTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get monday => 'จันทร์';
	@override String get tuesday => 'อังคาร';
	@override String get wednesday => 'พุธ';
	@override String get thursday => 'พฤหัสบดี';
	@override String get friday => 'ศุกร์';
	@override String get saturday => 'เสาร์';
	@override String get sunday => 'อาทิตย์';
}

// Path: cards.months
class _TranslationsCardsMonthsTh implements TranslationsCardsMonthsEn {
	_TranslationsCardsMonthsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get jan => 'ม.ค.';
	@override String get feb => 'ก.พ.';
	@override String get mar => 'มี.ค.';
	@override String get apr => 'เม.ย.';
	@override String get may => 'พ.ค.';
	@override String get jun => 'มิ.ย.';
	@override String get jul => 'ก.ค.';
	@override String get aug => 'ส.ค.';
	@override String get sep => 'ก.ย.';
	@override String get oct => 'ต.ค.';
	@override String get nov => 'พ.ย.';
	@override String get dec => 'ธ.ค.';
}

// Path: cards.transaction_status
class _TranslationsCardsTransactionStatusTh implements TranslationsCardsTransactionStatusEn {
	_TranslationsCardsTransactionStatusTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get authorization => 'การอนุมัติ';
	@override String get completed => 'เสร็จสมบูรณ์';
	@override String get refunded => 'คืนเงินแล้ว';
	@override String get failed => 'ล้มเหลว';
}

// Path: cards.card_pin
class _TranslationsCardsCardPinTh implements TranslationsCardsCardPinEn {
	_TranslationsCardsCardPinTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'PIN บัตร';
	@override String get error_loading => 'ข้อผิดพลาดในการโหลด PIN';
	@override String get attention => 'คำเตือน';
	@override String get pin_required => 'PIN จำเป็นสำหรับการถอนเงินจากตู้ ATM หรือธุรกรรมออฟไลน์';
	@override String get do_not_share => 'เพื่อปกป้องความปลอดภัยของบัตรของคุณ อย่าแชร์ PIN กับผู้อื่น';
	@override String get change_limit => 'รหัส PIN สามารถเปลี่ยนได้เพียงครั้งเดียวทุก 6 เดือน';
	@override String get change_pin => 'เปลี่ยน PIN';
}

// Path: cards.transaction_detail
class _TranslationsCardsTransactionDetailTh implements TranslationsCardsTransactionDetailEn {
	_TranslationsCardsTransactionDetailTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'รายละเอียดธุรกรรม';
	@override String get no_details => 'ไม่มีรายละเอียดธุรกรรม';
	@override String get retry => 'ลองอีกครั้ง';
	@override String get session_expired => 'เซสชันหมดอายุ';
	@override String get payment_account => 'บัญชีการชำระเงิน';
	@override String get payment_method => 'วิธีการชำระเงิน';
	@override String get credit_account => 'บัญชีเครดิต';
	@override String get transaction_events => 'เหตุการณ์ธุรกรรม';
	@override String get date => 'วันที่';
	@override String get card_number => 'หมายเลขบัตร';
	@override String get mcc => 'MCC';
	@override String get eating_place => 'สถานที่รับประทานอาหาร';
	@override String get type => 'ประเภท';
	@override String get channel => 'ช่องทาง';
	@override String get merchant_country => 'ประเทศผู้ค้า';
	@override String get transaction_id => 'รหัสธุรกรรม';
	@override String get principal => 'เงินต้น';
	@override String get reversal => 'การยกเลิก';
	@override String get refund => 'การคืนเงิน';
}

// Path: cards.card_actions
class _TranslationsCardsCardActionsTh implements TranslationsCardsCardActionsEn {
	_TranslationsCardsCardActionsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get apply_physical => 'สมัครบัตรจริง';
	@override String get apply_physical_subtitle => 'ลงทะเบียนบัตรจริงของคุณออนไลน์\nรองรับการถอนเงินจากตู้ ATM และ\nธุรกรรม POS';
	@override String get apply_virtual => 'สมัครบัตรเสมือน';
	@override String get apply_virtual_subtitle => 'สมัครบัตรเสมือนออนไลน์';
	@override String get bind_physical => 'เชื่อมโยงบัตรจริง';
	@override String get bind_physical_subtitle => 'เปิดใช้งานบัตรที่ได้รับจาก\nตัวแทนออฟไลน์';
}

// Path: hub.categories
class _TranslationsHubCategoriesTh implements TranslationsHubCategoriesEn {
	_TranslationsHubCategoriesTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get popular => 'ยอดนิยม';
	@override String get card => 'บัตร';
	@override String get transaction => 'ธุรกรรม';
	@override String get support => 'สนับสนุน';
}

// Path: hub.items
class _TranslationsHubItemsTh implements TranslationsHubItemsEn {
	_TranslationsHubItemsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get p2p => 'P2P';
	@override String get referral => 'แนะนำ';
	@override String get gift => 'ของขวัญ';
	@override String get vouchers => 'คูปอง';
	@override String get credit => 'เครดิต';
	@override String get withdraw => 'ถอน';
	@override String get apply => 'สมัคร';
	@override String get priority => 'ลำดับความสำคัญ';
	@override String get deposit => 'ฝาก';
	@override String get earn => 'รับ';
	@override String get send => 'ส่ง';
	@override String get receive => 'รับ';
	@override String get scan => 'สแกน';
	@override String get convert => 'แปลง';
	@override String get alert => 'แจ้งเตือน';
	@override String get help => 'ช่วยเหลือ';
	@override String get community => 'ชุมชน';
	@override String get chat => 'แชท';
}

// Path: send.share_labels
class _TranslationsSendShareLabelsTh implements TranslationsSendShareLabelsEn {
	_TranslationsSendShareLabelsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get save => 'บันทึก';
	@override String get x => 'X';
	@override String get telegram => 'Telegram';
	@override String get whatsapp => 'WhatsApp';
	@override String get more => 'เพิ่มเติม';
}

// Path: referral.rules
class _TranslationsReferralRulesTh implements TranslationsReferralRulesEn {
	_TranslationsReferralRulesTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get how_to_refer_title => 'วิธีแนะนำให้สำเร็จ';
	@override String get how_to_refer_content => 'เพื่อนของคุณต้องใช้ลิงก์แนะนำเฉพาะของคุณหรือกรอก ID แนะนำของคุณระหว่างการลงทะเบียนเพื่อสร้างการแนะนำที่สำเร็จ เมื่อทำการแนะนำแล้วจะไม่สามารถเปลี่ยนแปลงได้ ความสัมพันธ์การแนะนำไม่สามารถสร้างได้หลังจากผู้ใช้ลงทะเบียนแล้ว';
	@override String get how_to_earn_title => 'วิธีรับค่าคอมมิชชั่น';
	@override String get how_to_earn_content => 'แนะนำเพื่อนและคุณจะได้รับค่าคอมมิชชั่นทันทีเมื่อพวกเขาเปิดใช้งานบัตร คุณจะได้รับค่าคอมมิชชั่นต่อเนื่องจากธุรกรรมของพวกเขาด้วย ซึ่งจะชำระหลังจาก 30 วัน\n\nนอกจากนี้ เรายังเสนอโปรแกรมแนะนำระดับ 2 คุณจะได้รับค่าคอมมิชชั่นมากขึ้นจากที่เพื่อนของคุณได้รับเมื่อพวกเขาแนะนำคนอื่น โดยไม่กระทบต่อรายได้ของพวกเขา';
	@override String get how_to_earn_more_title => 'วิธีรับค่าคอมมิชชั่นมากขึ้น';
	@override String get how_to_earn_more_content => 'เพิ่มระดับรางวัลของคุณเพื่อรับค่าคอมมิชชั่นมากขึ้น\n\nเชิญเพื่อนเปิดใช้งานบัตรและตรวจสอบระดับของคุณได้ตลอดเวลาที่หน้าแนะนำ';
	@override String get related_statement_title => 'คำชี้แจงที่เกี่ยวข้อง';
	@override String get related_statement_content => 'เราอาจเปลี่ยนแปลงข้อกำหนดและเงื่อนไขของโปรแกรมแนะนำได้ตลอดเวลา โปรดตรวจสอบเป็นประจำ หากคุณยังคงแนะนำเพื่อนหลังจากที่เราได้ทำการเปลี่ยนแปลงข้อกำหนดและเงื่อนไข จะหมายความว่าคุณได้ยอมรับข้อกำหนดใหม่แล้ว';
}

// Path: auth.sign_in.validators
class _TranslationsAuthSignInValidatorsTh implements TranslationsAuthSignInValidatorsEn {
	_TranslationsAuthSignInValidatorsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get email_required => 'กรุณาป้อนอีเมลของคุณ';
	@override String get email_invalid => 'กรุณาป้อนอีเมลที่ถูกต้อง';
	@override String get password_required => 'กรุณาป้อนรหัสผ่านของคุณ';
}

// Path: auth.sign_up.referal
class _TranslationsAuthSignUpReferalTh implements TranslationsAuthSignUpReferalEn {
	_TranslationsAuthSignUpReferalTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get do_you_have_a_referral_code => 'คุณมีรหัสแนะนำหรือไม่?';
	@override String get enter_your_referral_code => 'ใส่รหัสแนะนำของคุณเพื่อรับรางวัล';
	@override String get enter_referral_code => 'ใส่รหัสแนะนำ ';
	@override String get kContinue => 'ดำเนินการต่อ';
	@override String get congratulations => 'ยินดีด้วย!';
	@override String get you_have_earned => 'คุณได้รับ';
}

// Path: auth.sign_up.validators
class _TranslationsAuthSignUpValidatorsTh implements TranslationsAuthSignUpValidatorsEn {
	_TranslationsAuthSignUpValidatorsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get password_length => 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร';
	@override String get repeat_password_required => 'กรุณาป้อนรหัสผ่านอีกครั้ง';
	@override String get password_mismatch => 'รหัสผ่านไม่ตรงกัน';
}

// Path: auth.biometric.types
class _TranslationsAuthBiometricTypesTh implements TranslationsAuthBiometricTypesEn {
	_TranslationsAuthBiometricTypesTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get face_id => 'Face ID';
	@override String get fingerprint => 'ลายนิ้วมือ';
	@override String get biometric => 'ไบโอเมตริกซ์';
}

// Path: auth.reset_password.validators
class _TranslationsAuthResetPasswordValidatorsTh implements TranslationsAuthResetPasswordValidatorsEn {
	_TranslationsAuthResetPasswordValidatorsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get required => 'กรุณาป้อนรหัสผ่านใหม่ของคุณ';
	@override String get confirm_required => 'กรุณายืนยันรหัสผ่านของคุณ';
	@override String get mismatch => 'รหัสผ่านไม่ตรงกัน';
}

// Path: auth.phone_login.validators
class _TranslationsAuthPhoneLoginValidatorsTh implements TranslationsAuthPhoneLoginValidatorsEn {
	_TranslationsAuthPhoneLoginValidatorsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get phone_required => 'Please enter your phone number';
	@override String get phone_invalid => 'Please enter a valid phone number';
}

// Path: dashboard.apply_card.virtual_card
class _TranslationsDashboardApplyCardVirtualCardTh implements TranslationsDashboardApplyCardVirtualCardEn {
	_TranslationsDashboardApplyCardVirtualCardTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'บัตรเสมือน';
	@override String get subtitle => 'ชำระเงินแบบไร้สัมผัสออนไลน์หรือในร้านค้า';
}

// Path: dashboard.apply_card.physical_card
class _TranslationsDashboardApplyCardPhysicalCardTh implements TranslationsDashboardApplyCardPhysicalCardEn {
	_TranslationsDashboardApplyCardPhysicalCardTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'บัตรจริง';
	@override String get subtitle => 'แตะและชำระเงิน • ถอนเงิน ATM';
}

// Path: dashboard.apply_card.errors
class _TranslationsDashboardApplyCardErrorsTh implements TranslationsDashboardApplyCardErrorsEn {
	_TranslationsDashboardApplyCardErrorsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get virtual_limit => 'คุณสามารถมีบัตรเสมือนได้สูงสุด 2 ใบเท่านั้น';
	@override String get physical_limit => 'คุณสามารถมีบัตรจริงได้สูงสุด 3 ใบเท่านั้น';
	@override String get kyc_required => 'กรุณาทำการยืนยันตัวตน (KYC) ให้เสร็จสิ้นก่อนสมัครบัตร';
}

// Path: dashboard.deposit.select_currency
class _TranslationsDashboardDepositSelectCurrencyTh implements TranslationsDashboardDepositSelectCurrencyEn {
	_TranslationsDashboardDepositSelectCurrencyTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'เลือกสกุลเงิน';
	@override late final _TranslationsDashboardDepositSelectCurrencyTabsTh tabs = _TranslationsDashboardDepositSelectCurrencyTabsTh._(_root);
	@override late final _TranslationsDashboardDepositSelectCurrencyLocalDescTh local_desc = _TranslationsDashboardDepositSelectCurrencyLocalDescTh._(_root);
}

// Path: dashboard.send.transfer_amount
class _TranslationsDashboardSendTransferAmountTh implements TranslationsDashboardSendTransferAmountEn {
	_TranslationsDashboardSendTransferAmountTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'จำนวนเงินโอน';
	@override String get available => 'ยอดเงินคงเหลือ';
	@override String get add_note => 'เพิ่มบันทึก';
	@override String get confirm => 'ยืนยัน';
}

// Path: dashboard.send.send_to_blonix_user
class _TranslationsDashboardSendSendToBlonixUserTh implements TranslationsDashboardSendSendToBlonixUserEn {
	_TranslationsDashboardSendSendToBlonixUserTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ส่งไปยังผู้ใช้ Blonix';
	@override String get subtitle => 'การโอนภายในอย่างรวดเร็ว ส่งผ่าน UID/อีเมล/โทรศัพท์';
}

// Path: dashboard.send.payout
class _TranslationsDashboardSendPayoutTh implements TranslationsDashboardSendPayoutEn {
	_TranslationsDashboardSendPayoutTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'การจ่ายเงิน Fiat';
	@override String get subtitle => 'ส่งคริปโตและรับ fiat ไปยังบัญชีธนาคารหรือกระเป๋าเงินอิเล็กทรอนิกส์ของคุณ';
	@override String get amount_label => 'จำนวนเงินที่ส่ง';
	@override String get recipient_label => 'ผู้รับได้รับ';
	@override String get receive_with => 'รับด้วย';
	@override String get select_recipient => 'เลือก/เพิ่มผู้รับ';
	@override String get fee => 'ค่าธรรมเนียม';
	@override String get estimated_arrival => 'เวลาที่คาดว่าจะถึง ';
	@override String get check_recipient => 'เลือกผู้รับเพื่อตรวจสอบ';
	@override String get error_amount => 'กรุณาใส่จำนวนเงินที่ถูกต้อง';
	@override String get available => 'ใช้ได้ 0 USDT';
}

// Path: earn.withdraw.on_chain
class _TranslationsEarnWithdrawOnChainTh implements TranslationsEarnWithdrawOnChainEn {
	_TranslationsEarnWithdrawOnChainTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ถอนเงินบนเครือข่าย';
	@override String get subtitle => 'โอนคริปโตไปยังที่อยู่กระเป๋าเงินภายนอก';
}

// Path: earn.withdraw.fiat
class _TranslationsEarnWithdrawFiatTh implements TranslationsEarnWithdrawFiatEn {
	_TranslationsEarnWithdrawFiatTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'การชำระเงิน Fiat';
	@override String get subtitle => 'ถอนคริปโตและรับเงิน fiat ในบัญชีธนาคารของคุณ';
}

// Path: verification.form.hint
class _TranslationsVerificationFormHintTh implements TranslationsVerificationFormHintEn {
	_TranslationsVerificationFormHintTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get first_name => 'ป้อนชื่อจริง';
	@override String get last_name => 'ป้อนนามสกุล';
	@override String get date => 'เลือกวันที่';
	@override String get nationality => 'เลือกสัญชาติ';
	@override String get id_type => 'เลือกประเภท ID';
	@override String get id_number => 'ป้อนหมายเลข ID';
	@override String get address => 'ป้อนที่อยู่';
	@override String get city => 'ป้อนเมือง';
	@override String get country => 'ป้อนประเทศ';
	@override String get post_code => 'ป้อนรหัสไปรษณีย์';
}

// Path: dashboard.deposit.select_currency.tabs
class _TranslationsDashboardDepositSelectCurrencyTabsTh implements TranslationsDashboardDepositSelectCurrencyTabsEn {
	_TranslationsDashboardDepositSelectCurrencyTabsTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get all => 'ทั้งหมด';
	@override String get crypto => 'คริปโต';
	@override String get local => 'สกุลเงินท้องถิ่น';
}

// Path: dashboard.deposit.select_currency.local_desc
class _TranslationsDashboardDepositSelectCurrencyLocalDescTh implements TranslationsDashboardDepositSelectCurrencyLocalDescEn {
	_TranslationsDashboardDepositSelectCurrencyLocalDescTh._(this._root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get sort_code => 'รหัสจัดเรียงและหมายเลขบัญชี';
	@override String get iban => 'IBAN และ Swift/BIC';
}

/// The flat map containing all translations for locale <th>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTh {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'welcome.title' => 'ยินดีต้อนรับสู่ Blonix',
			'onboarding.page1.title' => 'โซลูชันการชำระเงิน\nคริปโตที่รวดเร็วและง่ายดาย',
			'onboarding.page1.description' => 'วิธีการใช้จ่ายและการจัดการทางการเงิน\nผ่านธนาคารดิจิทัล',
			'onboarding.page2.title' => 'ธุรกรรมที่ปลอดภัย\nเพียงปลายนิ้วสัมผัส',
			'onboarding.page2.description' => 'วิธีการใช้จ่ายและการจัดการทางการเงิน\nผ่านธนาคารดิจิทัล',
			'onboarding.page3.title' => 'จัดการพอร์ตโฟลิโอ\nคริปโตของคุณอย่างง่ายดาย',
			'onboarding.page3.description' => 'วิธีการใช้จ่ายและการจัดการทางการเงิน\nผ่านธนาคารดิจิทัล',
			'buttons.get_started' => 'เริ่มต้นใช้งาน',
			'buttons.login' => 'เข้าสู่ระบบ',
			'buttons.continue_action' => 'ดำเนินการต่อ',
			'buttons.sign_up' => 'สมัครสมาชิก',
			'buttons.register' => 'ลงทะเบียน',
			'buttons.send' => 'ส่ง',
			'buttons.deposit' => 'ฝาก',
			'buttons.scan' => 'สแกน',
			'buttons.earn' => 'รับรายได้',
			'buttons.more' => 'เพิ่มเติม',
			'buttons.apply_now' => 'สมัครเลย',
			'buttons.go_referral' => 'ไปที่การแนะนำ',
			'buttons.cancel' => 'ยกเลิก',
			'buttons.logout' => 'ออกจากระบบ',
			'buttons.withdraw' => 'ถอน',
			'auth.sign_in.title' => 'ลงชื่อเข้าใช้บัญชีของคุณ',
			'auth.sign_in.subtitle' => 'ป้อนอีเมลและรหัสผ่านของคุณเพื่อเข้าสู่ระบบ',
			'auth.sign_in.email_hint' => 'mailali@gmail.com',
			'auth.sign_in.email_label' => 'อีเมล',
			'auth.sign_in.password_hint' => '***********',
			'auth.sign_in.password_label' => 'รหัสผ่าน',
			'auth.sign_in.forgot_password' => 'ลืมรหัสผ่าน?',
			'auth.sign_in.no_account' => 'ยังไม่มีบัญชีใช่ไหม? ',
			'auth.sign_in.or_login_with' => 'หรือเข้าสู่ระบบด้วย',
			'auth.sign_in.google_title' => 'Google',
			'auth.sign_in.phone_title' => 'หมายเลขโทรศัพท์',
			'auth.sign_in.validators.email_required' => 'กรุณาป้อนอีเมลของคุณ',
			'auth.sign_in.validators.email_invalid' => 'กรุณาป้อนอีเมลที่ถูกต้อง',
			'auth.sign_in.validators.password_required' => 'กรุณาป้อนรหัสผ่านของคุณ',
			'auth.sign_up.title' => 'สมัครสมาชิก',
			'auth.sign_up.subtitle' => 'สร้างบัญชีเพื่อดำเนินการต่อ!',
			'auth.sign_up.repeat_password_hint' => '***********',
			'auth.sign_up.repeat_password_label' => 'รหัสผ่านอีกครั้ง',
			'auth.sign_up.already_account' => 'มีบัญชีอยู่แล้วใช่ไหม? ',
			'auth.sign_up.any_referral' => 'มีการแนะนำหรือไม่? ',
			'auth.sign_up.apply_code' => 'ใช้รหัส',
			'auth.sign_up.referal.do_you_have_a_referral_code' => 'คุณมีรหัสแนะนำหรือไม่?',
			'auth.sign_up.referal.enter_your_referral_code' => 'ใส่รหัสแนะนำของคุณเพื่อรับรางวัล',
			'auth.sign_up.referal.enter_referral_code' => 'ใส่รหัสแนะนำ ',
			'auth.sign_up.referal.kContinue' => 'ดำเนินการต่อ',
			'auth.sign_up.referal.congratulations' => 'ยินดีด้วย!',
			'auth.sign_up.referal.you_have_earned' => 'คุณได้รับ',
			'auth.sign_up.or_sign_up_with' => 'หรือสมัครด้วย',
			'auth.sign_up.validators.password_length' => 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร',
			'auth.sign_up.validators.repeat_password_required' => 'กรุณาป้อนรหัสผ่านอีกครั้ง',
			'auth.sign_up.validators.password_mismatch' => 'รหัสผ่านไม่ตรงกัน',
			'auth.logout_dialog.title' => 'ออกจากระบบ',
			'auth.logout_dialog.content' => 'คุณแน่ใจหรือไม่ว่าต้องการออกจากระบบ?',
			'auth.biometric.title' => 'ปลดล็อก Blonix',
			'auth.biometric.subtitle' => ({required Object biometricType}) => 'ใช้ ${biometricType} เพื่อเข้าถึงบัญชีของคุณ',
			'auth.biometric.types.face_id' => 'Face ID',
			'auth.biometric.types.fingerprint' => 'ลายนิ้วมือ',
			'auth.biometric.types.biometric' => 'ไบโอเมตริกซ์',
			'auth.biometric.error_auth' => 'การตรวจสอบสิทธิ์ล้มเหลว กรุณาลองใหม่อีกครั้ง',
			'auth.biometric.error_generic' => 'เกิดข้อผิดพลาด กรุณาลองใหม่อีกครั้ง',
			'auth.biometric.try_again' => 'ลองใหม่อีกครั้ง',
			'auth.forgot_password.title' => 'ลืมรหัสผ่าน',
			'auth.forgot_password.subtitle' => 'ป้อนอีเมลของคุณเพื่อรับ OTP สำหรับการรีเซ็ตรหัสผ่าน',
			'auth.forgot_password.send_otp' => 'ส่ง OTP',
			'auth.otp.title' => 'การตรวจสอบ',
			'auth.otp.subtitle' => 'เราได้ส่งรหัสตรวจสอบไปยังอีเมลของคุณแล้ว',
			'auth.otp.validator' => 'กรุณาป้อนรหัส 6 หลักที่ถูกต้อง',
			'auth.otp.error_missing_password' => 'รหัสผ่านสำหรับการลงทะเบียนหายไป',
			'auth.reset_password.title' => 'รีเซ็ตรหัสผ่าน',
			'auth.reset_password.subtitle' => 'ป้อนรหัสผ่านใหม่และเข้าสู่ระบบ',
			'auth.reset_password.new_password_label' => 'รหัสผ่านใหม่',
			'auth.reset_password.confirm_password_label' => '*ยืนยันรหัสผ่านใหม่',
			'auth.reset_password.change_button' => 'เปลี่ยนรหัสผ่าน',
			'auth.reset_password.validators.required' => 'กรุณาป้อนรหัสผ่านใหม่ของคุณ',
			'auth.reset_password.validators.confirm_required' => 'กรุณายืนยันรหัสผ่านของคุณ',
			'auth.reset_password.validators.mismatch' => 'รหัสผ่านไม่ตรงกัน',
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
			'dashboard.title' => 'แดชบอร์ดของฉัน',
			'dashboard.total_balance' => 'ยอดเงินรวม',
			'dashboard.transaction_history' => 'ประวัติธุรกรรม',
			'dashboard.monthly' => 'รายเดือน',
			'dashboard.apply_card.apply_for' => 'สมัคร',
			'dashboard.apply_card.card_today' => 'บัตรวันนี้!',
			'dashboard.apply_card.subtitle' => 'เริ่มต้นการใช้จ่ายคริปโตของคุณวันนี้',
			'dashboard.apply_card.title' => 'เลือกบัตร',
			'dashboard.apply_card.virtual_card.title' => 'บัตรเสมือน',
			'dashboard.apply_card.virtual_card.subtitle' => 'ชำระเงินแบบไร้สัมผัสออนไลน์หรือในร้านค้า',
			'dashboard.apply_card.physical_card.title' => 'บัตรจริง',
			'dashboard.apply_card.physical_card.subtitle' => 'แตะและชำระเงิน • ถอนเงิน ATM',
			'dashboard.apply_card.apply_button' => 'สมัครบัตร • ',
			'dashboard.apply_card.price' => '10 USD',
			'dashboard.apply_card.errors.virtual_limit' => 'คุณสามารถมีบัตรเสมือนได้สูงสุด 2 ใบเท่านั้น',
			'dashboard.apply_card.errors.physical_limit' => 'คุณสามารถมีบัตรจริงได้สูงสุด 3 ใบเท่านั้น',
			'dashboard.apply_card.errors.kyc_required' => 'กรุณาทำการยืนยันตัวตน (KYC) ให้เสร็จสิ้นก่อนสมัครบัตร',
			'dashboard.physical_card.title' => 'รับบัตรจริงของคุณตอนนี้!',
			'dashboard.physical_card.subtitle' => 'เรามีบัตรมากกว่า 20 ใบให้คุณเลือก เลือกบัตรของคุณตอนนี้เลย!',
			'dashboard.team_up.deal' => 'ดีลทีม',
			'dashboard.team_up.title' => 'รวมทีมเพื่อ\nรับส่วนลด 30%',
			'dashboard.team_up.subtitle' => 'เข้าร่วมกับเพื่อนของคุณและเพลิดเพลินกับส่วนลดด้วยกัน',
			'dashboard.deposit.title' => 'ฝาก',
			'dashboard.deposit.amount_label' => 'จำนวนเงินฝาก',
			'dashboard.deposit.enter_amount' => 'ป้อนจำนวนเงิน',
			'dashboard.deposit.min_max_limit' => '0.01 USD - 50000 USD',
			'dashboard.deposit.button' => 'ส่งเงิน',
			'dashboard.deposit.get_code' => 'รับรหัส',
			'dashboard.deposit.code_subtitle' => 'สแกนรหัส QR เพื่อฝากเงิน',
			'dashboard.deposit.copy_address' => 'คัดลอกที่อยู่',
			'dashboard.deposit.save_image' => 'บันทึกรูปภาพ',
			'dashboard.deposit.deposit_code_title' => 'รหัสฝากเงิน',
			'dashboard.deposit.enter_code_label' => 'ป้อนรหัสฝากเงิน',
			'dashboard.deposit.code_hint' => 'รหัส',
			'dashboard.deposit.coming_soon' => 'เร็วๆ นี้',
			'dashboard.deposit.select_currency.title' => 'เลือกสกุลเงิน',
			'dashboard.deposit.select_currency.tabs.all' => 'ทั้งหมด',
			'dashboard.deposit.select_currency.tabs.crypto' => 'คริปโต',
			'dashboard.deposit.select_currency.tabs.local' => 'สกุลเงินท้องถิ่น',
			'dashboard.deposit.select_currency.local_desc.sort_code' => 'รหัสจัดเรียงและหมายเลขบัญชี',
			'dashboard.deposit.select_currency.local_desc.iban' => 'IBAN และ Swift/BIC',
			'dashboard.send.title' => 'ส่งไปยังผู้ใช้ Blonix',
			'dashboard.send.new_recipient' => 'ผู้รับใหม่',
			'dashboard.send.recent_recipient' => 'ผู้รับล่าสุด',
			'dashboard.send.no_data' => 'ไม่มีข้อมูล',
			'dashboard.send.next' => 'ถัดไป',
			'dashboard.send.receive' => 'รับ',
			'dashboard.send.transfer_amount.title' => 'จำนวนเงินโอน',
			'dashboard.send.transfer_amount.available' => 'ยอดเงินคงเหลือ',
			'dashboard.send.transfer_amount.add_note' => 'เพิ่มบันทึก',
			'dashboard.send.transfer_amount.confirm' => 'ยืนยัน',
			'dashboard.send.recipient' => 'ผู้รับ',
			'dashboard.send.success_title' => 'ส่งสำเร็จ',
			'dashboard.send.send_to_blonix_user.title' => 'ส่งไปยังผู้ใช้ Blonix',
			'dashboard.send.send_to_blonix_user.subtitle' => 'การโอนภายในอย่างรวดเร็ว ส่งผ่าน UID/อีเมล/โทรศัพท์',
			'dashboard.send.payout.title' => 'การจ่ายเงิน Fiat',
			'dashboard.send.payout.subtitle' => 'ส่งคริปโตและรับ fiat ไปยังบัญชีธนาคารหรือกระเป๋าเงินอิเล็กทรอนิกส์ของคุณ',
			'dashboard.send.payout.amount_label' => 'จำนวนเงินที่ส่ง',
			'dashboard.send.payout.recipient_label' => 'ผู้รับได้รับ',
			'dashboard.send.payout.receive_with' => 'รับด้วย',
			'dashboard.send.payout.select_recipient' => 'เลือก/เพิ่มผู้รับ',
			'dashboard.send.payout.fee' => 'ค่าธรรมเนียม',
			'dashboard.send.payout.estimated_arrival' => 'เวลาที่คาดว่าจะถึง ',
			'dashboard.send.payout.check_recipient' => 'เลือกผู้รับเพื่อตรวจสอบ',
			'dashboard.send.payout.error_amount' => 'กรุณาใส่จำนวนเงินที่ถูกต้อง',
			'dashboard.send.payout.available' => 'ใช้ได้ 0 USDT',
			'dashboard.send.add_recipient' => 'เพิ่มผู้รับ',
			'dashboard.send.recipient_name' => 'ชื่อผู้รับ',
			'dashboard.send.enter_name' => 'ป้อนชื่อ',
			'dashboard.send.bank_name' => 'ชื่อธนาคาร',
			'dashboard.send.enter_bank_name' => 'ป้อนชื่อธนาคาร',
			'dashboard.send.swift_code' => 'รหัส SWIFT',
			'dashboard.send.enter_swift_code' => 'ป้อนรหัส SWIFT',
			'dashboard.send.account_number' => 'หมายเลขบัญชี',
			'dashboard.send.enter_account_number' => 'ป้อนหมายเลขบัญชี',
			'earn.withdraw.title' => 'ถอน',
			'earn.withdraw.enter_amount' => 'ป้อนจำนวนเงิน',
			'earn.withdraw.select_network' => 'เลือกเครือข่าย',
			'earn.withdraw.success_title' => 'ถอนเงินสำเร็จ',
			'earn.withdraw.success_subtitle' => 'คำขอถอนเงินของคุณได้รับการดำเนินการสำเร็จแล้ว',
			'earn.withdraw.on_chain.title' => 'ถอนเงินบนเครือข่าย',
			'earn.withdraw.on_chain.subtitle' => 'โอนคริปโตไปยังที่อยู่กระเป๋าเงินภายนอก',
			'earn.withdraw.fiat.title' => 'การชำระเงิน Fiat',
			'earn.withdraw.fiat.subtitle' => 'ถอนคริปโตและรับเงิน fiat ในบัญชีธนาคารของคุณ',
			'profile.title' => 'โปรไฟล์',
			'profile.loading' => 'กำลังโหลด...',
			'profile.referral.title' => 'แนะนำเพื่อน',
			'profile.referral.subtitle' => 'แนะนำและรับค่าคอมมิชชั่นสูงสุด 40%',
			'profile.security.header' => 'การตั้งค่าความปลอดภัย',
			'profile.security.title' => 'ความปลอดภัย',
			'profile.security.status' => 'ปานกลาง',
			'profile.security.app_lock_desc' => 'App Lock รองรับการปลดล็อกด้วยไบโอเมตริกซ์และรหัสผ่านแบบท่าทาง เราจะใช้วิธีการปลดล็อกที่คุณเปิดใช้งานเพื่อตรวจสอบสิทธิ์ของคุณ',
			'profile.payment.header' => 'การตั้งค่าการชำระเงิน',
			'profile.payment.priority' => 'ลำดับความสำคัญการชำระเงิน',
			'profile.payment.account_priority' => 'ลำดับความสำคัญของบัญชี',
			'profile.payment.low_balance' => 'แจ้งเตือนยอดเงินต่ำ',
			'profile.general.header' => 'ทั่วไป',
			'profile.general.settings' => 'การตั้งค่า',
			'profile.general.language' => 'ภาษา',
			'profile.general.support' => 'ศูนย์ช่วยเหลือ',
			'profile.general.community' => 'ชุมชน',
			'profile.general.share' => 'แชร์',
			'profile.general.about' => 'เกี่ยวกับเรา',
			'profile.general.terms_and_conditions' => 'ข้อกำหนดและเงื่อนไข',
			'profile.general.privacy_policy' => 'นโยบายความเป็นส่วนตัว',
			'profile.action.logout' => 'ออกจากระบบ',
			'profile.change_email' => 'เปลี่ยนอีเมล',
			'profile.new_email_address' => 'ที่อยู่อีเมลใหม่',
			'profile.enter_new_email' => 'ป้อนอีเมลใหม่',
			'profile.otp_code' => 'รหัส OTP',
			'profile.send_otp' => 'ส่ง OTP',
			'profile.verify_update' => 'ยืนยันและอัปเดต',
			'profile.uid' => 'UID',
			'profile.set_nickname' => 'ตั้งชื่อเล่น',
			'profile.enter_nickname' => 'ป้อนชื่อเล่น',
			'profile.identity_verification' => 'การยืนยันตัวตน',
			'profile.account_verification' => 'การยืนยันบัญชี',
			'profile.save' => 'บันทึก',
			'profile.delete_account' => 'ลบบัญชี',
			'profile.profile' => 'โปรไฟล์',
			'profile.no_nickname' => 'ไม่มีชื่อเล่น',
			'profile.uid_label' => 'UID :',
			'profile.uid_copied' => 'คัดลอก UID ไปยังคลิปบอร์ดแล้ว',
			'verification.title' => 'การตรวจสอบบัญชี',
			'verification.intro.title' => 'เตรียมพร้อมสำหรับ ID,\nสแกนใบหน้า, ตรวจสอบ\nเอกสาร',
			'verification.intro.id_scan_title' => 'สแกน ID',
			'verification.intro.id_scan_desc' => 'กรุณาถ่ายภาพให้ชัดเจนและครบถ้วน',
			'verification.intro.face_scan_title' => 'สแกนใบหน้า',
			'verification.intro.face_scan_desc' => 'ตรวจสอบให้แน่ใจว่าเซลฟี่ของคุณตรงกับภาพถ่าย ID ของคุณอย่างชัดเจน',
			'verification.intro.button' => 'เริ่มการตรวจสอบ',
			'verification.form.title' => 'สแกน ID',
			'verification.form.subtitle' => 'กรุณาป้อนรายละเอียดต่อไปนี้',
			'verification.form.first_name' => 'ชื่อจริง',
			'verification.form.last_name' => 'นามสกุล',
			'verification.form.dob' => 'วันเกิด',
			'verification.form.nationality' => 'สัญชาติ',
			'verification.form.id_type' => 'ประเภท ID',
			'verification.form.id_number' => 'หมายเลข ID',
			'verification.form.address' => 'ที่อยู่',
			'verification.form.city' => 'เมือง',
			'verification.form.country' => 'ประเทศ',
			'verification.form.post_code' => 'รหัสไปรษณีย์',
			'verification.form.hint.first_name' => 'ป้อนชื่อจริง',
			'verification.form.hint.last_name' => 'ป้อนนามสกุล',
			'verification.form.hint.date' => 'เลือกวันที่',
			'verification.form.hint.nationality' => 'เลือกสัญชาติ',
			'verification.form.hint.id_type' => 'เลือกประเภท ID',
			'verification.form.hint.id_number' => 'ป้อนหมายเลข ID',
			'verification.form.hint.address' => 'ป้อนที่อยู่',
			'verification.form.hint.city' => 'ป้อนเมือง',
			'verification.form.hint.country' => 'ป้อนประเทศ',
			'verification.form.hint.post_code' => 'ป้อนรหัสไปรษณีย์',
			'verification.form.button' => 'ดำเนินการต่อ',
			'verification.scan.title_id' => 'สแกน ID',
			'verification.scan.desc_id' => 'กรุณาถ่ายภาพให้ชัดเจนและครบถ้วน',
			'verification.scan.title_face' => 'สแกนใบหน้า',
			'verification.scan.desc_face' => 'ตรวจสอบให้แน่ใจว่าเซลฟี่ของคุณตรงกับภาพถ่าย ID ของคุณอย่างชัดเจน',
			'verification.scan.step_front' => 'ด้านหน้า',
			'verification.scan.step_back' => 'ด้านหลัง',
			'verification.scan.upload_hint' => 'อัปโหลดภาพด้านหน้า ID ของคุณที่ชัดเจน',
			'verification.scan.confirm' => 'คุณต้องการดำเนินการต่อด้วยภาพนี้หรือไม่?',
			'verification.scan.capture_image' => 'ถ่ายภาพ',
			'verification.scan.capture_face' => 'ถ่ายใบหน้า',
			'verification.scan.take_again' => 'ถ่ายใหม่',
			'verification.scan.continue_action' => 'ดำเนินการต่อ',
			'verification.scan.upload_id_back' => 'กรุณาอัปโหลดภาพด้านหลังบัตรประจำตัว',
			'verification.scan.upload_id_front' => 'กรุณาอัปโหลดภาพด้านหน้าบัตรประจำตัว',
			'verification.steps.follow_steps' => 'ทำตามขั้นตอนเพื่อยืนยันบัญชีของคุณ',
			'verification.steps.personal_information' => 'ข้อมูลส่วนตัว',
			'verification.steps.kContinue' => 'ดำเนินการต่อ',
			'verification.steps.start_over' => 'เริ่มใหม่',
			'verification.steps.go_to_home' => 'ไปหน้าหลัก',
			'verification.steps.liveness_check' => 'ตรวจสอบความมีชีวิต',
			'verification.steps.follow_instructions' => 'กรุณาทำตามคำแนะนำบนหน้าจอ',
			'verification.steps.camera' => 'กล้อง',
			'verification.steps.gallery' => 'แกลเลอรี',
			'verification.steps.coming_soon' => 'เร็วๆ นี้',
			'verification.steps.step_coming_soon' => 'ขั้นตอน {currentStep} เร็วๆ นี้',
			'verification.steps.verified' => 'ยืนยันแล้ว',
			'verification.steps.in_progress' => 'กำลังดำเนินการ',
			'verification.steps.rejected' => 'ถูกปฏิเสธ',
			'verification.steps.verified_success' => 'ยืนยันตัวตนของคุณสำเร็จแล้ว',
			'verification.steps.verification_under_process' => 'การยืนยันอยู่ระหว่างดำเนินการ เราจะแจ้งให้คุณทราบเร็วๆ นี้',
			'verification.steps.verification_rejected' => 'การยืนยันของคุณถูกปฏิเสธ กรุณาติดต่อฝ่ายสนับสนุนเพื่อขอความช่วยเหลือ',
			'verification.steps.facial_recognition' => 'การจดจำใบหน้า',
			'verification.steps.continue_action' => 'ดำเนินการต่อ',
			'verification.steps.kyc_submitted_successfully' => 'ส่ง KYC สำเร็จแล้ว',
			'card_detail.expiry_date' => 'วันหมดอายุ',
			'card_detail.card_holder' => 'ผู้ถือบัตร',
			'card_detail.cvv_code' => 'รหัส CVV',
			'card_detail.virtual_card' => 'บัตรเสมือน',
			'card_detail.physical_card' => 'บัตรจริง',
			'card_settings.title' => 'การตั้งค่า',
			'card_settings.virtual_card' => 'บัตรเสมือน',
			'card_settings.physical_card' => 'บัตรจริง',
			'card_settings.card_number_cvv' => 'หมายเลขบัตรและ CVV',
			'card_settings.pin_atm' => 'รหัส PIN / รหัสผ่านถอนเงิน ATM',
			'card_settings.freeze_card' => 'อายัดบัตร',
			'card_settings.limit' => 'วงเงิน',
			'card_settings.change_card_name' => 'เปลี่ยนชื่อบัตร',
			'card_settings.close_card' => 'ปิดบัตร',
			'limits.title' => 'วงเงิน',
			'limits.non_atm' => 'ธุรกรรมที่ไม่ใช่ ATM',
			'limits.per_transaction' => 'วงเงินต่อรายการ',
			'limits.daily' => 'วงเงินรายวัน',
			'limits.monthly' => 'วงเงินรายเดือน',
			'limits.yearly_limit' => 'ขีดจำกัดรายปี',
			'limits.failed_to_load' => 'โหลดขีดจำกัดล้มเหลว',
			'close_card.title' => 'ปิดบัตรของคุณ',
			'close_card.attention' => 'ข้อควรระวัง:',
			'close_card.point_1' => '1. การดำเนินการปิดบัตรไม่สามารถย้อนกลับได้',
			'close_card.point_2' => '2. จะมีค่าธรรมเนียมการดำเนินการ 2 USD สำหรับการปิดบัตร',
			'close_card.point_3' => '3. โปรดทราบว่าก่อนปิดบัตร ยอดเงินในบัตรต้องมีอย่างน้อย 2 USD เพื่อชำระค่าธรรมเนียม มิฉะนั้นการปิดบัตรจะล้มเหลว',
			'close_card.confirm' => 'ยืนยัน',
			'close_card.closed_successfully' => 'ปิดการ์ดสำเร็จ',
			'change_card_name.title' => 'เปลี่ยนชื่อบัตร',
			'change_card_name.description' => 'คุณสามารถแก้ไขชื่อบัตรนี้ได้ กรุณาป้อนด้านล่าง',
			'change_card_name.label' => 'ชื่อบัตร',
			'change_card_name.confirm' => 'ยืนยัน',
			'change_card_name.cancel' => 'ยกเลิก',
			'bind_card.title' => 'ผูกบัตรของคุณ',
			'bind_card.activation_code' => 'รหัสเปิดใช้งาน',
			'bind_card.activation_code_hint' => 'กรุณาป้อน',
			'bind_card.last_four_digits' => 'เลขท้าย 4 ตัวของบัตร',
			'bind_card.last_four_digits_hint' => 'กรุณาป้อน',
			'bind_card.attention' => 'ข้อควรระวัง',
			'bind_card.points.p1' => '1. หลังจากผูกบัตรแล้ว บัตรจะเปิดใช้งานโดยอัตโนมัติ กรุณาเติมเงินก่อนใช้งานเพื่อหลีกเลี่ยงความล้มเหลวในการทำธุรกรรมเนื่องจากยอดเงินไม่เพียงพอและการเรียกใช้การควบคุมความเสี่ยง',
			'bind_card.points.p2' => '2. กรุณายืนยันว่าข้อมูลถูกต้อง หลังจากเพิ่มบัตรสำเร็จ ข้อมูลการตรวจสอบของคุณจะถูกผูกกับบัตรนี้',
			'bind_card.points.p3' => '3. รหัสเปิดใช้งานอยู่บนบรรจุภัณฑ์ กรุณาอย่าทิ้งบรรจุภัณฑ์ก่อนการเปิดใช้งาน!',
			'bind_card.next' => 'ถัดไป',
			'bind_card.confirm_title' => 'ยืนยันการผูกบัตร',
			'bind_card.card_details' => 'รายละเอียดบัตร',
			'bind_card.card_number' => 'หมายเลขบัตร',
			'bind_card.contact_info' => 'ข้อมูลติดต่อ',
			'bind_card.verify_info' => 'กรุณาตรวจสอบว่าข้อมูลทั้งหมดถูกต้อง หลังจากผูกบัตรสำเร็จแล้ว ข้อมูลของคุณจะถูกเชื่อมโยงกับบัตรนี้',
			'bind_card.bind_btn' => 'ผูกบัตร',
			'bind_card.bound_success' => 'บัตรถูกผูกและเปิดใช้งานสำเร็จแล้ว!',
			'bind_card.failed_card_id' => 'ไม่สามารถดึง ID บัตรได้',
			'bind_card.dont_go_back' => 'กรุณาอย่ากลับจนกว่ากระบวนการบัตรจะเสร็จสมบูรณ์',
			'bind_card.exact_4_digits' => 'ต้องเป็นตัวเลข 4 หลักเท่านั้น',
			'bind_card.billing_req' => 'ที่อยู่เรียกเก็บเงินจำเป็นต้องมี',
			'security.title' => 'ความปลอดภัย',
			'security.security_level.title' => 'ระดับความปลอดภัย',
			'security.security_level.subtitle' => 'เพิ่มความปลอดภัยให้กับบัญชีของคุณ',
			'security.authentication_methods.title' => 'วิธีการตรวจสอบสิทธิ์',
			'security.authentication_methods.passkey' => 'พาสคีย์',
			'security.authentication_methods.google_authenticator' => 'Google Authenticator',
			'security.authentication_methods.email' => 'อีเมล',
			'security.authentication_methods.phone' => 'โทรศัพท์',
			'security.phone_authentication.add_phone_number' => 'เพิ่มหมายเลขโทรศัพท์',
			'security.phone_authentication.change_phone_number' => 'เปลี่ยนหมายเลขโทรศัพท์',
			'security.phone_authentication.no_phone_number' => 'ไม่ได้เพิ่มหมายเลขโทรศัพท์',
			'security.phone_authentication.phone_number_label' => 'หมายเลขโทรศัพท์',
			'security.phone_authentication.phone_number_hint' => 'กรอกหมายเลขโทรศัพท์',
			'security.phone_authentication.phone_required' => 'กรุณากรอกหมายเลขโทรศัพท์ของคุณ',
			'security.phone_authentication.phone_invalid' => 'กรุณากรอกหมายเลขโทรศัพท์ที่ถูกต้อง',
			'security.phone_authentication.verify_update' => 'ยืนยันและอัปเดต',
			'security.advanced_security.title' => 'ความปลอดภัยขั้นสูง',
			'security.advanced_security.devices' => 'อุปกรณ์',
			'security.advanced_security.change_password' => 'เปลี่ยนรหัสผ่าน',
			'security.advanced_security.app_lock' => 'ล็อกแอป',
			'security.advanced_security.card_privacy_control' => 'การควบคุมความเป็นส่วนตัวของบัตร',
			'security.advanced_security.device' => 'อุปกรณ์',
			'security.advanced_security.no_devices_found' => 'ไม่พบอุปกรณ์',
			'security.advanced_security.device_warning' => 'หากคุณตรวจพบกิจกรรมผิดปกติ ให้อัปเดตรหัสผ่านทันทีเพื่อความปลอดภัยของบัญชี หลังจากอัปเดต คุณจะถูกออกจากระบบจากอุปกรณ์ทั้งหมด',
			'security.advanced_security.remove_device_confirm' => 'คุณแน่ใจหรือไม่ว่าต้องการลบอุปกรณ์นี้? การดำเนินการนี้ไม่สามารถยกเลิกได้',
			'security.advanced_security.remove_device' => 'ลบอุปกรณ์',
			'security.advanced_security.removing' => 'กำลังลบ...',
			'security.advanced_security.remove' => 'ลบ',
			'security.advanced_security.logout_from_all_devices' => 'ออกจากระบบจากอุปกรณ์ทั้งหมด',
			'security.advanced_security.app_lock_desc' => 'การล็อคแอปรองรับการปลดล็อคด้วยไบโอเมตริกซ์และรหัสผ่านแบบท่าทาง เราจะใช้วิธีการปลดล็อคที่คุณเปิดใช้งานเพื่อยืนยันสิทธิ์ของคุณ',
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
			'security.account_management.title' => 'การจัดการบัญชี',
			'security.account_management.account_enabled' => 'บัญชีเปิดใช้งานแล้ว',
			'security.account_management.delete_account' => 'ลบบัญชี',
			'create_passkey.title' => 'สร้างพาสคีย์',
			'create_passkey.no_password_title' => 'ไม่ต้องใช้รหัสผ่านหรือรหัสยืนยัน',
			'create_passkey.no_password_subtitle' => 'เข้าถึงบัญชีของคุณด้วยการจดจำใบหน้าหรือลายนิ้วมือเท่านั้น',
			'create_passkey.more_secure_title' => 'ปลอดภัยกว่ารหัสผ่าน',
			'create_passkey.more_secure_subtitle' => 'รับรองความปลอดภัยของสินทรัพย์ตามอุปกรณ์ของคุณ',
			'create_passkey.cross_device_title' => 'การใช้งานข้ามอุปกรณ์',
			'create_passkey.cross_device_subtitle' => 'ใช้พาสคีย์เดียวกันบนอุปกรณ์ที่ซิงค์ของคุณ',
			'create_passkey.add_new_passkey' => 'เพิ่มพาสคีย์ใหม่',
			'cards.title' => 'บัตร',
			'cards.virtual_card' => 'บัตรเสมือน',
			'cards.physical_card' => 'บัตรจริง',
			'cards.card_balance' => 'ยอดเงินในบัตร',
			'cards.no_transactions' => 'ยังไม่มีธุรกรรม',
			'cards.load_more' => 'โหลดเพิ่มเติม',
			'cards.transaction_history' => 'ประวัติธุรกรรม',
			'cards.yearly' => 'รายปี',
			'cards.actions.top_up' => 'เติมเงิน',
			'cards.actions.view' => 'ดู',
			'cards.actions.settings' => 'การตั้งค่า',
			'cards.actions.new_card' => 'บัตรใหม่',
			'cards.top_up.title' => 'เติมเงิน',
			'cards.top_up.amount_label' => 'จำนวนเงินที่เติม',
			'cards.top_up.min_amount' => 'ขั้นต่ำ 10 USD',
			'cards.top_up.fees' => 'ค่าธรรมเนียม',
			'cards.top_up.received_amount' => 'จำนวนเงินที่ได้รับ',
			'cards.top_up.confirm' => 'ยืนยัน',
			'cards.top_up.max' => 'สูงสุด',
			'cards.top_up.success' => 'ฝากเงินสำเร็จ',
			'cards.top_up.error_generic' => 'เกิดข้อผิดพลาด',
			'cards.details.title' => 'รายละเอียดบัตร',
			'cards.details.security_info_title' => 'ข้อมูลความปลอดภัย',
			'cards.details.security_info_desc' => 'รายละเอียดเหล่านี้ถูกดึงมาอย่างปลอดภัยและจะมองเห็นได้เฉพาะเมื่อคุณออกจากหน้าจอนี้',
			'cards.details.copy_number' => 'หมายเลขบัตร',
			'cards.details.copy_expiry' => 'วันหมดอายุ',
			'cards.details.copy_cvv' => 'รหัส CVV',
			'cards.details.copied_success' => ({required Object label}) => 'คัดลอก ${label} ไปยังคลิปบอร์ดแล้ว',
			'cards.days.monday' => 'จันทร์',
			'cards.days.tuesday' => 'อังคาร',
			'cards.days.wednesday' => 'พุธ',
			'cards.days.thursday' => 'พฤหัสบดี',
			'cards.days.friday' => 'ศุกร์',
			'cards.days.saturday' => 'เสาร์',
			'cards.days.sunday' => 'อาทิตย์',
			'cards.months.jan' => 'ม.ค.',
			'cards.months.feb' => 'ก.พ.',
			'cards.months.mar' => 'มี.ค.',
			'cards.months.apr' => 'เม.ย.',
			'cards.months.may' => 'พ.ค.',
			'cards.months.jun' => 'มิ.ย.',
			'cards.months.jul' => 'ก.ค.',
			'cards.months.aug' => 'ส.ค.',
			'cards.months.sep' => 'ก.ย.',
			'cards.months.oct' => 'ต.ค.',
			'cards.months.nov' => 'พ.ย.',
			'cards.months.dec' => 'ธ.ค.',
			'cards.transaction_status.authorization' => 'การอนุมัติ',
			'cards.transaction_status.completed' => 'เสร็จสมบูรณ์',
			'cards.transaction_status.refunded' => 'คืนเงินแล้ว',
			'cards.transaction_status.failed' => 'ล้มเหลว',
			'cards.card_pin.title' => 'PIN บัตร',
			'cards.card_pin.error_loading' => 'ข้อผิดพลาดในการโหลด PIN',
			'cards.card_pin.attention' => 'คำเตือน',
			'cards.card_pin.pin_required' => 'PIN จำเป็นสำหรับการถอนเงินจากตู้ ATM หรือธุรกรรมออฟไลน์',
			'cards.card_pin.do_not_share' => 'เพื่อปกป้องความปลอดภัยของบัตรของคุณ อย่าแชร์ PIN กับผู้อื่น',
			'cards.card_pin.change_limit' => 'รหัส PIN สามารถเปลี่ยนได้เพียงครั้งเดียวทุก 6 เดือน',
			'cards.card_pin.change_pin' => 'เปลี่ยน PIN',
			'cards.transaction_detail.title' => 'รายละเอียดธุรกรรม',
			'cards.transaction_detail.no_details' => 'ไม่มีรายละเอียดธุรกรรม',
			'cards.transaction_detail.retry' => 'ลองอีกครั้ง',
			'cards.transaction_detail.session_expired' => 'เซสชันหมดอายุ',
			'cards.transaction_detail.payment_account' => 'บัญชีการชำระเงิน',
			'cards.transaction_detail.payment_method' => 'วิธีการชำระเงิน',
			'cards.transaction_detail.credit_account' => 'บัญชีเครดิต',
			'cards.transaction_detail.transaction_events' => 'เหตุการณ์ธุรกรรม',
			'cards.transaction_detail.date' => 'วันที่',
			'cards.transaction_detail.card_number' => 'หมายเลขบัตร',
			'cards.transaction_detail.mcc' => 'MCC',
			'cards.transaction_detail.eating_place' => 'สถานที่รับประทานอาหาร',
			'cards.transaction_detail.type' => 'ประเภท',
			'cards.transaction_detail.channel' => 'ช่องทาง',
			'cards.transaction_detail.merchant_country' => 'ประเทศผู้ค้า',
			'cards.transaction_detail.transaction_id' => 'รหัสธุรกรรม',
			'cards.transaction_detail.principal' => 'เงินต้น',
			'cards.transaction_detail.reversal' => 'การยกเลิก',
			'cards.transaction_detail.refund' => 'การคืนเงิน',
			'cards.card_actions.apply_physical' => 'สมัครบัตรจริง',
			'cards.card_actions.apply_physical_subtitle' => 'ลงทะเบียนบัตรจริงของคุณออนไลน์\nรองรับการถอนเงินจากตู้ ATM และ\nธุรกรรม POS',
			'cards.card_actions.apply_virtual' => 'สมัครบัตรเสมือน',
			'cards.card_actions.apply_virtual_subtitle' => 'สมัครบัตรเสมือนออนไลน์',
			'cards.card_actions.bind_physical' => 'เชื่อมโยงบัตรจริง',
			'cards.card_actions.bind_physical_subtitle' => 'เปิดใช้งานบัตรที่ได้รับจาก\nตัวแทนออฟไลน์',
			'bottom_nav.home' => 'หน้าแรก',
			'bottom_nav.card' => 'บัตร',
			'bottom_nav.benefits' => 'สิทธิประโยชน์',
			'bottom_nav.hub' => 'ศูนย์กลาง',
			'hub.categories.popular' => 'ยอดนิยม',
			'hub.categories.card' => 'บัตร',
			'hub.categories.transaction' => 'ธุรกรรม',
			'hub.categories.support' => 'สนับสนุน',
			'hub.items.p2p' => 'P2P',
			'hub.items.referral' => 'แนะนำ',
			'hub.items.gift' => 'ของขวัญ',
			'hub.items.vouchers' => 'คูปอง',
			'hub.items.credit' => 'เครดิต',
			'hub.items.withdraw' => 'ถอน',
			'hub.items.apply' => 'สมัคร',
			'hub.items.priority' => 'ลำดับความสำคัญ',
			'hub.items.deposit' => 'ฝาก',
			'hub.items.earn' => 'รับ',
			'hub.items.send' => 'ส่ง',
			'hub.items.receive' => 'รับ',
			'hub.items.scan' => 'สแกน',
			'hub.items.convert' => 'แปลง',
			'hub.items.alert' => 'แจ้งเตือน',
			'hub.items.help' => 'ช่วยเหลือ',
			'hub.items.community' => 'ชุมชน',
			'hub.items.chat' => 'แชท',
			'hub.coming_soon' => 'เร็วๆ นี้',
			'hub.got_it' => 'เข้าใจแล้ว',
			'hub.working_hard' => 'เรากำลังทำงานอย่างหนักเพื่อนำคุณสมบัตินี้มาให้คุณเร็วๆ นี้ ติดตามอัปเดต!',
			_ => null,
		} ?? switch (path) {
			'success_screen.payment_to' => 'ชำระเงินให้',
			'success_screen.amount' => 'จำนวนเงิน',
			'success_screen.transition_info' => 'ข้อมูลการเปลี่ยนผ่าน',
			'success_screen.view_details' => 'ดูรายละเอียดการเปลี่ยนผ่านของคุณ',
			'success_screen.back_home' => 'กลับหน้าแรก',
			'benefits.title' => 'สิทธิประโยชน์',
			'benefits.send_amount' => 'จำนวนเงินที่ส่ง',
			'benefits.share_qr' => 'แชร์ QR Code',
			'benefits.hot_picks' => 'ตัวเลือกยอดนิยม',
			'benefits.refer_earn' => 'แนะนำ\nและรับรายได้',
			'benefits.commission' => 'สูงสุด 40%\nค่าคอมมิชชั่น!',
			'benefits.total_earned' => 'รายได้รวม (USDT)',
			'benefits.friends_referred' => 'เพื่อนที่แนะนำ',
			'benefits.exclusive_offers' => 'ข้อเสนอพิเศษ',
			'benefits.limited_sale' => 'การขายจำกัด \nลด 30%',
			'benefits.lets_invite' => 'เชิญกันเลย',
			'benefits.referral_challenge' => 'การแนะนำ\nความท้าทาย',
			'benefits.limited_offer' => 'ข้อเสนอจำกัด',
			'benefits.use_p2p' => 'ใช้ P2P',
			'benefits.get_free' => 'รับฟรี',
			'benefits.card' => 'บัตร',
			'benefits.p2p_desc' => 'ข้อเสนอจำกัดเวลาสำหรับการรับ\nบัตร Blonix ของเราฟรี!',
			'benefits.last_period' => 'ระยะเวลาสุดท้าย: 25 - 12 - 2025',
			'apply_card.title' => 'คำสั่งสมัครบัตร',
			'apply_card.in_progress' => 'กำลังดำเนินการ',
			'apply_card.in_progress_desc' => 'การสมัครของคุณอยู่ระหว่างดำเนินการ คุณจะได้รับอัปเดตเร็วๆ นี้',
			'apply_card.back_home' => 'กลับหน้าหลัก',
			'apply_card.success' => 'สมัครสำเร็จ',
			'apply_card.success_desc' => 'การสมัครของคุณเสร็จสมบูรณ์แล้ว\nคุณสามารถเริ่มใช้บัตร BLONIX ของคุณได้',
			'apply_card.view_card' => 'ดูบัตร',
			'apply_card.billing_address' => 'ที่อยู่เรียกเก็บเงิน',
			'apply_card.postal_address' => 'ที่อยู่ไปรษณีย์',
			'apply_card.country_region' => 'ประเทศหรือภูมิภาค',
			'apply_card.search' => 'ค้นหา',
			'apply_card.start_typing' => 'เริ่มพิมพ์เพื่อค้นหา',
			'apply_card.title_label' => 'คำนำหน้า',
			'apply_card.first_name' => 'ชื่อ',
			'apply_card.last_name' => 'นามสกุล',
			'apply_card.city' => 'เมือง (ภาษาอังกฤษ)',
			'apply_card.province' => 'จังหวัด/รัฐ',
			'apply_card.email' => 'อีเมล',
			'apply_card.required' => 'จำเป็น',
			'apply_card.invalid_email' => 'อีเมลไม่ถูกต้อง',
			'apply_card.address_label' => 'ที่อยู่ (ภาษาอังกฤษ)',
			'apply_card.postal_code' => 'รหัสไปรษณีย์',
			'apply_card.phone_number' => 'เบอร์โทรศัพท์',
			'apply_card.continue_btn' => 'ดำเนินการต่อ',
			'apply_card.pay' => 'จ่าย',
			'apply_card.type' => 'ประเภท',
			'apply_card.virtual_card' => 'บัตรเสมือน',
			'apply_card.physical_card' => 'บัตรจริง',
			'apply_card.subtotal' => 'ยอดรวมย่อย',
			'apply_card.promo_code' => 'รหัสโปรโมชัน',
			'apply_card.enter_promo' => 'ใส่รหัสโปรโมชัน',
			'apply_card.discount' => 'ส่วนลด',
			'apply_card.total' => 'รวม',
			'apply_card.add_billing_err' => 'กรุณาเพิ่มที่อยู่เรียกเก็บเงิน',
			'apply_card.add_postal_err' => 'กรุณาเพิ่มที่อยู่ไปรษณีย์',
			'apply_card.success_msg' => 'การสมัครบัตรส่งสำเร็จแล้ว',
			'apply_card.add_billing_address' => 'กรุณาเพิ่มที่อยู่เรียกเก็บเงิน',
			'apply_card.add_postal_address' => 'กรุณาเพิ่มที่อยู่ไปรษณีย์',
			'apply_card.auth_token_missing' => 'ไม่พบโทเคนการยืนยันตัวตน',
			'apply_card.user_email_missing' => 'ไม่พบอีเมลผู้ใช้ กรุณาอัปเดตโปรไฟล์หรือป้อนในที่อยู่เรียกเก็บเงิน',
			'apply_card.something_went_wrong' => 'เกิดข้อผิดพลาด',
			'common.retry' => 'ลองอีกครั้ง',
			'common.unknown' => 'ไม่ทราบ',
			'common.copied_to_clipboard' => 'คัดลอกไปยังคลิปบอร์ดแล้ว',
			'common.error' => 'ข้อผิดพลาด',
			'common.ok' => 'ตกลง',
			'common.gallery' => 'แกลเลอรี',
			'common.camera' => 'กล้อง',
			'common.share' => 'แชร์',
			'common.save' => 'บันทึก',
			'common.more' => 'เพิ่มเติม',
			'common.failed_to_pick_image' => 'ไม่สามารถเลือกรูปภาพได้',
			'common.email_not_found' => 'ไม่พบอีเมล',
			'common.email_session_lost' => 'สูญเสียเซสชันอีเมล',
			'common.please_enter_email' => 'กรุณากรอกอีเมลของคุณ',
			'common.error_prefix' => 'ข้อผิดพลาด',
			'common.image_saved_to_gallery' => 'บันทึกรูปภาพในแกลเลอรีแล้ว',
			'common.failed_to_save_image' => 'บันทึกรูปภาพไม่สำเร็จ',
			'common.passwords_do_not_match' => 'รหัสผ่านไม่ตรงกัน',
			'common.session_expired' => 'เซสชันหมดอายุ',
			'common.nickname_cannot_be_empty' => 'ชื่อเล่นไม่สามารถว่างได้',
			'common.approved' => 'อนุมัติแล้ว',
			'common.new_password_length' => 'รหัสผ่านใหม่ต้องมีอย่างน้อย 6 ตัวอักษร',
			'deposit.deposit_usd' => 'ฝาก USD',
			'deposit.select_method' => 'เลือกวิธีการ',
			'deposit.deposited_note' => 'USD ที่ฝากไว้ไม่สามารถถอนได้',
			'deposit.on_chain_deposit' => 'ฝากบนเชน',
			'deposit.binance_pay' => 'Binance Pay',
			'deposit.network' => 'เครือข่าย',
			'deposit.share' => 'แชร์',
			'deposit.select_network' => 'เลือกเครือข่าย',
			'deposit.fee' => 'ค่าธรรมเนียม',
			'deposit.est_arrival' => 'เวลาที่คาดว่าจะถึง',
			'deposit.address' => 'ที่อยู่',
			'deposit.address_copied' => 'คัดลอกที่อยู่ไปยังคลิปบอร์ดแล้ว',
			'deposit.minimum_deposit' => 'เงินฝากขั้นต่ำ',
			'deposit.contract_address' => 'ที่อยู่สัญญา',
			'deposit.send_only_network' => 'ส่งเฉพาะสินทรัพย์ {network} ไปยังที่อยู่นี้ การส่งสินทรัพย์อื่นอาจส่งผลให้เกิดการสูญเสียถาวร',
			'send.scan_qr_code' => 'สแกน QR Code',
			'send.scan_qr_to_transfer' => 'สแกน QR Code เพื่อโอน',
			'send.receive' => 'รับ',
			'send.gallery' => 'แกลเลอรี',
			'send.select_country' => 'เลือกประเทศ',
			'send.bank_account' => 'บัญชีธนาคาร',
			'send.country_region' => 'ประเทศ/ภูมิภาค',
			'send.next' => 'ถัดไป',
			'send.set_amount' => 'ตั้งจำนวนเงิน',
			'send.continue_action' => 'ดำเนินการต่อ',
			'send.share_qr_code' => 'แชร์ QR Code',
			'send.scan_to_pay' => 'สแกนด้วยแอป Blonix เพื่อชำระเงิน',
			'send.receive_crypto_wallet' => 'รับคริปโตจากผู้ใช้ Blonix ในกระเป๋าเงินของคุณ',
			'send.receive_crypto_pay' => 'รับคริปโตจากแอป Blonix เพื่อชำระเงิน',
			'send.edit_amount' => 'แก้ไขจำนวนเงิน',
			'send.add_recipient' => 'เพิ่มผู้รับ',
			'send.recipient_name' => 'ชื่อผู้รับ',
			'send.enter_name' => 'ป้อนชื่อ',
			'send.bank_name' => 'ชื่อธนาคาร',
			'send.enter_bank_name' => 'ป้อนชื่อธนาคาร',
			'send.swift_code' => 'รหัส SWIFT',
			'send.enter_swift_code' => 'ป้อนรหัส SWIFT',
			'send.account_number' => 'หมายเลขบัญชี',
			'send.enter_account_number' => 'ป้อนหมายเลขบัญชี',
			'send.share_labels.save' => 'บันทึก',
			'send.share_labels.x' => 'X',
			'send.share_labels.telegram' => 'Telegram',
			'send.share_labels.whatsapp' => 'WhatsApp',
			'send.share_labels.more' => 'เพิ่มเติม',
			'send.qr_default_title' => 'BLONIX',
			'send.qr_default_subtitle' => 'บันทึก',
			'send.payment_qr_code_subject' => 'รหัส QR การชำระเงิน BLONIX',
			'send.pay_me_via_blonix' => 'จ่ายให้ฉัน {amount} {tokenSymbol} ผ่าน BLONIX',
			'referral.invite_friends' => 'เชิญเพื่อน',
			'referral.invite_now' => 'เชิญตอนนี้',
			'referral.how_to_refer' => 'วิธีแนะนำ',
			'referral.refer_earn_up_to' => 'แนะนำและรับรายได้สูงสุด \n',
			'referral.commission_label' => 'ค่าคอมมิชชั่น',
			'referral.share_referral_link' => 'แชร์ลิงก์แนะนำของคุณและเริ่มรับรางวัล USDT',
			'referral.claim' => 'เรียกร้อง',
			'referral.ready_to_claim' => 'พร้อมเรียกร้อง',
			'referral.referral_code' => 'รหัสแนะนำ',
			'referral.referral_link' => 'ลิงก์แนะนำ',
			'referral.referral_rules' => 'กฎการแนะนำ',
			'referral.rules.how_to_refer_title' => 'วิธีแนะนำให้สำเร็จ',
			'referral.rules.how_to_refer_content' => 'เพื่อนของคุณต้องใช้ลิงก์แนะนำเฉพาะของคุณหรือกรอก ID แนะนำของคุณระหว่างการลงทะเบียนเพื่อสร้างการแนะนำที่สำเร็จ เมื่อทำการแนะนำแล้วจะไม่สามารถเปลี่ยนแปลงได้ ความสัมพันธ์การแนะนำไม่สามารถสร้างได้หลังจากผู้ใช้ลงทะเบียนแล้ว',
			'referral.rules.how_to_earn_title' => 'วิธีรับค่าคอมมิชชั่น',
			'referral.rules.how_to_earn_content' => 'แนะนำเพื่อนและคุณจะได้รับค่าคอมมิชชั่นทันทีเมื่อพวกเขาเปิดใช้งานบัตร คุณจะได้รับค่าคอมมิชชั่นต่อเนื่องจากธุรกรรมของพวกเขาด้วย ซึ่งจะชำระหลังจาก 30 วัน\n\nนอกจากนี้ เรายังเสนอโปรแกรมแนะนำระดับ 2 คุณจะได้รับค่าคอมมิชชั่นมากขึ้นจากที่เพื่อนของคุณได้รับเมื่อพวกเขาแนะนำคนอื่น โดยไม่กระทบต่อรายได้ของพวกเขา',
			'referral.rules.how_to_earn_more_title' => 'วิธีรับค่าคอมมิชชั่นมากขึ้น',
			'referral.rules.how_to_earn_more_content' => 'เพิ่มระดับรางวัลของคุณเพื่อรับค่าคอมมิชชั่นมากขึ้น\n\nเชิญเพื่อนเปิดใช้งานบัตรและตรวจสอบระดับของคุณได้ตลอดเวลาที่หน้าแนะนำ',
			'referral.rules.related_statement_title' => 'คำชี้แจงที่เกี่ยวข้อง',
			'referral.rules.related_statement_content' => 'เราอาจเปลี่ยนแปลงข้อกำหนดและเงื่อนไขของโปรแกรมแนะนำได้ตลอดเวลา โปรดตรวจสอบเป็นประจำ หากคุณยังคงแนะนำเพื่อนหลังจากที่เราได้ทำการเปลี่ยนแปลงข้อกำหนดและเงื่อนไข จะหมายความว่าคุณได้ยอมรับข้อกำหนดใหม่แล้ว',
			_ => null,
		};
	}
}
