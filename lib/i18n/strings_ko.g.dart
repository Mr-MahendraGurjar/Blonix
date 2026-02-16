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
class TranslationsKo with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsKo({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ko,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ko>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsKo _root = this; // ignore: unused_field

	@override 
	TranslationsKo $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsKo(meta: meta ?? this.$meta);

	// Translations
	@override late final _TranslationsWelcomeKo welcome = _TranslationsWelcomeKo._(_root);
	@override late final _TranslationsOnboardingKo onboarding = _TranslationsOnboardingKo._(_root);
	@override late final _TranslationsButtonsKo buttons = _TranslationsButtonsKo._(_root);
	@override late final _TranslationsAuthKo auth = _TranslationsAuthKo._(_root);
	@override late final _TranslationsDashboardKo dashboard = _TranslationsDashboardKo._(_root);
	@override late final _TranslationsEarnKo earn = _TranslationsEarnKo._(_root);
	@override late final _TranslationsProfileKo profile = _TranslationsProfileKo._(_root);
	@override late final _TranslationsVerificationKo verification = _TranslationsVerificationKo._(_root);
	@override late final _TranslationsCardDetailKo card_detail = _TranslationsCardDetailKo._(_root);
	@override late final _TranslationsCardSettingsKo card_settings = _TranslationsCardSettingsKo._(_root);
	@override late final _TranslationsLimitsKo limits = _TranslationsLimitsKo._(_root);
	@override late final _TranslationsCloseCardKo close_card = _TranslationsCloseCardKo._(_root);
	@override late final _TranslationsChangeCardNameKo change_card_name = _TranslationsChangeCardNameKo._(_root);
	@override late final _TranslationsBindCardKo bind_card = _TranslationsBindCardKo._(_root);
	@override late final _TranslationsSecurityKo security = _TranslationsSecurityKo._(_root);
	@override late final _TranslationsCreatePasskeyKo create_passkey = _TranslationsCreatePasskeyKo._(_root);
	@override late final _TranslationsCardsKo cards = _TranslationsCardsKo._(_root);
	@override late final _TranslationsBottomNavKo bottom_nav = _TranslationsBottomNavKo._(_root);
	@override late final _TranslationsHubKo hub = _TranslationsHubKo._(_root);
	@override late final _TranslationsSuccessScreenKo success_screen = _TranslationsSuccessScreenKo._(_root);
	@override late final _TranslationsBenefitsKo benefits = _TranslationsBenefitsKo._(_root);
	@override late final _TranslationsApplyCardKo apply_card = _TranslationsApplyCardKo._(_root);
	@override late final _TranslationsCommonKo common = _TranslationsCommonKo._(_root);
	@override late final _TranslationsDepositKo deposit = _TranslationsDepositKo._(_root);
	@override late final _TranslationsSendKo send = _TranslationsSendKo._(_root);
	@override late final _TranslationsReferralKo referral = _TranslationsReferralKo._(_root);
}

// Path: welcome
class _TranslationsWelcomeKo implements TranslationsWelcomeEn {
	_TranslationsWelcomeKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonix에 오신 것을 환영합니다';
}

// Path: onboarding
class _TranslationsOnboardingKo implements TranslationsOnboardingEn {
	_TranslationsOnboardingKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsOnboardingPage1Ko page1 = _TranslationsOnboardingPage1Ko._(_root);
	@override late final _TranslationsOnboardingPage2Ko page2 = _TranslationsOnboardingPage2Ko._(_root);
	@override late final _TranslationsOnboardingPage3Ko page3 = _TranslationsOnboardingPage3Ko._(_root);
}

// Path: buttons
class _TranslationsButtonsKo implements TranslationsButtonsEn {
	_TranslationsButtonsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get get_started => '시작하기';
	@override String get login => '로그인';
	@override String get continue_action => '계속';
	@override String get sign_up => '회원가입';
	@override String get register => '등록';
	@override String get send => '보내기';
	@override String get deposit => '입금';
	@override String get scan => '스캔';
	@override String get earn => '수익';
	@override String get more => '더보기';
	@override String get apply_now => '지금 신청';
	@override String get go_referral => '추천으로 이동';
	@override String get cancel => '취소';
	@override String get logout => '로그아웃';
	@override String get withdraw => '출금';
}

// Path: auth
class _TranslationsAuthKo implements TranslationsAuthEn {
	_TranslationsAuthKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsAuthSignInKo sign_in = _TranslationsAuthSignInKo._(_root);
	@override late final _TranslationsAuthSignUpKo sign_up = _TranslationsAuthSignUpKo._(_root);
	@override late final _TranslationsAuthLogoutDialogKo logout_dialog = _TranslationsAuthLogoutDialogKo._(_root);
	@override late final _TranslationsAuthBiometricKo biometric = _TranslationsAuthBiometricKo._(_root);
	@override late final _TranslationsAuthForgotPasswordKo forgot_password = _TranslationsAuthForgotPasswordKo._(_root);
	@override late final _TranslationsAuthOtpKo otp = _TranslationsAuthOtpKo._(_root);
	@override late final _TranslationsAuthResetPasswordKo reset_password = _TranslationsAuthResetPasswordKo._(_root);
	@override late final _TranslationsAuthMpinKo mpin = _TranslationsAuthMpinKo._(_root);
	@override late final _TranslationsAuthEnterMpinKo enter_mpin = _TranslationsAuthEnterMpinKo._(_root);
	@override late final _TranslationsAuthForgotMpinKo forgot_mpin = _TranslationsAuthForgotMpinKo._(_root);
	@override late final _TranslationsAuthPhoneLoginKo phone_login = _TranslationsAuthPhoneLoginKo._(_root);
}

// Path: dashboard
class _TranslationsDashboardKo implements TranslationsDashboardEn {
	_TranslationsDashboardKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '내 대시보드';
	@override String get total_balance => '총 잔액';
	@override String get transaction_history => '거래 내역';
	@override String get monthly => '월간';
	@override late final _TranslationsDashboardApplyCardKo apply_card = _TranslationsDashboardApplyCardKo._(_root);
	@override late final _TranslationsDashboardPhysicalCardKo physical_card = _TranslationsDashboardPhysicalCardKo._(_root);
	@override late final _TranslationsDashboardTeamUpKo team_up = _TranslationsDashboardTeamUpKo._(_root);
	@override late final _TranslationsDashboardDepositKo deposit = _TranslationsDashboardDepositKo._(_root);
	@override late final _TranslationsDashboardSendKo send = _TranslationsDashboardSendKo._(_root);
}

// Path: earn
class _TranslationsEarnKo implements TranslationsEarnEn {
	_TranslationsEarnKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsEarnWithdrawKo withdraw = _TranslationsEarnWithdrawKo._(_root);
}

// Path: profile
class _TranslationsProfileKo implements TranslationsProfileEn {
	_TranslationsProfileKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '프로필';
	@override String get loading => '로딩 중...';
	@override late final _TranslationsProfileReferralKo referral = _TranslationsProfileReferralKo._(_root);
	@override late final _TranslationsProfileSecurityKo security = _TranslationsProfileSecurityKo._(_root);
	@override late final _TranslationsProfilePaymentKo payment = _TranslationsProfilePaymentKo._(_root);
	@override late final _TranslationsProfileGeneralKo general = _TranslationsProfileGeneralKo._(_root);
	@override late final _TranslationsProfileActionKo action = _TranslationsProfileActionKo._(_root);
	@override String get change_email => '이메일 변경';
	@override String get new_email_address => '새 이메일 주소';
	@override String get enter_new_email => '새 이메일 입력';
	@override String get otp_code => 'OTP 코드';
	@override String get send_otp => 'OTP 보내기';
	@override String get verify_update => '확인 및 업데이트';
	@override String get uid => 'UID';
	@override String get set_nickname => '닉네임 설정';
	@override String get enter_nickname => '닉네임 입력';
	@override String get identity_verification => '신원 확인';
	@override String get account_verification => '계정 확인';
	@override String get save => '저장';
	@override String get delete_account => '계정 삭제';
	@override String get profile => '프로필';
	@override String get no_nickname => '닉네임 없음';
	@override String get uid_label => 'UID :';
	@override String get uid_copied => 'UID가 클립보드에 복사되었습니다';
}

// Path: verification
class _TranslationsVerificationKo implements TranslationsVerificationEn {
	_TranslationsVerificationKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '계정 인증';
	@override late final _TranslationsVerificationIntroKo intro = _TranslationsVerificationIntroKo._(_root);
	@override late final _TranslationsVerificationFormKo form = _TranslationsVerificationFormKo._(_root);
	@override late final _TranslationsVerificationScanKo scan = _TranslationsVerificationScanKo._(_root);
	@override late final _TranslationsVerificationStepsKo steps = _TranslationsVerificationStepsKo._(_root);
}

// Path: card_detail
class _TranslationsCardDetailKo implements TranslationsCardDetailEn {
	_TranslationsCardDetailKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get expiry_date => '유효 기간';
	@override String get card_holder => '카드 소유자';
	@override String get cvv_code => 'CVV 코드';
	@override String get virtual_card => '가상 카드';
	@override String get physical_card => '실물 카드';
}

// Path: card_settings
class _TranslationsCardSettingsKo implements TranslationsCardSettingsEn {
	_TranslationsCardSettingsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '설정';
	@override String get virtual_card => '가상 카드';
	@override String get physical_card => '실물 카드';
	@override String get card_number_cvv => '카드 번호 & CVV';
	@override String get pin_atm => 'PIN / ATM 출금 비밀번호';
	@override String get freeze_card => '카드 동결';
	@override String get limit => '한도';
	@override String get change_card_name => '카드 이름 변경';
	@override String get close_card => '카드 해지';
}

// Path: limits
class _TranslationsLimitsKo implements TranslationsLimitsEn {
	_TranslationsLimitsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '한도';
	@override String get non_atm => '비ATM 거래';
	@override String get per_transaction => '건당 한도';
	@override String get daily => '일일 한도';
	@override String get monthly => '월간 한도';
	@override String get yearly_limit => '연간 한도';
	@override String get failed_to_load => '한도 로드 실패';
}

// Path: close_card
class _TranslationsCloseCardKo implements TranslationsCloseCardEn {
	_TranslationsCloseCardKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '카드 해지';
	@override String get attention => '주의:';
	@override String get point_1 => '1. 카드 해지 작업은 되돌릴 수 없습니다';
	@override String get point_2 => '2. 카드 해지 시 2 USD의 처리 수수료가 부과됩니다';
	@override String get point_3 => '3. 수수료를 지불하려면 카드 잔액을 2 USD 이상 유지해야 합니다. 그렇지 않으면 카드 해지에 실패합니다';
	@override String get confirm => '확인';
	@override String get closed_successfully => '카드가 성공적으로 닫혔습니다';
}

// Path: change_card_name
class _TranslationsChangeCardNameKo implements TranslationsChangeCardNameEn {
	_TranslationsChangeCardNameKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '카드 이름 변경';
	@override String get description => '이 카드의 이름을 수정할 수 있습니다. 아래에 입력하세요';
	@override String get label => '카드 이름';
	@override String get confirm => '확인';
	@override String get cancel => '취소';
}

// Path: bind_card
class _TranslationsBindCardKo implements TranslationsBindCardEn {
	_TranslationsBindCardKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '카드 바인딩';
	@override String get activation_code => '활성화 코드';
	@override String get activation_code_hint => '입력해주세요';
	@override String get last_four_digits => '카드 마지막 4자리';
	@override String get last_four_digits_hint => '입력해주세요';
	@override String get attention => '주의';
	@override late final _TranslationsBindCardPointsKo points = _TranslationsBindCardPointsKo._(_root);
	@override String get next => '다음';
	@override String get confirm_title => '카드 바인딩 확인';
	@override String get card_details => '카드 세부정보';
	@override String get card_number => '카드 번호';
	@override String get contact_info => '연락처 정보';
	@override String get verify_info => '모든 정보가 올바른지 확인하십시오. 카드를 성공적으로 바인딩한 후, 귀하의 정보가 이 카드에 연결됩니다.';
	@override String get bind_btn => '카드 바인딩';
	@override String get bound_success => '카드가 성공적으로 바인딩되고 활성화되었습니다!';
	@override String get failed_card_id => '카드 ID를 검색하지 못했습니다';
	@override String get dont_go_back => '카드 프로세스가 완료될 때까지 돌아가지 마십시오';
	@override String get exact_4_digits => '정확히 4자리여야 합니다';
	@override String get billing_req => '청구 주소가 필요합니다';
}

// Path: security
class _TranslationsSecurityKo implements TranslationsSecurityEn {
	_TranslationsSecurityKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '보안';
	@override late final _TranslationsSecuritySecurityLevelKo security_level = _TranslationsSecuritySecurityLevelKo._(_root);
	@override late final _TranslationsSecurityAuthenticationMethodsKo authentication_methods = _TranslationsSecurityAuthenticationMethodsKo._(_root);
	@override late final _TranslationsSecurityPhoneAuthenticationKo phone_authentication = _TranslationsSecurityPhoneAuthenticationKo._(_root);
	@override late final _TranslationsSecurityAdvancedSecurityKo advanced_security = _TranslationsSecurityAdvancedSecurityKo._(_root);
	@override late final _TranslationsSecurityAccountManagementKo account_management = _TranslationsSecurityAccountManagementKo._(_root);
}

// Path: create_passkey
class _TranslationsCreatePasskeyKo implements TranslationsCreatePasskeyEn {
	_TranslationsCreatePasskeyKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '패스키 생성';
	@override String get no_password_title => '비밀번호나 인증 코드가 필요하지 않음';
	@override String get no_password_subtitle => '얼굴 인식이나 지문만으로 계정에 액세스하세요.';
	@override String get more_secure_title => '비밀번호보다 안전함';
	@override String get more_secure_subtitle => '기기를 기반으로 자산 보안 보장';
	@override String get cross_device_title => '기기 간 사용';
	@override String get cross_device_subtitle => '동기화된 기기에서 동일한 패스키 사용.';
	@override String get add_new_passkey => '새 패스키 추가';
}

// Path: cards
class _TranslationsCardsKo implements TranslationsCardsEn {
	_TranslationsCardsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '카드';
	@override String get virtual_card => '가상 카드';
	@override String get physical_card => '실물 카드';
	@override String get card_balance => '카드 잔액';
	@override String get no_transactions => '아직 거래가 없습니다';
	@override String get load_more => '더 보기';
	@override String get transaction_history => '거래 내역';
	@override String get yearly => '연간';
	@override late final _TranslationsCardsActionsKo actions = _TranslationsCardsActionsKo._(_root);
	@override late final _TranslationsCardsTopUpKo top_up = _TranslationsCardsTopUpKo._(_root);
	@override late final _TranslationsCardsDetailsKo details = _TranslationsCardsDetailsKo._(_root);
	@override late final _TranslationsCardsDaysKo days = _TranslationsCardsDaysKo._(_root);
	@override late final _TranslationsCardsMonthsKo months = _TranslationsCardsMonthsKo._(_root);
	@override late final _TranslationsCardsTransactionStatusKo transaction_status = _TranslationsCardsTransactionStatusKo._(_root);
	@override late final _TranslationsCardsCardPinKo card_pin = _TranslationsCardsCardPinKo._(_root);
	@override late final _TranslationsCardsTransactionDetailKo transaction_detail = _TranslationsCardsTransactionDetailKo._(_root);
	@override late final _TranslationsCardsCardActionsKo card_actions = _TranslationsCardsCardActionsKo._(_root);
}

// Path: bottom_nav
class _TranslationsBottomNavKo implements TranslationsBottomNavEn {
	_TranslationsBottomNavKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get home => '홈';
	@override String get card => '카드';
	@override String get benefits => '혜택';
	@override String get hub => '허브';
}

// Path: hub
class _TranslationsHubKo implements TranslationsHubEn {
	_TranslationsHubKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsHubCategoriesKo categories = _TranslationsHubCategoriesKo._(_root);
	@override late final _TranslationsHubItemsKo items = _TranslationsHubItemsKo._(_root);
	@override String get coming_soon => '곧 출시';
	@override String get got_it => '알겠습니다';
	@override String get working_hard => '이 기능을 곧 제공하기 위해 열심히 노력하고 있습니다. 업데이트를 기다려 주세요!';
}

// Path: success_screen
class _TranslationsSuccessScreenKo implements TranslationsSuccessScreenEn {
	_TranslationsSuccessScreenKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get payment_to => '결제 대상';
	@override String get amount => '금액';
	@override String get transition_info => '전환 정보';
	@override String get view_details => '전환 세부정보 보기';
	@override String get back_home => '홈으로 돌아가기';
}

// Path: benefits
class _TranslationsBenefitsKo implements TranslationsBenefitsEn {
	_TranslationsBenefitsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '혜택';
	@override String get send_amount => '전송 금액';
	@override String get share_qr => 'QR 코드 공유';
	@override String get hot_picks => '인기 선택';
	@override String get refer_earn => '추천하고\n적립';
	@override String get commission => '최대 40%\n수수료!';
	@override String get total_earned => '총 적립액 (USDT)';
	@override String get friends_referred => '추천한 친구';
	@override String get exclusive_offers => '독점 오퍼';
	@override String get limited_sale => '한정 세일 \n30% 할인';
	@override String get lets_invite => '초대하기';
	@override String get referral_challenge => '추천\n챌린지';
	@override String get limited_offer => '한정 오퍼';
	@override String get use_p2p => 'P2P 사용';
	@override String get get_free => '무료로 받기';
	@override String get card => '카드';
	@override String get p2p_desc => 'Blonix 카드를 무료로\n받을 수 있는 한정 오퍼!';
	@override String get last_period => '최종 기간: 25 - 12 - 2025';
}

// Path: apply_card
class _TranslationsApplyCardKo implements TranslationsApplyCardEn {
	_TranslationsApplyCardKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '카드 신청 주문';
	@override String get in_progress => '진행 중';
	@override String get in_progress_desc => '신청이 처리 중입니다. 곧 업데이트를 받으실 수 있습니다';
	@override String get back_home => '홈으로 돌아가기';
	@override String get success => '신청 성공';
	@override String get success_desc => '신청이 성공적으로 완료되었습니다.\nBLONIX 카드 사용을 시작할 수 있습니다';
	@override String get view_card => '카드 보기';
	@override String get billing_address => '청구 주소';
	@override String get postal_address => '우편 주소';
	@override String get country_region => '국가 또는 지역';
	@override String get search => '검색';
	@override String get start_typing => '검색하려면 입력 시작';
	@override String get title_label => '호칭';
	@override String get first_name => '이름';
	@override String get last_name => '성';
	@override String get city => '도시 (영어)';
	@override String get province => '도/주';
	@override String get email => '이메일';
	@override String get required => '필수';
	@override String get invalid_email => '잘못된 이메일';
	@override String get address_label => '주소 (영어)';
	@override String get postal_code => '우편번호';
	@override String get phone_number => '전화번호';
	@override String get continue_btn => '계속';
	@override String get pay => '결제';
	@override String get type => '유형';
	@override String get virtual_card => '가상 카드';
	@override String get physical_card => '실물 카드';
	@override String get subtotal => '소계';
	@override String get promo_code => '프로모션 코드';
	@override String get enter_promo => '프로모션 코드 입력';
	@override String get discount => '할인';
	@override String get total => '합계';
	@override String get add_billing_err => '청구 주소를 추가해 주세요';
	@override String get add_postal_err => '우편 주소를 추가해 주세요';
	@override String get success_msg => '카드 신청이 성공적으로 제출되었습니다';
	@override String get add_billing_address => '청구 주소를 추가해 주세요';
	@override String get add_postal_address => '우편 주소를 추가해 주세요';
	@override String get auth_token_missing => '인증 토큰이 없습니다';
	@override String get user_email_missing => '사용자 이메일이 없습니다. 프로필을 업데이트하거나 청구 주소에 입력해 주세요.';
	@override String get something_went_wrong => '문제가 발생했습니다';
}

// Path: common
class _TranslationsCommonKo implements TranslationsCommonEn {
	_TranslationsCommonKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get retry => '다시 시도';
	@override String get unknown => '알 수 없음';
	@override String get copied_to_clipboard => '클립보드에 복사되었습니다';
	@override String get error => '오류';
	@override String get ok => '확인';
	@override String get gallery => '갤러리';
	@override String get camera => '카메라';
	@override String get share => '공유';
	@override String get save => '저장';
	@override String get more => '더보기';
	@override String get failed_to_pick_image => '이미지 선택 실패';
	@override String get email_not_found => '이메일을 찾을 수 없습니다';
	@override String get email_session_lost => '이메일 세션이 손실되었습니다';
	@override String get please_enter_email => '이메일을 입력하세요';
	@override String get error_prefix => '오류';
	@override String get image_saved_to_gallery => '이미지가 갤러리에 저장되었습니다';
	@override String get failed_to_save_image => '이미지 저장 실패';
	@override String get passwords_do_not_match => '비밀번호가 일치하지 않습니다';
	@override String get session_expired => '세션이 만료되었습니다';
	@override String get nickname_cannot_be_empty => '닉네임은 비어 있을 수 없습니다';
	@override String get approved => '승인됨';
	@override String get new_password_length => '새 비밀번호는 최소 6자 이상이어야 합니다';
}

// Path: deposit
class _TranslationsDepositKo implements TranslationsDepositEn {
	_TranslationsDepositKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get deposit_usd => 'USD 입금';
	@override String get select_method => '방법 선택';
	@override String get deposited_note => '입금된 USD는 출금에 사용할 수 없습니다';
	@override String get on_chain_deposit => '온체인 입금';
	@override String get binance_pay => 'Binance Pay';
	@override String get network => '네트워크';
	@override String get share => '공유';
	@override String get select_network => '네트워크 선택';
	@override String get fee => '수수료';
	@override String get est_arrival => '예상 도착';
	@override String get address => '주소';
	@override String get address_copied => '주소가 클립보드에 복사되었습니다';
	@override String get minimum_deposit => '최소 입금액';
	@override String get contract_address => '계약 주소';
	@override String get send_only_network => '이 주소로 {network} 자산만 보내세요. 다른 자산을 보내면 영구적인 손실이 발생할 수 있습니다.';
}

// Path: send
class _TranslationsSendKo implements TranslationsSendEn {
	_TranslationsSendKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get scan_qr_code => 'QR 코드 스캔';
	@override String get scan_qr_to_transfer => 'QR 코드를 스캔하여 전송';
	@override String get receive => '수신';
	@override String get gallery => '갤러리';
	@override String get select_country => '국가 선택';
	@override String get bank_account => '은행 계좌';
	@override String get country_region => '국가/지역';
	@override String get next => '다음';
	@override String get set_amount => '금액 설정';
	@override String get continue_action => '계속';
	@override String get share_qr_code => 'QR 코드 공유';
	@override String get scan_to_pay => 'Blonix 앱으로 스캔하여 결제';
	@override String get receive_crypto_wallet => 'Blonix 사용자로부터 지갑에 암호화폐 수신';
	@override String get receive_crypto_pay => 'Blonix 앱에서 암호화폐를 받아 결제';
	@override String get edit_amount => '금액 편집';
	@override String get add_recipient => '수신인 추가';
	@override String get recipient_name => '수신인 이름';
	@override String get enter_name => '이름 입력';
	@override String get bank_name => '은행 이름';
	@override String get enter_bank_name => '은행 이름 입력';
	@override String get swift_code => 'SWIFT 코드';
	@override String get enter_swift_code => 'SWIFT 코드 입력';
	@override String get account_number => '계좌 번호';
	@override String get enter_account_number => '계좌 번호 입력';
	@override late final _TranslationsSendShareLabelsKo share_labels = _TranslationsSendShareLabelsKo._(_root);
	@override String get qr_default_title => 'BLONIX';
	@override String get qr_default_subtitle => '저장';
	@override String get payment_qr_code_subject => 'BLONIX 결제 QR 코드';
	@override String get pay_me_via_blonix => 'BLONIX를 통해 {amount} {tokenSymbol}를 지불해주세요';
}

// Path: referral
class _TranslationsReferralKo implements TranslationsReferralEn {
	_TranslationsReferralKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get invite_friends => '친구 초대';
	@override String get invite_now => '지금 초대';
	@override String get how_to_refer => '추천 방법';
	@override String get refer_earn_up_to => '추천하고 최대까지 벌기 \n';
	@override String get commission_label => '수수료';
	@override String get share_referral_link => '추천 링크를 공유하고 USDT 보상을 받기 시작하세요';
	@override String get claim => '청구';
	@override String get ready_to_claim => '청구 준비 완료';
	@override String get referral_code => '추천 코드';
	@override String get referral_link => '추천 링크';
	@override String get referral_rules => '추천 규칙';
	@override late final _TranslationsReferralRulesKo rules = _TranslationsReferralRulesKo._(_root);
}

// Path: onboarding.page1
class _TranslationsOnboardingPage1Ko implements TranslationsOnboardingPage1En {
	_TranslationsOnboardingPage1Ko._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '빠르고 쉬운 암호화폐\n결제 솔루션.';
	@override String get description => '디지털 뱅크를 통한\n지출 방법 및 재무 관리';
}

// Path: onboarding.page2
class _TranslationsOnboardingPage2Ko implements TranslationsOnboardingPage2En {
	_TranslationsOnboardingPage2Ko._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '손끝에서 이루어지는\n안전한 거래';
	@override String get description => '디지털 뱅크를 통한\n지출 방법 및 재무 관리';
}

// Path: onboarding.page3
class _TranslationsOnboardingPage3Ko implements TranslationsOnboardingPage3En {
	_TranslationsOnboardingPage3Ko._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '암호화폐 포트폴리오를\n쉽게 관리하세요';
	@override String get description => '디지털 뱅크를 통한\n지출 방법 및 재무 관리';
}

// Path: auth.sign_in
class _TranslationsAuthSignInKo implements TranslationsAuthSignInEn {
	_TranslationsAuthSignInKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '계정에 로그인';
	@override String get subtitle => '이메일과 비밀번호를 입력하여 로그인하세요';
	@override String get email_hint => 'mailali@gmail.com';
	@override String get email_label => '이메일';
	@override String get password_hint => '***********';
	@override String get password_label => '비밀번호';
	@override String get forgot_password => '비밀번호를 잊으셨나요?';
	@override String get no_account => '계정이 없으신가요? ';
	@override String get or_login_with => '또는 다음으로 로그인';
	@override String get google_title => 'Google';
	@override String get phone_title => '전화번호';
	@override late final _TranslationsAuthSignInValidatorsKo validators = _TranslationsAuthSignInValidatorsKo._(_root);
}

// Path: auth.sign_up
class _TranslationsAuthSignUpKo implements TranslationsAuthSignUpEn {
	_TranslationsAuthSignUpKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '회원가입';
	@override String get subtitle => '계정을 만들어 계속하세요!';
	@override String get repeat_password_hint => '***********';
	@override String get repeat_password_label => '비밀번호 확인';
	@override String get already_account => '이미 계정이 있으신가요? ';
	@override String get any_referral => '추천인이 있으신가요? ';
	@override String get apply_code => '코드 적용';
	@override late final _TranslationsAuthSignUpReferalKo referal = _TranslationsAuthSignUpReferalKo._(_root);
	@override String get or_sign_up_with => '또는 다음으로 가입';
	@override late final _TranslationsAuthSignUpValidatorsKo validators = _TranslationsAuthSignUpValidatorsKo._(_root);
}

// Path: auth.logout_dialog
class _TranslationsAuthLogoutDialogKo implements TranslationsAuthLogoutDialogEn {
	_TranslationsAuthLogoutDialogKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '로그아웃';
	@override String get content => '정말 로그아웃 하시겠습니까?';
}

// Path: auth.biometric
class _TranslationsAuthBiometricKo implements TranslationsAuthBiometricEn {
	_TranslationsAuthBiometricKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonix 잠금 해제';
	@override String subtitle({required Object biometricType}) => '${biometricType}을 사용하여 계정에 액세스';
	@override late final _TranslationsAuthBiometricTypesKo types = _TranslationsAuthBiometricTypesKo._(_root);
	@override String get error_auth => '인증에 실패했습니다. 다시 시도해주세요.';
	@override String get error_generic => '오류가 발생했습니다. 다시 시도해주세요.';
	@override String get try_again => '다시 시도';
}

// Path: auth.forgot_password
class _TranslationsAuthForgotPasswordKo implements TranslationsAuthForgotPasswordEn {
	_TranslationsAuthForgotPasswordKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '비밀번호 찾기';
	@override String get subtitle => '비밀번호 재설정을 위한 OTP를 받으려면 이메일을 입력하세요';
	@override String get send_otp => 'OTP 보내기';
}

// Path: auth.otp
class _TranslationsAuthOtpKo implements TranslationsAuthOtpEn {
	_TranslationsAuthOtpKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '인증';
	@override String get subtitle => '이메일로 인증 코드를 보냈습니다';
	@override String get validator => '유효한 6자리 코드를 입력해주세요';
	@override String get error_missing_password => '등록을 위한 비밀번호 누락';
}

// Path: auth.reset_password
class _TranslationsAuthResetPasswordKo implements TranslationsAuthResetPasswordEn {
	_TranslationsAuthResetPasswordKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '비밀번호 재설정';
	@override String get subtitle => '새 비밀번호를 입력하고 로그인하세요';
	@override String get new_password_label => '새 비밀번호';
	@override String get confirm_password_label => '*새 비밀번호 확인';
	@override String get change_button => '비밀번호 변경';
	@override late final _TranslationsAuthResetPasswordValidatorsKo validators = _TranslationsAuthResetPasswordValidatorsKo._(_root);
}

// Path: auth.mpin
class _TranslationsAuthMpinKo implements TranslationsAuthMpinEn {
	_TranslationsAuthMpinKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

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
class _TranslationsAuthEnterMpinKo implements TranslationsAuthEnterMpinEn {
	_TranslationsAuthEnterMpinKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enter mPin';
	@override String get subtitle => 'Enter mPin to get into the app';
	@override String get enter_mpin_label => 'Enter mPin';
	@override String get forgot_mpin => 'Forgot mPin?';
	@override String get pin_required => 'Please enter your 4-digit PIN';
	@override String get invalid_pin => 'Invalid PIN. Please try again.';
}

// Path: auth.forgot_mpin
class _TranslationsAuthForgotMpinKo implements TranslationsAuthForgotMpinEn {
	_TranslationsAuthForgotMpinKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Forgot mPin';
	@override String get subtitle => 'Reset your security PIN using OTP verification';
	@override String get send_otp => 'Send OTP';
	@override String get send_otp_description => 'We\'ll send an OTP to your registered email to reset your PIN';
	@override String get reset_pin => 'Reset Pin';
}

// Path: auth.phone_login
class _TranslationsAuthPhoneLoginKo implements TranslationsAuthPhoneLoginEn {
	_TranslationsAuthPhoneLoginKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Log In via Phone Number';
	@override String get subtitle => 'Enter your phone number to log in to your account';
	@override String get phone_label => 'Phone Number';
	@override String get phone_hint => 'Enter phone number';
	@override String get send_otp => 'Send OTP';
	@override String get no_account => 'Don\'t have an account? ';
	@override String get otp_subtitle => 'We\'ve sent you the verification code on your phone';
	@override late final _TranslationsAuthPhoneLoginValidatorsKo validators = _TranslationsAuthPhoneLoginValidatorsKo._(_root);
}

// Path: dashboard.apply_card
class _TranslationsDashboardApplyCardKo implements TranslationsDashboardApplyCardEn {
	_TranslationsDashboardApplyCardKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get apply_for => '신청';
	@override String get card_today => '카드 오늘!';
	@override String get subtitle => '오늘 암호화폐 지출 여정을 시작하세요';
	@override String get title => '카드 선택';
	@override late final _TranslationsDashboardApplyCardVirtualCardKo virtual_card = _TranslationsDashboardApplyCardVirtualCardKo._(_root);
	@override late final _TranslationsDashboardApplyCardPhysicalCardKo physical_card = _TranslationsDashboardApplyCardPhysicalCardKo._(_root);
	@override String get apply_button => '카드 신청 • ';
	@override String get price => '10 USD';
	@override late final _TranslationsDashboardApplyCardErrorsKo errors = _TranslationsDashboardApplyCardErrorsKo._(_root);
}

// Path: dashboard.physical_card
class _TranslationsDashboardPhysicalCardKo implements TranslationsDashboardPhysicalCardEn {
	_TranslationsDashboardPhysicalCardKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '지금 실물 카드를 받으세요!';
	@override String get subtitle => '20개 이상의 카드를 선택할 수 있습니다. 지금 카드를 선택하세요!';
}

// Path: dashboard.team_up
class _TranslationsDashboardTeamUpKo implements TranslationsDashboardTeamUpEn {
	_TranslationsDashboardTeamUpKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get deal => '팀 업 딜';
	@override String get title => '팀 업하고\n30% 할인';
	@override String get subtitle => '친구들과 함께하고 할인을 즐기세요';
}

// Path: dashboard.deposit
class _TranslationsDashboardDepositKo implements TranslationsDashboardDepositEn {
	_TranslationsDashboardDepositKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '입금';
	@override String get amount_label => '입금 금액';
	@override String get enter_amount => '금액 입력';
	@override String get min_max_limit => '0.01 USD - 50000 USD';
	@override String get button => '송금';
	@override String get get_code => '코드 받기';
	@override String get code_subtitle => 'QR 코드를 스캔하여 입금';
	@override String get copy_address => '주소 복사';
	@override String get save_image => '이미지 저장';
	@override String get deposit_code_title => '입금 코드';
	@override String get enter_code_label => '입금 코드 입력';
	@override String get code_hint => '코드';
	@override String get coming_soon => '곧 출시';
	@override late final _TranslationsDashboardDepositSelectCurrencyKo select_currency = _TranslationsDashboardDepositSelectCurrencyKo._(_root);
}

// Path: dashboard.send
class _TranslationsDashboardSendKo implements TranslationsDashboardSendEn {
	_TranslationsDashboardSendKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonix 사용자에게 전송';
	@override String get new_recipient => '새 수신자';
	@override String get recent_recipient => '최근 수신자';
	@override String get no_data => '데이터 없음';
	@override String get next => '다음';
	@override String get receive => '받기';
	@override late final _TranslationsDashboardSendTransferAmountKo transfer_amount = _TranslationsDashboardSendTransferAmountKo._(_root);
	@override String get recipient => '수신자';
	@override String get success_title => '성공적으로 전송됨';
	@override late final _TranslationsDashboardSendSendToBlonixUserKo send_to_blonix_user = _TranslationsDashboardSendSendToBlonixUserKo._(_root);
	@override late final _TranslationsDashboardSendPayoutKo payout = _TranslationsDashboardSendPayoutKo._(_root);
	@override String get add_recipient => '수신인 추가';
	@override String get recipient_name => '수신인 이름';
	@override String get enter_name => '이름 입력';
	@override String get bank_name => '은행 이름';
	@override String get enter_bank_name => '은행 이름 입력';
	@override String get swift_code => 'SWIFT 코드';
	@override String get enter_swift_code => 'SWIFT 코드 입력';
	@override String get account_number => '계좌 번호';
	@override String get enter_account_number => '계좌 번호 입력';
}

// Path: earn.withdraw
class _TranslationsEarnWithdrawKo implements TranslationsEarnWithdrawEn {
	_TranslationsEarnWithdrawKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '출금';
	@override String get enter_amount => '금액 입력';
	@override String get select_network => '네트워크 선택';
	@override String get success_title => '출금 성공';
	@override String get success_subtitle => '출금 요청이 성공적으로 처리되었습니다.';
	@override late final _TranslationsEarnWithdrawOnChainKo on_chain = _TranslationsEarnWithdrawOnChainKo._(_root);
	@override late final _TranslationsEarnWithdrawFiatKo fiat = _TranslationsEarnWithdrawFiatKo._(_root);
}

// Path: profile.referral
class _TranslationsProfileReferralKo implements TranslationsProfileReferralEn {
	_TranslationsProfileReferralKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '추천';
	@override String get subtitle => '추천하고 최대 40% 커미션 획득.';
}

// Path: profile.security
class _TranslationsProfileSecurityKo implements TranslationsProfileSecurityEn {
	_TranslationsProfileSecurityKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get header => '보안 설정';
	@override String get title => '보안';
	@override String get status => '중간';
	@override String get app_lock_desc => '앱 잠금은 생체 인식 잠금 해제 및 제스처 비밀번호를 지원합니다. 활성화한 잠금 해제 방법을 사용하여 권한을 확인합니다.';
}

// Path: profile.payment
class _TranslationsProfilePaymentKo implements TranslationsProfilePaymentEn {
	_TranslationsProfilePaymentKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get header => '결제 설정';
	@override String get priority => '결제 우선순위';
	@override String get account_priority => '계좌 우선순위';
	@override String get low_balance => '잔액 부족 알림';
}

// Path: profile.general
class _TranslationsProfileGeneralKo implements TranslationsProfileGeneralEn {
	_TranslationsProfileGeneralKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get header => '일반';
	@override String get settings => '설정';
	@override String get language => '언어';
	@override String get support => '지원 센터';
	@override String get community => '커뮤니티';
	@override String get share => '공유';
	@override String get about => '회사 소개';
	@override String get terms_and_conditions => '이용약관';
	@override String get privacy_policy => '개인정보 처리방침';
}

// Path: profile.action
class _TranslationsProfileActionKo implements TranslationsProfileActionEn {
	_TranslationsProfileActionKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get logout => '로그아웃';
}

// Path: verification.intro
class _TranslationsVerificationIntroKo implements TranslationsVerificationIntroEn {
	_TranslationsVerificationIntroKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '신분증, 얼굴 스캔,\n서류 확인을\n준비하세요';
	@override String get id_scan_title => 'ID 스캔';
	@override String get id_scan_desc => '선명하고 완전한 이미지를 캡처하십시오';
	@override String get face_scan_title => '얼굴 스캔';
	@override String get face_scan_desc => '셀카가 신분증 사진과 명확하게 일치하는지 확인하십시오';
	@override String get button => '인증 시작';
}

// Path: verification.form
class _TranslationsVerificationFormKo implements TranslationsVerificationFormEn {
	_TranslationsVerificationFormKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => 'ID 스캔';
	@override String get subtitle => '다음 세부 정보를 입력하십시오';
	@override String get first_name => '이름';
	@override String get last_name => '성';
	@override String get dob => '생년월일';
	@override String get nationality => '국적';
	@override String get id_type => 'ID 유형';
	@override String get id_number => 'ID 번호';
	@override String get address => '주소';
	@override String get city => '도시';
	@override String get country => '국가';
	@override String get post_code => '우편 번호';
	@override late final _TranslationsVerificationFormHintKo hint = _TranslationsVerificationFormHintKo._(_root);
	@override String get button => '계속';
}

// Path: verification.scan
class _TranslationsVerificationScanKo implements TranslationsVerificationScanEn {
	_TranslationsVerificationScanKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title_id => 'ID 스캔';
	@override String get desc_id => '선명하고 완전한 이미지를 캡처하십시오';
	@override String get title_face => '얼굴 스캔';
	@override String get desc_face => '셀카가 신분증 사진과 명확하게 일치하는지 확인하십시오';
	@override String get step_front => '앞면';
	@override String get step_back => '뒷면';
	@override String get upload_hint => '신분증 앞면의 선명한 사진을 업로드하십시오';
	@override String get confirm => '이미지로 계속하시겠습니까?';
	@override String get capture_image => '이미지 캡처';
	@override String get capture_face => '얼굴 캡처';
	@override String get take_again => '다시 찍기';
	@override String get continue_action => '계속';
	@override String get upload_id_back => '신분증 뒷면 이미지를 업로드하세요';
	@override String get upload_id_front => '신분증 앞면 이미지를 업로드하세요';
}

// Path: verification.steps
class _TranslationsVerificationStepsKo implements TranslationsVerificationStepsEn {
	_TranslationsVerificationStepsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get follow_steps => '계정을 확인하는 단계를 따르세요';
	@override String get personal_information => '개인 정보';
	@override String get kContinue => '계속';
	@override String get start_over => '처음부터 다시 시작';
	@override String get go_to_home => '홈으로 이동';
	@override String get liveness_check => '라이브니스 확인';
	@override String get follow_instructions => '화면의 지시사항을 따르세요.';
	@override String get camera => '카메라';
	@override String get gallery => '갤러리';
	@override String get coming_soon => '곧 출시';
	@override String get step_coming_soon => '단계 {currentStep} 곧 출시';
	@override String get verified => '확인됨';
	@override String get in_progress => '진행 중';
	@override String get rejected => '거절됨';
	@override String get verified_success => '신원이 성공적으로 확인되었습니다.';
	@override String get verification_under_process => '확인 처리 중입니다. 곧 알려드리겠습니다';
	@override String get verification_rejected => '인증이 거절되었습니다. 도움이 필요하시면 지원팀에 문의하세요.';
	@override String get facial_recognition => '얼굴 인식';
	@override String get continue_action => '계속';
	@override String get kyc_submitted_successfully => 'KYC가 성공적으로 제출되었습니다';
}

// Path: bind_card.points
class _TranslationsBindCardPointsKo implements TranslationsBindCardPointsEn {
	_TranslationsBindCardPointsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get p1 => '1. 카드를 바인딩하면 자동으로 활성화됩니다. 잔액 부족 및 위험 관리 트리거로 인한 거래 실패를 방지하려면 사용하기 전에 충전하십시오.';
	@override String get p2 => '2. 정보가 올바른지 확인하십시오. 카드를 성공적으로 추가하면 인증 정보가 이 카드에 바인딩됩니다.';
	@override String get p3 => '3. 활성화 코드는 포장에 있습니다. 활성화하기 전에 포장을 버리지 마십시오!';
}

// Path: security.security_level
class _TranslationsSecuritySecurityLevelKo implements TranslationsSecuritySecurityLevelEn {
	_TranslationsSecuritySecurityLevelKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '보안 수준';
	@override String get subtitle => '계정 보안 강화';
}

// Path: security.authentication_methods
class _TranslationsSecurityAuthenticationMethodsKo implements TranslationsSecurityAuthenticationMethodsEn {
	_TranslationsSecurityAuthenticationMethodsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '인증 방법';
	@override String get passkey => '패스키';
	@override String get google_authenticator => 'Google OTP';
	@override String get email => '이메일';
	@override String get phone => '전화';
}

// Path: security.phone_authentication
class _TranslationsSecurityPhoneAuthenticationKo implements TranslationsSecurityPhoneAuthenticationEn {
	_TranslationsSecurityPhoneAuthenticationKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get add_phone_number => '전화번호 추가';
	@override String get change_phone_number => '전화번호 변경';
	@override String get no_phone_number => '전화번호가 추가되지 않았습니다';
	@override String get phone_number_label => '전화번호';
	@override String get phone_number_hint => '전화번호 입력';
	@override String get phone_required => '전화번호를 입력해주세요';
	@override String get phone_invalid => '유효한 전화번호를 입력해주세요';
	@override String get verify_update => '확인 및 업데이트';
}

// Path: security.advanced_security
class _TranslationsSecurityAdvancedSecurityKo implements TranslationsSecurityAdvancedSecurityEn {
	_TranslationsSecurityAdvancedSecurityKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '고급 보안';
	@override String get devices => '기기';
	@override String get change_password => '비밀번호 변경';
	@override String get app_lock => '앱 잠금';
	@override String get card_privacy_control => '카드 개인 정보 관리';
	@override String get device => '기기';
	@override String get no_devices_found => '기기를 찾을 수 없습니다';
	@override String get device_warning => '비정상적인 활동을 감지하면 계정 보안을 위해 즉시 비밀번호를 업데이트하세요. 업데이트 후 모든 기기에서 로그아웃됩니다.';
	@override String get remove_device_confirm => '이 기기를 제거하시겠습니까? 이 작업은 실행 취소할 수 없습니다.';
	@override String get remove_device => '기기 제거';
	@override String get removing => '제거 중...';
	@override String get remove => '제거';
	@override String get logout_from_all_devices => '모든 기기에서 로그아웃';
	@override String get app_lock_desc => '앱 잠금은 생체 인식 잠금 해제 및 제스처 비밀번호를 지원합니다. 활성화한 잠금 해제 방법을 사용하여 권한을 확인합니다.';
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
class _TranslationsSecurityAccountManagementKo implements TranslationsSecurityAccountManagementEn {
	_TranslationsSecurityAccountManagementKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '계정 관리';
	@override String get account_enabled => '계정 활성화됨';
	@override String get delete_account => '계정 삭제';
}

// Path: cards.actions
class _TranslationsCardsActionsKo implements TranslationsCardsActionsEn {
	_TranslationsCardsActionsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get top_up => '충전';
	@override String get view => '보기';
	@override String get settings => '설정';
	@override String get new_card => '새 카드';
}

// Path: cards.top_up
class _TranslationsCardsTopUpKo implements TranslationsCardsTopUpEn {
	_TranslationsCardsTopUpKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '충전';
	@override String get amount_label => '충전 금액';
	@override String get min_amount => '최소 10 USD';
	@override String get fees => '수수료';
	@override String get received_amount => '수신 금액';
	@override String get confirm => '확인';
	@override String get max => '최대';
	@override String get success => '입금 성공';
	@override String get error_generic => '문제가 발생했습니다';
}

// Path: cards.details
class _TranslationsCardsDetailsKo implements TranslationsCardsDetailsEn {
	_TranslationsCardsDetailsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '카드 세부정보';
	@override String get security_info_title => '보안 정보';
	@override String get security_info_desc => '이 세부정보는 안전하게 검색되며 이 화면을 떠날 때까지만 표시됩니다.';
	@override String get copy_number => '카드 번호';
	@override String get copy_expiry => '만료일';
	@override String get copy_cvv => 'CVV 코드';
	@override String copied_success({required Object label}) => '${label}이 클립보드에 복사되었습니다';
}

// Path: cards.days
class _TranslationsCardsDaysKo implements TranslationsCardsDaysEn {
	_TranslationsCardsDaysKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get monday => '월요일';
	@override String get tuesday => '화요일';
	@override String get wednesday => '수요일';
	@override String get thursday => '목요일';
	@override String get friday => '금요일';
	@override String get saturday => '토요일';
	@override String get sunday => '일요일';
}

// Path: cards.months
class _TranslationsCardsMonthsKo implements TranslationsCardsMonthsEn {
	_TranslationsCardsMonthsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get jan => '1월';
	@override String get feb => '2월';
	@override String get mar => '3월';
	@override String get apr => '4월';
	@override String get may => '5월';
	@override String get jun => '6월';
	@override String get jul => '7월';
	@override String get aug => '8월';
	@override String get sep => '9월';
	@override String get oct => '10월';
	@override String get nov => '11월';
	@override String get dec => '12월';
}

// Path: cards.transaction_status
class _TranslationsCardsTransactionStatusKo implements TranslationsCardsTransactionStatusEn {
	_TranslationsCardsTransactionStatusKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get authorization => '승인';
	@override String get completed => '완료';
	@override String get refunded => '환불됨';
	@override String get failed => '실패';
}

// Path: cards.card_pin
class _TranslationsCardsCardPinKo implements TranslationsCardsCardPinEn {
	_TranslationsCardsCardPinKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '카드 PIN';
	@override String get error_loading => 'PIN 로드 오류';
	@override String get attention => '주의';
	@override String get pin_required => 'ATM 출금 또는 오프라인 거래에는 PIN이 필요합니다.';
	@override String get do_not_share => '카드 보안을 보호하기 위해 PIN을 다른 사람과 공유하지 마세요.';
	@override String get change_limit => 'PIN 코드는 6개월에 한 번만 변경할 수 있습니다.';
	@override String get change_pin => 'PIN 변경';
}

// Path: cards.transaction_detail
class _TranslationsCardsTransactionDetailKo implements TranslationsCardsTransactionDetailEn {
	_TranslationsCardsTransactionDetailKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '거래 세부정보';
	@override String get no_details => '거래 세부정보를 사용할 수 없습니다';
	@override String get retry => '다시 시도';
	@override String get session_expired => '세션 만료';
	@override String get payment_account => '결제 계정';
	@override String get payment_method => '결제 방법';
	@override String get credit_account => '신용 계정';
	@override String get transaction_events => '거래 이벤트';
	@override String get date => '날짜';
	@override String get card_number => '카드 번호';
	@override String get mcc => 'MCC';
	@override String get eating_place => '식사 장소';
	@override String get type => '유형';
	@override String get channel => '채널';
	@override String get merchant_country => '가맹점 국가';
	@override String get transaction_id => '거래 ID';
	@override String get principal => '원금';
	@override String get reversal => '취소';
	@override String get refund => '환불';
}

// Path: cards.card_actions
class _TranslationsCardsCardActionsKo implements TranslationsCardsCardActionsEn {
	_TranslationsCardsCardActionsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get apply_physical => '실물 카드 신청';
	@override String get apply_physical_subtitle => '실물 카드를 온라인으로 등록\nATM 출금 및 POS 거래 지원';
	@override String get apply_virtual => '가상 카드 신청';
	@override String get apply_virtual_subtitle => '가상 카드를 온라인으로 신청';
	@override String get bind_physical => '실물 카드 연결';
	@override String get bind_physical_subtitle => '오프라인 에이전트로부터 받은\n카드를 활성화';
}

// Path: hub.categories
class _TranslationsHubCategoriesKo implements TranslationsHubCategoriesEn {
	_TranslationsHubCategoriesKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get popular => '인기';
	@override String get card => '카드';
	@override String get transaction => '거래';
	@override String get support => '지원';
}

// Path: hub.items
class _TranslationsHubItemsKo implements TranslationsHubItemsEn {
	_TranslationsHubItemsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get p2p => 'P2P';
	@override String get referral => '추천';
	@override String get gift => '선물';
	@override String get vouchers => '바우처';
	@override String get credit => '신용';
	@override String get withdraw => '출금';
	@override String get apply => '신청';
	@override String get priority => '우선순위';
	@override String get deposit => '입금';
	@override String get earn => '적립';
	@override String get send => '보내기';
	@override String get receive => '받기';
	@override String get scan => '스캔';
	@override String get convert => '변환';
	@override String get alert => '알림';
	@override String get help => '도움말';
	@override String get community => '커뮤니티';
	@override String get chat => '채팅';
}

// Path: send.share_labels
class _TranslationsSendShareLabelsKo implements TranslationsSendShareLabelsEn {
	_TranslationsSendShareLabelsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get save => '저장';
	@override String get x => 'X';
	@override String get telegram => '텔레그램';
	@override String get whatsapp => '왓츠앱';
	@override String get more => '더보기';
}

// Path: referral.rules
class _TranslationsReferralRulesKo implements TranslationsReferralRulesEn {
	_TranslationsReferralRulesKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get how_to_refer_title => '성공적으로 추천하는 방법';
	@override String get how_to_refer_content => '친구들은 등록 시 귀하의 고유 추천 링크를 사용하거나 추천 ID를 입력하여 성공적인 추천을 설정해야 합니다. 추천이 완료되면 변경할 수 없습니다. 사용자가 이미 등록된 후에는 추천 관계를 설정할 수 없습니다.';
	@override String get how_to_earn_title => '커미션 받는 방법';
	@override String get how_to_earn_content => '친구를 추천하면 카드를 활성화할 때 즉시 커미션을 받습니다. 또한 30일 후 정산되는 거래에 대해 지속적인 커미션도 받습니다.\n\n또한 2단계 추천 프로그램을 제공합니다. 친구가 다른 사람을 추천할 때 친구의 수익에 영향을 주지 않으면서 더 많은 커미션을 받을 수 있습니다.';
	@override String get how_to_earn_more_title => '더 많은 커미션 받는 방법';
	@override String get how_to_earn_more_content => '리워드 레벨을 높여 더 많은 커미션을 받으세요.\n\n친구들을 카드 활성화에 초대하고 추천 페이지에서 언제든지 레벨을 확인하세요.';
	@override String get related_statement_title => '관련 성명';
	@override String get related_statement_content => '추천 프로그램의 이용약관은 언제든지 변경될 수 있으니 정기적으로 확인하세요. 이용약관 변경 후에도 계속 친구를 추천하면 새로운 약관에 동의한 것으로 간주됩니다.';
}

// Path: auth.sign_in.validators
class _TranslationsAuthSignInValidatorsKo implements TranslationsAuthSignInValidatorsEn {
	_TranslationsAuthSignInValidatorsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get email_required => '이메일을 입력해주세요';
	@override String get email_invalid => '유효한 이메일을 입력해주세요';
	@override String get password_required => '비밀번호를 입력해주세요';
}

// Path: auth.sign_up.referal
class _TranslationsAuthSignUpReferalKo implements TranslationsAuthSignUpReferalEn {
	_TranslationsAuthSignUpReferalKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get do_you_have_a_referral_code => '추천 코드가 있으신가요?';
	@override String get enter_your_referral_code => '추천 코드를 입력하여 보상을 받으세요';
	@override String get enter_referral_code => '추천 코드 입력 ';
	@override String get kContinue => '계속';
	@override String get congratulations => '축하합니다!';
	@override String get you_have_earned => '획득하셨습니다';
}

// Path: auth.sign_up.validators
class _TranslationsAuthSignUpValidatorsKo implements TranslationsAuthSignUpValidatorsEn {
	_TranslationsAuthSignUpValidatorsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get password_length => '비밀번호는 최소 6자여야 합니다';
	@override String get repeat_password_required => '비밀번호를 다시 입력해주세요';
	@override String get password_mismatch => '비밀번호가 일치하지 않습니다';
}

// Path: auth.biometric.types
class _TranslationsAuthBiometricTypesKo implements TranslationsAuthBiometricTypesEn {
	_TranslationsAuthBiometricTypesKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get face_id => 'Face ID';
	@override String get fingerprint => '지문';
	@override String get biometric => '생체 인식';
}

// Path: auth.reset_password.validators
class _TranslationsAuthResetPasswordValidatorsKo implements TranslationsAuthResetPasswordValidatorsEn {
	_TranslationsAuthResetPasswordValidatorsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get required => '새 비밀번호를 입력해주세요';
	@override String get confirm_required => '비밀번호를 확인해주세요';
	@override String get mismatch => '비밀번호가 일치하지 않습니다';
}

// Path: auth.phone_login.validators
class _TranslationsAuthPhoneLoginValidatorsKo implements TranslationsAuthPhoneLoginValidatorsEn {
	_TranslationsAuthPhoneLoginValidatorsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get phone_required => 'Please enter your phone number';
	@override String get phone_invalid => 'Please enter a valid phone number';
}

// Path: dashboard.apply_card.virtual_card
class _TranslationsDashboardApplyCardVirtualCardKo implements TranslationsDashboardApplyCardVirtualCardEn {
	_TranslationsDashboardApplyCardVirtualCardKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '가상 카드';
	@override String get subtitle => '온라인 또는 매장에서 비접촉 결제';
}

// Path: dashboard.apply_card.physical_card
class _TranslationsDashboardApplyCardPhysicalCardKo implements TranslationsDashboardApplyCardPhysicalCardEn {
	_TranslationsDashboardApplyCardPhysicalCardKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '실물 카드';
	@override String get subtitle => '탭 & 결제 • ATM 출금';
}

// Path: dashboard.apply_card.errors
class _TranslationsDashboardApplyCardErrorsKo implements TranslationsDashboardApplyCardErrorsEn {
	_TranslationsDashboardApplyCardErrorsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get virtual_limit => '가상 카드는 최대 2개까지 보유할 수 있습니다.';
	@override String get physical_limit => '실물 카드는 최대 3개까지 보유할 수 있습니다.';
	@override String get kyc_required => '카드를 신청하려면 신원 확인(KYC)을 완료해 주세요.';
}

// Path: dashboard.deposit.select_currency
class _TranslationsDashboardDepositSelectCurrencyKo implements TranslationsDashboardDepositSelectCurrencyEn {
	_TranslationsDashboardDepositSelectCurrencyKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '통화 선택';
	@override late final _TranslationsDashboardDepositSelectCurrencyTabsKo tabs = _TranslationsDashboardDepositSelectCurrencyTabsKo._(_root);
	@override late final _TranslationsDashboardDepositSelectCurrencyLocalDescKo local_desc = _TranslationsDashboardDepositSelectCurrencyLocalDescKo._(_root);
}

// Path: dashboard.send.transfer_amount
class _TranslationsDashboardSendTransferAmountKo implements TranslationsDashboardSendTransferAmountEn {
	_TranslationsDashboardSendTransferAmountKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '이체 금액';
	@override String get available => '사용 가능 잔액';
	@override String get add_note => '메모 추가';
	@override String get confirm => '확인';
}

// Path: dashboard.send.send_to_blonix_user
class _TranslationsDashboardSendSendToBlonixUserKo implements TranslationsDashboardSendSendToBlonixUserEn {
	_TranslationsDashboardSendSendToBlonixUserKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonix 사용자에게 전송';
	@override String get subtitle => '빠른 내부 전송, UID/이메일/전화로 전송';
}

// Path: dashboard.send.payout
class _TranslationsDashboardSendPayoutKo implements TranslationsDashboardSendPayoutEn {
	_TranslationsDashboardSendPayoutKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '법정화폐 지급';
	@override String get subtitle => '암호화폐를 보내고 은행 계좌 또는 전자 지갑에서 법정화폐를 받으세요';
	@override String get amount_label => '전송할 금액';
	@override String get recipient_label => '수신자가 받는 금액';
	@override String get receive_with => '로 받기';
	@override String get select_recipient => '수신자 선택/추가';
	@override String get fee => '수수료';
	@override String get estimated_arrival => '예상 도착 ';
	@override String get check_recipient => '확인할 수신자 선택';
	@override String get error_amount => '유효한 금액을 입력하세요';
	@override String get available => '사용 가능 0 USDT';
}

// Path: earn.withdraw.on_chain
class _TranslationsEarnWithdrawOnChainKo implements TranslationsEarnWithdrawOnChainEn {
	_TranslationsEarnWithdrawOnChainKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '온체인 출금';
	@override String get subtitle => '외부 지갑 주소로 암호화폐 전송';
}

// Path: earn.withdraw.fiat
class _TranslationsEarnWithdrawFiatKo implements TranslationsEarnWithdrawFiatEn {
	_TranslationsEarnWithdrawFiatKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '법정화폐 지급';
	@override String get subtitle => '암호화폐를 출금하고 은행 계좌로 법정화폐 수령';
}

// Path: verification.form.hint
class _TranslationsVerificationFormHintKo implements TranslationsVerificationFormHintEn {
	_TranslationsVerificationFormHintKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get first_name => '이름 입력';
	@override String get last_name => '성 입력';
	@override String get date => '날짜 선택';
	@override String get nationality => '국적 선택';
	@override String get id_type => 'ID 유형 선택';
	@override String get id_number => 'ID 번호 입력';
	@override String get address => '주소 입력';
	@override String get city => '도시 입력';
	@override String get country => '국가 입력';
	@override String get post_code => '우편 번호 입력';
}

// Path: dashboard.deposit.select_currency.tabs
class _TranslationsDashboardDepositSelectCurrencyTabsKo implements TranslationsDashboardDepositSelectCurrencyTabsEn {
	_TranslationsDashboardDepositSelectCurrencyTabsKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get all => '전체';
	@override String get crypto => '암호화폐';
	@override String get local => '현지 통화';
}

// Path: dashboard.deposit.select_currency.local_desc
class _TranslationsDashboardDepositSelectCurrencyLocalDescKo implements TranslationsDashboardDepositSelectCurrencyLocalDescEn {
	_TranslationsDashboardDepositSelectCurrencyLocalDescKo._(this._root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get sort_code => '정렬 코드 및 계좌 번호';
	@override String get iban => 'IBAN 및 Swift/BIC';
}

/// The flat map containing all translations for locale <ko>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsKo {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'welcome.title' => 'Blonix에 오신 것을 환영합니다',
			'onboarding.page1.title' => '빠르고 쉬운 암호화폐\n결제 솔루션.',
			'onboarding.page1.description' => '디지털 뱅크를 통한\n지출 방법 및 재무 관리',
			'onboarding.page2.title' => '손끝에서 이루어지는\n안전한 거래',
			'onboarding.page2.description' => '디지털 뱅크를 통한\n지출 방법 및 재무 관리',
			'onboarding.page3.title' => '암호화폐 포트폴리오를\n쉽게 관리하세요',
			'onboarding.page3.description' => '디지털 뱅크를 통한\n지출 방법 및 재무 관리',
			'buttons.get_started' => '시작하기',
			'buttons.login' => '로그인',
			'buttons.continue_action' => '계속',
			'buttons.sign_up' => '회원가입',
			'buttons.register' => '등록',
			'buttons.send' => '보내기',
			'buttons.deposit' => '입금',
			'buttons.scan' => '스캔',
			'buttons.earn' => '수익',
			'buttons.more' => '더보기',
			'buttons.apply_now' => '지금 신청',
			'buttons.go_referral' => '추천으로 이동',
			'buttons.cancel' => '취소',
			'buttons.logout' => '로그아웃',
			'buttons.withdraw' => '출금',
			'auth.sign_in.title' => '계정에 로그인',
			'auth.sign_in.subtitle' => '이메일과 비밀번호를 입력하여 로그인하세요',
			'auth.sign_in.email_hint' => 'mailali@gmail.com',
			'auth.sign_in.email_label' => '이메일',
			'auth.sign_in.password_hint' => '***********',
			'auth.sign_in.password_label' => '비밀번호',
			'auth.sign_in.forgot_password' => '비밀번호를 잊으셨나요?',
			'auth.sign_in.no_account' => '계정이 없으신가요? ',
			'auth.sign_in.or_login_with' => '또는 다음으로 로그인',
			'auth.sign_in.google_title' => 'Google',
			'auth.sign_in.phone_title' => '전화번호',
			'auth.sign_in.validators.email_required' => '이메일을 입력해주세요',
			'auth.sign_in.validators.email_invalid' => '유효한 이메일을 입력해주세요',
			'auth.sign_in.validators.password_required' => '비밀번호를 입력해주세요',
			'auth.sign_up.title' => '회원가입',
			'auth.sign_up.subtitle' => '계정을 만들어 계속하세요!',
			'auth.sign_up.repeat_password_hint' => '***********',
			'auth.sign_up.repeat_password_label' => '비밀번호 확인',
			'auth.sign_up.already_account' => '이미 계정이 있으신가요? ',
			'auth.sign_up.any_referral' => '추천인이 있으신가요? ',
			'auth.sign_up.apply_code' => '코드 적용',
			'auth.sign_up.referal.do_you_have_a_referral_code' => '추천 코드가 있으신가요?',
			'auth.sign_up.referal.enter_your_referral_code' => '추천 코드를 입력하여 보상을 받으세요',
			'auth.sign_up.referal.enter_referral_code' => '추천 코드 입력 ',
			'auth.sign_up.referal.kContinue' => '계속',
			'auth.sign_up.referal.congratulations' => '축하합니다!',
			'auth.sign_up.referal.you_have_earned' => '획득하셨습니다',
			'auth.sign_up.or_sign_up_with' => '또는 다음으로 가입',
			'auth.sign_up.validators.password_length' => '비밀번호는 최소 6자여야 합니다',
			'auth.sign_up.validators.repeat_password_required' => '비밀번호를 다시 입력해주세요',
			'auth.sign_up.validators.password_mismatch' => '비밀번호가 일치하지 않습니다',
			'auth.logout_dialog.title' => '로그아웃',
			'auth.logout_dialog.content' => '정말 로그아웃 하시겠습니까?',
			'auth.biometric.title' => 'Blonix 잠금 해제',
			'auth.biometric.subtitle' => ({required Object biometricType}) => '${biometricType}을 사용하여 계정에 액세스',
			'auth.biometric.types.face_id' => 'Face ID',
			'auth.biometric.types.fingerprint' => '지문',
			'auth.biometric.types.biometric' => '생체 인식',
			'auth.biometric.error_auth' => '인증에 실패했습니다. 다시 시도해주세요.',
			'auth.biometric.error_generic' => '오류가 발생했습니다. 다시 시도해주세요.',
			'auth.biometric.try_again' => '다시 시도',
			'auth.forgot_password.title' => '비밀번호 찾기',
			'auth.forgot_password.subtitle' => '비밀번호 재설정을 위한 OTP를 받으려면 이메일을 입력하세요',
			'auth.forgot_password.send_otp' => 'OTP 보내기',
			'auth.otp.title' => '인증',
			'auth.otp.subtitle' => '이메일로 인증 코드를 보냈습니다',
			'auth.otp.validator' => '유효한 6자리 코드를 입력해주세요',
			'auth.otp.error_missing_password' => '등록을 위한 비밀번호 누락',
			'auth.reset_password.title' => '비밀번호 재설정',
			'auth.reset_password.subtitle' => '새 비밀번호를 입력하고 로그인하세요',
			'auth.reset_password.new_password_label' => '새 비밀번호',
			'auth.reset_password.confirm_password_label' => '*새 비밀번호 확인',
			'auth.reset_password.change_button' => '비밀번호 변경',
			'auth.reset_password.validators.required' => '새 비밀번호를 입력해주세요',
			'auth.reset_password.validators.confirm_required' => '비밀번호를 확인해주세요',
			'auth.reset_password.validators.mismatch' => '비밀번호가 일치하지 않습니다',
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
			'dashboard.title' => '내 대시보드',
			'dashboard.total_balance' => '총 잔액',
			'dashboard.transaction_history' => '거래 내역',
			'dashboard.monthly' => '월간',
			'dashboard.apply_card.apply_for' => '신청',
			'dashboard.apply_card.card_today' => '카드 오늘!',
			'dashboard.apply_card.subtitle' => '오늘 암호화폐 지출 여정을 시작하세요',
			'dashboard.apply_card.title' => '카드 선택',
			'dashboard.apply_card.virtual_card.title' => '가상 카드',
			'dashboard.apply_card.virtual_card.subtitle' => '온라인 또는 매장에서 비접촉 결제',
			'dashboard.apply_card.physical_card.title' => '실물 카드',
			'dashboard.apply_card.physical_card.subtitle' => '탭 & 결제 • ATM 출금',
			'dashboard.apply_card.apply_button' => '카드 신청 • ',
			'dashboard.apply_card.price' => '10 USD',
			'dashboard.apply_card.errors.virtual_limit' => '가상 카드는 최대 2개까지 보유할 수 있습니다.',
			'dashboard.apply_card.errors.physical_limit' => '실물 카드는 최대 3개까지 보유할 수 있습니다.',
			'dashboard.apply_card.errors.kyc_required' => '카드를 신청하려면 신원 확인(KYC)을 완료해 주세요.',
			'dashboard.physical_card.title' => '지금 실물 카드를 받으세요!',
			'dashboard.physical_card.subtitle' => '20개 이상의 카드를 선택할 수 있습니다. 지금 카드를 선택하세요!',
			'dashboard.team_up.deal' => '팀 업 딜',
			'dashboard.team_up.title' => '팀 업하고\n30% 할인',
			'dashboard.team_up.subtitle' => '친구들과 함께하고 할인을 즐기세요',
			'dashboard.deposit.title' => '입금',
			'dashboard.deposit.amount_label' => '입금 금액',
			'dashboard.deposit.enter_amount' => '금액 입력',
			'dashboard.deposit.min_max_limit' => '0.01 USD - 50000 USD',
			'dashboard.deposit.button' => '송금',
			'dashboard.deposit.get_code' => '코드 받기',
			'dashboard.deposit.code_subtitle' => 'QR 코드를 스캔하여 입금',
			'dashboard.deposit.copy_address' => '주소 복사',
			'dashboard.deposit.save_image' => '이미지 저장',
			'dashboard.deposit.deposit_code_title' => '입금 코드',
			'dashboard.deposit.enter_code_label' => '입금 코드 입력',
			'dashboard.deposit.code_hint' => '코드',
			'dashboard.deposit.coming_soon' => '곧 출시',
			'dashboard.deposit.select_currency.title' => '통화 선택',
			'dashboard.deposit.select_currency.tabs.all' => '전체',
			'dashboard.deposit.select_currency.tabs.crypto' => '암호화폐',
			'dashboard.deposit.select_currency.tabs.local' => '현지 통화',
			'dashboard.deposit.select_currency.local_desc.sort_code' => '정렬 코드 및 계좌 번호',
			'dashboard.deposit.select_currency.local_desc.iban' => 'IBAN 및 Swift/BIC',
			'dashboard.send.title' => 'Blonix 사용자에게 전송',
			'dashboard.send.new_recipient' => '새 수신자',
			'dashboard.send.recent_recipient' => '최근 수신자',
			'dashboard.send.no_data' => '데이터 없음',
			'dashboard.send.next' => '다음',
			'dashboard.send.receive' => '받기',
			'dashboard.send.transfer_amount.title' => '이체 금액',
			'dashboard.send.transfer_amount.available' => '사용 가능 잔액',
			'dashboard.send.transfer_amount.add_note' => '메모 추가',
			'dashboard.send.transfer_amount.confirm' => '확인',
			'dashboard.send.recipient' => '수신자',
			'dashboard.send.success_title' => '성공적으로 전송됨',
			'dashboard.send.send_to_blonix_user.title' => 'Blonix 사용자에게 전송',
			'dashboard.send.send_to_blonix_user.subtitle' => '빠른 내부 전송, UID/이메일/전화로 전송',
			'dashboard.send.payout.title' => '법정화폐 지급',
			'dashboard.send.payout.subtitle' => '암호화폐를 보내고 은행 계좌 또는 전자 지갑에서 법정화폐를 받으세요',
			'dashboard.send.payout.amount_label' => '전송할 금액',
			'dashboard.send.payout.recipient_label' => '수신자가 받는 금액',
			'dashboard.send.payout.receive_with' => '로 받기',
			'dashboard.send.payout.select_recipient' => '수신자 선택/추가',
			'dashboard.send.payout.fee' => '수수료',
			'dashboard.send.payout.estimated_arrival' => '예상 도착 ',
			'dashboard.send.payout.check_recipient' => '확인할 수신자 선택',
			'dashboard.send.payout.error_amount' => '유효한 금액을 입력하세요',
			'dashboard.send.payout.available' => '사용 가능 0 USDT',
			'dashboard.send.add_recipient' => '수신인 추가',
			'dashboard.send.recipient_name' => '수신인 이름',
			'dashboard.send.enter_name' => '이름 입력',
			'dashboard.send.bank_name' => '은행 이름',
			'dashboard.send.enter_bank_name' => '은행 이름 입력',
			'dashboard.send.swift_code' => 'SWIFT 코드',
			'dashboard.send.enter_swift_code' => 'SWIFT 코드 입력',
			'dashboard.send.account_number' => '계좌 번호',
			'dashboard.send.enter_account_number' => '계좌 번호 입력',
			'earn.withdraw.title' => '출금',
			'earn.withdraw.enter_amount' => '금액 입력',
			'earn.withdraw.select_network' => '네트워크 선택',
			'earn.withdraw.success_title' => '출금 성공',
			'earn.withdraw.success_subtitle' => '출금 요청이 성공적으로 처리되었습니다.',
			'earn.withdraw.on_chain.title' => '온체인 출금',
			'earn.withdraw.on_chain.subtitle' => '외부 지갑 주소로 암호화폐 전송',
			'earn.withdraw.fiat.title' => '법정화폐 지급',
			'earn.withdraw.fiat.subtitle' => '암호화폐를 출금하고 은행 계좌로 법정화폐 수령',
			'profile.title' => '프로필',
			'profile.loading' => '로딩 중...',
			'profile.referral.title' => '추천',
			'profile.referral.subtitle' => '추천하고 최대 40% 커미션 획득.',
			'profile.security.header' => '보안 설정',
			'profile.security.title' => '보안',
			'profile.security.status' => '중간',
			'profile.security.app_lock_desc' => '앱 잠금은 생체 인식 잠금 해제 및 제스처 비밀번호를 지원합니다. 활성화한 잠금 해제 방법을 사용하여 권한을 확인합니다.',
			'profile.payment.header' => '결제 설정',
			'profile.payment.priority' => '결제 우선순위',
			'profile.payment.account_priority' => '계좌 우선순위',
			'profile.payment.low_balance' => '잔액 부족 알림',
			'profile.general.header' => '일반',
			'profile.general.settings' => '설정',
			'profile.general.language' => '언어',
			'profile.general.support' => '지원 센터',
			'profile.general.community' => '커뮤니티',
			'profile.general.share' => '공유',
			'profile.general.about' => '회사 소개',
			'profile.general.terms_and_conditions' => '이용약관',
			'profile.general.privacy_policy' => '개인정보 처리방침',
			'profile.action.logout' => '로그아웃',
			'profile.change_email' => '이메일 변경',
			'profile.new_email_address' => '새 이메일 주소',
			'profile.enter_new_email' => '새 이메일 입력',
			'profile.otp_code' => 'OTP 코드',
			'profile.send_otp' => 'OTP 보내기',
			'profile.verify_update' => '확인 및 업데이트',
			'profile.uid' => 'UID',
			'profile.set_nickname' => '닉네임 설정',
			'profile.enter_nickname' => '닉네임 입력',
			'profile.identity_verification' => '신원 확인',
			'profile.account_verification' => '계정 확인',
			'profile.save' => '저장',
			'profile.delete_account' => '계정 삭제',
			'profile.profile' => '프로필',
			'profile.no_nickname' => '닉네임 없음',
			'profile.uid_label' => 'UID :',
			'profile.uid_copied' => 'UID가 클립보드에 복사되었습니다',
			'verification.title' => '계정 인증',
			'verification.intro.title' => '신분증, 얼굴 스캔,\n서류 확인을\n준비하세요',
			'verification.intro.id_scan_title' => 'ID 스캔',
			'verification.intro.id_scan_desc' => '선명하고 완전한 이미지를 캡처하십시오',
			'verification.intro.face_scan_title' => '얼굴 스캔',
			'verification.intro.face_scan_desc' => '셀카가 신분증 사진과 명확하게 일치하는지 확인하십시오',
			'verification.intro.button' => '인증 시작',
			'verification.form.title' => 'ID 스캔',
			'verification.form.subtitle' => '다음 세부 정보를 입력하십시오',
			'verification.form.first_name' => '이름',
			'verification.form.last_name' => '성',
			'verification.form.dob' => '생년월일',
			'verification.form.nationality' => '국적',
			'verification.form.id_type' => 'ID 유형',
			'verification.form.id_number' => 'ID 번호',
			'verification.form.address' => '주소',
			'verification.form.city' => '도시',
			'verification.form.country' => '국가',
			'verification.form.post_code' => '우편 번호',
			'verification.form.hint.first_name' => '이름 입력',
			'verification.form.hint.last_name' => '성 입력',
			'verification.form.hint.date' => '날짜 선택',
			'verification.form.hint.nationality' => '국적 선택',
			'verification.form.hint.id_type' => 'ID 유형 선택',
			'verification.form.hint.id_number' => 'ID 번호 입력',
			'verification.form.hint.address' => '주소 입력',
			'verification.form.hint.city' => '도시 입력',
			'verification.form.hint.country' => '국가 입력',
			'verification.form.hint.post_code' => '우편 번호 입력',
			'verification.form.button' => '계속',
			'verification.scan.title_id' => 'ID 스캔',
			'verification.scan.desc_id' => '선명하고 완전한 이미지를 캡처하십시오',
			'verification.scan.title_face' => '얼굴 스캔',
			'verification.scan.desc_face' => '셀카가 신분증 사진과 명확하게 일치하는지 확인하십시오',
			'verification.scan.step_front' => '앞면',
			'verification.scan.step_back' => '뒷면',
			'verification.scan.upload_hint' => '신분증 앞면의 선명한 사진을 업로드하십시오',
			'verification.scan.confirm' => '이미지로 계속하시겠습니까?',
			'verification.scan.capture_image' => '이미지 캡처',
			'verification.scan.capture_face' => '얼굴 캡처',
			'verification.scan.take_again' => '다시 찍기',
			'verification.scan.continue_action' => '계속',
			'verification.scan.upload_id_back' => '신분증 뒷면 이미지를 업로드하세요',
			'verification.scan.upload_id_front' => '신분증 앞면 이미지를 업로드하세요',
			'verification.steps.follow_steps' => '계정을 확인하는 단계를 따르세요',
			'verification.steps.personal_information' => '개인 정보',
			'verification.steps.kContinue' => '계속',
			'verification.steps.start_over' => '처음부터 다시 시작',
			'verification.steps.go_to_home' => '홈으로 이동',
			'verification.steps.liveness_check' => '라이브니스 확인',
			'verification.steps.follow_instructions' => '화면의 지시사항을 따르세요.',
			'verification.steps.camera' => '카메라',
			'verification.steps.gallery' => '갤러리',
			'verification.steps.coming_soon' => '곧 출시',
			'verification.steps.step_coming_soon' => '단계 {currentStep} 곧 출시',
			'verification.steps.verified' => '확인됨',
			'verification.steps.in_progress' => '진행 중',
			'verification.steps.rejected' => '거절됨',
			'verification.steps.verified_success' => '신원이 성공적으로 확인되었습니다.',
			'verification.steps.verification_under_process' => '확인 처리 중입니다. 곧 알려드리겠습니다',
			'verification.steps.verification_rejected' => '인증이 거절되었습니다. 도움이 필요하시면 지원팀에 문의하세요.',
			'verification.steps.facial_recognition' => '얼굴 인식',
			'verification.steps.continue_action' => '계속',
			'verification.steps.kyc_submitted_successfully' => 'KYC가 성공적으로 제출되었습니다',
			'card_detail.expiry_date' => '유효 기간',
			'card_detail.card_holder' => '카드 소유자',
			'card_detail.cvv_code' => 'CVV 코드',
			'card_detail.virtual_card' => '가상 카드',
			'card_detail.physical_card' => '실물 카드',
			'card_settings.title' => '설정',
			'card_settings.virtual_card' => '가상 카드',
			'card_settings.physical_card' => '실물 카드',
			'card_settings.card_number_cvv' => '카드 번호 & CVV',
			'card_settings.pin_atm' => 'PIN / ATM 출금 비밀번호',
			'card_settings.freeze_card' => '카드 동결',
			'card_settings.limit' => '한도',
			'card_settings.change_card_name' => '카드 이름 변경',
			'card_settings.close_card' => '카드 해지',
			'limits.title' => '한도',
			'limits.non_atm' => '비ATM 거래',
			'limits.per_transaction' => '건당 한도',
			'limits.daily' => '일일 한도',
			'limits.monthly' => '월간 한도',
			'limits.yearly_limit' => '연간 한도',
			'limits.failed_to_load' => '한도 로드 실패',
			'close_card.title' => '카드 해지',
			'close_card.attention' => '주의:',
			'close_card.point_1' => '1. 카드 해지 작업은 되돌릴 수 없습니다',
			'close_card.point_2' => '2. 카드 해지 시 2 USD의 처리 수수료가 부과됩니다',
			'close_card.point_3' => '3. 수수료를 지불하려면 카드 잔액을 2 USD 이상 유지해야 합니다. 그렇지 않으면 카드 해지에 실패합니다',
			'close_card.confirm' => '확인',
			'close_card.closed_successfully' => '카드가 성공적으로 닫혔습니다',
			'change_card_name.title' => '카드 이름 변경',
			'change_card_name.description' => '이 카드의 이름을 수정할 수 있습니다. 아래에 입력하세요',
			'change_card_name.label' => '카드 이름',
			'change_card_name.confirm' => '확인',
			'change_card_name.cancel' => '취소',
			'bind_card.title' => '카드 바인딩',
			'bind_card.activation_code' => '활성화 코드',
			'bind_card.activation_code_hint' => '입력해주세요',
			'bind_card.last_four_digits' => '카드 마지막 4자리',
			'bind_card.last_four_digits_hint' => '입력해주세요',
			'bind_card.attention' => '주의',
			'bind_card.points.p1' => '1. 카드를 바인딩하면 자동으로 활성화됩니다. 잔액 부족 및 위험 관리 트리거로 인한 거래 실패를 방지하려면 사용하기 전에 충전하십시오.',
			'bind_card.points.p2' => '2. 정보가 올바른지 확인하십시오. 카드를 성공적으로 추가하면 인증 정보가 이 카드에 바인딩됩니다.',
			'bind_card.points.p3' => '3. 활성화 코드는 포장에 있습니다. 활성화하기 전에 포장을 버리지 마십시오!',
			'bind_card.next' => '다음',
			'bind_card.confirm_title' => '카드 바인딩 확인',
			'bind_card.card_details' => '카드 세부정보',
			'bind_card.card_number' => '카드 번호',
			'bind_card.contact_info' => '연락처 정보',
			'bind_card.verify_info' => '모든 정보가 올바른지 확인하십시오. 카드를 성공적으로 바인딩한 후, 귀하의 정보가 이 카드에 연결됩니다.',
			'bind_card.bind_btn' => '카드 바인딩',
			'bind_card.bound_success' => '카드가 성공적으로 바인딩되고 활성화되었습니다!',
			'bind_card.failed_card_id' => '카드 ID를 검색하지 못했습니다',
			'bind_card.dont_go_back' => '카드 프로세스가 완료될 때까지 돌아가지 마십시오',
			'bind_card.exact_4_digits' => '정확히 4자리여야 합니다',
			'bind_card.billing_req' => '청구 주소가 필요합니다',
			'security.title' => '보안',
			'security.security_level.title' => '보안 수준',
			'security.security_level.subtitle' => '계정 보안 강화',
			'security.authentication_methods.title' => '인증 방법',
			'security.authentication_methods.passkey' => '패스키',
			'security.authentication_methods.google_authenticator' => 'Google OTP',
			'security.authentication_methods.email' => '이메일',
			'security.authentication_methods.phone' => '전화',
			'security.phone_authentication.add_phone_number' => '전화번호 추가',
			'security.phone_authentication.change_phone_number' => '전화번호 변경',
			'security.phone_authentication.no_phone_number' => '전화번호가 추가되지 않았습니다',
			'security.phone_authentication.phone_number_label' => '전화번호',
			'security.phone_authentication.phone_number_hint' => '전화번호 입력',
			'security.phone_authentication.phone_required' => '전화번호를 입력해주세요',
			'security.phone_authentication.phone_invalid' => '유효한 전화번호를 입력해주세요',
			'security.phone_authentication.verify_update' => '확인 및 업데이트',
			'security.advanced_security.title' => '고급 보안',
			'security.advanced_security.devices' => '기기',
			'security.advanced_security.change_password' => '비밀번호 변경',
			'security.advanced_security.app_lock' => '앱 잠금',
			'security.advanced_security.card_privacy_control' => '카드 개인 정보 관리',
			'security.advanced_security.device' => '기기',
			'security.advanced_security.no_devices_found' => '기기를 찾을 수 없습니다',
			'security.advanced_security.device_warning' => '비정상적인 활동을 감지하면 계정 보안을 위해 즉시 비밀번호를 업데이트하세요. 업데이트 후 모든 기기에서 로그아웃됩니다.',
			'security.advanced_security.remove_device_confirm' => '이 기기를 제거하시겠습니까? 이 작업은 실행 취소할 수 없습니다.',
			'security.advanced_security.remove_device' => '기기 제거',
			'security.advanced_security.removing' => '제거 중...',
			'security.advanced_security.remove' => '제거',
			'security.advanced_security.logout_from_all_devices' => '모든 기기에서 로그아웃',
			'security.advanced_security.app_lock_desc' => '앱 잠금은 생체 인식 잠금 해제 및 제스처 비밀번호를 지원합니다. 활성화한 잠금 해제 방법을 사용하여 권한을 확인합니다.',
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
			'security.account_management.title' => '계정 관리',
			'security.account_management.account_enabled' => '계정 활성화됨',
			'security.account_management.delete_account' => '계정 삭제',
			'create_passkey.title' => '패스키 생성',
			'create_passkey.no_password_title' => '비밀번호나 인증 코드가 필요하지 않음',
			'create_passkey.no_password_subtitle' => '얼굴 인식이나 지문만으로 계정에 액세스하세요.',
			'create_passkey.more_secure_title' => '비밀번호보다 안전함',
			'create_passkey.more_secure_subtitle' => '기기를 기반으로 자산 보안 보장',
			'create_passkey.cross_device_title' => '기기 간 사용',
			'create_passkey.cross_device_subtitle' => '동기화된 기기에서 동일한 패스키 사용.',
			'create_passkey.add_new_passkey' => '새 패스키 추가',
			'cards.title' => '카드',
			'cards.virtual_card' => '가상 카드',
			'cards.physical_card' => '실물 카드',
			'cards.card_balance' => '카드 잔액',
			'cards.no_transactions' => '아직 거래가 없습니다',
			'cards.load_more' => '더 보기',
			'cards.transaction_history' => '거래 내역',
			'cards.yearly' => '연간',
			'cards.actions.top_up' => '충전',
			'cards.actions.view' => '보기',
			'cards.actions.settings' => '설정',
			'cards.actions.new_card' => '새 카드',
			'cards.top_up.title' => '충전',
			'cards.top_up.amount_label' => '충전 금액',
			'cards.top_up.min_amount' => '최소 10 USD',
			'cards.top_up.fees' => '수수료',
			'cards.top_up.received_amount' => '수신 금액',
			'cards.top_up.confirm' => '확인',
			'cards.top_up.max' => '최대',
			'cards.top_up.success' => '입금 성공',
			'cards.top_up.error_generic' => '문제가 발생했습니다',
			'cards.details.title' => '카드 세부정보',
			'cards.details.security_info_title' => '보안 정보',
			'cards.details.security_info_desc' => '이 세부정보는 안전하게 검색되며 이 화면을 떠날 때까지만 표시됩니다.',
			'cards.details.copy_number' => '카드 번호',
			'cards.details.copy_expiry' => '만료일',
			'cards.details.copy_cvv' => 'CVV 코드',
			'cards.details.copied_success' => ({required Object label}) => '${label}이 클립보드에 복사되었습니다',
			'cards.days.monday' => '월요일',
			'cards.days.tuesday' => '화요일',
			'cards.days.wednesday' => '수요일',
			'cards.days.thursday' => '목요일',
			'cards.days.friday' => '금요일',
			'cards.days.saturday' => '토요일',
			'cards.days.sunday' => '일요일',
			'cards.months.jan' => '1월',
			'cards.months.feb' => '2월',
			'cards.months.mar' => '3월',
			'cards.months.apr' => '4월',
			'cards.months.may' => '5월',
			'cards.months.jun' => '6월',
			'cards.months.jul' => '7월',
			'cards.months.aug' => '8월',
			'cards.months.sep' => '9월',
			'cards.months.oct' => '10월',
			'cards.months.nov' => '11월',
			'cards.months.dec' => '12월',
			'cards.transaction_status.authorization' => '승인',
			'cards.transaction_status.completed' => '완료',
			'cards.transaction_status.refunded' => '환불됨',
			'cards.transaction_status.failed' => '실패',
			'cards.card_pin.title' => '카드 PIN',
			'cards.card_pin.error_loading' => 'PIN 로드 오류',
			'cards.card_pin.attention' => '주의',
			'cards.card_pin.pin_required' => 'ATM 출금 또는 오프라인 거래에는 PIN이 필요합니다.',
			'cards.card_pin.do_not_share' => '카드 보안을 보호하기 위해 PIN을 다른 사람과 공유하지 마세요.',
			'cards.card_pin.change_limit' => 'PIN 코드는 6개월에 한 번만 변경할 수 있습니다.',
			'cards.card_pin.change_pin' => 'PIN 변경',
			'cards.transaction_detail.title' => '거래 세부정보',
			'cards.transaction_detail.no_details' => '거래 세부정보를 사용할 수 없습니다',
			'cards.transaction_detail.retry' => '다시 시도',
			'cards.transaction_detail.session_expired' => '세션 만료',
			'cards.transaction_detail.payment_account' => '결제 계정',
			'cards.transaction_detail.payment_method' => '결제 방법',
			'cards.transaction_detail.credit_account' => '신용 계정',
			'cards.transaction_detail.transaction_events' => '거래 이벤트',
			'cards.transaction_detail.date' => '날짜',
			'cards.transaction_detail.card_number' => '카드 번호',
			'cards.transaction_detail.mcc' => 'MCC',
			'cards.transaction_detail.eating_place' => '식사 장소',
			'cards.transaction_detail.type' => '유형',
			'cards.transaction_detail.channel' => '채널',
			'cards.transaction_detail.merchant_country' => '가맹점 국가',
			'cards.transaction_detail.transaction_id' => '거래 ID',
			'cards.transaction_detail.principal' => '원금',
			'cards.transaction_detail.reversal' => '취소',
			'cards.transaction_detail.refund' => '환불',
			'cards.card_actions.apply_physical' => '실물 카드 신청',
			'cards.card_actions.apply_physical_subtitle' => '실물 카드를 온라인으로 등록\nATM 출금 및 POS 거래 지원',
			'cards.card_actions.apply_virtual' => '가상 카드 신청',
			'cards.card_actions.apply_virtual_subtitle' => '가상 카드를 온라인으로 신청',
			'cards.card_actions.bind_physical' => '실물 카드 연결',
			'cards.card_actions.bind_physical_subtitle' => '오프라인 에이전트로부터 받은\n카드를 활성화',
			'bottom_nav.home' => '홈',
			'bottom_nav.card' => '카드',
			'bottom_nav.benefits' => '혜택',
			'bottom_nav.hub' => '허브',
			'hub.categories.popular' => '인기',
			'hub.categories.card' => '카드',
			'hub.categories.transaction' => '거래',
			'hub.categories.support' => '지원',
			'hub.items.p2p' => 'P2P',
			'hub.items.referral' => '추천',
			'hub.items.gift' => '선물',
			'hub.items.vouchers' => '바우처',
			'hub.items.credit' => '신용',
			'hub.items.withdraw' => '출금',
			'hub.items.apply' => '신청',
			'hub.items.priority' => '우선순위',
			'hub.items.deposit' => '입금',
			'hub.items.earn' => '적립',
			'hub.items.send' => '보내기',
			'hub.items.receive' => '받기',
			'hub.items.scan' => '스캔',
			'hub.items.convert' => '변환',
			'hub.items.alert' => '알림',
			'hub.items.help' => '도움말',
			'hub.items.community' => '커뮤니티',
			'hub.items.chat' => '채팅',
			'hub.coming_soon' => '곧 출시',
			'hub.got_it' => '알겠습니다',
			'hub.working_hard' => '이 기능을 곧 제공하기 위해 열심히 노력하고 있습니다. 업데이트를 기다려 주세요!',
			_ => null,
		} ?? switch (path) {
			'success_screen.payment_to' => '결제 대상',
			'success_screen.amount' => '금액',
			'success_screen.transition_info' => '전환 정보',
			'success_screen.view_details' => '전환 세부정보 보기',
			'success_screen.back_home' => '홈으로 돌아가기',
			'benefits.title' => '혜택',
			'benefits.send_amount' => '전송 금액',
			'benefits.share_qr' => 'QR 코드 공유',
			'benefits.hot_picks' => '인기 선택',
			'benefits.refer_earn' => '추천하고\n적립',
			'benefits.commission' => '최대 40%\n수수료!',
			'benefits.total_earned' => '총 적립액 (USDT)',
			'benefits.friends_referred' => '추천한 친구',
			'benefits.exclusive_offers' => '독점 오퍼',
			'benefits.limited_sale' => '한정 세일 \n30% 할인',
			'benefits.lets_invite' => '초대하기',
			'benefits.referral_challenge' => '추천\n챌린지',
			'benefits.limited_offer' => '한정 오퍼',
			'benefits.use_p2p' => 'P2P 사용',
			'benefits.get_free' => '무료로 받기',
			'benefits.card' => '카드',
			'benefits.p2p_desc' => 'Blonix 카드를 무료로\n받을 수 있는 한정 오퍼!',
			'benefits.last_period' => '최종 기간: 25 - 12 - 2025',
			'apply_card.title' => '카드 신청 주문',
			'apply_card.in_progress' => '진행 중',
			'apply_card.in_progress_desc' => '신청이 처리 중입니다. 곧 업데이트를 받으실 수 있습니다',
			'apply_card.back_home' => '홈으로 돌아가기',
			'apply_card.success' => '신청 성공',
			'apply_card.success_desc' => '신청이 성공적으로 완료되었습니다.\nBLONIX 카드 사용을 시작할 수 있습니다',
			'apply_card.view_card' => '카드 보기',
			'apply_card.billing_address' => '청구 주소',
			'apply_card.postal_address' => '우편 주소',
			'apply_card.country_region' => '국가 또는 지역',
			'apply_card.search' => '검색',
			'apply_card.start_typing' => '검색하려면 입력 시작',
			'apply_card.title_label' => '호칭',
			'apply_card.first_name' => '이름',
			'apply_card.last_name' => '성',
			'apply_card.city' => '도시 (영어)',
			'apply_card.province' => '도/주',
			'apply_card.email' => '이메일',
			'apply_card.required' => '필수',
			'apply_card.invalid_email' => '잘못된 이메일',
			'apply_card.address_label' => '주소 (영어)',
			'apply_card.postal_code' => '우편번호',
			'apply_card.phone_number' => '전화번호',
			'apply_card.continue_btn' => '계속',
			'apply_card.pay' => '결제',
			'apply_card.type' => '유형',
			'apply_card.virtual_card' => '가상 카드',
			'apply_card.physical_card' => '실물 카드',
			'apply_card.subtotal' => '소계',
			'apply_card.promo_code' => '프로모션 코드',
			'apply_card.enter_promo' => '프로모션 코드 입력',
			'apply_card.discount' => '할인',
			'apply_card.total' => '합계',
			'apply_card.add_billing_err' => '청구 주소를 추가해 주세요',
			'apply_card.add_postal_err' => '우편 주소를 추가해 주세요',
			'apply_card.success_msg' => '카드 신청이 성공적으로 제출되었습니다',
			'apply_card.add_billing_address' => '청구 주소를 추가해 주세요',
			'apply_card.add_postal_address' => '우편 주소를 추가해 주세요',
			'apply_card.auth_token_missing' => '인증 토큰이 없습니다',
			'apply_card.user_email_missing' => '사용자 이메일이 없습니다. 프로필을 업데이트하거나 청구 주소에 입력해 주세요.',
			'apply_card.something_went_wrong' => '문제가 발생했습니다',
			'common.retry' => '다시 시도',
			'common.unknown' => '알 수 없음',
			'common.copied_to_clipboard' => '클립보드에 복사되었습니다',
			'common.error' => '오류',
			'common.ok' => '확인',
			'common.gallery' => '갤러리',
			'common.camera' => '카메라',
			'common.share' => '공유',
			'common.save' => '저장',
			'common.more' => '더보기',
			'common.failed_to_pick_image' => '이미지 선택 실패',
			'common.email_not_found' => '이메일을 찾을 수 없습니다',
			'common.email_session_lost' => '이메일 세션이 손실되었습니다',
			'common.please_enter_email' => '이메일을 입력하세요',
			'common.error_prefix' => '오류',
			'common.image_saved_to_gallery' => '이미지가 갤러리에 저장되었습니다',
			'common.failed_to_save_image' => '이미지 저장 실패',
			'common.passwords_do_not_match' => '비밀번호가 일치하지 않습니다',
			'common.session_expired' => '세션이 만료되었습니다',
			'common.nickname_cannot_be_empty' => '닉네임은 비어 있을 수 없습니다',
			'common.approved' => '승인됨',
			'common.new_password_length' => '새 비밀번호는 최소 6자 이상이어야 합니다',
			'deposit.deposit_usd' => 'USD 입금',
			'deposit.select_method' => '방법 선택',
			'deposit.deposited_note' => '입금된 USD는 출금에 사용할 수 없습니다',
			'deposit.on_chain_deposit' => '온체인 입금',
			'deposit.binance_pay' => 'Binance Pay',
			'deposit.network' => '네트워크',
			'deposit.share' => '공유',
			'deposit.select_network' => '네트워크 선택',
			'deposit.fee' => '수수료',
			'deposit.est_arrival' => '예상 도착',
			'deposit.address' => '주소',
			'deposit.address_copied' => '주소가 클립보드에 복사되었습니다',
			'deposit.minimum_deposit' => '최소 입금액',
			'deposit.contract_address' => '계약 주소',
			'deposit.send_only_network' => '이 주소로 {network} 자산만 보내세요. 다른 자산을 보내면 영구적인 손실이 발생할 수 있습니다.',
			'send.scan_qr_code' => 'QR 코드 스캔',
			'send.scan_qr_to_transfer' => 'QR 코드를 스캔하여 전송',
			'send.receive' => '수신',
			'send.gallery' => '갤러리',
			'send.select_country' => '국가 선택',
			'send.bank_account' => '은행 계좌',
			'send.country_region' => '국가/지역',
			'send.next' => '다음',
			'send.set_amount' => '금액 설정',
			'send.continue_action' => '계속',
			'send.share_qr_code' => 'QR 코드 공유',
			'send.scan_to_pay' => 'Blonix 앱으로 스캔하여 결제',
			'send.receive_crypto_wallet' => 'Blonix 사용자로부터 지갑에 암호화폐 수신',
			'send.receive_crypto_pay' => 'Blonix 앱에서 암호화폐를 받아 결제',
			'send.edit_amount' => '금액 편집',
			'send.add_recipient' => '수신인 추가',
			'send.recipient_name' => '수신인 이름',
			'send.enter_name' => '이름 입력',
			'send.bank_name' => '은행 이름',
			'send.enter_bank_name' => '은행 이름 입력',
			'send.swift_code' => 'SWIFT 코드',
			'send.enter_swift_code' => 'SWIFT 코드 입력',
			'send.account_number' => '계좌 번호',
			'send.enter_account_number' => '계좌 번호 입력',
			'send.share_labels.save' => '저장',
			'send.share_labels.x' => 'X',
			'send.share_labels.telegram' => '텔레그램',
			'send.share_labels.whatsapp' => '왓츠앱',
			'send.share_labels.more' => '더보기',
			'send.qr_default_title' => 'BLONIX',
			'send.qr_default_subtitle' => '저장',
			'send.payment_qr_code_subject' => 'BLONIX 결제 QR 코드',
			'send.pay_me_via_blonix' => 'BLONIX를 통해 {amount} {tokenSymbol}를 지불해주세요',
			'referral.invite_friends' => '친구 초대',
			'referral.invite_now' => '지금 초대',
			'referral.how_to_refer' => '추천 방법',
			'referral.refer_earn_up_to' => '추천하고 최대까지 벌기 \n',
			'referral.commission_label' => '수수료',
			'referral.share_referral_link' => '추천 링크를 공유하고 USDT 보상을 받기 시작하세요',
			'referral.claim' => '청구',
			'referral.ready_to_claim' => '청구 준비 완료',
			'referral.referral_code' => '추천 코드',
			'referral.referral_link' => '추천 링크',
			'referral.referral_rules' => '추천 규칙',
			'referral.rules.how_to_refer_title' => '성공적으로 추천하는 방법',
			'referral.rules.how_to_refer_content' => '친구들은 등록 시 귀하의 고유 추천 링크를 사용하거나 추천 ID를 입력하여 성공적인 추천을 설정해야 합니다. 추천이 완료되면 변경할 수 없습니다. 사용자가 이미 등록된 후에는 추천 관계를 설정할 수 없습니다.',
			'referral.rules.how_to_earn_title' => '커미션 받는 방법',
			'referral.rules.how_to_earn_content' => '친구를 추천하면 카드를 활성화할 때 즉시 커미션을 받습니다. 또한 30일 후 정산되는 거래에 대해 지속적인 커미션도 받습니다.\n\n또한 2단계 추천 프로그램을 제공합니다. 친구가 다른 사람을 추천할 때 친구의 수익에 영향을 주지 않으면서 더 많은 커미션을 받을 수 있습니다.',
			'referral.rules.how_to_earn_more_title' => '더 많은 커미션 받는 방법',
			'referral.rules.how_to_earn_more_content' => '리워드 레벨을 높여 더 많은 커미션을 받으세요.\n\n친구들을 카드 활성화에 초대하고 추천 페이지에서 언제든지 레벨을 확인하세요.',
			'referral.rules.related_statement_title' => '관련 성명',
			'referral.rules.related_statement_content' => '추천 프로그램의 이용약관은 언제든지 변경될 수 있으니 정기적으로 확인하세요. 이용약관 변경 후에도 계속 친구를 추천하면 새로운 약관에 동의한 것으로 간주됩니다.',
			_ => null,
		};
	}
}
