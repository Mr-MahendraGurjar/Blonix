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
class TranslationsJa with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsJa({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ja,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ja>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsJa _root = this; // ignore: unused_field

	@override 
	TranslationsJa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsJa(meta: meta ?? this.$meta);

	// Translations
	@override late final _TranslationsWelcomeJa welcome = _TranslationsWelcomeJa._(_root);
	@override late final _TranslationsOnboardingJa onboarding = _TranslationsOnboardingJa._(_root);
	@override late final _TranslationsButtonsJa buttons = _TranslationsButtonsJa._(_root);
	@override late final _TranslationsAuthJa auth = _TranslationsAuthJa._(_root);
	@override late final _TranslationsDashboardJa dashboard = _TranslationsDashboardJa._(_root);
	@override late final _TranslationsEarnJa earn = _TranslationsEarnJa._(_root);
	@override late final _TranslationsProfileJa profile = _TranslationsProfileJa._(_root);
	@override late final _TranslationsVerificationJa verification = _TranslationsVerificationJa._(_root);
	@override late final _TranslationsCardDetailJa card_detail = _TranslationsCardDetailJa._(_root);
	@override late final _TranslationsCardSettingsJa card_settings = _TranslationsCardSettingsJa._(_root);
	@override late final _TranslationsLimitsJa limits = _TranslationsLimitsJa._(_root);
	@override late final _TranslationsCloseCardJa close_card = _TranslationsCloseCardJa._(_root);
	@override late final _TranslationsChangeCardNameJa change_card_name = _TranslationsChangeCardNameJa._(_root);
	@override late final _TranslationsBindCardJa bind_card = _TranslationsBindCardJa._(_root);
	@override late final _TranslationsSecurityJa security = _TranslationsSecurityJa._(_root);
	@override late final _TranslationsCreatePasskeyJa create_passkey = _TranslationsCreatePasskeyJa._(_root);
	@override late final _TranslationsCardsJa cards = _TranslationsCardsJa._(_root);
	@override late final _TranslationsBottomNavJa bottom_nav = _TranslationsBottomNavJa._(_root);
	@override late final _TranslationsHubJa hub = _TranslationsHubJa._(_root);
	@override late final _TranslationsSuccessScreenJa success_screen = _TranslationsSuccessScreenJa._(_root);
	@override late final _TranslationsBenefitsJa benefits = _TranslationsBenefitsJa._(_root);
	@override late final _TranslationsApplyCardJa apply_card = _TranslationsApplyCardJa._(_root);
	@override late final _TranslationsCommonJa common = _TranslationsCommonJa._(_root);
	@override late final _TranslationsDepositJa deposit = _TranslationsDepositJa._(_root);
	@override late final _TranslationsSendJa send = _TranslationsSendJa._(_root);
	@override late final _TranslationsReferralJa referral = _TranslationsReferralJa._(_root);
}

// Path: welcome
class _TranslationsWelcomeJa implements TranslationsWelcomeEn {
	_TranslationsWelcomeJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonixへようこそ';
}

// Path: onboarding
class _TranslationsOnboardingJa implements TranslationsOnboardingEn {
	_TranslationsOnboardingJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsOnboardingPage1Ja page1 = _TranslationsOnboardingPage1Ja._(_root);
	@override late final _TranslationsOnboardingPage2Ja page2 = _TranslationsOnboardingPage2Ja._(_root);
	@override late final _TranslationsOnboardingPage3Ja page3 = _TranslationsOnboardingPage3Ja._(_root);
}

// Path: buttons
class _TranslationsButtonsJa implements TranslationsButtonsEn {
	_TranslationsButtonsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get get_started => '始める';
	@override String get login => 'ログイン';
	@override String get continue_action => '続ける';
	@override String get sign_up => 'サインアップ';
	@override String get register => '登録';
	@override String get send => '送金';
	@override String get deposit => '入金';
	@override String get scan => 'スキャン';
	@override String get earn => '稼ぐ';
	@override String get more => 'もっと';
	@override String get apply_now => '今すぐ申し込む';
	@override String get go_referral => '紹介へ';
	@override String get cancel => 'キャンセル';
	@override String get logout => 'ログアウト';
	@override String get withdraw => '出金';
}

// Path: auth
class _TranslationsAuthJa implements TranslationsAuthEn {
	_TranslationsAuthJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsAuthSignInJa sign_in = _TranslationsAuthSignInJa._(_root);
	@override late final _TranslationsAuthSignUpJa sign_up = _TranslationsAuthSignUpJa._(_root);
	@override late final _TranslationsAuthLogoutDialogJa logout_dialog = _TranslationsAuthLogoutDialogJa._(_root);
	@override late final _TranslationsAuthBiometricJa biometric = _TranslationsAuthBiometricJa._(_root);
	@override late final _TranslationsAuthForgotPasswordJa forgot_password = _TranslationsAuthForgotPasswordJa._(_root);
	@override late final _TranslationsAuthOtpJa otp = _TranslationsAuthOtpJa._(_root);
	@override late final _TranslationsAuthResetPasswordJa reset_password = _TranslationsAuthResetPasswordJa._(_root);
	@override late final _TranslationsAuthMpinJa mpin = _TranslationsAuthMpinJa._(_root);
	@override late final _TranslationsAuthEnterMpinJa enter_mpin = _TranslationsAuthEnterMpinJa._(_root);
	@override late final _TranslationsAuthForgotMpinJa forgot_mpin = _TranslationsAuthForgotMpinJa._(_root);
	@override late final _TranslationsAuthPhoneLoginJa phone_login = _TranslationsAuthPhoneLoginJa._(_root);
}

// Path: dashboard
class _TranslationsDashboardJa implements TranslationsDashboardEn {
	_TranslationsDashboardJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'マイダッシュボード';
	@override String get total_balance => '総残高';
	@override String get transaction_history => '取引履歴';
	@override String get monthly => '月次';
	@override late final _TranslationsDashboardApplyCardJa apply_card = _TranslationsDashboardApplyCardJa._(_root);
	@override late final _TranslationsDashboardPhysicalCardJa physical_card = _TranslationsDashboardPhysicalCardJa._(_root);
	@override late final _TranslationsDashboardTeamUpJa team_up = _TranslationsDashboardTeamUpJa._(_root);
	@override late final _TranslationsDashboardDepositJa deposit = _TranslationsDashboardDepositJa._(_root);
	@override late final _TranslationsDashboardSendJa send = _TranslationsDashboardSendJa._(_root);
}

// Path: earn
class _TranslationsEarnJa implements TranslationsEarnEn {
	_TranslationsEarnJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsEarnWithdrawJa withdraw = _TranslationsEarnWithdrawJa._(_root);
}

// Path: profile
class _TranslationsProfileJa implements TranslationsProfileEn {
	_TranslationsProfileJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'プロフィール';
	@override String get loading => '読み込み中...';
	@override late final _TranslationsProfileReferralJa referral = _TranslationsProfileReferralJa._(_root);
	@override late final _TranslationsProfileSecurityJa security = _TranslationsProfileSecurityJa._(_root);
	@override late final _TranslationsProfilePaymentJa payment = _TranslationsProfilePaymentJa._(_root);
	@override late final _TranslationsProfileGeneralJa general = _TranslationsProfileGeneralJa._(_root);
	@override late final _TranslationsProfileActionJa action = _TranslationsProfileActionJa._(_root);
	@override String get change_email => 'メールを変更';
	@override String get new_email_address => '新しいメールアドレス';
	@override String get enter_new_email => '新しいメールアドレスを入力';
	@override String get otp_code => 'OTPコード';
	@override String get send_otp => 'OTPを送信';
	@override String get verify_update => '確認して更新';
	@override String get uid => 'UID';
	@override String get set_nickname => 'ニックネームを設定';
	@override String get enter_nickname => 'ニックネームを入力';
	@override String get identity_verification => '本人確認';
	@override String get account_verification => 'アカウント確認';
	@override String get save => '保存';
	@override String get delete_account => 'アカウントを削除';
	@override String get profile => 'プロフィール';
	@override String get no_nickname => 'ニックネームなし';
	@override String get uid_label => 'UID :';
	@override String get uid_copied => 'UIDがクリップボードにコピーされました';
}

// Path: verification
class _TranslationsVerificationJa implements TranslationsVerificationEn {
	_TranslationsVerificationJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'アカウント認証';
	@override late final _TranslationsVerificationIntroJa intro = _TranslationsVerificationIntroJa._(_root);
	@override late final _TranslationsVerificationFormJa form = _TranslationsVerificationFormJa._(_root);
	@override late final _TranslationsVerificationScanJa scan = _TranslationsVerificationScanJa._(_root);
	@override late final _TranslationsVerificationStepsJa steps = _TranslationsVerificationStepsJa._(_root);
}

// Path: card_detail
class _TranslationsCardDetailJa implements TranslationsCardDetailEn {
	_TranslationsCardDetailJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get expiry_date => '有効期限';
	@override String get card_holder => 'カード名義人';
	@override String get cvv_code => 'CVVコード';
	@override String get virtual_card => 'バーチャルカード';
	@override String get physical_card => '物理カード';
}

// Path: card_settings
class _TranslationsCardSettingsJa implements TranslationsCardSettingsEn {
	_TranslationsCardSettingsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '設定';
	@override String get virtual_card => 'バーチャルカード';
	@override String get physical_card => '物理カード';
	@override String get card_number_cvv => 'カード番号 & CVV';
	@override String get pin_atm => 'PIN / ATM出金パスワード';
	@override String get freeze_card => 'カードを凍結';
	@override String get limit => '限度額';
	@override String get change_card_name => 'カード名を変更';
	@override String get close_card => 'カードを解約';
}

// Path: limits
class _TranslationsLimitsJa implements TranslationsLimitsEn {
	_TranslationsLimitsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '限度額';
	@override String get non_atm => 'ATM以外の取引';
	@override String get per_transaction => '1回あたりの限度額';
	@override String get daily => '1日あたりの限度額';
	@override String get monthly => '1ヶ月あたりの限度額';
	@override String get yearly_limit => '年間制限';
	@override String get failed_to_load => '制限の読み込みに失敗しました';
}

// Path: close_card
class _TranslationsCloseCardJa implements TranslationsCloseCardEn {
	_TranslationsCloseCardJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'カードを解約';
	@override String get attention => '注意：';
	@override String get point_1 => '1. カードの解約操作は取り消せません';
	@override String get point_2 => '2. カードの解約には2ドルの手数料がかかります';
	@override String get point_3 => '3. カードを解約する前に、手数料を支払うためにカード残高を2ドル以上に保ってください。そうでない場合、カードの解約に失敗します';
	@override String get confirm => '確認';
	@override String get closed_successfully => 'カードが正常に閉じられました';
}

// Path: change_card_name
class _TranslationsChangeCardNameJa implements TranslationsChangeCardNameEn {
	_TranslationsChangeCardNameJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'カード名を変更';
	@override String get description => 'このカードの名前を編集できます。以下に入力してください';
	@override String get label => 'カード名';
	@override String get confirm => '確認';
	@override String get cancel => 'キャンセル';
}

// Path: bind_card
class _TranslationsBindCardJa implements TranslationsBindCardEn {
	_TranslationsBindCardJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'カードを紐付け';
	@override String get activation_code => 'アクティベーションコード';
	@override String get activation_code_hint => '入力してください';
	@override String get last_four_digits => 'カードの下4桁';
	@override String get last_four_digits_hint => '入力してください';
	@override String get attention => '注意';
	@override late final _TranslationsBindCardPointsJa points = _TranslationsBindCardPointsJa._(_root);
	@override String get next => '次へ';
	@override String get confirm_title => 'カード紐付けの確認';
	@override String get card_details => 'カード詳細';
	@override String get card_number => 'カード番号';
	@override String get contact_info => '連絡先情報';
	@override String get verify_info => 'すべての情報が正しいことを確認してください。カードの紐付けに成功した後、あなたの情報はこのカードにリンクされます。';
	@override String get bind_btn => 'カードを紐付け';
	@override String get bound_success => 'カードが正常に紐付けられ、有効化されました！';
	@override String get failed_card_id => 'カードIDの取得に失敗しました';
	@override String get dont_go_back => 'カード処理が完了するまで戻らないでください';
	@override String get exact_4_digits => '正確に4桁である必要があります';
	@override String get billing_req => '請求先住所が必要です';
}

// Path: security
class _TranslationsSecurityJa implements TranslationsSecurityEn {
	_TranslationsSecurityJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'セキュリティ';
	@override late final _TranslationsSecuritySecurityLevelJa security_level = _TranslationsSecuritySecurityLevelJa._(_root);
	@override late final _TranslationsSecurityAuthenticationMethodsJa authentication_methods = _TranslationsSecurityAuthenticationMethodsJa._(_root);
	@override late final _TranslationsSecurityPhoneAuthenticationJa phone_authentication = _TranslationsSecurityPhoneAuthenticationJa._(_root);
	@override late final _TranslationsSecurityAdvancedSecurityJa advanced_security = _TranslationsSecurityAdvancedSecurityJa._(_root);
	@override late final _TranslationsSecurityAccountManagementJa account_management = _TranslationsSecurityAccountManagementJa._(_root);
}

// Path: create_passkey
class _TranslationsCreatePasskeyJa implements TranslationsCreatePasskeyEn {
	_TranslationsCreatePasskeyJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'パスキーを作成';
	@override String get no_password_title => 'パスワードや認証コードは不要';
	@override String get no_password_subtitle => '顔認証や指紋認証だけでアカウントにアクセス。';
	@override String get more_secure_title => 'パスワードより安全';
	@override String get more_secure_subtitle => 'デバイスに基づいて資産の安全を確保';
	@override String get cross_device_title => 'クロスデバイス利用';
	@override String get cross_device_subtitle => '同期されたデバイス間で同じパスキーを使用。';
	@override String get add_new_passkey => '新しいパスキーを追加';
}

// Path: cards
class _TranslationsCardsJa implements TranslationsCardsEn {
	_TranslationsCardsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'カード';
	@override String get virtual_card => '仮想カード';
	@override String get physical_card => '物理カード';
	@override String get card_balance => 'カード残高';
	@override String get no_transactions => 'まだ取引がありません';
	@override String get load_more => 'さらに読み込む';
	@override String get transaction_history => '取引履歴';
	@override String get yearly => '年間';
	@override late final _TranslationsCardsActionsJa actions = _TranslationsCardsActionsJa._(_root);
	@override late final _TranslationsCardsTopUpJa top_up = _TranslationsCardsTopUpJa._(_root);
	@override late final _TranslationsCardsDetailsJa details = _TranslationsCardsDetailsJa._(_root);
	@override late final _TranslationsCardsDaysJa days = _TranslationsCardsDaysJa._(_root);
	@override late final _TranslationsCardsMonthsJa months = _TranslationsCardsMonthsJa._(_root);
	@override late final _TranslationsCardsTransactionStatusJa transaction_status = _TranslationsCardsTransactionStatusJa._(_root);
	@override late final _TranslationsCardsCardPinJa card_pin = _TranslationsCardsCardPinJa._(_root);
	@override late final _TranslationsCardsTransactionDetailJa transaction_detail = _TranslationsCardsTransactionDetailJa._(_root);
	@override late final _TranslationsCardsCardActionsJa card_actions = _TranslationsCardsCardActionsJa._(_root);
}

// Path: bottom_nav
class _TranslationsBottomNavJa implements TranslationsBottomNavEn {
	_TranslationsBottomNavJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get home => 'ホーム';
	@override String get card => 'カード';
	@override String get benefits => '特典';
	@override String get hub => 'ハブ';
}

// Path: hub
class _TranslationsHubJa implements TranslationsHubEn {
	_TranslationsHubJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsHubCategoriesJa categories = _TranslationsHubCategoriesJa._(_root);
	@override late final _TranslationsHubItemsJa items = _TranslationsHubItemsJa._(_root);
	@override String get coming_soon => '近日公開';
	@override String get got_it => '了解しました';
	@override String get working_hard => 'この機能をできるだけ早くお届けするために一生懸命取り組んでいます。更新情報をお待ちください！';
}

// Path: success_screen
class _TranslationsSuccessScreenJa implements TranslationsSuccessScreenEn {
	_TranslationsSuccessScreenJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get payment_to => '支払い先';
	@override String get amount => '金額';
	@override String get transition_info => '移行情報';
	@override String get view_details => '移行詳細を表示';
	@override String get back_home => 'ホームに戻る';
}

// Path: benefits
class _TranslationsBenefitsJa implements TranslationsBenefitsEn {
	_TranslationsBenefitsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '特典';
	@override String get send_amount => '送金額';
	@override String get share_qr => 'QRコードを共有';
	@override String get hot_picks => 'おすすめ';
	@override String get refer_earn => '紹介して\n稼ぐ';
	@override String get commission => '最大40%\nコミッション!';
	@override String get total_earned => '総収益 (USDT)';
	@override String get friends_referred => '紹介した友達';
	@override String get exclusive_offers => '限定オファー';
	@override String get limited_sale => '限定セール \n30%オフ';
	@override String get lets_invite => '招待しよう';
	@override String get referral_challenge => '紹介\nチャレンジ';
	@override String get limited_offer => '限定オファー';
	@override String get use_p2p => 'P2Pを使用';
	@override String get get_free => '無料で入手';
	@override String get card => 'カード';
	@override String get p2p_desc => 'Blonixカードを無料で\n手に入れる限定オファー!';
	@override String get last_period => '最終期間: 25 - 12 - 2025';
}

// Path: apply_card
class _TranslationsApplyCardJa implements TranslationsApplyCardEn {
	_TranslationsApplyCardJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'カード申請注文';
	@override String get in_progress => '処理中';
	@override String get in_progress_desc => '申請は処理中です。まもなく更新が届きます';
	@override String get back_home => 'ホームに戻る';
	@override String get success => '申請成功';
	@override String get success_desc => '申請が正常に完了しました。\nBLONIXカードの使用を開始できます';
	@override String get view_card => 'カードを表示';
	@override String get billing_address => '請求先住所';
	@override String get postal_address => '郵送先住所';
	@override String get country_region => '国または地域';
	@override String get search => '検索';
	@override String get start_typing => '検索するために入力開始';
	@override String get title_label => '敬称';
	@override String get first_name => '名';
	@override String get last_name => '姓';
	@override String get city => '市（英語）';
	@override String get province => '都道府県/州';
	@override String get email => 'メール';
	@override String get required => '必須';
	@override String get invalid_email => '無効なメール';
	@override String get address_label => '住所（英語）';
	@override String get postal_code => '郵便番号';
	@override String get phone_number => '電話番号';
	@override String get continue_btn => '続行';
	@override String get pay => '支払う';
	@override String get type => '種類';
	@override String get virtual_card => 'バーチャルカード';
	@override String get physical_card => '物理カード';
	@override String get subtotal => '小計';
	@override String get promo_code => 'プロモーションコード';
	@override String get enter_promo => 'プロモーションコードを入力';
	@override String get discount => '割引';
	@override String get total => '合計';
	@override String get add_billing_err => '請求先住所を追加してください';
	@override String get add_postal_err => '郵送先住所を追加してください';
	@override String get success_msg => 'カード申請が正常に送信されました';
	@override String get add_billing_address => '請求先住所を追加してください';
	@override String get add_postal_address => '郵送先住所を追加してください';
	@override String get auth_token_missing => '認証トークンがありません';
	@override String get user_email_missing => 'ユーザーメールがありません。プロフィールを更新するか、請求先住所に入力してください。';
	@override String get something_went_wrong => '問題が発生しました';
}

// Path: common
class _TranslationsCommonJa implements TranslationsCommonEn {
	_TranslationsCommonJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get retry => '再試行';
	@override String get unknown => '不明';
	@override String get copied_to_clipboard => 'クリップボードにコピーしました';
	@override String get error => 'エラー';
	@override String get ok => 'OK';
	@override String get gallery => 'ギャラリー';
	@override String get camera => 'カメラ';
	@override String get share => '共有';
	@override String get save => '保存';
	@override String get more => 'その他';
	@override String get failed_to_pick_image => '画像の選択に失敗しました';
	@override String get email_not_found => 'メールが見つかりません';
	@override String get email_session_lost => 'メールセッションが失われました';
	@override String get please_enter_email => 'メールアドレスを入力してください';
	@override String get error_prefix => 'エラー';
	@override String get image_saved_to_gallery => '画像がギャラリーに保存されました';
	@override String get failed_to_save_image => '画像の保存に失敗しました';
	@override String get passwords_do_not_match => 'パスワードが一致しません';
	@override String get session_expired => 'セッションが期限切れです';
	@override String get nickname_cannot_be_empty => 'ニックネームを空にすることはできません';
	@override String get approved => '承認済み';
	@override String get new_password_length => '新しいパスワードは6文字以上である必要があります';
}

// Path: deposit
class _TranslationsDepositJa implements TranslationsDepositEn {
	_TranslationsDepositJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get deposit_usd => 'USD入金';
	@override String get select_method => '方法を選択';
	@override String get deposited_note => '入金されたUSDは出金に利用できません';
	@override String get on_chain_deposit => 'オンチェーン入金';
	@override String get binance_pay => 'Binance Pay';
	@override String get network => 'ネットワーク';
	@override String get share => '共有';
	@override String get select_network => 'ネットワークを選択';
	@override String get fee => '手数料';
	@override String get est_arrival => '到着予定';
	@override String get address => 'アドレス';
	@override String get address_copied => 'アドレスをクリップボードにコピーしました';
	@override String get minimum_deposit => '最低入金額';
	@override String get contract_address => 'コントラクトアドレス';
	@override String get send_only_network => 'このアドレスには {network} 資産のみを送信してください。他の資産を送信すると永久的な損失が発生する可能性があります。';
}

// Path: send
class _TranslationsSendJa implements TranslationsSendEn {
	_TranslationsSendJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get scan_qr_code => 'QRコードをスキャン';
	@override String get scan_qr_to_transfer => 'QRコードをスキャンして転送';
	@override String get receive => '受信';
	@override String get gallery => 'ギャラリー';
	@override String get select_country => '国を選択';
	@override String get bank_account => '銀行口座';
	@override String get country_region => '国/地域';
	@override String get next => '次へ';
	@override String get set_amount => '金額を設定';
	@override String get continue_action => '続ける';
	@override String get share_qr_code => 'QRコードを共有';
	@override String get scan_to_pay => 'Blonixアプリでスキャンして支払う';
	@override String get receive_crypto_wallet => 'Blonixユーザーからウォレットに暗号通貨を受信';
	@override String get receive_crypto_pay => 'Blonixアプリから暗号通貨を受信して支払う';
	@override String get edit_amount => '金額を編集';
	@override String get add_recipient => '受取人を追加';
	@override String get recipient_name => '受取人名';
	@override String get enter_name => '名前を入力';
	@override String get bank_name => '銀行名';
	@override String get enter_bank_name => '銀行名を入力';
	@override String get swift_code => 'SWIFTコード';
	@override String get enter_swift_code => 'SWIFTコードを入力';
	@override String get account_number => '口座番号';
	@override String get enter_account_number => '口座番号を入力';
	@override late final _TranslationsSendShareLabelsJa share_labels = _TranslationsSendShareLabelsJa._(_root);
	@override String get qr_default_title => 'BLONIX';
	@override String get qr_default_subtitle => '保存';
	@override String get payment_qr_code_subject => 'BLONIX支払いQRコード';
	@override String get pay_me_via_blonix => 'BLONIX経由で{amount} {tokenSymbol}を支払ってください';
}

// Path: referral
class _TranslationsReferralJa implements TranslationsReferralEn {
	_TranslationsReferralJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get invite_friends => '友達を招待';
	@override String get invite_now => '今すぐ招待';
	@override String get how_to_refer => '紹介方法';
	@override String get refer_earn_up_to => '紹介して最大まで稼ぐ \n';
	@override String get commission_label => 'コミッション';
	@override String get share_referral_link => '紹介リンクを共有してUSDT報酬を獲得し始める';
	@override String get claim => '請求';
	@override String get ready_to_claim => '請求準備完了';
	@override String get referral_code => '紹介コード';
	@override String get referral_link => '紹介リンク';
	@override String get referral_rules => '紹介ルール';
	@override late final _TranslationsReferralRulesJa rules = _TranslationsReferralRulesJa._(_root);
}

// Path: onboarding.page1
class _TranslationsOnboardingPage1Ja implements TranslationsOnboardingPage1En {
	_TranslationsOnboardingPage1Ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '迅速かつ簡単な\n暗号資産決済ソリューション。';
	@override String get description => 'デジタルバンクを通じた\n支出方法と財務管理';
}

// Path: onboarding.page2
class _TranslationsOnboardingPage2Ja implements TranslationsOnboardingPage2En {
	_TranslationsOnboardingPage2Ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '安全な取引を\nあなたの指先で';
	@override String get description => 'デジタルバンクを通じた\n支出方法と財務管理';
}

// Path: onboarding.page3
class _TranslationsOnboardingPage3Ja implements TranslationsOnboardingPage3En {
	_TranslationsOnboardingPage3Ja._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '暗号資産ポートフォリオを\n簡単に管理';
	@override String get description => 'デジタルバンクを通じた\n支出方法と財務管理';
}

// Path: auth.sign_in
class _TranslationsAuthSignInJa implements TranslationsAuthSignInEn {
	_TranslationsAuthSignInJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'アカウントにサインイン';
	@override String get subtitle => 'メールアドレスとパスワードを入力してログイン';
	@override String get email_hint => 'mailali@gmail.com';
	@override String get email_label => 'メールアドレス';
	@override String get password_hint => '***********';
	@override String get password_label => 'パスワード';
	@override String get forgot_password => 'パスワードをお忘れですか？';
	@override String get no_account => 'アカウントをお持ちでないですか？ ';
	@override String get or_login_with => 'または次でログイン';
	@override String get google_title => 'Google';
	@override String get phone_title => '電話番号';
	@override late final _TranslationsAuthSignInValidatorsJa validators = _TranslationsAuthSignInValidatorsJa._(_root);
}

// Path: auth.sign_up
class _TranslationsAuthSignUpJa implements TranslationsAuthSignUpEn {
	_TranslationsAuthSignUpJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'サインアップ';
	@override String get subtitle => 'アカウントを作成して続けましょう！';
	@override String get repeat_password_hint => '***********';
	@override String get repeat_password_label => 'パスワード（確認）';
	@override String get already_account => 'すでにアカウントをお持ちですか？ ';
	@override String get any_referral => '紹介はありますか？ ';
	@override String get apply_code => 'コードを適用';
	@override late final _TranslationsAuthSignUpReferalJa referal = _TranslationsAuthSignUpReferalJa._(_root);
	@override String get or_sign_up_with => 'または次で登録';
	@override late final _TranslationsAuthSignUpValidatorsJa validators = _TranslationsAuthSignUpValidatorsJa._(_root);
}

// Path: auth.logout_dialog
class _TranslationsAuthLogoutDialogJa implements TranslationsAuthLogoutDialogEn {
	_TranslationsAuthLogoutDialogJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ログアウト';
	@override String get content => '本当にログアウトしますか？';
}

// Path: auth.biometric
class _TranslationsAuthBiometricJa implements TranslationsAuthBiometricEn {
	_TranslationsAuthBiometricJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonixのロック解除';
	@override String subtitle({required Object biometricType}) => '${biometricType}を使用してアカウントにアクセス';
	@override late final _TranslationsAuthBiometricTypesJa types = _TranslationsAuthBiometricTypesJa._(_root);
	@override String get error_auth => '認証に失敗しました。もう一度お試しください。';
	@override String get error_generic => 'エラーが発生しました。もう一度お試しください。';
	@override String get try_again => '再試行';
}

// Path: auth.forgot_password
class _TranslationsAuthForgotPasswordJa implements TranslationsAuthForgotPasswordEn {
	_TranslationsAuthForgotPasswordJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'パスワードをお忘れの方';
	@override String get subtitle => 'メールアドレスを入力してパスワードリセット用OTPを受け取る';
	@override String get send_otp => 'OTPを送信';
}

// Path: auth.otp
class _TranslationsAuthOtpJa implements TranslationsAuthOtpEn {
	_TranslationsAuthOtpJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '認証';
	@override String get subtitle => 'メールアドレスに認証コードを送信しました';
	@override String get validator => '有効な6桁のコードを入力してください';
	@override String get error_missing_password => '登録用のパスワードがありません';
}

// Path: auth.reset_password
class _TranslationsAuthResetPasswordJa implements TranslationsAuthResetPasswordEn {
	_TranslationsAuthResetPasswordJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'パスワードのリセット';
	@override String get subtitle => '新しいパスワードを入力してログイン';
	@override String get new_password_label => '新しいパスワード';
	@override String get confirm_password_label => '*新しいパスワード（確認）';
	@override String get change_button => 'パスワードを変更';
	@override late final _TranslationsAuthResetPasswordValidatorsJa validators = _TranslationsAuthResetPasswordValidatorsJa._(_root);
}

// Path: auth.mpin
class _TranslationsAuthMpinJa implements TranslationsAuthMpinEn {
	_TranslationsAuthMpinJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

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
class _TranslationsAuthEnterMpinJa implements TranslationsAuthEnterMpinEn {
	_TranslationsAuthEnterMpinJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enter mPin';
	@override String get subtitle => 'Enter mPin to get into the app';
	@override String get enter_mpin_label => 'Enter mPin';
	@override String get forgot_mpin => 'Forgot mPin?';
	@override String get pin_required => 'Please enter your 4-digit PIN';
	@override String get invalid_pin => 'Invalid PIN. Please try again.';
}

// Path: auth.forgot_mpin
class _TranslationsAuthForgotMpinJa implements TranslationsAuthForgotMpinEn {
	_TranslationsAuthForgotMpinJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Forgot mPin';
	@override String get subtitle => 'Reset your security PIN using OTP verification';
	@override String get send_otp => 'Send OTP';
	@override String get send_otp_description => 'We\'ll send an OTP to your registered email to reset your PIN';
	@override String get reset_pin => 'Reset Pin';
}

// Path: auth.phone_login
class _TranslationsAuthPhoneLoginJa implements TranslationsAuthPhoneLoginEn {
	_TranslationsAuthPhoneLoginJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Log In via Phone Number';
	@override String get subtitle => 'Enter your phone number to log in to your account';
	@override String get phone_label => 'Phone Number';
	@override String get phone_hint => 'Enter phone number';
	@override String get send_otp => 'Send OTP';
	@override String get no_account => 'Don\'t have an account? ';
	@override String get otp_subtitle => 'We\'ve sent you the verification code on your phone';
	@override late final _TranslationsAuthPhoneLoginValidatorsJa validators = _TranslationsAuthPhoneLoginValidatorsJa._(_root);
}

// Path: dashboard.apply_card
class _TranslationsDashboardApplyCardJa implements TranslationsDashboardApplyCardEn {
	_TranslationsDashboardApplyCardJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get apply_for => '申し込む';
	@override String get card_today => 'カードを今日！';
	@override String get subtitle => '今日から暗号資産支出の旅を始めましょう';
	@override String get title => 'カードを選択';
	@override late final _TranslationsDashboardApplyCardVirtualCardJa virtual_card = _TranslationsDashboardApplyCardVirtualCardJa._(_root);
	@override late final _TranslationsDashboardApplyCardPhysicalCardJa physical_card = _TranslationsDashboardApplyCardPhysicalCardJa._(_root);
	@override String get apply_button => 'カードを申し込む • ';
	@override String get price => '10 USD';
	@override late final _TranslationsDashboardApplyCardErrorsJa errors = _TranslationsDashboardApplyCardErrorsJa._(_root);
}

// Path: dashboard.physical_card
class _TranslationsDashboardPhysicalCardJa implements TranslationsDashboardPhysicalCardEn {
	_TranslationsDashboardPhysicalCardJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '今すぐ物理カードを入手！';
	@override String get subtitle => '20種類以上のカードから選べます。今すぐ選択！';
}

// Path: dashboard.team_up
class _TranslationsDashboardTeamUpJa implements TranslationsDashboardTeamUpEn {
	_TranslationsDashboardTeamUpJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get deal => 'チームアップ取引';
	@override String get title => 'チームアップで\n30%オフ';
	@override String get subtitle => '友達と一緒に参加して割引を楽しもう';
}

// Path: dashboard.deposit
class _TranslationsDashboardDepositJa implements TranslationsDashboardDepositEn {
	_TranslationsDashboardDepositJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '入金';
	@override String get amount_label => '入金金額';
	@override String get enter_amount => '金額を入力';
	@override String get min_max_limit => '0.01 USD - 50000 USD';
	@override String get button => '送金';
	@override String get get_code => 'コードを取得';
	@override String get code_subtitle => 'QRコードをスキャンして入金';
	@override String get copy_address => 'アドレスをコピー';
	@override String get save_image => '画像を保存';
	@override String get deposit_code_title => '入金コード';
	@override String get enter_code_label => '入金コードを入力';
	@override String get code_hint => 'コード';
	@override String get coming_soon => '近日公開';
	@override late final _TranslationsDashboardDepositSelectCurrencyJa select_currency = _TranslationsDashboardDepositSelectCurrencyJa._(_root);
}

// Path: dashboard.send
class _TranslationsDashboardSendJa implements TranslationsDashboardSendEn {
	_TranslationsDashboardSendJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonixユーザーへ送信';
	@override String get new_recipient => '新しい受取人';
	@override String get recent_recipient => '最近の受取人';
	@override String get no_data => 'データなし';
	@override String get next => '次へ';
	@override String get receive => '受け取る';
	@override late final _TranslationsDashboardSendTransferAmountJa transfer_amount = _TranslationsDashboardSendTransferAmountJa._(_root);
	@override String get recipient => '受取人';
	@override String get success_title => '正常に送信されました';
	@override late final _TranslationsDashboardSendSendToBlonixUserJa send_to_blonix_user = _TranslationsDashboardSendSendToBlonixUserJa._(_root);
	@override late final _TranslationsDashboardSendPayoutJa payout = _TranslationsDashboardSendPayoutJa._(_root);
	@override String get add_recipient => '受取人を追加';
	@override String get recipient_name => '受取人名';
	@override String get enter_name => '名前を入力';
	@override String get bank_name => '銀行名';
	@override String get enter_bank_name => '銀行名を入力';
	@override String get swift_code => 'SWIFTコード';
	@override String get enter_swift_code => 'SWIFTコードを入力';
	@override String get account_number => '口座番号';
	@override String get enter_account_number => '口座番号を入力';
}

// Path: earn.withdraw
class _TranslationsEarnWithdrawJa implements TranslationsEarnWithdrawEn {
	_TranslationsEarnWithdrawJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '出金';
	@override String get enter_amount => '金額を入力';
	@override String get select_network => 'ネットワークを選択';
	@override String get success_title => '出金成功';
	@override String get success_subtitle => '出金リクエストが正常に処理されました。';
	@override late final _TranslationsEarnWithdrawOnChainJa on_chain = _TranslationsEarnWithdrawOnChainJa._(_root);
	@override late final _TranslationsEarnWithdrawFiatJa fiat = _TranslationsEarnWithdrawFiatJa._(_root);
}

// Path: profile.referral
class _TranslationsProfileReferralJa implements TranslationsProfileReferralEn {
	_TranslationsProfileReferralJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '紹介';
	@override String get subtitle => '紹介して最大40%のコミッションを獲得。';
}

// Path: profile.security
class _TranslationsProfileSecurityJa implements TranslationsProfileSecurityEn {
	_TranslationsProfileSecurityJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get header => 'セキュリティ設定';
	@override String get title => 'セキュリティ';
	@override String get status => '中';
	@override String get app_lock_desc => 'アプリロックは生体認証によるロック解除とジェスチャーパスワードをサポートしています。有効にしたロック解除方法を使用して、権限を確認します。';
}

// Path: profile.payment
class _TranslationsProfilePaymentJa implements TranslationsProfilePaymentEn {
	_TranslationsProfilePaymentJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get header => '支払い設定';
	@override String get priority => '支払い優先順位';
	@override String get account_priority => '口座優先順位';
	@override String get low_balance => '残高不足アラート';
}

// Path: profile.general
class _TranslationsProfileGeneralJa implements TranslationsProfileGeneralEn {
	_TranslationsProfileGeneralJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get header => '一般';
	@override String get settings => '設定';
	@override String get language => '言語';
	@override String get support => 'サポートセンター';
	@override String get community => 'コミュニティ';
	@override String get share => '共有';
	@override String get about => '私たちについて';
	@override String get terms_and_conditions => '利用規約';
	@override String get privacy_policy => 'プライバシーポリシー';
}

// Path: profile.action
class _TranslationsProfileActionJa implements TranslationsProfileActionEn {
	_TranslationsProfileActionJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get logout => 'ログアウト';
}

// Path: verification.intro
class _TranslationsVerificationIntroJa implements TranslationsVerificationIntroEn {
	_TranslationsVerificationIntroJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '身分証明書、顔スキャン、\n書類確認の準備を\nしてください';
	@override String get id_scan_title => 'IDスキャン';
	@override String get id_scan_desc => '鮮明で完全な画像を撮影してください';
	@override String get face_scan_title => '顔スキャン';
	@override String get face_scan_desc => 'セルフィーがID写真と明確に一致することを確認してください';
	@override String get button => '認証を開始';
}

// Path: verification.form
class _TranslationsVerificationFormJa implements TranslationsVerificationFormEn {
	_TranslationsVerificationFormJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'IDをスキャン';
	@override String get subtitle => '以下の詳細を入力してください';
	@override String get first_name => '名';
	@override String get last_name => '姓';
	@override String get dob => '生年月日';
	@override String get nationality => '国籍';
	@override String get id_type => 'IDタイプ';
	@override String get id_number => 'ID番号';
	@override String get address => '住所';
	@override String get city => '市町村';
	@override String get country => '国';
	@override String get post_code => '郵便番号';
	@override late final _TranslationsVerificationFormHintJa hint = _TranslationsVerificationFormHintJa._(_root);
	@override String get button => '続ける';
}

// Path: verification.scan
class _TranslationsVerificationScanJa implements TranslationsVerificationScanEn {
	_TranslationsVerificationScanJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title_id => 'IDをスキャン';
	@override String get desc_id => '鮮明で完全な画像を撮影してください';
	@override String get title_face => '顔スキャン';
	@override String get desc_face => 'セルフィーがID写真と明確に一致することを確認してください';
	@override String get step_front => '表面';
	@override String get step_back => '裏面';
	@override String get upload_hint => 'IDの鮮明な表面写真をアップロードしてください';
	@override String get confirm => '画像を送信してよろしいですか？';
	@override String get capture_image => '画像をキャプチャ';
	@override String get capture_face => '顔をキャプチャ';
	@override String get take_again => '再撮影';
	@override String get continue_action => '続ける';
	@override String get upload_id_back => 'IDの裏面画像をアップロードしてください';
	@override String get upload_id_front => 'IDの表面画像をアップロードしてください';
}

// Path: verification.steps
class _TranslationsVerificationStepsJa implements TranslationsVerificationStepsEn {
	_TranslationsVerificationStepsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get follow_steps => 'アカウントを確認する手順に従ってください';
	@override String get personal_information => '個人情報';
	@override String get kContinue => '続ける';
	@override String get start_over => '最初からやり直す';
	@override String get go_to_home => 'ホームに戻る';
	@override String get liveness_check => 'ライブネスチェック';
	@override String get follow_instructions => '画面の指示に従ってください。';
	@override String get camera => 'カメラ';
	@override String get gallery => 'ギャラリー';
	@override String get coming_soon => '近日公開';
	@override String get step_coming_soon => 'ステップ {currentStep} 近日公開';
	@override String get verified => '確認済み';
	@override String get in_progress => '処理中';
	@override String get rejected => '拒否されました';
	@override String get verified_success => 'あなたの身元が正常に確認されました。';
	@override String get verification_under_process => '確認処理中です。すぐにお知らせします';
	@override String get verification_rejected => '認証が拒否されました。サポートにお問い合わせください。';
	@override String get facial_recognition => '顔認識';
	@override String get continue_action => '続ける';
	@override String get kyc_submitted_successfully => 'KYCが正常に送信されました';
}

// Path: bind_card.points
class _TranslationsBindCardPointsJa implements TranslationsBindCardPointsEn {
	_TranslationsBindCardPointsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get p1 => '1. カードを紐付けした後、自動的に有効化されます。残高不足による取引失敗やリスク管理の作動を避けるため、使用前にチャージしてください。';
	@override String get p2 => '2. 情報が正しいことを確認してください。カードの追加に成功した後、確認情報はこのカードに紐付けられます。';
	@override String get p3 => '3. アクティベーションコードはパッケージに記載されています。有効化するまでパッケージを捨てないでください！';
}

// Path: security.security_level
class _TranslationsSecuritySecurityLevelJa implements TranslationsSecuritySecurityLevelEn {
	_TranslationsSecuritySecurityLevelJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'セキュリティレベル';
	@override String get subtitle => 'アカウントのセキュリティを強化';
}

// Path: security.authentication_methods
class _TranslationsSecurityAuthenticationMethodsJa implements TranslationsSecurityAuthenticationMethodsEn {
	_TranslationsSecurityAuthenticationMethodsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '認証方法';
	@override String get passkey => 'パスキー';
	@override String get google_authenticator => 'Google Authenticator';
	@override String get email => 'メール';
	@override String get phone => '電話';
}

// Path: security.phone_authentication
class _TranslationsSecurityPhoneAuthenticationJa implements TranslationsSecurityPhoneAuthenticationEn {
	_TranslationsSecurityPhoneAuthenticationJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get add_phone_number => '電話番号を追加';
	@override String get change_phone_number => '電話番号を変更';
	@override String get no_phone_number => '電話番号が追加されていません';
	@override String get phone_number_label => '電話番号';
	@override String get phone_number_hint => '電話番号を入力';
	@override String get phone_required => '電話番号を入力してください';
	@override String get phone_invalid => '有効な電話番号を入力してください';
	@override String get verify_update => '確認して更新';
}

// Path: security.advanced_security
class _TranslationsSecurityAdvancedSecurityJa implements TranslationsSecurityAdvancedSecurityEn {
	_TranslationsSecurityAdvancedSecurityJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '高度なセキュリティ';
	@override String get devices => 'デバイス';
	@override String get change_password => 'パスワードを変更';
	@override String get app_lock => 'アプリロック';
	@override String get card_privacy_control => 'カードプライバシー管理';
	@override String get device => 'デバイス';
	@override String get no_devices_found => 'デバイスが見つかりません';
	@override String get device_warning => '異常な活動を検出した場合は、アカウントのセキュリティを確保するために、すぐにパスワードを更新してください。更新後、すべてのデバイスからログアウトされます。';
	@override String get remove_device_confirm => 'このデバイスを削除してもよろしいですか？この操作は元に戻せません。';
	@override String get remove_device => 'デバイスを削除';
	@override String get removing => '削除中...';
	@override String get remove => '削除';
	@override String get logout_from_all_devices => 'すべてのデバイスからログアウト';
	@override String get app_lock_desc => 'アプリロックは生体認証によるロック解除とジェスチャーパスワードをサポートしています。有効にしたロック解除方法を使用して、権限を確認します。';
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
class _TranslationsSecurityAccountManagementJa implements TranslationsSecurityAccountManagementEn {
	_TranslationsSecurityAccountManagementJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'アカウント管理';
	@override String get account_enabled => 'アカウント有効';
	@override String get delete_account => 'アカウントを削除';
}

// Path: cards.actions
class _TranslationsCardsActionsJa implements TranslationsCardsActionsEn {
	_TranslationsCardsActionsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get top_up => 'チャージ';
	@override String get view => '表示';
	@override String get settings => '設定';
	@override String get new_card => '新しいカード';
}

// Path: cards.top_up
class _TranslationsCardsTopUpJa implements TranslationsCardsTopUpEn {
	_TranslationsCardsTopUpJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'チャージ';
	@override String get amount_label => 'チャージ金額';
	@override String get min_amount => '最低 10 USD';
	@override String get fees => '手数料';
	@override String get received_amount => '受取金額';
	@override String get confirm => '確認';
	@override String get max => '最大';
	@override String get success => '入金成功';
	@override String get error_generic => 'エラーが発生しました';
}

// Path: cards.details
class _TranslationsCardsDetailsJa implements TranslationsCardsDetailsEn {
	_TranslationsCardsDetailsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'カード詳細';
	@override String get security_info_title => 'セキュリティ情報';
	@override String get security_info_desc => 'これらの詳細は安全に取得され、この画面を離れるまでのみ表示されます。';
	@override String get copy_number => 'カード番号';
	@override String get copy_expiry => '有効期限';
	@override String get copy_cvv => 'CVVコード';
	@override String copied_success({required Object label}) => '${label}がクリップボードにコピーされました';
}

// Path: cards.days
class _TranslationsCardsDaysJa implements TranslationsCardsDaysEn {
	_TranslationsCardsDaysJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get monday => '月曜日';
	@override String get tuesday => '火曜日';
	@override String get wednesday => '水曜日';
	@override String get thursday => '木曜日';
	@override String get friday => '金曜日';
	@override String get saturday => '土曜日';
	@override String get sunday => '日曜日';
}

// Path: cards.months
class _TranslationsCardsMonthsJa implements TranslationsCardsMonthsEn {
	_TranslationsCardsMonthsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get jan => '1月';
	@override String get feb => '2月';
	@override String get mar => '3月';
	@override String get apr => '4月';
	@override String get may => '5月';
	@override String get jun => '6月';
	@override String get jul => '7月';
	@override String get aug => '8月';
	@override String get sep => '9月';
	@override String get oct => '10月';
	@override String get nov => '11月';
	@override String get dec => '12月';
}

// Path: cards.transaction_status
class _TranslationsCardsTransactionStatusJa implements TranslationsCardsTransactionStatusEn {
	_TranslationsCardsTransactionStatusJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get authorization => '承認';
	@override String get completed => '完了';
	@override String get refunded => '返金済み';
	@override String get failed => '失敗';
}

// Path: cards.card_pin
class _TranslationsCardsCardPinJa implements TranslationsCardsCardPinEn {
	_TranslationsCardsCardPinJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'カードPIN';
	@override String get error_loading => 'PINの読み込みエラー';
	@override String get attention => '注意';
	@override String get pin_required => 'ATM引き出しまたはオフライン取引にはPINが必要です。';
	@override String get do_not_share => 'カードのセキュリティを保護するため、PINを他人と共有しないでください。';
	@override String get change_limit => 'PINコードは6か月に1回のみ変更できます。';
	@override String get change_pin => 'PINを変更';
}

// Path: cards.transaction_detail
class _TranslationsCardsTransactionDetailJa implements TranslationsCardsTransactionDetailEn {
	_TranslationsCardsTransactionDetailJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '取引詳細';
	@override String get no_details => '取引詳細が利用できません';
	@override String get retry => '再試行';
	@override String get session_expired => 'セッションが期限切れ';
	@override String get payment_account => '支払いアカウント';
	@override String get payment_method => '支払い方法';
	@override String get credit_account => 'クレジットアカウント';
	@override String get transaction_events => '取引イベント';
	@override String get date => '日付';
	@override String get card_number => 'カード番号';
	@override String get mcc => 'MCC';
	@override String get eating_place => '飲食場所';
	@override String get type => 'タイプ';
	@override String get channel => 'チャネル';
	@override String get merchant_country => '加盟店国';
	@override String get transaction_id => '取引ID';
	@override String get principal => '元本';
	@override String get reversal => '取消';
	@override String get refund => '返金';
}

// Path: cards.card_actions
class _TranslationsCardsCardActionsJa implements TranslationsCardsCardActionsEn {
	_TranslationsCardsCardActionsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get apply_physical => '物理カードを申請';
	@override String get apply_physical_subtitle => '物理カードをオンラインで登録\nATM引き出しとPOS取引をサポート';
	@override String get apply_virtual => '仮想カードを申請';
	@override String get apply_virtual_subtitle => '仮想カードをオンラインで申請';
	@override String get bind_physical => '物理カードをバインド';
	@override String get bind_physical_subtitle => 'オフラインエージェントから取得した\nカードを有効化';
}

// Path: hub.categories
class _TranslationsHubCategoriesJa implements TranslationsHubCategoriesEn {
	_TranslationsHubCategoriesJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get popular => '人気';
	@override String get card => 'カード';
	@override String get transaction => '取引';
	@override String get support => 'サポート';
}

// Path: hub.items
class _TranslationsHubItemsJa implements TranslationsHubItemsEn {
	_TranslationsHubItemsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get p2p => 'P2P';
	@override String get referral => '紹介';
	@override String get gift => 'ギフト';
	@override String get vouchers => 'バウチャー';
	@override String get credit => 'クレジット';
	@override String get withdraw => '引き出す';
	@override String get apply => '申請';
	@override String get priority => '優先順位';
	@override String get deposit => '入金';
	@override String get earn => '獲得';
	@override String get send => '送信';
	@override String get receive => '受信';
	@override String get scan => 'スキャン';
	@override String get convert => '変換';
	@override String get alert => 'アラート';
	@override String get help => 'ヘルプ';
	@override String get community => 'コミュニティ';
	@override String get chat => 'チャット';
}

// Path: send.share_labels
class _TranslationsSendShareLabelsJa implements TranslationsSendShareLabelsEn {
	_TranslationsSendShareLabelsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get save => '保存';
	@override String get x => 'X';
	@override String get telegram => 'Telegram';
	@override String get whatsapp => 'WhatsApp';
	@override String get more => 'その他';
}

// Path: referral.rules
class _TranslationsReferralRulesJa implements TranslationsReferralRulesEn {
	_TranslationsReferralRulesJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get how_to_refer_title => '紹介を成功させる方法';
	@override String get how_to_refer_content => '友達は登録時にあなたの紹介リンクを使用するか、紹介IDを入力して紹介を成立させる必要があります。紹介が完了すると変更できません。ユーザーが既に登録済みの場合、紹介関係を確立することはできません。';
	@override String get how_to_earn_title => 'コミッションを獲得する方法';
	@override String get how_to_earn_content => '友達を紹介すると、カードを有効化した時点ですぐにコミッションを受け取れます。また、30日後に決済される取引に対して継続的なコミッションも獲得できます。\n\nさらに、ティア2紹介プログラムを提供しています。友達が他の人を紹介した際に、友達の収益に影響を与えることなく、より多くのコミッションを獲得できます。';
	@override String get how_to_earn_more_title => 'より多くのコミッションを獲得する方法';
	@override String get how_to_earn_more_content => 'リワードレベルを上げてより多くのコミッションを獲得しましょう。\n\n友達をカード有効化に招待し、紹介ページでいつでもレベルを確認できます。';
	@override String get related_statement_title => '関連する声明';
	@override String get related_statement_content => '紹介プログラムの利用規約はいつでも変更される場合がありますので、定期的にご確認ください。利用規約の変更後も友達を紹介し続ける場合、新しい規約に同意したことになります。';
}

// Path: auth.sign_in.validators
class _TranslationsAuthSignInValidatorsJa implements TranslationsAuthSignInValidatorsEn {
	_TranslationsAuthSignInValidatorsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get email_required => 'メールアドレスを入力してください';
	@override String get email_invalid => '有効なメールアドレスを入力してください';
	@override String get password_required => 'パスワードを入力してください';
}

// Path: auth.sign_up.referal
class _TranslationsAuthSignUpReferalJa implements TranslationsAuthSignUpReferalEn {
	_TranslationsAuthSignUpReferalJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get do_you_have_a_referral_code => '紹介コードをお持ちですか？';
	@override String get enter_your_referral_code => '紹介コードを入力して報酬を獲得';
	@override String get enter_referral_code => '紹介コードを入力 ';
	@override String get kContinue => '続ける';
	@override String get congratulations => 'おめでとうございます！';
	@override String get you_have_earned => '獲得しました';
}

// Path: auth.sign_up.validators
class _TranslationsAuthSignUpValidatorsJa implements TranslationsAuthSignUpValidatorsEn {
	_TranslationsAuthSignUpValidatorsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get password_length => 'パスワードは6文字以上である必要があります';
	@override String get repeat_password_required => 'パスワードを再入力してください';
	@override String get password_mismatch => 'パスワードが一致しません';
}

// Path: auth.biometric.types
class _TranslationsAuthBiometricTypesJa implements TranslationsAuthBiometricTypesEn {
	_TranslationsAuthBiometricTypesJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get face_id => 'Face ID';
	@override String get fingerprint => '指紋認証';
	@override String get biometric => '生体認証';
}

// Path: auth.reset_password.validators
class _TranslationsAuthResetPasswordValidatorsJa implements TranslationsAuthResetPasswordValidatorsEn {
	_TranslationsAuthResetPasswordValidatorsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get required => '新しいパスワードを入力してください';
	@override String get confirm_required => 'パスワードを確認してください';
	@override String get mismatch => 'パスワードが一致しません';
}

// Path: auth.phone_login.validators
class _TranslationsAuthPhoneLoginValidatorsJa implements TranslationsAuthPhoneLoginValidatorsEn {
	_TranslationsAuthPhoneLoginValidatorsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get phone_required => 'Please enter your phone number';
	@override String get phone_invalid => 'Please enter a valid phone number';
}

// Path: dashboard.apply_card.virtual_card
class _TranslationsDashboardApplyCardVirtualCardJa implements TranslationsDashboardApplyCardVirtualCardEn {
	_TranslationsDashboardApplyCardVirtualCardJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'バーチャルカード';
	@override String get subtitle => 'オンラインまたは店舗で非接触決済';
}

// Path: dashboard.apply_card.physical_card
class _TranslationsDashboardApplyCardPhysicalCardJa implements TranslationsDashboardApplyCardPhysicalCardEn {
	_TranslationsDashboardApplyCardPhysicalCardJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '物理カード';
	@override String get subtitle => 'タッチ決済 • ATM出金';
}

// Path: dashboard.apply_card.errors
class _TranslationsDashboardApplyCardErrorsJa implements TranslationsDashboardApplyCardErrorsEn {
	_TranslationsDashboardApplyCardErrorsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get virtual_limit => 'バーチャルカードは2枚までです。';
	@override String get physical_limit => '物理カードは3枚までです。';
	@override String get kyc_required => 'カードを申し込むには本人確認（KYC）を完了してください。';
}

// Path: dashboard.deposit.select_currency
class _TranslationsDashboardDepositSelectCurrencyJa implements TranslationsDashboardDepositSelectCurrencyEn {
	_TranslationsDashboardDepositSelectCurrencyJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '通貨を選択';
	@override late final _TranslationsDashboardDepositSelectCurrencyTabsJa tabs = _TranslationsDashboardDepositSelectCurrencyTabsJa._(_root);
	@override late final _TranslationsDashboardDepositSelectCurrencyLocalDescJa local_desc = _TranslationsDashboardDepositSelectCurrencyLocalDescJa._(_root);
}

// Path: dashboard.send.transfer_amount
class _TranslationsDashboardSendTransferAmountJa implements TranslationsDashboardSendTransferAmountEn {
	_TranslationsDashboardSendTransferAmountJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '送金金額';
	@override String get available => '利用可能残高';
	@override String get add_note => 'メモを追加';
	@override String get confirm => '確認';
}

// Path: dashboard.send.send_to_blonix_user
class _TranslationsDashboardSendSendToBlonixUserJa implements TranslationsDashboardSendSendToBlonixUserEn {
	_TranslationsDashboardSendSendToBlonixUserJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Blonixユーザーへ送信';
	@override String get subtitle => '高速内部転送、UID/メール/電話で送信';
}

// Path: dashboard.send.payout
class _TranslationsDashboardSendPayoutJa implements TranslationsDashboardSendPayoutEn {
	_TranslationsDashboardSendPayoutJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'フィアットペイアウト';
	@override String get subtitle => '暗号通貨を送信し、銀行口座または電子ウォレットでフィアットを受け取る';
	@override String get amount_label => '送金額';
	@override String get recipient_label => '受取人が受け取る';
	@override String get receive_with => 'で受け取る';
	@override String get select_recipient => '受取人を選択/追加';
	@override String get fee => '手数料';
	@override String get estimated_arrival => '到着予定 ';
	@override String get check_recipient => '確認する受取人を選択';
	@override String get error_amount => '有効な金額を入力してください';
	@override String get available => '利用可能 0 USDT';
}

// Path: earn.withdraw.on_chain
class _TranslationsEarnWithdrawOnChainJa implements TranslationsEarnWithdrawOnChainEn {
	_TranslationsEarnWithdrawOnChainJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'オンチェーン出金';
	@override String get subtitle => '外部ウォレットアドレスへ暗号資産を転送';
}

// Path: earn.withdraw.fiat
class _TranslationsEarnWithdrawFiatJa implements TranslationsEarnWithdrawFiatEn {
	_TranslationsEarnWithdrawFiatJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '法定通貨の支払い';
	@override String get subtitle => '暗号資産を出金して銀行口座で法定通貨を受け取る';
}

// Path: verification.form.hint
class _TranslationsVerificationFormHintJa implements TranslationsVerificationFormHintEn {
	_TranslationsVerificationFormHintJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get first_name => '名を入力';
	@override String get last_name => '姓を入力';
	@override String get date => '日付を選択';
	@override String get nationality => '国籍を選択';
	@override String get id_type => 'IDタイプを選択';
	@override String get id_number => 'ID番号を入力';
	@override String get address => '住所を入力';
	@override String get city => '市町村を入力';
	@override String get country => '国を入力';
	@override String get post_code => '郵便番号を入力';
}

// Path: dashboard.deposit.select_currency.tabs
class _TranslationsDashboardDepositSelectCurrencyTabsJa implements TranslationsDashboardDepositSelectCurrencyTabsEn {
	_TranslationsDashboardDepositSelectCurrencyTabsJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get all => 'すべて';
	@override String get crypto => '暗号通貨';
	@override String get local => '現地通貨';
}

// Path: dashboard.deposit.select_currency.local_desc
class _TranslationsDashboardDepositSelectCurrencyLocalDescJa implements TranslationsDashboardDepositSelectCurrencyLocalDescEn {
	_TranslationsDashboardDepositSelectCurrencyLocalDescJa._(this._root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get sort_code => 'ソートコードと口座番号';
	@override String get iban => 'IBAN および Swift/BIC';
}

/// The flat map containing all translations for locale <ja>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsJa {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'welcome.title' => 'Blonixへようこそ',
			'onboarding.page1.title' => '迅速かつ簡単な\n暗号資産決済ソリューション。',
			'onboarding.page1.description' => 'デジタルバンクを通じた\n支出方法と財務管理',
			'onboarding.page2.title' => '安全な取引を\nあなたの指先で',
			'onboarding.page2.description' => 'デジタルバンクを通じた\n支出方法と財務管理',
			'onboarding.page3.title' => '暗号資産ポートフォリオを\n簡単に管理',
			'onboarding.page3.description' => 'デジタルバンクを通じた\n支出方法と財務管理',
			'buttons.get_started' => '始める',
			'buttons.login' => 'ログイン',
			'buttons.continue_action' => '続ける',
			'buttons.sign_up' => 'サインアップ',
			'buttons.register' => '登録',
			'buttons.send' => '送金',
			'buttons.deposit' => '入金',
			'buttons.scan' => 'スキャン',
			'buttons.earn' => '稼ぐ',
			'buttons.more' => 'もっと',
			'buttons.apply_now' => '今すぐ申し込む',
			'buttons.go_referral' => '紹介へ',
			'buttons.cancel' => 'キャンセル',
			'buttons.logout' => 'ログアウト',
			'buttons.withdraw' => '出金',
			'auth.sign_in.title' => 'アカウントにサインイン',
			'auth.sign_in.subtitle' => 'メールアドレスとパスワードを入力してログイン',
			'auth.sign_in.email_hint' => 'mailali@gmail.com',
			'auth.sign_in.email_label' => 'メールアドレス',
			'auth.sign_in.password_hint' => '***********',
			'auth.sign_in.password_label' => 'パスワード',
			'auth.sign_in.forgot_password' => 'パスワードをお忘れですか？',
			'auth.sign_in.no_account' => 'アカウントをお持ちでないですか？ ',
			'auth.sign_in.or_login_with' => 'または次でログイン',
			'auth.sign_in.google_title' => 'Google',
			'auth.sign_in.phone_title' => '電話番号',
			'auth.sign_in.validators.email_required' => 'メールアドレスを入力してください',
			'auth.sign_in.validators.email_invalid' => '有効なメールアドレスを入力してください',
			'auth.sign_in.validators.password_required' => 'パスワードを入力してください',
			'auth.sign_up.title' => 'サインアップ',
			'auth.sign_up.subtitle' => 'アカウントを作成して続けましょう！',
			'auth.sign_up.repeat_password_hint' => '***********',
			'auth.sign_up.repeat_password_label' => 'パスワード（確認）',
			'auth.sign_up.already_account' => 'すでにアカウントをお持ちですか？ ',
			'auth.sign_up.any_referral' => '紹介はありますか？ ',
			'auth.sign_up.apply_code' => 'コードを適用',
			'auth.sign_up.referal.do_you_have_a_referral_code' => '紹介コードをお持ちですか？',
			'auth.sign_up.referal.enter_your_referral_code' => '紹介コードを入力して報酬を獲得',
			'auth.sign_up.referal.enter_referral_code' => '紹介コードを入力 ',
			'auth.sign_up.referal.kContinue' => '続ける',
			'auth.sign_up.referal.congratulations' => 'おめでとうございます！',
			'auth.sign_up.referal.you_have_earned' => '獲得しました',
			'auth.sign_up.or_sign_up_with' => 'または次で登録',
			'auth.sign_up.validators.password_length' => 'パスワードは6文字以上である必要があります',
			'auth.sign_up.validators.repeat_password_required' => 'パスワードを再入力してください',
			'auth.sign_up.validators.password_mismatch' => 'パスワードが一致しません',
			'auth.logout_dialog.title' => 'ログアウト',
			'auth.logout_dialog.content' => '本当にログアウトしますか？',
			'auth.biometric.title' => 'Blonixのロック解除',
			'auth.biometric.subtitle' => ({required Object biometricType}) => '${biometricType}を使用してアカウントにアクセス',
			'auth.biometric.types.face_id' => 'Face ID',
			'auth.biometric.types.fingerprint' => '指紋認証',
			'auth.biometric.types.biometric' => '生体認証',
			'auth.biometric.error_auth' => '認証に失敗しました。もう一度お試しください。',
			'auth.biometric.error_generic' => 'エラーが発生しました。もう一度お試しください。',
			'auth.biometric.try_again' => '再試行',
			'auth.forgot_password.title' => 'パスワードをお忘れの方',
			'auth.forgot_password.subtitle' => 'メールアドレスを入力してパスワードリセット用OTPを受け取る',
			'auth.forgot_password.send_otp' => 'OTPを送信',
			'auth.otp.title' => '認証',
			'auth.otp.subtitle' => 'メールアドレスに認証コードを送信しました',
			'auth.otp.validator' => '有効な6桁のコードを入力してください',
			'auth.otp.error_missing_password' => '登録用のパスワードがありません',
			'auth.reset_password.title' => 'パスワードのリセット',
			'auth.reset_password.subtitle' => '新しいパスワードを入力してログイン',
			'auth.reset_password.new_password_label' => '新しいパスワード',
			'auth.reset_password.confirm_password_label' => '*新しいパスワード（確認）',
			'auth.reset_password.change_button' => 'パスワードを変更',
			'auth.reset_password.validators.required' => '新しいパスワードを入力してください',
			'auth.reset_password.validators.confirm_required' => 'パスワードを確認してください',
			'auth.reset_password.validators.mismatch' => 'パスワードが一致しません',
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
			'dashboard.title' => 'マイダッシュボード',
			'dashboard.total_balance' => '総残高',
			'dashboard.transaction_history' => '取引履歴',
			'dashboard.monthly' => '月次',
			'dashboard.apply_card.apply_for' => '申し込む',
			'dashboard.apply_card.card_today' => 'カードを今日！',
			'dashboard.apply_card.subtitle' => '今日から暗号資産支出の旅を始めましょう',
			'dashboard.apply_card.title' => 'カードを選択',
			'dashboard.apply_card.virtual_card.title' => 'バーチャルカード',
			'dashboard.apply_card.virtual_card.subtitle' => 'オンラインまたは店舗で非接触決済',
			'dashboard.apply_card.physical_card.title' => '物理カード',
			'dashboard.apply_card.physical_card.subtitle' => 'タッチ決済 • ATM出金',
			'dashboard.apply_card.apply_button' => 'カードを申し込む • ',
			'dashboard.apply_card.price' => '10 USD',
			'dashboard.apply_card.errors.virtual_limit' => 'バーチャルカードは2枚までです。',
			'dashboard.apply_card.errors.physical_limit' => '物理カードは3枚までです。',
			'dashboard.apply_card.errors.kyc_required' => 'カードを申し込むには本人確認（KYC）を完了してください。',
			'dashboard.physical_card.title' => '今すぐ物理カードを入手！',
			'dashboard.physical_card.subtitle' => '20種類以上のカードから選べます。今すぐ選択！',
			'dashboard.team_up.deal' => 'チームアップ取引',
			'dashboard.team_up.title' => 'チームアップで\n30%オフ',
			'dashboard.team_up.subtitle' => '友達と一緒に参加して割引を楽しもう',
			'dashboard.deposit.title' => '入金',
			'dashboard.deposit.amount_label' => '入金金額',
			'dashboard.deposit.enter_amount' => '金額を入力',
			'dashboard.deposit.min_max_limit' => '0.01 USD - 50000 USD',
			'dashboard.deposit.button' => '送金',
			'dashboard.deposit.get_code' => 'コードを取得',
			'dashboard.deposit.code_subtitle' => 'QRコードをスキャンして入金',
			'dashboard.deposit.copy_address' => 'アドレスをコピー',
			'dashboard.deposit.save_image' => '画像を保存',
			'dashboard.deposit.deposit_code_title' => '入金コード',
			'dashboard.deposit.enter_code_label' => '入金コードを入力',
			'dashboard.deposit.code_hint' => 'コード',
			'dashboard.deposit.coming_soon' => '近日公開',
			'dashboard.deposit.select_currency.title' => '通貨を選択',
			'dashboard.deposit.select_currency.tabs.all' => 'すべて',
			'dashboard.deposit.select_currency.tabs.crypto' => '暗号通貨',
			'dashboard.deposit.select_currency.tabs.local' => '現地通貨',
			'dashboard.deposit.select_currency.local_desc.sort_code' => 'ソートコードと口座番号',
			'dashboard.deposit.select_currency.local_desc.iban' => 'IBAN および Swift/BIC',
			'dashboard.send.title' => 'Blonixユーザーへ送信',
			'dashboard.send.new_recipient' => '新しい受取人',
			'dashboard.send.recent_recipient' => '最近の受取人',
			'dashboard.send.no_data' => 'データなし',
			'dashboard.send.next' => '次へ',
			'dashboard.send.receive' => '受け取る',
			'dashboard.send.transfer_amount.title' => '送金金額',
			'dashboard.send.transfer_amount.available' => '利用可能残高',
			'dashboard.send.transfer_amount.add_note' => 'メモを追加',
			'dashboard.send.transfer_amount.confirm' => '確認',
			'dashboard.send.recipient' => '受取人',
			'dashboard.send.success_title' => '正常に送信されました',
			'dashboard.send.send_to_blonix_user.title' => 'Blonixユーザーへ送信',
			'dashboard.send.send_to_blonix_user.subtitle' => '高速内部転送、UID/メール/電話で送信',
			'dashboard.send.payout.title' => 'フィアットペイアウト',
			'dashboard.send.payout.subtitle' => '暗号通貨を送信し、銀行口座または電子ウォレットでフィアットを受け取る',
			'dashboard.send.payout.amount_label' => '送金額',
			'dashboard.send.payout.recipient_label' => '受取人が受け取る',
			'dashboard.send.payout.receive_with' => 'で受け取る',
			'dashboard.send.payout.select_recipient' => '受取人を選択/追加',
			'dashboard.send.payout.fee' => '手数料',
			'dashboard.send.payout.estimated_arrival' => '到着予定 ',
			'dashboard.send.payout.check_recipient' => '確認する受取人を選択',
			'dashboard.send.payout.error_amount' => '有効な金額を入力してください',
			'dashboard.send.payout.available' => '利用可能 0 USDT',
			'dashboard.send.add_recipient' => '受取人を追加',
			'dashboard.send.recipient_name' => '受取人名',
			'dashboard.send.enter_name' => '名前を入力',
			'dashboard.send.bank_name' => '銀行名',
			'dashboard.send.enter_bank_name' => '銀行名を入力',
			'dashboard.send.swift_code' => 'SWIFTコード',
			'dashboard.send.enter_swift_code' => 'SWIFTコードを入力',
			'dashboard.send.account_number' => '口座番号',
			'dashboard.send.enter_account_number' => '口座番号を入力',
			'earn.withdraw.title' => '出金',
			'earn.withdraw.enter_amount' => '金額を入力',
			'earn.withdraw.select_network' => 'ネットワークを選択',
			'earn.withdraw.success_title' => '出金成功',
			'earn.withdraw.success_subtitle' => '出金リクエストが正常に処理されました。',
			'earn.withdraw.on_chain.title' => 'オンチェーン出金',
			'earn.withdraw.on_chain.subtitle' => '外部ウォレットアドレスへ暗号資産を転送',
			'earn.withdraw.fiat.title' => '法定通貨の支払い',
			'earn.withdraw.fiat.subtitle' => '暗号資産を出金して銀行口座で法定通貨を受け取る',
			'profile.title' => 'プロフィール',
			'profile.loading' => '読み込み中...',
			'profile.referral.title' => '紹介',
			'profile.referral.subtitle' => '紹介して最大40%のコミッションを獲得。',
			'profile.security.header' => 'セキュリティ設定',
			'profile.security.title' => 'セキュリティ',
			'profile.security.status' => '中',
			'profile.security.app_lock_desc' => 'アプリロックは生体認証によるロック解除とジェスチャーパスワードをサポートしています。有効にしたロック解除方法を使用して、権限を確認します。',
			'profile.payment.header' => '支払い設定',
			'profile.payment.priority' => '支払い優先順位',
			'profile.payment.account_priority' => '口座優先順位',
			'profile.payment.low_balance' => '残高不足アラート',
			'profile.general.header' => '一般',
			'profile.general.settings' => '設定',
			'profile.general.language' => '言語',
			'profile.general.support' => 'サポートセンター',
			'profile.general.community' => 'コミュニティ',
			'profile.general.share' => '共有',
			'profile.general.about' => '私たちについて',
			'profile.general.terms_and_conditions' => '利用規約',
			'profile.general.privacy_policy' => 'プライバシーポリシー',
			'profile.action.logout' => 'ログアウト',
			'profile.change_email' => 'メールを変更',
			'profile.new_email_address' => '新しいメールアドレス',
			'profile.enter_new_email' => '新しいメールアドレスを入力',
			'profile.otp_code' => 'OTPコード',
			'profile.send_otp' => 'OTPを送信',
			'profile.verify_update' => '確認して更新',
			'profile.uid' => 'UID',
			'profile.set_nickname' => 'ニックネームを設定',
			'profile.enter_nickname' => 'ニックネームを入力',
			'profile.identity_verification' => '本人確認',
			'profile.account_verification' => 'アカウント確認',
			'profile.save' => '保存',
			'profile.delete_account' => 'アカウントを削除',
			'profile.profile' => 'プロフィール',
			'profile.no_nickname' => 'ニックネームなし',
			'profile.uid_label' => 'UID :',
			'profile.uid_copied' => 'UIDがクリップボードにコピーされました',
			'verification.title' => 'アカウント認証',
			'verification.intro.title' => '身分証明書、顔スキャン、\n書類確認の準備を\nしてください',
			'verification.intro.id_scan_title' => 'IDスキャン',
			'verification.intro.id_scan_desc' => '鮮明で完全な画像を撮影してください',
			'verification.intro.face_scan_title' => '顔スキャン',
			'verification.intro.face_scan_desc' => 'セルフィーがID写真と明確に一致することを確認してください',
			'verification.intro.button' => '認証を開始',
			'verification.form.title' => 'IDをスキャン',
			'verification.form.subtitle' => '以下の詳細を入力してください',
			'verification.form.first_name' => '名',
			'verification.form.last_name' => '姓',
			'verification.form.dob' => '生年月日',
			'verification.form.nationality' => '国籍',
			'verification.form.id_type' => 'IDタイプ',
			'verification.form.id_number' => 'ID番号',
			'verification.form.address' => '住所',
			'verification.form.city' => '市町村',
			'verification.form.country' => '国',
			'verification.form.post_code' => '郵便番号',
			'verification.form.hint.first_name' => '名を入力',
			'verification.form.hint.last_name' => '姓を入力',
			'verification.form.hint.date' => '日付を選択',
			'verification.form.hint.nationality' => '国籍を選択',
			'verification.form.hint.id_type' => 'IDタイプを選択',
			'verification.form.hint.id_number' => 'ID番号を入力',
			'verification.form.hint.address' => '住所を入力',
			'verification.form.hint.city' => '市町村を入力',
			'verification.form.hint.country' => '国を入力',
			'verification.form.hint.post_code' => '郵便番号を入力',
			'verification.form.button' => '続ける',
			'verification.scan.title_id' => 'IDをスキャン',
			'verification.scan.desc_id' => '鮮明で完全な画像を撮影してください',
			'verification.scan.title_face' => '顔スキャン',
			'verification.scan.desc_face' => 'セルフィーがID写真と明確に一致することを確認してください',
			'verification.scan.step_front' => '表面',
			'verification.scan.step_back' => '裏面',
			'verification.scan.upload_hint' => 'IDの鮮明な表面写真をアップロードしてください',
			'verification.scan.confirm' => '画像を送信してよろしいですか？',
			'verification.scan.capture_image' => '画像をキャプチャ',
			'verification.scan.capture_face' => '顔をキャプチャ',
			'verification.scan.take_again' => '再撮影',
			'verification.scan.continue_action' => '続ける',
			'verification.scan.upload_id_back' => 'IDの裏面画像をアップロードしてください',
			'verification.scan.upload_id_front' => 'IDの表面画像をアップロードしてください',
			'verification.steps.follow_steps' => 'アカウントを確認する手順に従ってください',
			'verification.steps.personal_information' => '個人情報',
			'verification.steps.kContinue' => '続ける',
			'verification.steps.start_over' => '最初からやり直す',
			'verification.steps.go_to_home' => 'ホームに戻る',
			'verification.steps.liveness_check' => 'ライブネスチェック',
			'verification.steps.follow_instructions' => '画面の指示に従ってください。',
			'verification.steps.camera' => 'カメラ',
			'verification.steps.gallery' => 'ギャラリー',
			'verification.steps.coming_soon' => '近日公開',
			'verification.steps.step_coming_soon' => 'ステップ {currentStep} 近日公開',
			'verification.steps.verified' => '確認済み',
			'verification.steps.in_progress' => '処理中',
			'verification.steps.rejected' => '拒否されました',
			'verification.steps.verified_success' => 'あなたの身元が正常に確認されました。',
			'verification.steps.verification_under_process' => '確認処理中です。すぐにお知らせします',
			'verification.steps.verification_rejected' => '認証が拒否されました。サポートにお問い合わせください。',
			'verification.steps.facial_recognition' => '顔認識',
			'verification.steps.continue_action' => '続ける',
			'verification.steps.kyc_submitted_successfully' => 'KYCが正常に送信されました',
			'card_detail.expiry_date' => '有効期限',
			'card_detail.card_holder' => 'カード名義人',
			'card_detail.cvv_code' => 'CVVコード',
			'card_detail.virtual_card' => 'バーチャルカード',
			'card_detail.physical_card' => '物理カード',
			'card_settings.title' => '設定',
			'card_settings.virtual_card' => 'バーチャルカード',
			'card_settings.physical_card' => '物理カード',
			'card_settings.card_number_cvv' => 'カード番号 & CVV',
			'card_settings.pin_atm' => 'PIN / ATM出金パスワード',
			'card_settings.freeze_card' => 'カードを凍結',
			'card_settings.limit' => '限度額',
			'card_settings.change_card_name' => 'カード名を変更',
			'card_settings.close_card' => 'カードを解約',
			'limits.title' => '限度額',
			'limits.non_atm' => 'ATM以外の取引',
			'limits.per_transaction' => '1回あたりの限度額',
			'limits.daily' => '1日あたりの限度額',
			'limits.monthly' => '1ヶ月あたりの限度額',
			'limits.yearly_limit' => '年間制限',
			'limits.failed_to_load' => '制限の読み込みに失敗しました',
			'close_card.title' => 'カードを解約',
			'close_card.attention' => '注意：',
			'close_card.point_1' => '1. カードの解約操作は取り消せません',
			'close_card.point_2' => '2. カードの解約には2ドルの手数料がかかります',
			'close_card.point_3' => '3. カードを解約する前に、手数料を支払うためにカード残高を2ドル以上に保ってください。そうでない場合、カードの解約に失敗します',
			'close_card.confirm' => '確認',
			'close_card.closed_successfully' => 'カードが正常に閉じられました',
			'change_card_name.title' => 'カード名を変更',
			'change_card_name.description' => 'このカードの名前を編集できます。以下に入力してください',
			'change_card_name.label' => 'カード名',
			'change_card_name.confirm' => '確認',
			'change_card_name.cancel' => 'キャンセル',
			'bind_card.title' => 'カードを紐付け',
			'bind_card.activation_code' => 'アクティベーションコード',
			'bind_card.activation_code_hint' => '入力してください',
			'bind_card.last_four_digits' => 'カードの下4桁',
			'bind_card.last_four_digits_hint' => '入力してください',
			'bind_card.attention' => '注意',
			'bind_card.points.p1' => '1. カードを紐付けした後、自動的に有効化されます。残高不足による取引失敗やリスク管理の作動を避けるため、使用前にチャージしてください。',
			'bind_card.points.p2' => '2. 情報が正しいことを確認してください。カードの追加に成功した後、確認情報はこのカードに紐付けられます。',
			'bind_card.points.p3' => '3. アクティベーションコードはパッケージに記載されています。有効化するまでパッケージを捨てないでください！',
			'bind_card.next' => '次へ',
			'bind_card.confirm_title' => 'カード紐付けの確認',
			'bind_card.card_details' => 'カード詳細',
			'bind_card.card_number' => 'カード番号',
			'bind_card.contact_info' => '連絡先情報',
			'bind_card.verify_info' => 'すべての情報が正しいことを確認してください。カードの紐付けに成功した後、あなたの情報はこのカードにリンクされます。',
			'bind_card.bind_btn' => 'カードを紐付け',
			'bind_card.bound_success' => 'カードが正常に紐付けられ、有効化されました！',
			'bind_card.failed_card_id' => 'カードIDの取得に失敗しました',
			'bind_card.dont_go_back' => 'カード処理が完了するまで戻らないでください',
			'bind_card.exact_4_digits' => '正確に4桁である必要があります',
			'bind_card.billing_req' => '請求先住所が必要です',
			'security.title' => 'セキュリティ',
			'security.security_level.title' => 'セキュリティレベル',
			'security.security_level.subtitle' => 'アカウントのセキュリティを強化',
			'security.authentication_methods.title' => '認証方法',
			'security.authentication_methods.passkey' => 'パスキー',
			'security.authentication_methods.google_authenticator' => 'Google Authenticator',
			'security.authentication_methods.email' => 'メール',
			'security.authentication_methods.phone' => '電話',
			'security.phone_authentication.add_phone_number' => '電話番号を追加',
			'security.phone_authentication.change_phone_number' => '電話番号を変更',
			'security.phone_authentication.no_phone_number' => '電話番号が追加されていません',
			'security.phone_authentication.phone_number_label' => '電話番号',
			'security.phone_authentication.phone_number_hint' => '電話番号を入力',
			'security.phone_authentication.phone_required' => '電話番号を入力してください',
			'security.phone_authentication.phone_invalid' => '有効な電話番号を入力してください',
			'security.phone_authentication.verify_update' => '確認して更新',
			'security.advanced_security.title' => '高度なセキュリティ',
			'security.advanced_security.devices' => 'デバイス',
			'security.advanced_security.change_password' => 'パスワードを変更',
			'security.advanced_security.app_lock' => 'アプリロック',
			'security.advanced_security.card_privacy_control' => 'カードプライバシー管理',
			'security.advanced_security.device' => 'デバイス',
			'security.advanced_security.no_devices_found' => 'デバイスが見つかりません',
			'security.advanced_security.device_warning' => '異常な活動を検出した場合は、アカウントのセキュリティを確保するために、すぐにパスワードを更新してください。更新後、すべてのデバイスからログアウトされます。',
			'security.advanced_security.remove_device_confirm' => 'このデバイスを削除してもよろしいですか？この操作は元に戻せません。',
			'security.advanced_security.remove_device' => 'デバイスを削除',
			'security.advanced_security.removing' => '削除中...',
			'security.advanced_security.remove' => '削除',
			'security.advanced_security.logout_from_all_devices' => 'すべてのデバイスからログアウト',
			'security.advanced_security.app_lock_desc' => 'アプリロックは生体認証によるロック解除とジェスチャーパスワードをサポートしています。有効にしたロック解除方法を使用して、権限を確認します。',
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
			'security.account_management.title' => 'アカウント管理',
			'security.account_management.account_enabled' => 'アカウント有効',
			'security.account_management.delete_account' => 'アカウントを削除',
			'create_passkey.title' => 'パスキーを作成',
			'create_passkey.no_password_title' => 'パスワードや認証コードは不要',
			'create_passkey.no_password_subtitle' => '顔認証や指紋認証だけでアカウントにアクセス。',
			'create_passkey.more_secure_title' => 'パスワードより安全',
			'create_passkey.more_secure_subtitle' => 'デバイスに基づいて資産の安全を確保',
			'create_passkey.cross_device_title' => 'クロスデバイス利用',
			'create_passkey.cross_device_subtitle' => '同期されたデバイス間で同じパスキーを使用。',
			'create_passkey.add_new_passkey' => '新しいパスキーを追加',
			'cards.title' => 'カード',
			'cards.virtual_card' => '仮想カード',
			'cards.physical_card' => '物理カード',
			'cards.card_balance' => 'カード残高',
			'cards.no_transactions' => 'まだ取引がありません',
			'cards.load_more' => 'さらに読み込む',
			'cards.transaction_history' => '取引履歴',
			'cards.yearly' => '年間',
			'cards.actions.top_up' => 'チャージ',
			'cards.actions.view' => '表示',
			'cards.actions.settings' => '設定',
			'cards.actions.new_card' => '新しいカード',
			'cards.top_up.title' => 'チャージ',
			'cards.top_up.amount_label' => 'チャージ金額',
			'cards.top_up.min_amount' => '最低 10 USD',
			'cards.top_up.fees' => '手数料',
			'cards.top_up.received_amount' => '受取金額',
			'cards.top_up.confirm' => '確認',
			'cards.top_up.max' => '最大',
			'cards.top_up.success' => '入金成功',
			'cards.top_up.error_generic' => 'エラーが発生しました',
			'cards.details.title' => 'カード詳細',
			'cards.details.security_info_title' => 'セキュリティ情報',
			'cards.details.security_info_desc' => 'これらの詳細は安全に取得され、この画面を離れるまでのみ表示されます。',
			'cards.details.copy_number' => 'カード番号',
			'cards.details.copy_expiry' => '有効期限',
			'cards.details.copy_cvv' => 'CVVコード',
			'cards.details.copied_success' => ({required Object label}) => '${label}がクリップボードにコピーされました',
			'cards.days.monday' => '月曜日',
			'cards.days.tuesday' => '火曜日',
			'cards.days.wednesday' => '水曜日',
			'cards.days.thursday' => '木曜日',
			'cards.days.friday' => '金曜日',
			'cards.days.saturday' => '土曜日',
			'cards.days.sunday' => '日曜日',
			'cards.months.jan' => '1月',
			'cards.months.feb' => '2月',
			'cards.months.mar' => '3月',
			'cards.months.apr' => '4月',
			'cards.months.may' => '5月',
			'cards.months.jun' => '6月',
			'cards.months.jul' => '7月',
			'cards.months.aug' => '8月',
			'cards.months.sep' => '9月',
			'cards.months.oct' => '10月',
			'cards.months.nov' => '11月',
			'cards.months.dec' => '12月',
			'cards.transaction_status.authorization' => '承認',
			'cards.transaction_status.completed' => '完了',
			'cards.transaction_status.refunded' => '返金済み',
			'cards.transaction_status.failed' => '失敗',
			'cards.card_pin.title' => 'カードPIN',
			'cards.card_pin.error_loading' => 'PINの読み込みエラー',
			'cards.card_pin.attention' => '注意',
			'cards.card_pin.pin_required' => 'ATM引き出しまたはオフライン取引にはPINが必要です。',
			'cards.card_pin.do_not_share' => 'カードのセキュリティを保護するため、PINを他人と共有しないでください。',
			'cards.card_pin.change_limit' => 'PINコードは6か月に1回のみ変更できます。',
			'cards.card_pin.change_pin' => 'PINを変更',
			'cards.transaction_detail.title' => '取引詳細',
			'cards.transaction_detail.no_details' => '取引詳細が利用できません',
			'cards.transaction_detail.retry' => '再試行',
			'cards.transaction_detail.session_expired' => 'セッションが期限切れ',
			'cards.transaction_detail.payment_account' => '支払いアカウント',
			'cards.transaction_detail.payment_method' => '支払い方法',
			'cards.transaction_detail.credit_account' => 'クレジットアカウント',
			'cards.transaction_detail.transaction_events' => '取引イベント',
			'cards.transaction_detail.date' => '日付',
			'cards.transaction_detail.card_number' => 'カード番号',
			'cards.transaction_detail.mcc' => 'MCC',
			'cards.transaction_detail.eating_place' => '飲食場所',
			'cards.transaction_detail.type' => 'タイプ',
			'cards.transaction_detail.channel' => 'チャネル',
			'cards.transaction_detail.merchant_country' => '加盟店国',
			'cards.transaction_detail.transaction_id' => '取引ID',
			'cards.transaction_detail.principal' => '元本',
			'cards.transaction_detail.reversal' => '取消',
			'cards.transaction_detail.refund' => '返金',
			'cards.card_actions.apply_physical' => '物理カードを申請',
			'cards.card_actions.apply_physical_subtitle' => '物理カードをオンラインで登録\nATM引き出しとPOS取引をサポート',
			'cards.card_actions.apply_virtual' => '仮想カードを申請',
			'cards.card_actions.apply_virtual_subtitle' => '仮想カードをオンラインで申請',
			'cards.card_actions.bind_physical' => '物理カードをバインド',
			'cards.card_actions.bind_physical_subtitle' => 'オフラインエージェントから取得した\nカードを有効化',
			'bottom_nav.home' => 'ホーム',
			'bottom_nav.card' => 'カード',
			'bottom_nav.benefits' => '特典',
			'bottom_nav.hub' => 'ハブ',
			'hub.categories.popular' => '人気',
			'hub.categories.card' => 'カード',
			'hub.categories.transaction' => '取引',
			'hub.categories.support' => 'サポート',
			'hub.items.p2p' => 'P2P',
			'hub.items.referral' => '紹介',
			'hub.items.gift' => 'ギフト',
			'hub.items.vouchers' => 'バウチャー',
			'hub.items.credit' => 'クレジット',
			'hub.items.withdraw' => '引き出す',
			'hub.items.apply' => '申請',
			'hub.items.priority' => '優先順位',
			'hub.items.deposit' => '入金',
			'hub.items.earn' => '獲得',
			'hub.items.send' => '送信',
			'hub.items.receive' => '受信',
			'hub.items.scan' => 'スキャン',
			'hub.items.convert' => '変換',
			'hub.items.alert' => 'アラート',
			'hub.items.help' => 'ヘルプ',
			'hub.items.community' => 'コミュニティ',
			'hub.items.chat' => 'チャット',
			'hub.coming_soon' => '近日公開',
			'hub.got_it' => '了解しました',
			'hub.working_hard' => 'この機能をできるだけ早くお届けするために一生懸命取り組んでいます。更新情報をお待ちください！',
			_ => null,
		} ?? switch (path) {
			'success_screen.payment_to' => '支払い先',
			'success_screen.amount' => '金額',
			'success_screen.transition_info' => '移行情報',
			'success_screen.view_details' => '移行詳細を表示',
			'success_screen.back_home' => 'ホームに戻る',
			'benefits.title' => '特典',
			'benefits.send_amount' => '送金額',
			'benefits.share_qr' => 'QRコードを共有',
			'benefits.hot_picks' => 'おすすめ',
			'benefits.refer_earn' => '紹介して\n稼ぐ',
			'benefits.commission' => '最大40%\nコミッション!',
			'benefits.total_earned' => '総収益 (USDT)',
			'benefits.friends_referred' => '紹介した友達',
			'benefits.exclusive_offers' => '限定オファー',
			'benefits.limited_sale' => '限定セール \n30%オフ',
			'benefits.lets_invite' => '招待しよう',
			'benefits.referral_challenge' => '紹介\nチャレンジ',
			'benefits.limited_offer' => '限定オファー',
			'benefits.use_p2p' => 'P2Pを使用',
			'benefits.get_free' => '無料で入手',
			'benefits.card' => 'カード',
			'benefits.p2p_desc' => 'Blonixカードを無料で\n手に入れる限定オファー!',
			'benefits.last_period' => '最終期間: 25 - 12 - 2025',
			'apply_card.title' => 'カード申請注文',
			'apply_card.in_progress' => '処理中',
			'apply_card.in_progress_desc' => '申請は処理中です。まもなく更新が届きます',
			'apply_card.back_home' => 'ホームに戻る',
			'apply_card.success' => '申請成功',
			'apply_card.success_desc' => '申請が正常に完了しました。\nBLONIXカードの使用を開始できます',
			'apply_card.view_card' => 'カードを表示',
			'apply_card.billing_address' => '請求先住所',
			'apply_card.postal_address' => '郵送先住所',
			'apply_card.country_region' => '国または地域',
			'apply_card.search' => '検索',
			'apply_card.start_typing' => '検索するために入力開始',
			'apply_card.title_label' => '敬称',
			'apply_card.first_name' => '名',
			'apply_card.last_name' => '姓',
			'apply_card.city' => '市（英語）',
			'apply_card.province' => '都道府県/州',
			'apply_card.email' => 'メール',
			'apply_card.required' => '必須',
			'apply_card.invalid_email' => '無効なメール',
			'apply_card.address_label' => '住所（英語）',
			'apply_card.postal_code' => '郵便番号',
			'apply_card.phone_number' => '電話番号',
			'apply_card.continue_btn' => '続行',
			'apply_card.pay' => '支払う',
			'apply_card.type' => '種類',
			'apply_card.virtual_card' => 'バーチャルカード',
			'apply_card.physical_card' => '物理カード',
			'apply_card.subtotal' => '小計',
			'apply_card.promo_code' => 'プロモーションコード',
			'apply_card.enter_promo' => 'プロモーションコードを入力',
			'apply_card.discount' => '割引',
			'apply_card.total' => '合計',
			'apply_card.add_billing_err' => '請求先住所を追加してください',
			'apply_card.add_postal_err' => '郵送先住所を追加してください',
			'apply_card.success_msg' => 'カード申請が正常に送信されました',
			'apply_card.add_billing_address' => '請求先住所を追加してください',
			'apply_card.add_postal_address' => '郵送先住所を追加してください',
			'apply_card.auth_token_missing' => '認証トークンがありません',
			'apply_card.user_email_missing' => 'ユーザーメールがありません。プロフィールを更新するか、請求先住所に入力してください。',
			'apply_card.something_went_wrong' => '問題が発生しました',
			'common.retry' => '再試行',
			'common.unknown' => '不明',
			'common.copied_to_clipboard' => 'クリップボードにコピーしました',
			'common.error' => 'エラー',
			'common.ok' => 'OK',
			'common.gallery' => 'ギャラリー',
			'common.camera' => 'カメラ',
			'common.share' => '共有',
			'common.save' => '保存',
			'common.more' => 'その他',
			'common.failed_to_pick_image' => '画像の選択に失敗しました',
			'common.email_not_found' => 'メールが見つかりません',
			'common.email_session_lost' => 'メールセッションが失われました',
			'common.please_enter_email' => 'メールアドレスを入力してください',
			'common.error_prefix' => 'エラー',
			'common.image_saved_to_gallery' => '画像がギャラリーに保存されました',
			'common.failed_to_save_image' => '画像の保存に失敗しました',
			'common.passwords_do_not_match' => 'パスワードが一致しません',
			'common.session_expired' => 'セッションが期限切れです',
			'common.nickname_cannot_be_empty' => 'ニックネームを空にすることはできません',
			'common.approved' => '承認済み',
			'common.new_password_length' => '新しいパスワードは6文字以上である必要があります',
			'deposit.deposit_usd' => 'USD入金',
			'deposit.select_method' => '方法を選択',
			'deposit.deposited_note' => '入金されたUSDは出金に利用できません',
			'deposit.on_chain_deposit' => 'オンチェーン入金',
			'deposit.binance_pay' => 'Binance Pay',
			'deposit.network' => 'ネットワーク',
			'deposit.share' => '共有',
			'deposit.select_network' => 'ネットワークを選択',
			'deposit.fee' => '手数料',
			'deposit.est_arrival' => '到着予定',
			'deposit.address' => 'アドレス',
			'deposit.address_copied' => 'アドレスをクリップボードにコピーしました',
			'deposit.minimum_deposit' => '最低入金額',
			'deposit.contract_address' => 'コントラクトアドレス',
			'deposit.send_only_network' => 'このアドレスには {network} 資産のみを送信してください。他の資産を送信すると永久的な損失が発生する可能性があります。',
			'send.scan_qr_code' => 'QRコードをスキャン',
			'send.scan_qr_to_transfer' => 'QRコードをスキャンして転送',
			'send.receive' => '受信',
			'send.gallery' => 'ギャラリー',
			'send.select_country' => '国を選択',
			'send.bank_account' => '銀行口座',
			'send.country_region' => '国/地域',
			'send.next' => '次へ',
			'send.set_amount' => '金額を設定',
			'send.continue_action' => '続ける',
			'send.share_qr_code' => 'QRコードを共有',
			'send.scan_to_pay' => 'Blonixアプリでスキャンして支払う',
			'send.receive_crypto_wallet' => 'Blonixユーザーからウォレットに暗号通貨を受信',
			'send.receive_crypto_pay' => 'Blonixアプリから暗号通貨を受信して支払う',
			'send.edit_amount' => '金額を編集',
			'send.add_recipient' => '受取人を追加',
			'send.recipient_name' => '受取人名',
			'send.enter_name' => '名前を入力',
			'send.bank_name' => '銀行名',
			'send.enter_bank_name' => '銀行名を入力',
			'send.swift_code' => 'SWIFTコード',
			'send.enter_swift_code' => 'SWIFTコードを入力',
			'send.account_number' => '口座番号',
			'send.enter_account_number' => '口座番号を入力',
			'send.share_labels.save' => '保存',
			'send.share_labels.x' => 'X',
			'send.share_labels.telegram' => 'Telegram',
			'send.share_labels.whatsapp' => 'WhatsApp',
			'send.share_labels.more' => 'その他',
			'send.qr_default_title' => 'BLONIX',
			'send.qr_default_subtitle' => '保存',
			'send.payment_qr_code_subject' => 'BLONIX支払いQRコード',
			'send.pay_me_via_blonix' => 'BLONIX経由で{amount} {tokenSymbol}を支払ってください',
			'referral.invite_friends' => '友達を招待',
			'referral.invite_now' => '今すぐ招待',
			'referral.how_to_refer' => '紹介方法',
			'referral.refer_earn_up_to' => '紹介して最大まで稼ぐ \n',
			'referral.commission_label' => 'コミッション',
			'referral.share_referral_link' => '紹介リンクを共有してUSDT報酬を獲得し始める',
			'referral.claim' => '請求',
			'referral.ready_to_claim' => '請求準備完了',
			'referral.referral_code' => '紹介コード',
			'referral.referral_link' => '紹介リンク',
			'referral.referral_rules' => '紹介ルール',
			'referral.rules.how_to_refer_title' => '紹介を成功させる方法',
			'referral.rules.how_to_refer_content' => '友達は登録時にあなたの紹介リンクを使用するか、紹介IDを入力して紹介を成立させる必要があります。紹介が完了すると変更できません。ユーザーが既に登録済みの場合、紹介関係を確立することはできません。',
			'referral.rules.how_to_earn_title' => 'コミッションを獲得する方法',
			'referral.rules.how_to_earn_content' => '友達を紹介すると、カードを有効化した時点ですぐにコミッションを受け取れます。また、30日後に決済される取引に対して継続的なコミッションも獲得できます。\n\nさらに、ティア2紹介プログラムを提供しています。友達が他の人を紹介した際に、友達の収益に影響を与えることなく、より多くのコミッションを獲得できます。',
			'referral.rules.how_to_earn_more_title' => 'より多くのコミッションを獲得する方法',
			'referral.rules.how_to_earn_more_content' => 'リワードレベルを上げてより多くのコミッションを獲得しましょう。\n\n友達をカード有効化に招待し、紹介ページでいつでもレベルを確認できます。',
			'referral.rules.related_statement_title' => '関連する声明',
			'referral.rules.related_statement_content' => '紹介プログラムの利用規約はいつでも変更される場合がありますので、定期的にご確認ください。利用規約の変更後も友達を紹介し続ける場合、新しい規約に同意したことになります。',
			_ => null,
		};
	}
}
