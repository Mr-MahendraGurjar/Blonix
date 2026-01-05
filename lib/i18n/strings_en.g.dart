///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final TranslationsWelcomeEn welcome = TranslationsWelcomeEn._(_root);
	late final TranslationsButtonsEn buttons = TranslationsButtonsEn._(_root);
	late final TranslationsAuthEn auth = TranslationsAuthEn._(_root);
	late final TranslationsDashboardEn dashboard = TranslationsDashboardEn._(_root);
	late final TranslationsProfileEn profile = TranslationsProfileEn._(_root);
	late final TranslationsDepositEn deposit = TranslationsDepositEn._(_root);
	late final TranslationsSendEn send = TranslationsSendEn._(_root);
	late final TranslationsVerificationEn verification = TranslationsVerificationEn._(_root);
	late final TranslationsCardDetailEn card_detail = TranslationsCardDetailEn._(_root);
	late final TranslationsCardSettingsEn card_settings = TranslationsCardSettingsEn._(_root);
	late final TranslationsLimitsEn limits = TranslationsLimitsEn._(_root);
	late final TranslationsCloseCardEn close_card = TranslationsCloseCardEn._(_root);
	late final TranslationsChangeCardNameEn change_card_name = TranslationsChangeCardNameEn._(_root);
	late final TranslationsBindCardEn bind_card = TranslationsBindCardEn._(_root);
	late final TranslationsSecurityEn security = TranslationsSecurityEn._(_root);
	late final TranslationsCreatePasskeyEn create_passkey = TranslationsCreatePasskeyEn._(_root);
}

// Path: welcome
class TranslationsWelcomeEn {
	TranslationsWelcomeEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Welcome to Blonix'
	String get title => 'Welcome to Blonix';
}

// Path: buttons
class TranslationsButtonsEn {
	TranslationsButtonsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Get Started'
	String get get_started => 'Get Started';

	/// en: 'Log In'
	String get login => 'Log In';

	/// en: 'Continue'
	String get continue_action => 'Continue';

	/// en: 'Sign Up'
	String get sign_up => 'Sign Up';

	/// en: 'Register'
	String get register => 'Register';

	/// en: 'Send'
	String get send => 'Send';

	/// en: 'Deposit'
	String get deposit => 'Deposit';

	/// en: 'Scan'
	String get scan => 'Scan';

	/// en: 'Earn'
	String get earn => 'Earn';

	/// en: 'More'
	String get more => 'More';

	/// en: 'Apply Now'
	String get apply_now => 'Apply Now';

	/// en: 'Go Referral'
	String get go_referral => 'Go Referral';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Logout'
	String get logout => 'Logout';
}

// Path: auth
class TranslationsAuthEn {
	TranslationsAuthEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsAuthSignInEn sign_in = TranslationsAuthSignInEn._(_root);
	late final TranslationsAuthSignUpEn sign_up = TranslationsAuthSignUpEn._(_root);
	late final TranslationsAuthLogoutDialogEn logout_dialog = TranslationsAuthLogoutDialogEn._(_root);
}

// Path: dashboard
class TranslationsDashboardEn {
	TranslationsDashboardEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My Dashboard'
	String get title => 'My Dashboard';

	/// en: 'TOTAL BALANCE'
	String get total_balance => 'TOTAL BALANCE';

	/// en: 'Transaction History'
	String get transaction_history => 'Transaction History';

	/// en: 'Monthly'
	String get monthly => 'Monthly';

	late final TranslationsDashboardApplyCardEn apply_card = TranslationsDashboardApplyCardEn._(_root);
	late final TranslationsDashboardPhysicalCardEn physical_card = TranslationsDashboardPhysicalCardEn._(_root);
	late final TranslationsDashboardTeamUpEn team_up = TranslationsDashboardTeamUpEn._(_root);
}

// Path: profile
class TranslationsProfileEn {
	TranslationsProfileEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Profile'
	String get title => 'Profile';

	/// en: 'Loading...'
	String get loading => 'Loading...';

	late final TranslationsProfileReferralEn referral = TranslationsProfileReferralEn._(_root);
	late final TranslationsProfileSecurityEn security = TranslationsProfileSecurityEn._(_root);
	late final TranslationsProfilePaymentEn payment = TranslationsProfilePaymentEn._(_root);
	late final TranslationsProfileGeneralEn general = TranslationsProfileGeneralEn._(_root);
	late final TranslationsProfileActionEn action = TranslationsProfileActionEn._(_root);
}

// Path: deposit
class TranslationsDepositEn {
	TranslationsDepositEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Coming Soon'
	String get coming_soon => 'Coming Soon';

	late final TranslationsDepositSelectCurrencyEn select_currency = TranslationsDepositSelectCurrencyEn._(_root);
}

// Path: send
class TranslationsSendEn {
	TranslationsSendEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsSendPayoutEn payout = TranslationsSendPayoutEn._(_root);
}

// Path: verification
class TranslationsVerificationEn {
	TranslationsVerificationEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Account Verification'
	String get title => 'Account Verification';

	late final TranslationsVerificationIntroEn intro = TranslationsVerificationIntroEn._(_root);
	late final TranslationsVerificationFormEn form = TranslationsVerificationFormEn._(_root);
	late final TranslationsVerificationScanEn scan = TranslationsVerificationScanEn._(_root);
}

// Path: card_detail
class TranslationsCardDetailEn {
	TranslationsCardDetailEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Expiry Date'
	String get expiry_date => 'Expiry Date';

	/// en: 'Card Holder'
	String get card_holder => 'Card Holder';

	/// en: 'CVV Code'
	String get cvv_code => 'CVV Code';

	/// en: 'Virtual Card'
	String get virtual_card => 'Virtual Card';

	/// en: 'Physical Card'
	String get physical_card => 'Physical Card';
}

// Path: card_settings
class TranslationsCardSettingsEn {
	TranslationsCardSettingsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Settings'
	String get title => 'Settings';

	/// en: 'Virtual Card'
	String get virtual_card => 'Virtual Card';

	/// en: 'Physical Card'
	String get physical_card => 'Physical Card';

	/// en: 'Card Number & CVV'
	String get card_number_cvv => 'Card Number & CVV';

	/// en: 'PIN / ATM Withdrawal Password'
	String get pin_atm => 'PIN / ATM Withdrawal Password';

	/// en: 'Freeze Card'
	String get freeze_card => 'Freeze Card';

	/// en: 'Limit'
	String get limit => 'Limit';

	/// en: 'Change Card Name'
	String get change_card_name => 'Change Card Name';

	/// en: 'Close Card'
	String get close_card => 'Close Card';
}

// Path: limits
class TranslationsLimitsEn {
	TranslationsLimitsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Limits'
	String get title => 'Limits';

	/// en: 'Non-ATM Transactions'
	String get non_atm => 'Non-ATM Transactions';

	/// en: 'Per Transaction Limit'
	String get per_transaction => 'Per Transaction Limit';

	/// en: 'Daily Limit'
	String get daily => 'Daily Limit';

	/// en: 'Monthly Limit'
	String get monthly => 'Monthly Limit';
}

// Path: close_card
class TranslationsCloseCardEn {
	TranslationsCloseCardEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Close Your Card'
	String get title => 'Close Your Card';

	/// en: 'Attention:'
	String get attention => 'Attention:';

	/// en: '1. The operation of closing the card is irreversible'
	String get point_1 => '1. The operation of closing the card is irreversible';

	/// en: '2. A handling fee of 2 USD will be charged for closing the card'
	String get point_2 => '2. A handling fee of 2 USD will be charged for closing the card';

	/// en: '3. Please note that before closing the card, the card balance should be kept at 2 USD to pay the fee, otherwise the card will fail to be closed'
	String get point_3 => '3. Please note that before closing the card, the card balance should be kept at 2 USD to pay the fee, otherwise the card will fail to be closed';

	/// en: 'Confirm'
	String get confirm => 'Confirm';
}

// Path: change_card_name
class TranslationsChangeCardNameEn {
	TranslationsChangeCardNameEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Change Card Name'
	String get title => 'Change Card Name';

	/// en: 'You can edit the name of this card, please enter below'
	String get description => 'You can edit the name of this card, please enter below';

	/// en: 'Card Name'
	String get label => 'Card Name';

	/// en: 'Confirm'
	String get confirm => 'Confirm';

	/// en: 'Cancel'
	String get cancel => 'Cancel';
}

// Path: bind_card
class TranslationsBindCardEn {
	TranslationsBindCardEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Bind Your Card'
	String get title => 'Bind Your Card';

	/// en: 'Activation Code'
	String get activation_code => 'Activation Code';

	/// en: 'Please Enter'
	String get activation_code_hint => 'Please Enter';

	/// en: 'Last four digits of card'
	String get last_four_digits => 'Last four digits of card';

	/// en: 'Please Enter'
	String get last_four_digits_hint => 'Please Enter';

	/// en: 'Attention'
	String get attention => 'Attention';

	late final TranslationsBindCardPointsEn points = TranslationsBindCardPointsEn._(_root);

	/// en: 'Next'
	String get next => 'Next';
}

// Path: security
class TranslationsSecurityEn {
	TranslationsSecurityEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Security'
	String get title => 'Security';

	late final TranslationsSecuritySecurityLevelEn security_level = TranslationsSecuritySecurityLevelEn._(_root);
	late final TranslationsSecurityAuthenticationMethodsEn authentication_methods = TranslationsSecurityAuthenticationMethodsEn._(_root);
	late final TranslationsSecurityAdvancedSecurityEn advanced_security = TranslationsSecurityAdvancedSecurityEn._(_root);
	late final TranslationsSecurityAccountManagementEn account_management = TranslationsSecurityAccountManagementEn._(_root);
}

// Path: create_passkey
class TranslationsCreatePasskeyEn {
	TranslationsCreatePasskeyEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Create Passkey'
	String get title => 'Create Passkey';

	/// en: 'No password or verification code required'
	String get no_password_title => 'No password or verification code required';

	/// en: 'Access your account with just your facial recognition or fingerprint.'
	String get no_password_subtitle => 'Access your account with just your facial recognition or fingerprint.';

	/// en: 'More secure than password'
	String get more_secure_title => 'More secure than password';

	/// en: 'Ensure assets security based on your device'
	String get more_secure_subtitle => 'Ensure assets security based on your device';

	/// en: 'Cross-device usage'
	String get cross_device_title => 'Cross-device usage';

	/// en: 'Use the same passkey across your synced devices.'
	String get cross_device_subtitle => 'Use the same passkey across your synced devices.';

	/// en: 'Add New Passkey'
	String get add_new_passkey => 'Add New Passkey';
}

// Path: auth.sign_in
class TranslationsAuthSignInEn {
	TranslationsAuthSignInEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sign in to your Account'
	String get title => 'Sign in to your Account';

	/// en: 'Enter your email and password to log in to your account'
	String get subtitle => 'Enter your email and password to log in to your account';

	/// en: 'mailali@gmail.com'
	String get email_hint => 'mailali@gmail.com';

	/// en: 'Email'
	String get email_label => 'Email';

	/// en: '***********'
	String get password_hint => '***********';

	/// en: 'Password'
	String get password_label => 'Password';

	/// en: 'Forgot Password ?'
	String get forgot_password => 'Forgot Password ?';

	/// en: 'Don’t have an account? '
	String get no_account => 'Don’t have an account?  ';

	/// en: 'Or login with'
	String get or_login_with => 'Or login with';

	/// en: 'Google'
	String get google_title => 'Google';

	/// en: 'Phone Number'
	String get phone_title => 'Phone Number';

	late final TranslationsAuthSignInValidatorsEn validators = TranslationsAuthSignInValidatorsEn._(_root);
}

// Path: auth.sign_up
class TranslationsAuthSignUpEn {
	TranslationsAuthSignUpEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sign Up'
	String get title => 'Sign Up';

	/// en: 'Create an account to continue!'
	String get subtitle => 'Create an account to continue!';

	/// en: '***********'
	String get repeat_password_hint => '***********';

	/// en: 'Repeat Password'
	String get repeat_password_label => 'Repeat Password';

	/// en: 'Already have an account? '
	String get already_account => 'Already have an account? ';

	/// en: 'Or sign up with'
	String get or_sign_up_with => 'Or sign up with';

	late final TranslationsAuthSignUpValidatorsEn validators = TranslationsAuthSignUpValidatorsEn._(_root);
}

// Path: auth.logout_dialog
class TranslationsAuthLogoutDialogEn {
	TranslationsAuthLogoutDialogEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Logout'
	String get title => 'Logout';

	/// en: 'Are you sure you want to logout?'
	String get content => 'Are you sure you want to logout?';
}

// Path: dashboard.apply_card
class TranslationsDashboardApplyCardEn {
	TranslationsDashboardApplyCardEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Apply for'
	String get apply_for => 'Apply for';

	/// en: 'Card Today'
	String get card_today => 'Card Today';

	/// en: 'Start your crypto spending Journey Today'
	String get subtitle => 'Start your crypto spending Journey Today';
}

// Path: dashboard.physical_card
class TranslationsDashboardPhysicalCardEn {
	TranslationsDashboardPhysicalCardEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Get your physical card now!'
	String get title => 'Get your physical card now!';

	/// en: 'We have 20+ cards for you to choose from. Select your card now!'
	String get subtitle => 'We have 20+ cards for you to choose from. Select your card now!';
}

// Path: dashboard.team_up
class TranslationsDashboardTeamUpEn {
	TranslationsDashboardTeamUpEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Team Up Deal'
	String get deal => 'Team Up Deal';

	/// en: 'Team Up for 30% off'
	String get title => 'Team Up for\n30% off';

	/// en: 'Join with you friends and enjoy discounts together'
	String get subtitle => 'Join with you friends and enjoy discounts together';
}

// Path: profile.referral
class TranslationsProfileReferralEn {
	TranslationsProfileReferralEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Referral'
	String get title => 'Referral';

	/// en: 'Refer & Earn Up to 40% Commission.'
	String get subtitle => 'Refer & Earn Up to 40% Commission.';
}

// Path: profile.security
class TranslationsProfileSecurityEn {
	TranslationsProfileSecurityEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Security Settings'
	String get header => 'Security Settings';

	/// en: 'Security'
	String get title => 'Security';

	/// en: 'Medium'
	String get status => 'Medium';
}

// Path: profile.payment
class TranslationsProfilePaymentEn {
	TranslationsProfilePaymentEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Payment Settings'
	String get header => 'Payment Settings';

	/// en: 'Payment Priority'
	String get priority => 'Payment Priority';

	/// en: 'Account Priority'
	String get account_priority => 'Account Priority';

	/// en: 'Low Balance Alert'
	String get low_balance => 'Low Balance Alert';
}

// Path: profile.general
class TranslationsProfileGeneralEn {
	TranslationsProfileGeneralEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'General'
	String get header => 'General';

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: 'Support Center'
	String get support => 'Support Center';

	/// en: 'Community'
	String get community => 'Community';

	/// en: 'Share'
	String get share => 'Share';

	/// en: 'About Us'
	String get about => 'About Us';
}

// Path: profile.action
class TranslationsProfileActionEn {
	TranslationsProfileActionEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Log Out'
	String get logout => 'Log Out';
}

// Path: deposit.select_currency
class TranslationsDepositSelectCurrencyEn {
	TranslationsDepositSelectCurrencyEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Select Currency'
	String get title => 'Select Currency';

	late final TranslationsDepositSelectCurrencyTabsEn tabs = TranslationsDepositSelectCurrencyTabsEn._(_root);
	late final TranslationsDepositSelectCurrencyLocalDescEn local_desc = TranslationsDepositSelectCurrencyLocalDescEn._(_root);
}

// Path: send.payout
class TranslationsSendPayoutEn {
	TranslationsSendPayoutEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Fiat Payout'
	String get title => 'Fiat Payout';

	/// en: 'Amount to Send'
	String get amount_label => 'Amount to Send';

	/// en: 'Recipient Gets'
	String get recipient_label => 'Recipient Gets';

	/// en: 'Receive with'
	String get receive_with => 'Receive with';

	/// en: 'Select/add a recipient'
	String get select_recipient => 'Select/add a recipient';

	/// en: 'Fee'
	String get fee => 'Fee';

	/// en: 'Estimated Arrival '
	String get estimated_arrival => 'Estimated Arrival ';

	/// en: 'Select recipient to check'
	String get check_recipient => 'Select recipient to check';

	/// en: 'Please enter a valid amount'
	String get error_amount => 'Please enter a valid amount';

	/// en: 'Available 0 USDT'
	String get available => 'Available 0 USDT';
}

// Path: verification.intro
class TranslationsVerificationIntroEn {
	TranslationsVerificationIntroEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Get Ready for ID, Face Scan, Documents Verification'
	String get title => 'Get Ready for ID,\nFace Scan, Documents\nVerification';

	/// en: 'ID Scan'
	String get id_scan_title => 'ID Scan';

	/// en: 'Please Capture a clear and complete image'
	String get id_scan_desc => 'Please Capture a clear and complete image';

	/// en: 'Face Scan'
	String get face_scan_title => 'Face Scan';

	/// en: 'Make sure your selfie clearly matches your ID photo'
	String get face_scan_desc => 'Make sure your selfie clearly matches your ID photo';

	/// en: 'Start Verification'
	String get button => 'Start Verification';
}

// Path: verification.form
class TranslationsVerificationFormEn {
	TranslationsVerificationFormEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Scan ID'
	String get title => 'Scan ID';

	/// en: 'Please enter the following details'
	String get subtitle => 'Please enter the following details';

	/// en: 'First Name'
	String get first_name => 'First Name';

	/// en: 'Last Name'
	String get last_name => 'Last Name';

	/// en: 'Date of Birth'
	String get dob => 'Date of Birth';

	/// en: 'Nationality'
	String get nationality => 'Nationality';

	/// en: 'ID Type'
	String get id_type => 'ID Type';

	/// en: 'ID Number'
	String get id_number => 'ID Number';

	/// en: 'Address'
	String get address => 'Address';

	/// en: 'City'
	String get city => 'City';

	/// en: 'Country'
	String get country => 'Country';

	/// en: 'Post Code'
	String get post_code => 'Post Code';

	late final TranslationsVerificationFormHintEn hint = TranslationsVerificationFormHintEn._(_root);

	/// en: 'Continue'
	String get button => 'Continue';
}

// Path: verification.scan
class TranslationsVerificationScanEn {
	TranslationsVerificationScanEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Scan ID'
	String get title_id => 'Scan ID';

	/// en: 'Please Capture a clear and complete image'
	String get desc_id => 'Please Capture a clear and complete image';

	/// en: 'Face Scan'
	String get title_face => 'Face Scan';

	/// en: 'Make sure your selfie clearly matches your ID photo'
	String get desc_face => 'Make sure your selfie clearly matches your ID photo';

	/// en: 'Front Side'
	String get step_front => 'Front Side';

	/// en: 'Upload a clear front picture of your ID'
	String get upload_hint => 'Upload a clear front picture of your ID';

	/// en: 'Would like to continue with the image?'
	String get confirm => 'Would like to continue with the image?';

	/// en: 'Capture Image'
	String get capture_image => 'Capture Image';

	/// en: 'Capture Face'
	String get capture_face => 'Capture Face';

	/// en: 'Take Again'
	String get take_again => 'Take Again';

	/// en: 'Continue'
	String get continue_action => 'Continue';
}

// Path: bind_card.points
class TranslationsBindCardPointsEn {
	TranslationsBindCardPointsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '1. After Binding the card ., it will be automatically activated. Please Top up before use to avoid transaction failure due to insufficient balance and triggering risk control.'
	String get p1 => '1. After Binding the card ., it will be automatically activated. Please Top up before use to avoid transaction failure due to insufficient balance and triggering risk control.';

	/// en: '2. Please confirm the information is correct. After successfully adding the card, your verification information will be bound to this card.'
	String get p2 => '2. Please confirm the information is correct. After successfully adding the card, your verification information will be bound to this card.';

	/// en: '3. The activation code is on the packaging. Please do not discard the packaging before activation!'
	String get p3 => '3. The activation code is on the packaging. Please do not discard the packaging before activation!';
}

// Path: security.security_level
class TranslationsSecuritySecurityLevelEn {
	TranslationsSecuritySecurityLevelEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Security Level'
	String get title => 'Security Level';

	/// en: 'Enhance your account security'
	String get subtitle => 'Enhance your account security';
}

// Path: security.authentication_methods
class TranslationsSecurityAuthenticationMethodsEn {
	TranslationsSecurityAuthenticationMethodsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Authentication Methods'
	String get title => 'Authentication Methods';

	/// en: 'Passkey'
	String get passkey => 'Passkey';

	/// en: 'Google Authenticator'
	String get google_authenticator => 'Google Authenticator';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Phone'
	String get phone => 'Phone';
}

// Path: security.advanced_security
class TranslationsSecurityAdvancedSecurityEn {
	TranslationsSecurityAdvancedSecurityEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Advanced Security'
	String get title => 'Advanced Security';

	/// en: 'Devices'
	String get devices => 'Devices';

	/// en: 'Change Password'
	String get change_password => 'Change Password';

	/// en: 'App Lock'
	String get app_lock => 'App Lock';

	/// en: 'Card Privacy Control'
	String get card_privacy_control => 'Card Privacy Control';
}

// Path: security.account_management
class TranslationsSecurityAccountManagementEn {
	TranslationsSecurityAccountManagementEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Account Management'
	String get title => 'Account Management';

	/// en: 'Account Enabled'
	String get account_enabled => 'Account Enabled';

	/// en: 'Delete Account'
	String get delete_account => 'Delete Account';
}

// Path: auth.sign_in.validators
class TranslationsAuthSignInValidatorsEn {
	TranslationsAuthSignInValidatorsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Please enter your email'
	String get email_required => 'Please enter your email';

	/// en: 'Please enter a valid email'
	String get email_invalid => 'Please enter a valid email';

	/// en: 'Please enter your password'
	String get password_required => 'Please enter your password';
}

// Path: auth.sign_up.validators
class TranslationsAuthSignUpValidatorsEn {
	TranslationsAuthSignUpValidatorsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Password must be at least 6 characters'
	String get password_length => 'Password must be at least 6 characters';

	/// en: 'Please repeat your password'
	String get repeat_password_required => 'Please repeat your password';

	/// en: 'Passwords do not match'
	String get password_mismatch => 'Passwords do not match';
}

// Path: deposit.select_currency.tabs
class TranslationsDepositSelectCurrencyTabsEn {
	TranslationsDepositSelectCurrencyTabsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'All'
	String get all => 'All';

	/// en: 'Crypto'
	String get crypto => 'Crypto';

	/// en: 'Local Currency'
	String get local => 'Local Currency';
}

// Path: deposit.select_currency.local_desc
class TranslationsDepositSelectCurrencyLocalDescEn {
	TranslationsDepositSelectCurrencyLocalDescEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sort Code and Account Number'
	String get sort_code => 'Sort Code and Account Number';

	/// en: 'IBAN and Swift/BIC'
	String get iban => 'IBAN and Swift/BIC';
}

// Path: verification.form.hint
class TranslationsVerificationFormHintEn {
	TranslationsVerificationFormHintEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Enter First Name'
	String get first_name => 'Enter First Name';

	/// en: 'Enter Last Name'
	String get last_name => 'Enter Last Name';

	/// en: 'Select Date'
	String get date => 'Select Date';

	/// en: 'Select Nationality'
	String get nationality => 'Select Nationality';

	/// en: 'Select ID Type'
	String get id_type => 'Select ID Type';

	/// en: 'Enter ID Number'
	String get id_number => 'Enter ID Number';

	/// en: 'Enter Address'
	String get address => 'Enter Address';

	/// en: 'Enter City'
	String get city => 'Enter City';

	/// en: 'Enter Country'
	String get country => 'Enter Country';

	/// en: 'Enter Post Code'
	String get post_code => 'Enter Post Code';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'welcome.title' => 'Welcome to Blonix',
			'buttons.get_started' => 'Get Started',
			'buttons.login' => 'Log In',
			'buttons.continue_action' => 'Continue',
			'buttons.sign_up' => 'Sign Up',
			'buttons.register' => 'Register',
			'buttons.send' => 'Send',
			'buttons.deposit' => 'Deposit',
			'buttons.scan' => 'Scan',
			'buttons.earn' => 'Earn',
			'buttons.more' => 'More',
			'buttons.apply_now' => 'Apply Now',
			'buttons.go_referral' => 'Go Referral',
			'buttons.cancel' => 'Cancel',
			'buttons.logout' => 'Logout',
			'auth.sign_in.title' => 'Sign in to your Account',
			'auth.sign_in.subtitle' => 'Enter your email and password to log in to your account',
			'auth.sign_in.email_hint' => 'mailali@gmail.com',
			'auth.sign_in.email_label' => 'Email',
			'auth.sign_in.password_hint' => '***********',
			'auth.sign_in.password_label' => 'Password',
			'auth.sign_in.forgot_password' => 'Forgot Password ?',
			'auth.sign_in.no_account' => 'Don’t have an account?  ',
			'auth.sign_in.or_login_with' => 'Or login with',
			'auth.sign_in.google_title' => 'Google',
			'auth.sign_in.phone_title' => 'Phone Number',
			'auth.sign_in.validators.email_required' => 'Please enter your email',
			'auth.sign_in.validators.email_invalid' => 'Please enter a valid email',
			'auth.sign_in.validators.password_required' => 'Please enter your password',
			'auth.sign_up.title' => 'Sign Up',
			'auth.sign_up.subtitle' => 'Create an account to continue!',
			'auth.sign_up.repeat_password_hint' => '***********',
			'auth.sign_up.repeat_password_label' => 'Repeat Password',
			'auth.sign_up.already_account' => 'Already have an account? ',
			'auth.sign_up.or_sign_up_with' => 'Or sign up with',
			'auth.sign_up.validators.password_length' => 'Password must be at least 6 characters',
			'auth.sign_up.validators.repeat_password_required' => 'Please repeat your password',
			'auth.sign_up.validators.password_mismatch' => 'Passwords do not match',
			'auth.logout_dialog.title' => 'Logout',
			'auth.logout_dialog.content' => 'Are you sure you want to logout?',
			'dashboard.title' => 'My Dashboard',
			'dashboard.total_balance' => 'TOTAL BALANCE',
			'dashboard.transaction_history' => 'Transaction History',
			'dashboard.monthly' => 'Monthly',
			'dashboard.apply_card.apply_for' => 'Apply for',
			'dashboard.apply_card.card_today' => 'Card Today',
			'dashboard.apply_card.subtitle' => 'Start your crypto spending Journey Today',
			'dashboard.physical_card.title' => 'Get your physical card now!',
			'dashboard.physical_card.subtitle' => 'We have 20+ cards for you to choose from. Select your card now!',
			'dashboard.team_up.deal' => 'Team Up Deal',
			'dashboard.team_up.title' => 'Team Up for\n30% off',
			'dashboard.team_up.subtitle' => 'Join with you friends and enjoy discounts together',
			'profile.title' => 'Profile',
			'profile.loading' => 'Loading...',
			'profile.referral.title' => 'Referral',
			'profile.referral.subtitle' => 'Refer & Earn Up to 40% Commission.',
			'profile.security.header' => 'Security Settings',
			'profile.security.title' => 'Security',
			'profile.security.status' => 'Medium',
			'profile.payment.header' => 'Payment Settings',
			'profile.payment.priority' => 'Payment Priority',
			'profile.payment.account_priority' => 'Account Priority',
			'profile.payment.low_balance' => 'Low Balance Alert',
			'profile.general.header' => 'General',
			'profile.general.settings' => 'Settings',
			'profile.general.support' => 'Support Center',
			'profile.general.community' => 'Community',
			'profile.general.share' => 'Share',
			'profile.general.about' => 'About Us',
			'profile.action.logout' => 'Log Out',
			'deposit.coming_soon' => 'Coming Soon',
			'deposit.select_currency.title' => 'Select Currency',
			'deposit.select_currency.tabs.all' => 'All',
			'deposit.select_currency.tabs.crypto' => 'Crypto',
			'deposit.select_currency.tabs.local' => 'Local Currency',
			'deposit.select_currency.local_desc.sort_code' => 'Sort Code and Account Number',
			'deposit.select_currency.local_desc.iban' => 'IBAN and Swift/BIC',
			'send.payout.title' => 'Fiat Payout',
			'send.payout.amount_label' => 'Amount to Send',
			'send.payout.recipient_label' => 'Recipient Gets',
			'send.payout.receive_with' => 'Receive with',
			'send.payout.select_recipient' => 'Select/add a recipient',
			'send.payout.fee' => 'Fee',
			'send.payout.estimated_arrival' => 'Estimated Arrival ',
			'send.payout.check_recipient' => 'Select recipient to check',
			'send.payout.error_amount' => 'Please enter a valid amount',
			'send.payout.available' => 'Available 0 USDT',
			'verification.title' => 'Account Verification',
			'verification.intro.title' => 'Get Ready for ID,\nFace Scan, Documents\nVerification',
			'verification.intro.id_scan_title' => 'ID Scan',
			'verification.intro.id_scan_desc' => 'Please Capture a clear and complete image',
			'verification.intro.face_scan_title' => 'Face Scan',
			'verification.intro.face_scan_desc' => 'Make sure your selfie clearly matches your ID photo',
			'verification.intro.button' => 'Start Verification',
			'verification.form.title' => 'Scan ID',
			'verification.form.subtitle' => 'Please enter the following details',
			'verification.form.first_name' => 'First Name',
			'verification.form.last_name' => 'Last Name',
			'verification.form.dob' => 'Date of Birth',
			'verification.form.nationality' => 'Nationality',
			'verification.form.id_type' => 'ID Type',
			'verification.form.id_number' => 'ID Number',
			'verification.form.address' => 'Address',
			'verification.form.city' => 'City',
			'verification.form.country' => 'Country',
			'verification.form.post_code' => 'Post Code',
			'verification.form.hint.first_name' => 'Enter First Name',
			'verification.form.hint.last_name' => 'Enter Last Name',
			'verification.form.hint.date' => 'Select Date',
			'verification.form.hint.nationality' => 'Select Nationality',
			'verification.form.hint.id_type' => 'Select ID Type',
			'verification.form.hint.id_number' => 'Enter ID Number',
			'verification.form.hint.address' => 'Enter Address',
			'verification.form.hint.city' => 'Enter City',
			'verification.form.hint.country' => 'Enter Country',
			'verification.form.hint.post_code' => 'Enter Post Code',
			'verification.form.button' => 'Continue',
			'verification.scan.title_id' => 'Scan ID',
			'verification.scan.desc_id' => 'Please Capture a clear and complete image',
			'verification.scan.title_face' => 'Face Scan',
			'verification.scan.desc_face' => 'Make sure your selfie clearly matches your ID photo',
			'verification.scan.step_front' => 'Front Side',
			'verification.scan.upload_hint' => 'Upload a clear front picture of your ID',
			'verification.scan.confirm' => 'Would like to continue with the image?',
			'verification.scan.capture_image' => 'Capture Image',
			'verification.scan.capture_face' => 'Capture Face',
			'verification.scan.take_again' => 'Take Again',
			'verification.scan.continue_action' => 'Continue',
			'card_detail.expiry_date' => 'Expiry Date',
			'card_detail.card_holder' => 'Card Holder',
			'card_detail.cvv_code' => 'CVV Code',
			'card_detail.virtual_card' => 'Virtual Card',
			'card_detail.physical_card' => 'Physical Card',
			'card_settings.title' => 'Settings',
			'card_settings.virtual_card' => 'Virtual Card',
			'card_settings.physical_card' => 'Physical Card',
			'card_settings.card_number_cvv' => 'Card Number & CVV',
			'card_settings.pin_atm' => 'PIN / ATM Withdrawal Password',
			'card_settings.freeze_card' => 'Freeze Card',
			'card_settings.limit' => 'Limit',
			'card_settings.change_card_name' => 'Change Card Name',
			'card_settings.close_card' => 'Close Card',
			'limits.title' => 'Limits',
			'limits.non_atm' => 'Non-ATM Transactions',
			'limits.per_transaction' => 'Per Transaction Limit',
			'limits.daily' => 'Daily Limit',
			'limits.monthly' => 'Monthly Limit',
			'close_card.title' => 'Close Your Card',
			'close_card.attention' => 'Attention:',
			'close_card.point_1' => '1. The operation of closing the card is irreversible',
			'close_card.point_2' => '2. A handling fee of 2 USD will be charged for closing the card',
			'close_card.point_3' => '3. Please note that before closing the card, the card balance should be kept at 2 USD to pay the fee, otherwise the card will fail to be closed',
			'close_card.confirm' => 'Confirm',
			'change_card_name.title' => 'Change Card Name',
			'change_card_name.description' => 'You can edit the name of this card, please enter below',
			'change_card_name.label' => 'Card Name',
			'change_card_name.confirm' => 'Confirm',
			'change_card_name.cancel' => 'Cancel',
			'bind_card.title' => 'Bind Your Card',
			'bind_card.activation_code' => 'Activation Code',
			'bind_card.activation_code_hint' => 'Please Enter',
			'bind_card.last_four_digits' => 'Last four digits of card',
			'bind_card.last_four_digits_hint' => 'Please Enter',
			'bind_card.attention' => 'Attention',
			'bind_card.points.p1' => '1. After Binding the card ., it will be automatically activated. Please Top up before use to avoid transaction failure due to insufficient balance and triggering risk control.',
			'bind_card.points.p2' => '2. Please confirm the information is correct. After successfully adding the card, your verification information will be bound to this card.',
			'bind_card.points.p3' => '3. The activation code is on the packaging. Please do not discard the packaging before activation!',
			'bind_card.next' => 'Next',
			'security.title' => 'Security',
			'security.security_level.title' => 'Security Level',
			'security.security_level.subtitle' => 'Enhance your account security',
			'security.authentication_methods.title' => 'Authentication Methods',
			'security.authentication_methods.passkey' => 'Passkey',
			'security.authentication_methods.google_authenticator' => 'Google Authenticator',
			'security.authentication_methods.email' => 'Email',
			'security.authentication_methods.phone' => 'Phone',
			'security.advanced_security.title' => 'Advanced Security',
			'security.advanced_security.devices' => 'Devices',
			'security.advanced_security.change_password' => 'Change Password',
			'security.advanced_security.app_lock' => 'App Lock',
			'security.advanced_security.card_privacy_control' => 'Card Privacy Control',
			'security.account_management.title' => 'Account Management',
			'security.account_management.account_enabled' => 'Account Enabled',
			'security.account_management.delete_account' => 'Delete Account',
			'create_passkey.title' => 'Create Passkey',
			'create_passkey.no_password_title' => 'No password or verification code required',
			'create_passkey.no_password_subtitle' => 'Access your account with just your facial recognition or fingerprint.',
			'create_passkey.more_secure_title' => 'More secure than password',
			'create_passkey.more_secure_subtitle' => 'Ensure assets security based on your device',
			'create_passkey.cross_device_title' => 'Cross-device usage',
			'create_passkey.cross_device_subtitle' => 'Use the same passkey across your synced devices.',
			'create_passkey.add_new_passkey' => 'Add New Passkey',
			_ => null,
		};
	}
}
