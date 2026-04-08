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
	late final TranslationsOnboardingEn onboarding = TranslationsOnboardingEn._(_root);
	late final TranslationsButtonsEn buttons = TranslationsButtonsEn._(_root);
	late final TranslationsAuthEn auth = TranslationsAuthEn._(_root);
	late final TranslationsDashboardEn dashboard = TranslationsDashboardEn._(_root);
	late final TranslationsEarnEn earn = TranslationsEarnEn._(_root);
	late final TranslationsProfileEn profile = TranslationsProfileEn._(_root);
	late final TranslationsVerificationEn verification = TranslationsVerificationEn._(_root);
	late final TranslationsCardDetailEn card_detail = TranslationsCardDetailEn._(_root);
	late final TranslationsCardSettingsEn card_settings = TranslationsCardSettingsEn._(_root);
	late final TranslationsLimitsEn limits = TranslationsLimitsEn._(_root);
	late final TranslationsCloseCardEn close_card = TranslationsCloseCardEn._(_root);
	late final TranslationsChangeCardNameEn change_card_name = TranslationsChangeCardNameEn._(_root);
	late final TranslationsBindCardEn bind_card = TranslationsBindCardEn._(_root);
	late final TranslationsSecurityEn security = TranslationsSecurityEn._(_root);
	late final TranslationsBottomNavEn bottom_nav = TranslationsBottomNavEn._(_root);
	late final TranslationsHubEn hub = TranslationsHubEn._(_root);
	late final TranslationsBenefitsEn benefits = TranslationsBenefitsEn._(_root);
	late final TranslationsApplyCardEn apply_card = TranslationsApplyCardEn._(_root);
	late final TranslationsCreatePasskeyEn create_passkey = TranslationsCreatePasskeyEn._(_root);
	late final TranslationsCardsEn cards = TranslationsCardsEn._(_root);
	late final TranslationsCommonEn common = TranslationsCommonEn._(_root);
	late final TranslationsDepositEn deposit = TranslationsDepositEn._(_root);
	late final TranslationsSendEn send = TranslationsSendEn._(_root);
	late final TranslationsReferralEn referral = TranslationsReferralEn._(_root);
	late final TranslationsSuccessScreenEn success_screen = TranslationsSuccessScreenEn._(_root);
}

// Path: welcome
class TranslationsWelcomeEn {
	TranslationsWelcomeEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Welcome to Blonix'
	String get title => 'Welcome to Blonix';
}

// Path: onboarding
class TranslationsOnboardingEn {
	TranslationsOnboardingEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsOnboardingPage1En page1 = TranslationsOnboardingPage1En._(_root);
	late final TranslationsOnboardingPage2En page2 = TranslationsOnboardingPage2En._(_root);
	late final TranslationsOnboardingPage3En page3 = TranslationsOnboardingPage3En._(_root);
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

	/// en: 'Withdraw'
	String get withdraw => 'Withdraw';
}

// Path: auth
class TranslationsAuthEn {
	TranslationsAuthEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsAuthSignInEn sign_in = TranslationsAuthSignInEn._(_root);
	late final TranslationsAuthSignUpEn sign_up = TranslationsAuthSignUpEn._(_root);
	late final TranslationsAuthLogoutDialogEn logout_dialog = TranslationsAuthLogoutDialogEn._(_root);
	late final TranslationsAuthBiometricEn biometric = TranslationsAuthBiometricEn._(_root);
	late final TranslationsAuthForgotPasswordEn forgot_password = TranslationsAuthForgotPasswordEn._(_root);
	late final TranslationsAuthOtpEn otp = TranslationsAuthOtpEn._(_root);
	late final TranslationsAuthResetPasswordEn reset_password = TranslationsAuthResetPasswordEn._(_root);
	late final TranslationsAuthMpinEn mpin = TranslationsAuthMpinEn._(_root);
	late final TranslationsAuthEnterMpinEn enter_mpin = TranslationsAuthEnterMpinEn._(_root);
	late final TranslationsAuthForgotMpinEn forgot_mpin = TranslationsAuthForgotMpinEn._(_root);
	late final TranslationsAuthPhoneLoginEn phone_login = TranslationsAuthPhoneLoginEn._(_root);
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
	late final TranslationsDashboardDepositEn deposit = TranslationsDashboardDepositEn._(_root);
	late final TranslationsDashboardSendEn send = TranslationsDashboardSendEn._(_root);
}

// Path: earn
class TranslationsEarnEn {
	TranslationsEarnEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsEarnWithdrawEn withdraw = TranslationsEarnWithdrawEn._(_root);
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

	/// en: 'Change Email'
	String get change_email => 'Change Email';

	/// en: 'New Email Address'
	String get new_email_address => 'New Email Address';

	/// en: 'Enter new email'
	String get enter_new_email => 'Enter new email';

	/// en: 'OTP Code'
	String get otp_code => 'OTP Code';

	/// en: 'Send OTP'
	String get send_otp => 'Send OTP';

	/// en: 'Verify & Update'
	String get verify_update => 'Verify & Update';

	/// en: 'UID'
	String get uid => 'UID';

	/// en: 'UID :'
	String get uid_label => 'UID :';

	/// en: 'UID copied to clipboard'
	String get uid_copied => 'UID copied to clipboard';

	/// en: 'Set Nickname'
	String get set_nickname => 'Set Nickname';

	/// en: 'Enter Nickname'
	String get enter_nickname => 'Enter Nickname';

	/// en: 'No Nickname'
	String get no_nickname => 'No Nickname';

	/// en: 'Identity Verification'
	String get identity_verification => 'Identity Verification';

	/// en: 'Account Verification'
	String get account_verification => 'Account Verification';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Delete Account'
	String get delete_account => 'Delete Account';

	/// en: 'Profile'
	String get profile => 'Profile';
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
	late final TranslationsVerificationStepsEn steps = TranslationsVerificationStepsEn._(_root);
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

	/// en: 'Yearly Limit'
	String get yearly_limit => 'Yearly Limit';

	/// en: 'Failed to load limits'
	String get failed_to_load => 'Failed to load limits';
}

// Path: close_card
class TranslationsCloseCardEn {
	TranslationsCloseCardEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Close Your Card'
	String get title => 'Close Your Card';

	/// en: 'Card closed successfully'
	String get closed_successfully => 'Card closed successfully';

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

	/// en: 'Bind Card'
	String get title => 'Bind Card';

	/// en: 'Activation Code'
	String get activation_code => 'Activation Code';

	/// en: 'Enter activation code'
	String get activation_code_hint => 'Enter activation code';

	/// en: 'Last Four Digits'
	String get last_four_digits => 'Last Four Digits';

	/// en: 'Enter last 4 digits'
	String get last_four_digits_hint => 'Enter last 4 digits';

	/// en: 'Attention'
	String get attention => 'Attention';

	late final TranslationsBindCardPointsEn points = TranslationsBindCardPointsEn._(_root);

	/// en: 'Next'
	String get next => 'Next';

	/// en: 'Confirm Bind Card'
	String get confirm_title => 'Confirm Bind Card';

	/// en: 'Card Details'
	String get card_details => 'Card Details';

	/// en: 'Card Number'
	String get card_number => 'Card Number';

	/// en: 'Contact Information'
	String get contact_info => 'Contact Information';

	/// en: 'Please verify all information is correct. After successfully binding the card, your information will be linked to this card.'
	String get verify_info => 'Please verify all information is correct. After successfully binding the card, your information will be linked to this card.';

	/// en: 'Bind Card'
	String get bind_btn => 'Bind Card';

	/// en: 'Card bound and activated successfully!'
	String get bound_success => 'Card bound and activated successfully!';

	/// en: 'Failed to retrieve card ID'
	String get failed_card_id => 'Failed to retrieve card ID';

	/// en: 'Kindly don't go back till your card process'
	String get dont_go_back => 'Kindly don\'t go back till your card process';

	/// en: 'Must be exactly 4 digits'
	String get exact_4_digits => 'Must be exactly 4 digits';

	/// en: 'Billing address is required'
	String get billing_req => 'Billing address is required';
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
	late final TranslationsSecurityPhoneAuthenticationEn phone_authentication = TranslationsSecurityPhoneAuthenticationEn._(_root);
	late final TranslationsSecurityAdvancedSecurityEn advanced_security = TranslationsSecurityAdvancedSecurityEn._(_root);
	late final TranslationsSecurityAccountManagementEn account_management = TranslationsSecurityAccountManagementEn._(_root);
}

// Path: bottom_nav
class TranslationsBottomNavEn {
	TranslationsBottomNavEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Home'
	String get home => 'Home';

	/// en: 'Card'
	String get card => 'Card';

	/// en: 'Benefits'
	String get benefits => 'Benefits';

	/// en: 'Hub'
	String get hub => 'Hub';
}

// Path: hub
class TranslationsHubEn {
	TranslationsHubEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsHubCategoriesEn categories = TranslationsHubCategoriesEn._(_root);
	late final TranslationsHubItemsEn items = TranslationsHubItemsEn._(_root);

	/// en: 'Coming Soon'
	String get coming_soon => 'Coming Soon';

	/// en: 'Got it'
	String get got_it => 'Got it';

	/// en: 'We're working hard to bring this feature to you soon. Stay tuned for updates!'
	String get working_hard => 'We\'re working hard to bring this feature to you soon. Stay tuned for updates!';
}

// Path: benefits
class TranslationsBenefitsEn {
	TranslationsBenefitsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Benefits'
	String get title => 'Benefits';

	/// en: 'Send Amount'
	String get send_amount => 'Send Amount';

	/// en: 'Share QR Code'
	String get share_qr => 'Share QR Code';

	/// en: 'Hot Picks'
	String get hot_picks => 'Hot Picks';

	/// en: 'Refer & Earn'
	String get refer_earn => 'Refer\n& Earn';

	/// en: 'Upto 40% Commission!'
	String get commission => 'Upto 40%\nCommission!';

	/// en: 'Total Earned (USDT)'
	String get total_earned => 'Total Earned (USDT)';

	/// en: 'Friends Referred'
	String get friends_referred => 'Friends Referred';

	/// en: 'Exclusive Offers'
	String get exclusive_offers => 'Exclusive Offers';

	/// en: 'Limited Sale 30% off'
	String get limited_sale => 'Limited Sale \n30% off';

	/// en: 'Let’s Invite'
	String get lets_invite => 'Let’s Invite';

	/// en: 'Referral Challenge'
	String get referral_challenge => 'Referral\nChallenge';

	/// en: 'Limited Offer'
	String get limited_offer => 'Limited Offer';

	/// en: 'Use P2P'
	String get use_p2p => 'Use P2P';

	/// en: 'Get Free'
	String get get_free => 'Get Free';

	/// en: 'Card'
	String get card => 'Card';

	/// en: 'Limited time offer to get the our Blonix Card for FREE!'
	String get p2p_desc => 'Limited time offer to get the our\nBlonix Card for FREE!';

	/// en: 'Last Period: 25 - 12 - 2025'
	String get last_period => 'Last Period: 25 - 12 - 2025';
}

// Path: apply_card
class TranslationsApplyCardEn {
	TranslationsApplyCardEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Card Application Order'
	String get title => 'Card Application Order';

	/// en: 'In Progress'
	String get in_progress => 'In Progress';

	/// en: 'Your application is in process, you will receive an update soon'
	String get in_progress_desc => 'Your application is in process, you will receive an update soon';

	/// en: 'Back Home'
	String get back_home => 'Back Home';

	/// en: 'Application Successful'
	String get success => 'Application Successful';

	/// en: 'Your application is successfully complete, you can start using your BLONIX Card'
	String get success_desc => 'Your application is successfully complete,\nyou can start using your BLONIX Card';

	/// en: 'View Card'
	String get view_card => 'View Card';

	/// en: 'Billing Address'
	String get billing_address => 'Billing Address';

	/// en: 'Postal Address'
	String get postal_address => 'Postal Address';

	/// en: 'Country or Region'
	String get country_region => 'Country or Region';

	/// en: 'Search'
	String get search => 'Search';

	/// en: 'Start typing to search'
	String get start_typing => 'Start typing to search';

	/// en: 'Title'
	String get title_label => 'Title';

	/// en: 'First Name'
	String get first_name => 'First Name';

	/// en: 'Last Name'
	String get last_name => 'Last Name';

	/// en: 'City (English)'
	String get city => 'City (English)';

	/// en: 'Province/State'
	String get province => 'Province/State';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Required'
	String get required => 'Required';

	/// en: 'Invalid email'
	String get invalid_email => 'Invalid email';

	/// en: 'Address (English)'
	String get address_label => 'Address (English)';

	/// en: 'Postal Code'
	String get postal_code => 'Postal Code';

	/// en: 'Phone Number'
	String get phone_number => 'Phone Number';

	/// en: 'Continue'
	String get continue_btn => 'Continue';

	/// en: 'Pay'
	String get pay => 'Pay';

	/// en: 'Type'
	String get type => 'Type';

	/// en: 'Virtual Card'
	String get virtual_card => 'Virtual Card';

	/// en: 'Physical Card'
	String get physical_card => 'Physical Card';

	/// en: 'Subtotal'
	String get subtotal => 'Subtotal';

	/// en: 'Promo Code'
	String get promo_code => 'Promo Code';

	/// en: 'Enter promo code'
	String get enter_promo => 'Enter promo code';

	/// en: 'Discount'
	String get discount => 'Discount';

	/// en: 'Total'
	String get total => 'Total';

	/// en: 'Please add billing address'
	String get add_billing_err => 'Please add billing address';

	/// en: 'Please add postal address'
	String get add_postal_err => 'Please add postal address';

	/// en: 'Please add billing address'
	String get add_billing_address => 'Please add billing address';

	/// en: 'Please add postal address'
	String get add_postal_address => 'Please add postal address';

	/// en: 'Authentication token missing'
	String get auth_token_missing => 'Authentication token missing';

	/// en: 'User email missing. Please update profile or enter in billing address.'
	String get user_email_missing => 'User email missing. Please update profile or enter in billing address.';

	/// en: 'Something went wrong'
	String get something_went_wrong => 'Something went wrong';

	/// en: 'Card application submitted successfully'
	String get success_msg => 'Card application submitted successfully';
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

// Path: cards
class TranslationsCardsEn {
	TranslationsCardsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Cards'
	String get title => 'Cards';

	/// en: 'Virtual Card'
	String get virtual_card => 'Virtual Card';

	/// en: 'Physical Card'
	String get physical_card => 'Physical Card';

	/// en: 'CARD BALANCE'
	String get card_balance => 'CARD BALANCE';

	/// en: 'No transactions yet'
	String get no_transactions => 'No transactions yet';

	/// en: 'Load More'
	String get load_more => 'Load More';

	/// en: 'Transaction History'
	String get transaction_history => 'Transaction History';

	/// en: 'Yearly'
	String get yearly => 'Yearly';

	late final TranslationsCardsActionsEn actions = TranslationsCardsActionsEn._(_root);
	late final TranslationsCardsTopUpEn top_up = TranslationsCardsTopUpEn._(_root);
	late final TranslationsCardsDetailsEn details = TranslationsCardsDetailsEn._(_root);
	late final TranslationsCardsDaysEn days = TranslationsCardsDaysEn._(_root);
	late final TranslationsCardsMonthsEn months = TranslationsCardsMonthsEn._(_root);
	late final TranslationsCardsTransactionStatusEn transaction_status = TranslationsCardsTransactionStatusEn._(_root);
	late final TranslationsCardsCardPinEn card_pin = TranslationsCardsCardPinEn._(_root);
	late final TranslationsCardsTransactionDetailEn transaction_detail = TranslationsCardsTransactionDetailEn._(_root);
	late final TranslationsCardsCardActionsEn card_actions = TranslationsCardsCardActionsEn._(_root);
}

// Path: common
class TranslationsCommonEn {
	TranslationsCommonEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'Unknown'
	String get unknown => 'Unknown';

	/// en: 'Copied to clipboard'
	String get copied_to_clipboard => 'Copied to clipboard';

	/// en: 'Error'
	String get error => 'Error';

	/// en: 'OK'
	String get ok => 'OK';

	/// en: 'Gallery'
	String get gallery => 'Gallery';

	/// en: 'Camera'
	String get camera => 'Camera';

	/// en: 'Share'
	String get share => 'Share';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'More'
	String get more => 'More';

	/// en: 'Failed to pick image'
	String get failed_to_pick_image => 'Failed to pick image';

	/// en: 'Email not found'
	String get email_not_found => 'Email not found';

	/// en: 'Email session lost'
	String get email_session_lost => 'Email session lost';

	/// en: 'Please enter your email'
	String get please_enter_email => 'Please enter your email';

	/// en: 'Error'
	String get error_prefix => 'Error';

	/// en: 'Image saved to gallery'
	String get image_saved_to_gallery => 'Image saved to gallery';

	/// en: 'Failed to save image'
	String get failed_to_save_image => 'Failed to save image';

	/// en: 'Passwords do not match'
	String get passwords_do_not_match => 'Passwords do not match';

	/// en: 'Session expired'
	String get session_expired => 'Session expired';

	/// en: 'Nickname cannot be empty'
	String get nickname_cannot_be_empty => 'Nickname cannot be empty';

	/// en: 'Approved'
	String get approved => 'Approved';

	/// en: 'New password must be at least 6 characters'
	String get new_password_length => 'New password must be at least 6 characters';
}

// Path: deposit
class TranslationsDepositEn {
	TranslationsDepositEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Deposit USD'
	String get deposit_usd => 'Deposit USD';

	/// en: 'Select a Method'
	String get select_method => 'Select a Method';

	/// en: 'Deposited USD is not available for withdrawal'
	String get deposited_note => 'Deposited USD is not available for withdrawal';

	/// en: 'On Chain Deposit'
	String get on_chain_deposit => 'On Chain Deposit';

	/// en: 'Binance Pay'
	String get binance_pay => 'Binance Pay';

	/// en: 'Network'
	String get network => 'Network';

	/// en: 'Share'
	String get share => 'Share';

	/// en: 'Select Network'
	String get select_network => 'Select Network';

	/// en: 'Fee'
	String get fee => 'Fee';

	/// en: 'Est. arrival'
	String get est_arrival => 'Est. arrival';

	/// en: 'Address'
	String get address => 'Address';

	/// en: 'Address copied to clipboard'
	String get address_copied => 'Address copied to clipboard';

	/// en: 'Minimum Deposit'
	String get minimum_deposit => 'Minimum Deposit';

	/// en: 'Contract Address'
	String get contract_address => 'Contract Address';

	/// en: 'Send only {network} assets to this address. Sending other assets may result in permanent loss.'
	String get send_only_network => 'Send only {network} assets to this address. Sending other assets may result in permanent loss.';
}

// Path: send
class TranslationsSendEn {
	TranslationsSendEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Scan QR Code'
	String get scan_qr_code => 'Scan QR Code';

	/// en: 'Scan the QR code to transfer'
	String get scan_qr_to_transfer => 'Scan the QR code to transfer';

	/// en: 'Receive'
	String get receive => 'Receive';

	/// en: 'Gallery'
	String get gallery => 'Gallery';

	/// en: 'Select Country'
	String get select_country => 'Select Country';

	/// en: 'Bank Account'
	String get bank_account => 'Bank Account';

	/// en: 'Country/Region'
	String get country_region => 'Country/Region';

	/// en: 'Next'
	String get next => 'Next';

	/// en: 'Set Amount'
	String get set_amount => 'Set Amount';

	/// en: 'Continue'
	String get continue_action => 'Continue';

	/// en: 'Share QR Code'
	String get share_qr_code => 'Share QR Code';

	/// en: 'Scan with the Blonix app to pay'
	String get scan_to_pay => 'Scan with the Blonix app to pay';

	/// en: 'Receive crypto from Blonix users in your wallet'
	String get receive_crypto_wallet => 'Receive crypto from Blonix users in your wallet';

	/// en: 'Receive crypto from Blonix app to pay'
	String get receive_crypto_pay => 'Receive crypto from Blonix app to pay';

	/// en: 'Edit Amount'
	String get edit_amount => 'Edit Amount';

	/// en: 'Add Recipient'
	String get add_recipient => 'Add Recipient';

	/// en: 'Recipient Name'
	String get recipient_name => 'Recipient Name';

	/// en: 'Enter Name'
	String get enter_name => 'Enter Name';

	/// en: 'Bank Name'
	String get bank_name => 'Bank Name';

	/// en: 'Enter Bank Name'
	String get enter_bank_name => 'Enter Bank Name';

	/// en: 'SWIFT Code'
	String get swift_code => 'SWIFT Code';

	/// en: 'Enter SWIFT Code'
	String get enter_swift_code => 'Enter SWIFT Code';

	/// en: 'Account Number'
	String get account_number => 'Account Number';

	/// en: 'Enter Account Number'
	String get enter_account_number => 'Enter Account Number';

	/// en: 'BLONIX'
	String get qr_default_title => 'BLONIX';

	/// en: 'Scan with the BLONIX App to pay'
	String get qr_default_subtitle => 'Scan with the BLONIX App to pay';

	/// en: 'BLONIX Payment QR Code'
	String get payment_qr_code_subject => 'BLONIX Payment QR Code';

	/// en: 'Pay me {amount} {tokenSymbol} via BLONIX'
	String get pay_me_via_blonix => 'Pay me {amount} {tokenSymbol} via BLONIX';

	late final TranslationsSendShareLabelsEn share_labels = TranslationsSendShareLabelsEn._(_root);
}

// Path: referral
class TranslationsReferralEn {
	TranslationsReferralEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Invite Friends'
	String get invite_friends => 'Invite Friends';

	/// en: 'Invite Now'
	String get invite_now => 'Invite Now';

	/// en: 'How to Refer'
	String get how_to_refer => 'How to Refer';

	/// en: 'Refer & Earn Up to '
	String get refer_earn_up_to => 'Refer & Earn Up \nto ';

	/// en: 'Commission'
	String get commission_label => 'Commission';

	/// en: 'Share your referral link and start earning USDT rewards'
	String get share_referral_link => 'Share your referral link and start earning USDT rewards';

	/// en: 'Claim'
	String get claim => 'Claim';

	/// en: 'Ready To Claim'
	String get ready_to_claim => 'Ready To Claim';

	/// en: 'Referral Code'
	String get referral_code => 'Referral Code';

	/// en: 'Referral Link'
	String get referral_link => 'Referral Link';

	/// en: 'Referral Rules'
	String get referral_rules => 'Referral Rules';

	late final TranslationsReferralRulesEn rules = TranslationsReferralRulesEn._(_root);
}

// Path: success_screen
class TranslationsSuccessScreenEn {
	TranslationsSuccessScreenEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Payment to'
	String get payment_to => 'Payment to';

	/// en: 'Amount'
	String get amount => 'Amount';

	/// en: 'Transition Information'
	String get transition_info => 'Transition Information';

	/// en: 'View your transition details'
	String get view_details => 'View your transition details';

	/// en: 'Back Home'
	String get back_home => 'Back Home';
}

// Path: onboarding.page1
class TranslationsOnboardingPage1En {
	TranslationsOnboardingPage1En._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Fast and easy crypto payment solution.'
	String get title => 'Fast and easy crypto\npayment solution.';

	/// en: 'Spending methods and financial management through digital banks'
	String get description => 'Spending methods and financial management\nthrough digital banks';
}

// Path: onboarding.page2
class TranslationsOnboardingPage2En {
	TranslationsOnboardingPage2En._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Secure transactions at your fingertips'
	String get title => 'Secure transactions\nat your fingertips';

	/// en: 'Spending methods and financial management through digital banks'
	String get description => 'Spending methods and financial management\nthrough digital banks';
}

// Path: onboarding.page3
class TranslationsOnboardingPage3En {
	TranslationsOnboardingPage3En._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Manage your crypto portfolio easily'
	String get title => 'Manage your crypto\nportfolio easily';

	/// en: 'Spending methods and financial management through digital banks'
	String get description => 'Spending methods and financial management\nthrough digital banks';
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

	/// en: 'Any Referral? '
	String get any_referral => 'Any Referral? ';

	/// en: 'Apply Code '
	String get apply_code => 'Apply Code ';

	late final TranslationsAuthSignUpReferalEn referal = TranslationsAuthSignUpReferalEn._(_root);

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

// Path: auth.biometric
class TranslationsAuthBiometricEn {
	TranslationsAuthBiometricEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Unlock Blonix'
	String get title => 'Unlock Blonix';

	/// en: 'Use $biometricType to access your account'
	String subtitle({required Object biometricType}) => 'Use ${biometricType} to access your account';

	late final TranslationsAuthBiometricTypesEn types = TranslationsAuthBiometricTypesEn._(_root);

	/// en: 'Authentication failed. Please try again.'
	String get error_auth => 'Authentication failed. Please try again.';

	/// en: 'An error occurred. Please try again.'
	String get error_generic => 'An error occurred. Please try again.';

	/// en: 'Try Again'
	String get try_again => 'Try Again';
}

// Path: auth.forgot_password
class TranslationsAuthForgotPasswordEn {
	TranslationsAuthForgotPasswordEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Forgot Password'
	String get title => 'Forgot Password';

	/// en: 'Enter your email to receive an OTP for password reset'
	String get subtitle => 'Enter your email to receive an OTP for password reset';

	/// en: 'Send OTP'
	String get send_otp => 'Send OTP';
}

// Path: auth.otp
class TranslationsAuthOtpEn {
	TranslationsAuthOtpEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Verification'
	String get title => 'Verification';

	/// en: 'We’ve sent you the verification code on your email'
	String get subtitle => 'We’ve sent you the verification code on your email';

	/// en: 'Please enter a valid 6-digit code'
	String get validator => 'Please enter a valid 6-digit code';

	/// en: 'Password missing for registration'
	String get error_missing_password => 'Password missing for registration';
}

// Path: auth.reset_password
class TranslationsAuthResetPasswordEn {
	TranslationsAuthResetPasswordEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Forgot Password'
	String get title => 'Forgot Password';

	/// en: 'Enter a New Password and Log In'
	String get subtitle => 'Enter a New Password and Log In';

	/// en: 'New Password'
	String get new_password_label => 'New Password';

	/// en: '*New Password Confirmed'
	String get confirm_password_label => '*New Password Confirmed';

	/// en: 'Change Password'
	String get change_button => 'Change Password';

	late final TranslationsAuthResetPasswordValidatorsEn validators = TranslationsAuthResetPasswordValidatorsEn._(_root);
}

// Path: auth.mpin
class TranslationsAuthMpinEn {
	TranslationsAuthMpinEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Set mPIN'
	String get title => 'Set mPIN';

	/// en: '(Optional)'
	String get optional => '(Optional)';

	/// en: 'Set you security pin for account authentication & security'
	String get description => 'Set you security pin for account authentication & security';

	/// en: 'Enter the New Pin'
	String get enter_new_pin => 'Enter the New Pin';

	/// en: 'Re-Enter Pin'
	String get re_enter_pin => 'Re-Enter Pin';

	/// en: 'Set Pin'
	String get set_pin => 'Set Pin';

	/// en: 'Skip'
	String get skip => 'Skip';

	/// en: 'Please enter a 4-digit PIN'
	String get pin_required => 'Please enter a 4-digit PIN';

	/// en: 'PINs do not match'
	String get pin_mismatch => 'PINs do not match';
}

// Path: auth.enter_mpin
class TranslationsAuthEnterMpinEn {
	TranslationsAuthEnterMpinEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Enter mPin'
	String get title => 'Enter mPin';

	/// en: 'Enter mPin to get into the app'
	String get subtitle => 'Enter mPin to get into the app';

	/// en: 'Enter mPin'
	String get enter_mpin_label => 'Enter mPin';

	/// en: 'Forgot mPin?'
	String get forgot_mpin => 'Forgot mPin?';

	/// en: 'Please enter your 4-digit PIN'
	String get pin_required => 'Please enter your 4-digit PIN';

	/// en: 'Invalid PIN. Please try again.'
	String get invalid_pin => 'Invalid PIN. Please try again.';
}

// Path: auth.forgot_mpin
class TranslationsAuthForgotMpinEn {
	TranslationsAuthForgotMpinEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Forgot mPin'
	String get title => 'Forgot mPin';

	/// en: 'Reset your security PIN using OTP verification'
	String get subtitle => 'Reset your security PIN using OTP verification';

	/// en: 'Send OTP'
	String get send_otp => 'Send OTP';

	/// en: 'We'll send an OTP to your registered email to reset your PIN'
	String get send_otp_description => 'We\'ll send an OTP to your registered email to reset your PIN';

	/// en: 'Reset Pin'
	String get reset_pin => 'Reset Pin';
}

// Path: auth.phone_login
class TranslationsAuthPhoneLoginEn {
	TranslationsAuthPhoneLoginEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Log In via Phone Number'
	String get title => 'Log In via Phone Number';

	/// en: 'Enter your phone number to log in to your account'
	String get subtitle => 'Enter your phone number to log in to your account';

	/// en: 'Phone Number'
	String get phone_label => 'Phone Number';

	/// en: 'Enter phone number'
	String get phone_hint => 'Enter phone number';

	/// en: 'Send OTP'
	String get send_otp => 'Send OTP';

	/// en: 'Don't have an account? '
	String get no_account => 'Don\'t have an account? ';

	/// en: 'We've sent you the verification code on your phone'
	String get otp_subtitle => 'We\'ve sent you the verification code on your phone';

	late final TranslationsAuthPhoneLoginValidatorsEn validators = TranslationsAuthPhoneLoginValidatorsEn._(_root);
}

// Path: dashboard.apply_card
class TranslationsDashboardApplyCardEn {
	TranslationsDashboardApplyCardEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Apply for'
	String get apply_for => 'Apply for';

	/// en: 'Card Today!'
	String get card_today => 'Card Today!';

	/// en: 'Start your crypto spending Journey Today'
	String get subtitle => 'Start your crypto spending Journey Today';

	/// en: 'Choose Card'
	String get title => 'Choose Card';

	late final TranslationsDashboardApplyCardVirtualCardEn virtual_card = TranslationsDashboardApplyCardVirtualCardEn._(_root);
	late final TranslationsDashboardApplyCardPhysicalCardEn physical_card = TranslationsDashboardApplyCardPhysicalCardEn._(_root);

	/// en: 'Apply Card • '
	String get apply_button => 'Apply Card • ';

	/// en: '10 USD'
	String get price => '10 USD';

	late final TranslationsDashboardApplyCardErrorsEn errors = TranslationsDashboardApplyCardErrorsEn._(_root);
}

// Path: dashboard.physical_card
class TranslationsDashboardPhysicalCardEn {
	TranslationsDashboardPhysicalCardEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Get your physical card now!'
	String get title => 'Get your physical card now!';

	/// en: 'Your physical card is just a few steps away.'
	String get subtitle => 'Your physical card is just a few steps away.';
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

// Path: dashboard.deposit
class TranslationsDashboardDepositEn {
	TranslationsDashboardDepositEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Deposit'
	String get title => 'Deposit';

	/// en: 'Deposit Amount'
	String get amount_label => 'Deposit Amount';

	/// en: 'Enter Amount'
	String get enter_amount => 'Enter Amount';

	/// en: '0.01 USD - 50000 USD'
	String get min_max_limit => '0.01 USD - 50000 USD';

	/// en: 'Send Money'
	String get button => 'Send Money';

	/// en: 'Get Code'
	String get get_code => 'Get Code';

	/// en: 'Scan QR code to deposit'
	String get code_subtitle => 'Scan QR code to deposit';

	/// en: 'Copy Address'
	String get copy_address => 'Copy Address';

	/// en: 'Save Image'
	String get save_image => 'Save Image';

	/// en: 'Deposit Code'
	String get deposit_code_title => 'Deposit Code';

	/// en: 'Enter Deposit Code'
	String get enter_code_label => 'Enter Deposit Code';

	/// en: 'code'
	String get code_hint => 'code';

	/// en: 'Coming Soon'
	String get coming_soon => 'Coming Soon';

	late final TranslationsDashboardDepositSelectCurrencyEn select_currency = TranslationsDashboardDepositSelectCurrencyEn._(_root);
}

// Path: dashboard.send
class TranslationsDashboardSendEn {
	TranslationsDashboardSendEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sent to Blonix User'
	String get title => 'Sent to Blonix User';

	/// en: 'New Recipient'
	String get new_recipient => 'New Recipient';

	/// en: 'Recent Recipient'
	String get recent_recipient => 'Recent Recipient';

	/// en: 'No Data'
	String get no_data => 'No Data';

	/// en: 'Next'
	String get next => 'Next';

	/// en: 'Receive'
	String get receive => 'Receive';

	/// en: 'Recipient'
	String get recipient => 'Recipient';

	/// en: 'Send Successfully'
	String get success_title => 'Send Successfully';

	late final TranslationsDashboardSendSendToBlonixUserEn send_to_blonix_user = TranslationsDashboardSendSendToBlonixUserEn._(_root);
	late final TranslationsDashboardSendTransferAmountEn transfer_amount = TranslationsDashboardSendTransferAmountEn._(_root);
	late final TranslationsDashboardSendPayoutEn payout = TranslationsDashboardSendPayoutEn._(_root);
}

// Path: earn.withdraw
class TranslationsEarnWithdrawEn {
	TranslationsEarnWithdrawEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Withdraw'
	String get title => 'Withdraw';

	/// en: 'Enter Amount'
	String get enter_amount => 'Enter Amount';

	/// en: 'Select Network'
	String get select_network => 'Select Network';

	/// en: 'Withdrawal Successful'
	String get success_title => 'Withdrawal Successful';

	/// en: 'Your withdrawal request has been processed successfully.'
	String get success_subtitle => 'Your withdrawal request has been processed successfully.';

	late final TranslationsEarnWithdrawOnChainEn on_chain = TranslationsEarnWithdrawOnChainEn._(_root);
	late final TranslationsEarnWithdrawFiatEn fiat = TranslationsEarnWithdrawFiatEn._(_root);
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

	/// en: 'Language'
	String get language => 'Language';

	/// en: 'Support Center'
	String get support => 'Support Center';

	/// en: 'Community'
	String get community => 'Community';

	/// en: 'Share'
	String get share => 'Share';

	/// en: 'About Us'
	String get about => 'About Us';

	/// en: 'Terms and Conditions'
	String get terms_and_conditions => 'Terms and Conditions';

	/// en: 'Privacy Policy'
	String get privacy_policy => 'Privacy Policy';
}

// Path: profile.action
class TranslationsProfileActionEn {
	TranslationsProfileActionEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Log Out'
	String get logout => 'Log Out';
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

	/// en: 'Back Side'
	String get step_back => 'Back Side';

	/// en: 'Upload a clear front picture of your ID'
	String get upload_hint => 'Upload a clear front picture of your ID';

	/// en: 'Please upload ID Front image'
	String get upload_id_front => 'Please upload ID Front image';

	/// en: 'Please upload ID Back image'
	String get upload_id_back => 'Please upload ID Back image';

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

// Path: verification.steps
class TranslationsVerificationStepsEn {
	TranslationsVerificationStepsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Follow the steps to verify your account'
	String get follow_steps => 'Follow the steps to verify your account';

	/// en: 'Personal information'
	String get personal_information => 'Personal information';

	/// en: 'Continue'
	String get continue_action => 'Continue';

	/// en: 'KYC Submitted Successfully'
	String get kyc_submitted_successfully => 'KYC Submitted Successfully';

	/// en: 'Start Over'
	String get start_over => 'Start Over';

	/// en: 'Go to Home'
	String get go_to_home => 'Go to Home';

	/// en: 'Liveness Check'
	String get liveness_check => 'Liveness Check';

	/// en: 'Please follow the instructions on the screen.'
	String get follow_instructions => 'Please follow the instructions on the screen.';

	/// en: 'Camera'
	String get camera => 'Camera';

	/// en: 'Gallery'
	String get gallery => 'Gallery';

	/// en: 'Coming Soon'
	String get coming_soon => 'Coming Soon';

	/// en: 'Step {currentStep} Coming Soon'
	String get step_coming_soon => 'Step {currentStep} Coming Soon';

	/// en: 'Verified'
	String get verified => 'Verified';

	/// en: 'In Progress'
	String get in_progress => 'In Progress';

	/// en: 'Rejected'
	String get rejected => 'Rejected';

	/// en: 'Your identity has been verified successfully.'
	String get verified_success => 'Your identity has been verified successfully.';

	/// en: 'KYC verification is in progress. Please do not resubmit your KYC until the current request is approved or rejected.'
	String get verification_under_process => 'KYC verification is in progress. Please do not resubmit your KYC until the current request is approved or rejected.';

	/// en: 'Your verification was rejected. Please contact support for assistance.'
	String get verification_rejected => 'Your verification was rejected. Please contact support for assistance.';

	/// en: 'Facial Recognition'
	String get facial_recognition => 'Facial Recognition';
}

// Path: bind_card.points
class TranslationsBindCardPointsEn {
	TranslationsBindCardPointsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '1. Please confirm that the card information is correct.'
	String get p1 => '1. Please confirm that the card information is correct.';

	/// en: '2. After binding successfully, your KYC information will be synchronized to the card.'
	String get p2 => '2. After binding successfully, your KYC information will be synchronized to the card.';

	/// en: '3. One user can only bind one card.'
	String get p3 => '3. One user can only bind one card.';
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

// Path: security.phone_authentication
class TranslationsSecurityPhoneAuthenticationEn {
	TranslationsSecurityPhoneAuthenticationEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Add phone number'
	String get add_phone_number => 'Add phone number';

	/// en: 'Change phone number'
	String get change_phone_number => 'Change phone number';

	/// en: 'No phone number added'
	String get no_phone_number => 'No phone number added';

	/// en: 'Phone Number'
	String get phone_number_label => 'Phone Number';

	/// en: 'Enter phone number'
	String get phone_number_hint => 'Enter phone number';

	/// en: 'Please enter your phone number'
	String get phone_required => 'Please enter your phone number';

	/// en: 'Please enter a valid phone number'
	String get phone_invalid => 'Please enter a valid phone number';

	/// en: 'Verify & Update'
	String get verify_update => 'Verify & Update';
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

	/// en: 'Device'
	String get device => 'Device';

	/// en: 'No devices found'
	String get no_devices_found => 'No devices found';

	/// en: 'If you detect any unusual activity, update your password immediately to ensure account security. After updating, you'll be logged out of all devices.'
	String get device_warning => 'If you detect any unusual activity, update your password immediately to ensure account security. After updating, you\'ll be logged out of all devices.';

	/// en: 'Are you sure you want to remove this device? This action cannot be undone.'
	String get remove_device_confirm => 'Are you sure you want to remove this device? This action cannot be undone.';

	/// en: 'Remove Device'
	String get remove_device => 'Remove Device';

	/// en: 'Removing...'
	String get removing => 'Removing...';

	/// en: 'Remove'
	String get remove => 'Remove';

	/// en: 'Logout from All Devices'
	String get logout_from_all_devices => 'Logout from All Devices';

	/// en: 'This will log you out from all devices except the current one. You'll need to log in again on those devices. Are you sure?'
	String get logout_all_devices_confirm => 'This will log you out from all devices except the current one. You\'ll need to log in again on those devices. Are you sure?';

	/// en: 'Change Password'
	String get change_password => 'Change Password';

	/// en: 'For added security, withdrawal and internal transfer will be disabled and 1000 USD transaction limit will be set for 24 hours.'
	String get change_password_security_warning => 'For added security, withdrawal and internal transfer will be disabled and 1000 USD transaction limit will be set for 24 hours.';

	/// en: 'Old Password'
	String get old_password => 'Old Password';

	/// en: 'New Password'
	String get new_password => 'New Password';

	/// en: 'New Password Confirmed'
	String get new_password_confirmed => 'New Password Confirmed';

	/// en: 'Password is required'
	String get old_password_required => 'Password is required';

	/// en: 'Password is required'
	String get new_password_required => 'Password is required';

	/// en: 'Confirm password is required'
	String get confirm_password_required => 'Confirm password is required';

	/// en: 'Password must be at least 6 characters'
	String get password_min_length => 'Password must be at least 6 characters';

	/// en: 'Passwords do not match'
	String get passwords_do_not_match => 'Passwords do not match';

	/// en: 'Please fill all fields'
	String get please_fill_all_fields => 'Please fill all fields';

	/// en: 'App Lock'
	String get app_lock => 'App Lock';

	/// en: 'App Lock supports biometric unlocking and gesture password. We will use the unlocking method you enable to verify your permissions.'
	String get app_lock_desc => 'App Lock supports biometric unlocking and gesture password. We will use the unlocking method you enable to verify your permissions.';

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

// Path: hub.categories
class TranslationsHubCategoriesEn {
	TranslationsHubCategoriesEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Popular'
	String get popular => 'Popular';

	/// en: 'Card'
	String get card => 'Card';

	/// en: 'Transaction'
	String get transaction => 'Transaction';

	/// en: 'Support'
	String get support => 'Support';
}

// Path: hub.items
class TranslationsHubItemsEn {
	TranslationsHubItemsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'P2P'
	String get p2p => 'P2P';

	/// en: 'Referral'
	String get referral => 'Referral';

	/// en: 'Gift'
	String get gift => 'Gift';

	/// en: 'Vouchers'
	String get vouchers => 'Vouchers';

	/// en: 'Credit'
	String get credit => 'Credit';

	/// en: 'Withdraw'
	String get withdraw => 'Withdraw';

	/// en: 'Apply'
	String get apply => 'Apply';

	/// en: 'Priority'
	String get priority => 'Priority';

	/// en: 'Deposit'
	String get deposit => 'Deposit';

	/// en: 'Earn'
	String get earn => 'Earn';

	/// en: 'Send'
	String get send => 'Send';

	/// en: 'Receive'
	String get receive => 'Receive';

	/// en: 'Scan'
	String get scan => 'Scan';

	/// en: 'Convert'
	String get convert => 'Convert';

	/// en: 'Alert'
	String get alert => 'Alert';

	/// en: 'Help'
	String get help => 'Help';

	/// en: 'Community'
	String get community => 'Community';

	/// en: 'Chat'
	String get chat => 'Chat';
}

// Path: cards.actions
class TranslationsCardsActionsEn {
	TranslationsCardsActionsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Top-up'
	String get top_up => 'Top-up';

	/// en: 'View'
	String get view => 'View';

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: 'New Card'
	String get new_card => 'New Card';
}

// Path: cards.top_up
class TranslationsCardsTopUpEn {
	TranslationsCardsTopUpEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Top-Up'
	String get title => 'Top-Up';

	/// en: 'Top-Up Amount'
	String get amount_label => 'Top-Up Amount';

	/// en: 'Min. 10 USD'
	String get min_amount => 'Min. 10 USD';

	/// en: 'Fees'
	String get fees => 'Fees';

	/// en: 'Received Amount'
	String get received_amount => 'Received Amount';

	/// en: 'Confirm'
	String get confirm => 'Confirm';

	/// en: 'Max'
	String get max => 'Max';

	/// en: 'Deposit Successful'
	String get success => 'Deposit Successful';

	/// en: 'Something went wrong'
	String get error_generic => 'Something went wrong';
}

// Path: cards.details
class TranslationsCardsDetailsEn {
	TranslationsCardsDetailsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Card Details'
	String get title => 'Card Details';

	/// en: 'Security Information'
	String get security_info_title => 'Security Information';

	/// en: 'These details are retrieved securely and are only visible until you leave this screen.'
	String get security_info_desc => 'These details are retrieved securely and are only visible until you leave this screen.';

	/// en: 'Card Number'
	String get copy_number => 'Card Number';

	/// en: 'Expiry Date'
	String get copy_expiry => 'Expiry Date';

	/// en: 'CVV Code'
	String get copy_cvv => 'CVV Code';

	/// en: '$label copied to clipboard'
	String copied_success({required Object label}) => '${label} copied to clipboard';
}

// Path: cards.days
class TranslationsCardsDaysEn {
	TranslationsCardsDaysEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Monday'
	String get monday => 'Monday';

	/// en: 'Tuesday'
	String get tuesday => 'Tuesday';

	/// en: 'Wednesday'
	String get wednesday => 'Wednesday';

	/// en: 'Thursday'
	String get thursday => 'Thursday';

	/// en: 'Friday'
	String get friday => 'Friday';

	/// en: 'Saturday'
	String get saturday => 'Saturday';

	/// en: 'Sunday'
	String get sunday => 'Sunday';
}

// Path: cards.months
class TranslationsCardsMonthsEn {
	TranslationsCardsMonthsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Jan'
	String get jan => 'Jan';

	/// en: 'Feb'
	String get feb => 'Feb';

	/// en: 'Mar'
	String get mar => 'Mar';

	/// en: 'Apr'
	String get apr => 'Apr';

	/// en: 'May'
	String get may => 'May';

	/// en: 'Jun'
	String get jun => 'Jun';

	/// en: 'Jul'
	String get jul => 'Jul';

	/// en: 'Aug'
	String get aug => 'Aug';

	/// en: 'Sep'
	String get sep => 'Sep';

	/// en: 'Oct'
	String get oct => 'Oct';

	/// en: 'Nov'
	String get nov => 'Nov';

	/// en: 'Dec'
	String get dec => 'Dec';
}

// Path: cards.transaction_status
class TranslationsCardsTransactionStatusEn {
	TranslationsCardsTransactionStatusEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Authorization'
	String get authorization => 'Authorization';

	/// en: 'Completed'
	String get completed => 'Completed';

	/// en: 'Refunded'
	String get refunded => 'Refunded';

	/// en: 'Failed'
	String get failed => 'Failed';
}

// Path: cards.card_pin
class TranslationsCardsCardPinEn {
	TranslationsCardsCardPinEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Card Pin'
	String get title => 'Card Pin';

	/// en: 'Error loading PIN'
	String get error_loading => 'Error loading PIN';

	/// en: 'Attention'
	String get attention => 'Attention';

	/// en: 'PIN is required for ATM withdrawals or offline transactions.'
	String get pin_required => 'PIN is required for ATM withdrawals or offline transactions.';

	/// en: 'To protect your card security, do not share you PIN with others.'
	String get do_not_share => 'To protect your card security, do not share you PIN with others.';

	/// en: 'The PIN Code can on be changes once every 6 months.'
	String get change_limit => 'The PIN Code can on be changes once every 6 months.';

	/// en: 'Change PIN'
	String get change_pin => 'Change PIN';
}

// Path: cards.transaction_detail
class TranslationsCardsTransactionDetailEn {
	TranslationsCardsTransactionDetailEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Transaction Details'
	String get title => 'Transaction Details';

	/// en: 'No transaction details available'
	String get no_details => 'No transaction details available';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'Session expired'
	String get session_expired => 'Session expired';

	/// en: 'Payment Account'
	String get payment_account => 'Payment Account';

	/// en: 'Payment Method'
	String get payment_method => 'Payment Method';

	/// en: 'Credit Account'
	String get credit_account => 'Credit Account';

	/// en: 'Transaction Events'
	String get transaction_events => 'Transaction Events';

	/// en: 'Date'
	String get date => 'Date';

	/// en: 'Card Number'
	String get card_number => 'Card Number';

	/// en: 'MCC'
	String get mcc => 'MCC';

	/// en: 'Eating Place'
	String get eating_place => 'Eating Place';

	/// en: 'Type'
	String get type => 'Type';

	/// en: 'Channel'
	String get channel => 'Channel';

	/// en: 'Merchant Country'
	String get merchant_country => 'Merchant Country';

	/// en: 'Transaction ID'
	String get transaction_id => 'Transaction ID';

	/// en: 'Principal'
	String get principal => 'Principal';

	/// en: 'Reversal'
	String get reversal => 'Reversal';

	/// en: 'Refund'
	String get refund => 'Refund';
}

// Path: cards.card_actions
class TranslationsCardsCardActionsEn {
	TranslationsCardsCardActionsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Apply for Physical Card'
	String get apply_physical => 'Apply for Physical Card';

	/// en: 'Mark your physical card online Support ATM Withdrawals and POS transactions'
	String get apply_physical_subtitle => 'Mark your physical card online\nSupport ATM Withdrawals and POS\ntransactions';

	/// en: 'Apply for Virtual Card'
	String get apply_virtual => 'Apply for Virtual Card';

	/// en: 'Apply for virtual card online'
	String get apply_virtual_subtitle => 'Apply for virtual card online';

	/// en: 'Bind Physical Card'
	String get bind_physical => 'Bind Physical Card';

	/// en: 'Activate a card obtained from an offline agent'
	String get bind_physical_subtitle => 'Activate a card obtained from an\noffline agent';
}

// Path: send.share_labels
class TranslationsSendShareLabelsEn {
	TranslationsSendShareLabelsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'X'
	String get x => 'X';

	/// en: 'Telegram'
	String get telegram => 'Telegram';

	/// en: 'Whatsapp'
	String get whatsapp => 'Whatsapp';

	/// en: 'More'
	String get more => 'More';
}

// Path: referral.rules
class TranslationsReferralRulesEn {
	TranslationsReferralRulesEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'How to refer successfully'
	String get how_to_refer_title => 'How to refer successfully';

	/// en: 'Your friends need to use your unique referral link or enter your referral ID during registration to establish a successful referral. Once the referral is done, it can't be changed. A referral relationship can't be established after users are already registered.'
	String get how_to_refer_content => 'Your friends need to use your unique referral link or enter your referral ID during registration to establish a successful referral. Once the referral is done, it can\'t be changed. A referral relationship can\'t be established after users are already registered.';

	/// en: 'How to earn commission'
	String get how_to_earn_title => 'How to earn commission';

	/// en: 'Refer a friend, and you'll immediately receive commission when they activate their card. You'll also earn ongoing commissions on their transactions, settled after 30 days. Additionally, we offer a Tier 2 referral program. You'll get more of the commission your friend earns when they refer others without affecting their earnings.'
	String get how_to_earn_content => 'Refer a friend, and you\'ll immediately receive commission when they activate their card. You\'ll also earn ongoing commissions on their transactions, settled after 30 days.\n\nAdditionally, we offer a Tier 2 referral program. You\'ll get more of the commission your friend earns when they refer others without affecting their earnings.';

	/// en: 'How to earn more commissions'
	String get how_to_earn_more_title => 'How to earn more commissions';

	/// en: 'Increase your rewards level to earn more commission. Invite friends to activate their cards and check your level anytime on the Referral page.'
	String get how_to_earn_more_content => 'Increase your rewards level to earn more commission.\n\nInvite friends to activate their cards and check your level anytime on the Referral page.';

	/// en: 'Related statement'
	String get related_statement_title => 'Related statement';

	/// en: 'We may change the terms and conditions of the referral program at any time, please be sure to check it regularly. If you continue to refer friends after we have made changes to the terms and conditions will mean that you have accepted the new terms.'
	String get related_statement_content => 'We may change the terms and conditions of the referral program at any time, please be sure to check it regularly. If you continue to refer friends after we have made changes to the terms and conditions will mean that you have accepted the new terms.';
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

// Path: auth.sign_up.referal
class TranslationsAuthSignUpReferalEn {
	TranslationsAuthSignUpReferalEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Do you have a referral code ?'
	String get do_you_have_a_referral_code => 'Do you have a referral code ?';

	/// en: 'Enter your referral code to earn rewards'
	String get enter_your_referral_code => 'Enter your referral code to earn rewards';

	/// en: 'Enter Referral Code '
	String get enter_referral_code => 'Enter Referral Code ';

	/// en: 'Continue'
	String get kContinue => 'Continue';

	/// en: 'Congratulations!'
	String get congratulations => 'Congratulations!';

	/// en: 'You have earned'
	String get you_have_earned => 'You have earned';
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

// Path: auth.biometric.types
class TranslationsAuthBiometricTypesEn {
	TranslationsAuthBiometricTypesEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Face ID'
	String get face_id => 'Face ID';

	/// en: 'Fingerprint'
	String get fingerprint => 'Fingerprint';

	/// en: 'Biometric'
	String get biometric => 'Biometric';
}

// Path: auth.reset_password.validators
class TranslationsAuthResetPasswordValidatorsEn {
	TranslationsAuthResetPasswordValidatorsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Please enter your new password'
	String get required => 'Please enter your new password';

	/// en: 'Please confirm your password'
	String get confirm_required => 'Please confirm your password';

	/// en: 'Passwords do not match'
	String get mismatch => 'Passwords do not match';
}

// Path: auth.phone_login.validators
class TranslationsAuthPhoneLoginValidatorsEn {
	TranslationsAuthPhoneLoginValidatorsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Please enter your phone number'
	String get phone_required => 'Please enter your phone number';

	/// en: 'Please enter a valid phone number'
	String get phone_invalid => 'Please enter a valid phone number';
}

// Path: dashboard.apply_card.virtual_card
class TranslationsDashboardApplyCardVirtualCardEn {
	TranslationsDashboardApplyCardVirtualCardEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Virtual Card'
	String get title => 'Virtual Card';

	/// en: 'Pay contactless online or in-store'
	String get subtitle => 'Pay contactless online or in-store';
}

// Path: dashboard.apply_card.physical_card
class TranslationsDashboardApplyCardPhysicalCardEn {
	TranslationsDashboardApplyCardPhysicalCardEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Physical Card'
	String get title => 'Physical Card';

	/// en: 'Tap & Pay • ATM withdrawal '
	String get subtitle => 'Tap & Pay • ATM withdrawal ';
}

// Path: dashboard.apply_card.errors
class TranslationsDashboardApplyCardErrorsEn {
	TranslationsDashboardApplyCardErrorsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'You can only have up to 2 virtual cards.'
	String get virtual_limit => 'You can only have up to 2 virtual cards.';

	/// en: 'You can only have up to 3 physical cards.'
	String get physical_limit => 'You can only have up to 3 physical cards.';

	/// en: 'Please complete identity verification (KYC) to apply for a card.'
	String get kyc_required => 'Please complete identity verification (KYC) to apply for a card.';
}

// Path: dashboard.deposit.select_currency
class TranslationsDashboardDepositSelectCurrencyEn {
	TranslationsDashboardDepositSelectCurrencyEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Select Currency'
	String get title => 'Select Currency';

	late final TranslationsDashboardDepositSelectCurrencyTabsEn tabs = TranslationsDashboardDepositSelectCurrencyTabsEn._(_root);
	late final TranslationsDashboardDepositSelectCurrencyLocalDescEn local_desc = TranslationsDashboardDepositSelectCurrencyLocalDescEn._(_root);
}

// Path: dashboard.send.send_to_blonix_user
class TranslationsDashboardSendSendToBlonixUserEn {
	TranslationsDashboardSendSendToBlonixUserEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Send to Blonix User'
	String get title => 'Send to Blonix User';

	/// en: 'Fast internal transfer, send via UID/Email/Phone'
	String get subtitle => 'Fast internal transfer, send via UID/Email/Phone';
}

// Path: dashboard.send.transfer_amount
class TranslationsDashboardSendTransferAmountEn {
	TranslationsDashboardSendTransferAmountEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Transfer Amount'
	String get title => 'Transfer Amount';

	/// en: 'Available Balance'
	String get available => 'Available Balance';

	/// en: 'Add Note'
	String get add_note => 'Add Note';

	/// en: 'Confirm'
	String get confirm => 'Confirm';
}

// Path: dashboard.send.payout
class TranslationsDashboardSendPayoutEn {
	TranslationsDashboardSendPayoutEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Fiat Payout'
	String get title => 'Fiat Payout';

	/// en: 'Send Crypto and receive fiat to your bank account or e-wallet'
	String get subtitle => 'Send Crypto and receive fiat to your bank account or e-wallet';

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

// Path: earn.withdraw.on_chain
class TranslationsEarnWithdrawOnChainEn {
	TranslationsEarnWithdrawOnChainEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Withdraw on-chain'
	String get title => 'Withdraw on-chain';

	/// en: 'Transfer crypto to an external wallet address'
	String get subtitle => 'Transfer crypto to an external wallet address';
}

// Path: earn.withdraw.fiat
class TranslationsEarnWithdrawFiatEn {
	TranslationsEarnWithdrawFiatEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Fiat Payout'
	String get title => 'Fiat Payout';

	/// en: 'Withdraw Crypto and receive fiat to your bank account'
	String get subtitle => 'Withdraw Crypto and receive fiat to your bank account';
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

// Path: dashboard.deposit.select_currency.tabs
class TranslationsDashboardDepositSelectCurrencyTabsEn {
	TranslationsDashboardDepositSelectCurrencyTabsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'All'
	String get all => 'All';

	/// en: 'Crypto'
	String get crypto => 'Crypto';

	/// en: 'Local Currency'
	String get local => 'Local Currency';
}

// Path: dashboard.deposit.select_currency.local_desc
class TranslationsDashboardDepositSelectCurrencyLocalDescEn {
	TranslationsDashboardDepositSelectCurrencyLocalDescEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sort Code and Account Number'
	String get sort_code => 'Sort Code and Account Number';

	/// en: 'IBAN and Swift/BIC'
	String get iban => 'IBAN and Swift/BIC';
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
			'onboarding.page1.title' => 'Fast and easy crypto\npayment solution.',
			'onboarding.page1.description' => 'Spending methods and financial management\nthrough digital banks',
			'onboarding.page2.title' => 'Secure transactions\nat your fingertips',
			'onboarding.page2.description' => 'Spending methods and financial management\nthrough digital banks',
			'onboarding.page3.title' => 'Manage your crypto\nportfolio easily',
			'onboarding.page3.description' => 'Spending methods and financial management\nthrough digital banks',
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
			'buttons.withdraw' => 'Withdraw',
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
			'auth.sign_up.any_referral' => 'Any Referral? ',
			'auth.sign_up.apply_code' => 'Apply Code ',
			'auth.sign_up.referal.do_you_have_a_referral_code' => 'Do you have a referral code ?',
			'auth.sign_up.referal.enter_your_referral_code' => 'Enter your referral code to earn rewards',
			'auth.sign_up.referal.enter_referral_code' => 'Enter Referral Code ',
			'auth.sign_up.referal.kContinue' => 'Continue',
			'auth.sign_up.referal.congratulations' => 'Congratulations!',
			'auth.sign_up.referal.you_have_earned' => 'You have earned',
			'auth.sign_up.or_sign_up_with' => 'Or sign up with',
			'auth.sign_up.validators.password_length' => 'Password must be at least 6 characters',
			'auth.sign_up.validators.repeat_password_required' => 'Please repeat your password',
			'auth.sign_up.validators.password_mismatch' => 'Passwords do not match',
			'auth.logout_dialog.title' => 'Logout',
			'auth.logout_dialog.content' => 'Are you sure you want to logout?',
			'auth.biometric.title' => 'Unlock Blonix',
			'auth.biometric.subtitle' => ({required Object biometricType}) => 'Use ${biometricType} to access your account',
			'auth.biometric.types.face_id' => 'Face ID',
			'auth.biometric.types.fingerprint' => 'Fingerprint',
			'auth.biometric.types.biometric' => 'Biometric',
			'auth.biometric.error_auth' => 'Authentication failed. Please try again.',
			'auth.biometric.error_generic' => 'An error occurred. Please try again.',
			'auth.biometric.try_again' => 'Try Again',
			'auth.forgot_password.title' => 'Forgot Password',
			'auth.forgot_password.subtitle' => 'Enter your email to receive an OTP for password reset',
			'auth.forgot_password.send_otp' => 'Send OTP',
			'auth.otp.title' => 'Verification',
			'auth.otp.subtitle' => 'We’ve sent you the verification code on your email',
			'auth.otp.validator' => 'Please enter a valid 6-digit code',
			'auth.otp.error_missing_password' => 'Password missing for registration',
			'auth.reset_password.title' => 'Forgot Password',
			'auth.reset_password.subtitle' => 'Enter a New Password and Log In',
			'auth.reset_password.new_password_label' => 'New Password',
			'auth.reset_password.confirm_password_label' => '*New Password Confirmed',
			'auth.reset_password.change_button' => 'Change Password',
			'auth.reset_password.validators.required' => 'Please enter your new password',
			'auth.reset_password.validators.confirm_required' => 'Please confirm your password',
			'auth.reset_password.validators.mismatch' => 'Passwords do not match',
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
			'dashboard.title' => 'My Dashboard',
			'dashboard.total_balance' => 'TOTAL BALANCE',
			'dashboard.transaction_history' => 'Transaction History',
			'dashboard.monthly' => 'Monthly',
			'dashboard.apply_card.apply_for' => 'Apply for',
			'dashboard.apply_card.card_today' => 'Card Today!',
			'dashboard.apply_card.subtitle' => 'Start your crypto spending Journey Today',
			'dashboard.apply_card.title' => 'Choose Card',
			'dashboard.apply_card.virtual_card.title' => 'Virtual Card',
			'dashboard.apply_card.virtual_card.subtitle' => 'Pay contactless online or in-store',
			'dashboard.apply_card.physical_card.title' => 'Physical Card',
			'dashboard.apply_card.physical_card.subtitle' => 'Tap & Pay • ATM withdrawal ',
			'dashboard.apply_card.apply_button' => 'Apply Card • ',
			'dashboard.apply_card.price' => '10 USD',
			'dashboard.apply_card.errors.virtual_limit' => 'You can only have up to 2 virtual cards.',
			'dashboard.apply_card.errors.physical_limit' => 'You can only have up to 3 physical cards.',
			'dashboard.apply_card.errors.kyc_required' => 'Please complete identity verification (KYC) to apply for a card.',
			'dashboard.physical_card.title' => 'Get your physical card now!',
			'dashboard.physical_card.subtitle' => 'Your physical card is just a few steps away.',
			'dashboard.team_up.deal' => 'Team Up Deal',
			'dashboard.team_up.title' => 'Team Up for\n30% off',
			'dashboard.team_up.subtitle' => 'Join with you friends and enjoy discounts together',
			'dashboard.deposit.title' => 'Deposit',
			'dashboard.deposit.amount_label' => 'Deposit Amount',
			'dashboard.deposit.enter_amount' => 'Enter Amount',
			'dashboard.deposit.min_max_limit' => '0.01 USD - 50000 USD',
			'dashboard.deposit.button' => 'Send Money',
			'dashboard.deposit.get_code' => 'Get Code',
			'dashboard.deposit.code_subtitle' => 'Scan QR code to deposit',
			'dashboard.deposit.copy_address' => 'Copy Address',
			'dashboard.deposit.save_image' => 'Save Image',
			'dashboard.deposit.deposit_code_title' => 'Deposit Code',
			'dashboard.deposit.enter_code_label' => 'Enter Deposit Code',
			'dashboard.deposit.code_hint' => 'code',
			'dashboard.deposit.coming_soon' => 'Coming Soon',
			'dashboard.deposit.select_currency.title' => 'Select Currency',
			'dashboard.deposit.select_currency.tabs.all' => 'All',
			'dashboard.deposit.select_currency.tabs.crypto' => 'Crypto',
			'dashboard.deposit.select_currency.tabs.local' => 'Local Currency',
			'dashboard.deposit.select_currency.local_desc.sort_code' => 'Sort Code and Account Number',
			'dashboard.deposit.select_currency.local_desc.iban' => 'IBAN and Swift/BIC',
			'dashboard.send.title' => 'Sent to Blonix User',
			'dashboard.send.new_recipient' => 'New Recipient',
			'dashboard.send.recent_recipient' => 'Recent Recipient',
			'dashboard.send.no_data' => 'No Data',
			'dashboard.send.next' => 'Next',
			'dashboard.send.receive' => 'Receive',
			'dashboard.send.recipient' => 'Recipient',
			'dashboard.send.success_title' => 'Send Successfully',
			'dashboard.send.send_to_blonix_user.title' => 'Send to Blonix User',
			'dashboard.send.send_to_blonix_user.subtitle' => 'Fast internal transfer, send via UID/Email/Phone',
			'dashboard.send.transfer_amount.title' => 'Transfer Amount',
			'dashboard.send.transfer_amount.available' => 'Available Balance',
			'dashboard.send.transfer_amount.add_note' => 'Add Note',
			'dashboard.send.transfer_amount.confirm' => 'Confirm',
			'dashboard.send.payout.title' => 'Fiat Payout',
			'dashboard.send.payout.subtitle' => 'Send Crypto and receive fiat to your bank account or e-wallet',
			'dashboard.send.payout.amount_label' => 'Amount to Send',
			'dashboard.send.payout.recipient_label' => 'Recipient Gets',
			'dashboard.send.payout.receive_with' => 'Receive with',
			'dashboard.send.payout.select_recipient' => 'Select/add a recipient',
			'dashboard.send.payout.fee' => 'Fee',
			'dashboard.send.payout.estimated_arrival' => 'Estimated Arrival ',
			'dashboard.send.payout.check_recipient' => 'Select recipient to check',
			'dashboard.send.payout.error_amount' => 'Please enter a valid amount',
			'dashboard.send.payout.available' => 'Available 0 USDT',
			'earn.withdraw.title' => 'Withdraw',
			'earn.withdraw.enter_amount' => 'Enter Amount',
			'earn.withdraw.select_network' => 'Select Network',
			'earn.withdraw.success_title' => 'Withdrawal Successful',
			'earn.withdraw.success_subtitle' => 'Your withdrawal request has been processed successfully.',
			'earn.withdraw.on_chain.title' => 'Withdraw on-chain',
			'earn.withdraw.on_chain.subtitle' => 'Transfer crypto to an external wallet address',
			'earn.withdraw.fiat.title' => 'Fiat Payout',
			'earn.withdraw.fiat.subtitle' => 'Withdraw Crypto and receive fiat to your bank account',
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
			'profile.general.language' => 'Language',
			'profile.general.support' => 'Support Center',
			'profile.general.community' => 'Community',
			'profile.general.share' => 'Share',
			'profile.general.about' => 'About Us',
			'profile.general.terms_and_conditions' => 'Terms and Conditions',
			'profile.general.privacy_policy' => 'Privacy Policy',
			'profile.action.logout' => 'Log Out',
			'profile.change_email' => 'Change Email',
			'profile.new_email_address' => 'New Email Address',
			'profile.enter_new_email' => 'Enter new email',
			'profile.otp_code' => 'OTP Code',
			'profile.send_otp' => 'Send OTP',
			'profile.verify_update' => 'Verify & Update',
			'profile.uid' => 'UID',
			'profile.uid_label' => 'UID :',
			'profile.uid_copied' => 'UID copied to clipboard',
			'profile.set_nickname' => 'Set Nickname',
			'profile.enter_nickname' => 'Enter Nickname',
			'profile.no_nickname' => 'No Nickname',
			'profile.identity_verification' => 'Identity Verification',
			'profile.account_verification' => 'Account Verification',
			'profile.save' => 'Save',
			'profile.delete_account' => 'Delete Account',
			'profile.profile' => 'Profile',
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
			'verification.scan.step_back' => 'Back Side',
			'verification.scan.upload_hint' => 'Upload a clear front picture of your ID',
			'verification.scan.upload_id_front' => 'Please upload ID Front image',
			'verification.scan.upload_id_back' => 'Please upload ID Back image',
			'verification.scan.confirm' => 'Would like to continue with the image?',
			'verification.scan.capture_image' => 'Capture Image',
			'verification.scan.capture_face' => 'Capture Face',
			'verification.scan.take_again' => 'Take Again',
			'verification.scan.continue_action' => 'Continue',
			'verification.steps.follow_steps' => 'Follow the steps to verify your account',
			'verification.steps.personal_information' => 'Personal information',
			'verification.steps.continue_action' => 'Continue',
			'verification.steps.kyc_submitted_successfully' => 'KYC Submitted Successfully',
			'verification.steps.start_over' => 'Start Over',
			'verification.steps.go_to_home' => 'Go to Home',
			'verification.steps.liveness_check' => 'Liveness Check',
			'verification.steps.follow_instructions' => 'Please follow the instructions on the screen.',
			'verification.steps.camera' => 'Camera',
			'verification.steps.gallery' => 'Gallery',
			'verification.steps.coming_soon' => 'Coming Soon',
			'verification.steps.step_coming_soon' => 'Step {currentStep} Coming Soon',
			'verification.steps.verified' => 'Verified',
			'verification.steps.in_progress' => 'In Progress',
			'verification.steps.rejected' => 'Rejected',
			'verification.steps.verified_success' => 'Your identity has been verified successfully.',
			'verification.steps.verification_under_process' => 'KYC verification is in progress. Please do not resubmit your KYC until the current request is approved or rejected.',
			'verification.steps.verification_rejected' => 'Your verification was rejected. Please contact support for assistance.',
			'verification.steps.facial_recognition' => 'Facial Recognition',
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
			'limits.yearly_limit' => 'Yearly Limit',
			'limits.failed_to_load' => 'Failed to load limits',
			'close_card.title' => 'Close Your Card',
			'close_card.closed_successfully' => 'Card closed successfully',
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
			'bind_card.title' => 'Bind Card',
			'bind_card.activation_code' => 'Activation Code',
			'bind_card.activation_code_hint' => 'Enter activation code',
			'bind_card.last_four_digits' => 'Last Four Digits',
			'bind_card.last_four_digits_hint' => 'Enter last 4 digits',
			'bind_card.attention' => 'Attention',
			'bind_card.points.p1' => '1. Please confirm that the card information is correct.',
			'bind_card.points.p2' => '2. After binding successfully, your KYC information will be synchronized to the card.',
			'bind_card.points.p3' => '3. One user can only bind one card.',
			'bind_card.next' => 'Next',
			'bind_card.confirm_title' => 'Confirm Bind Card',
			'bind_card.card_details' => 'Card Details',
			'bind_card.card_number' => 'Card Number',
			'bind_card.contact_info' => 'Contact Information',
			'bind_card.verify_info' => 'Please verify all information is correct. After successfully binding the card, your information will be linked to this card.',
			'bind_card.bind_btn' => 'Bind Card',
			'bind_card.bound_success' => 'Card bound and activated successfully!',
			'bind_card.failed_card_id' => 'Failed to retrieve card ID',
			'bind_card.dont_go_back' => 'Kindly don\'t go back till your card process',
			'bind_card.exact_4_digits' => 'Must be exactly 4 digits',
			'bind_card.billing_req' => 'Billing address is required',
			'security.title' => 'Security',
			'security.security_level.title' => 'Security Level',
			'security.security_level.subtitle' => 'Enhance your account security',
			'security.authentication_methods.title' => 'Authentication Methods',
			'security.authentication_methods.passkey' => 'Passkey',
			'security.authentication_methods.google_authenticator' => 'Google Authenticator',
			'security.authentication_methods.email' => 'Email',
			'security.authentication_methods.phone' => 'Phone',
			'security.phone_authentication.add_phone_number' => 'Add phone number',
			'security.phone_authentication.change_phone_number' => 'Change phone number',
			'security.phone_authentication.no_phone_number' => 'No phone number added',
			'security.phone_authentication.phone_number_label' => 'Phone Number',
			'security.phone_authentication.phone_number_hint' => 'Enter phone number',
			'security.phone_authentication.phone_required' => 'Please enter your phone number',
			'security.phone_authentication.phone_invalid' => 'Please enter a valid phone number',
			'security.phone_authentication.verify_update' => 'Verify & Update',
			'security.advanced_security.title' => 'Advanced Security',
			'security.advanced_security.devices' => 'Devices',
			'security.advanced_security.device' => 'Device',
			'security.advanced_security.no_devices_found' => 'No devices found',
			'security.advanced_security.device_warning' => 'If you detect any unusual activity, update your password immediately to ensure account security. After updating, you\'ll be logged out of all devices.',
			'security.advanced_security.remove_device_confirm' => 'Are you sure you want to remove this device? This action cannot be undone.',
			'security.advanced_security.remove_device' => 'Remove Device',
			'security.advanced_security.removing' => 'Removing...',
			'security.advanced_security.remove' => 'Remove',
			'security.advanced_security.logout_from_all_devices' => 'Logout from All Devices',
			'security.advanced_security.logout_all_devices_confirm' => 'This will log you out from all devices except the current one. You\'ll need to log in again on those devices. Are you sure?',
			'security.advanced_security.change_password' => 'Change Password',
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
			'security.advanced_security.app_lock' => 'App Lock',
			'security.advanced_security.app_lock_desc' => 'App Lock supports biometric unlocking and gesture password. We will use the unlocking method you enable to verify your permissions.',
			'security.advanced_security.card_privacy_control' => 'Card Privacy Control',
			'security.account_management.title' => 'Account Management',
			'security.account_management.account_enabled' => 'Account Enabled',
			'security.account_management.delete_account' => 'Delete Account',
			'bottom_nav.home' => 'Home',
			'bottom_nav.card' => 'Card',
			'bottom_nav.benefits' => 'Benefits',
			'bottom_nav.hub' => 'Hub',
			'hub.categories.popular' => 'Popular',
			'hub.categories.card' => 'Card',
			'hub.categories.transaction' => 'Transaction',
			'hub.categories.support' => 'Support',
			'hub.items.p2p' => 'P2P',
			'hub.items.referral' => 'Referral',
			'hub.items.gift' => 'Gift',
			'hub.items.vouchers' => 'Vouchers',
			'hub.items.credit' => 'Credit',
			'hub.items.withdraw' => 'Withdraw',
			'hub.items.apply' => 'Apply',
			'hub.items.priority' => 'Priority',
			'hub.items.deposit' => 'Deposit',
			'hub.items.earn' => 'Earn',
			'hub.items.send' => 'Send',
			'hub.items.receive' => 'Receive',
			'hub.items.scan' => 'Scan',
			'hub.items.convert' => 'Convert',
			'hub.items.alert' => 'Alert',
			'hub.items.help' => 'Help',
			'hub.items.community' => 'Community',
			'hub.items.chat' => 'Chat',
			'hub.coming_soon' => 'Coming Soon',
			'hub.got_it' => 'Got it',
			'hub.working_hard' => 'We\'re working hard to bring this feature to you soon. Stay tuned for updates!',
			'benefits.title' => 'Benefits',
			'benefits.send_amount' => 'Send Amount',
			'benefits.share_qr' => 'Share QR Code',
			'benefits.hot_picks' => 'Hot Picks',
			'benefits.refer_earn' => 'Refer\n& Earn',
			'benefits.commission' => 'Upto 40%\nCommission!',
			'benefits.total_earned' => 'Total Earned (USDT)',
			'benefits.friends_referred' => 'Friends Referred',
			'benefits.exclusive_offers' => 'Exclusive Offers',
			'benefits.limited_sale' => 'Limited Sale \n30% off',
			'benefits.lets_invite' => 'Let’s Invite',
			'benefits.referral_challenge' => 'Referral\nChallenge',
			'benefits.limited_offer' => 'Limited Offer',
			'benefits.use_p2p' => 'Use P2P',
			'benefits.get_free' => 'Get Free',
			'benefits.card' => 'Card',
			'benefits.p2p_desc' => 'Limited time offer to get the our\nBlonix Card for FREE!',
			'benefits.last_period' => 'Last Period: 25 - 12 - 2025',
			'apply_card.title' => 'Card Application Order',
			'apply_card.in_progress' => 'In Progress',
			'apply_card.in_progress_desc' => 'Your application is in process, you will receive an update soon',
			'apply_card.back_home' => 'Back Home',
			'apply_card.success' => 'Application Successful',
			'apply_card.success_desc' => 'Your application is successfully complete,\nyou can start using your BLONIX Card',
			'apply_card.view_card' => 'View Card',
			'apply_card.billing_address' => 'Billing Address',
			'apply_card.postal_address' => 'Postal Address',
			'apply_card.country_region' => 'Country or Region',
			'apply_card.search' => 'Search',
			'apply_card.start_typing' => 'Start typing to search',
			'apply_card.title_label' => 'Title',
			'apply_card.first_name' => 'First Name',
			'apply_card.last_name' => 'Last Name',
			'apply_card.city' => 'City (English)',
			'apply_card.province' => 'Province/State',
			'apply_card.email' => 'Email',
			'apply_card.required' => 'Required',
			'apply_card.invalid_email' => 'Invalid email',
			'apply_card.address_label' => 'Address (English)',
			'apply_card.postal_code' => 'Postal Code',
			'apply_card.phone_number' => 'Phone Number',
			'apply_card.continue_btn' => 'Continue',
			'apply_card.pay' => 'Pay',
			'apply_card.type' => 'Type',
			'apply_card.virtual_card' => 'Virtual Card',
			'apply_card.physical_card' => 'Physical Card',
			'apply_card.subtotal' => 'Subtotal',
			'apply_card.promo_code' => 'Promo Code',
			'apply_card.enter_promo' => 'Enter promo code',
			'apply_card.discount' => 'Discount',
			'apply_card.total' => 'Total',
			'apply_card.add_billing_err' => 'Please add billing address',
			'apply_card.add_postal_err' => 'Please add postal address',
			'apply_card.add_billing_address' => 'Please add billing address',
			'apply_card.add_postal_address' => 'Please add postal address',
			'apply_card.auth_token_missing' => 'Authentication token missing',
			'apply_card.user_email_missing' => 'User email missing. Please update profile or enter in billing address.',
			'apply_card.something_went_wrong' => 'Something went wrong',
			'apply_card.success_msg' => 'Card application submitted successfully',
			'create_passkey.title' => 'Create Passkey',
			'create_passkey.no_password_title' => 'No password or verification code required',
			'create_passkey.no_password_subtitle' => 'Access your account with just your facial recognition or fingerprint.',
			'create_passkey.more_secure_title' => 'More secure than password',
			'create_passkey.more_secure_subtitle' => 'Ensure assets security based on your device',
			'create_passkey.cross_device_title' => 'Cross-device usage',
			'create_passkey.cross_device_subtitle' => 'Use the same passkey across your synced devices.',
			'create_passkey.add_new_passkey' => 'Add New Passkey',
			'cards.title' => 'Cards',
			'cards.virtual_card' => 'Virtual Card',
			'cards.physical_card' => 'Physical Card',
			'cards.card_balance' => 'CARD BALANCE',
			'cards.no_transactions' => 'No transactions yet',
			'cards.load_more' => 'Load More',
			'cards.transaction_history' => 'Transaction History',
			'cards.yearly' => 'Yearly',
			'cards.actions.top_up' => 'Top-up',
			'cards.actions.view' => 'View',
			'cards.actions.settings' => 'Settings',
			'cards.actions.new_card' => 'New Card',
			'cards.top_up.title' => 'Top-Up',
			'cards.top_up.amount_label' => 'Top-Up Amount',
			'cards.top_up.min_amount' => 'Min. 10 USD',
			'cards.top_up.fees' => 'Fees',
			'cards.top_up.received_amount' => 'Received Amount',
			'cards.top_up.confirm' => 'Confirm',
			'cards.top_up.max' => 'Max',
			'cards.top_up.success' => 'Deposit Successful',
			'cards.top_up.error_generic' => 'Something went wrong',
			'cards.details.title' => 'Card Details',
			'cards.details.security_info_title' => 'Security Information',
			'cards.details.security_info_desc' => 'These details are retrieved securely and are only visible until you leave this screen.',
			'cards.details.copy_number' => 'Card Number',
			'cards.details.copy_expiry' => 'Expiry Date',
			'cards.details.copy_cvv' => 'CVV Code',
			'cards.details.copied_success' => ({required Object label}) => '${label} copied to clipboard',
			'cards.days.monday' => 'Monday',
			'cards.days.tuesday' => 'Tuesday',
			'cards.days.wednesday' => 'Wednesday',
			'cards.days.thursday' => 'Thursday',
			'cards.days.friday' => 'Friday',
			'cards.days.saturday' => 'Saturday',
			'cards.days.sunday' => 'Sunday',
			_ => null,
		} ?? switch (path) {
			'cards.months.jan' => 'Jan',
			'cards.months.feb' => 'Feb',
			'cards.months.mar' => 'Mar',
			'cards.months.apr' => 'Apr',
			'cards.months.may' => 'May',
			'cards.months.jun' => 'Jun',
			'cards.months.jul' => 'Jul',
			'cards.months.aug' => 'Aug',
			'cards.months.sep' => 'Sep',
			'cards.months.oct' => 'Oct',
			'cards.months.nov' => 'Nov',
			'cards.months.dec' => 'Dec',
			'cards.transaction_status.authorization' => 'Authorization',
			'cards.transaction_status.completed' => 'Completed',
			'cards.transaction_status.refunded' => 'Refunded',
			'cards.transaction_status.failed' => 'Failed',
			'cards.card_pin.title' => 'Card Pin',
			'cards.card_pin.error_loading' => 'Error loading PIN',
			'cards.card_pin.attention' => 'Attention',
			'cards.card_pin.pin_required' => 'PIN is required for ATM withdrawals or offline transactions.',
			'cards.card_pin.do_not_share' => 'To protect your card security, do not share you PIN with others.',
			'cards.card_pin.change_limit' => 'The PIN Code can on be changes once every 6 months.',
			'cards.card_pin.change_pin' => 'Change PIN',
			'cards.transaction_detail.title' => 'Transaction Details',
			'cards.transaction_detail.no_details' => 'No transaction details available',
			'cards.transaction_detail.retry' => 'Retry',
			'cards.transaction_detail.session_expired' => 'Session expired',
			'cards.transaction_detail.payment_account' => 'Payment Account',
			'cards.transaction_detail.payment_method' => 'Payment Method',
			'cards.transaction_detail.credit_account' => 'Credit Account',
			'cards.transaction_detail.transaction_events' => 'Transaction Events',
			'cards.transaction_detail.date' => 'Date',
			'cards.transaction_detail.card_number' => 'Card Number',
			'cards.transaction_detail.mcc' => 'MCC',
			'cards.transaction_detail.eating_place' => 'Eating Place',
			'cards.transaction_detail.type' => 'Type',
			'cards.transaction_detail.channel' => 'Channel',
			'cards.transaction_detail.merchant_country' => 'Merchant Country',
			'cards.transaction_detail.transaction_id' => 'Transaction ID',
			'cards.transaction_detail.principal' => 'Principal',
			'cards.transaction_detail.reversal' => 'Reversal',
			'cards.transaction_detail.refund' => 'Refund',
			'cards.card_actions.apply_physical' => 'Apply for Physical Card',
			'cards.card_actions.apply_physical_subtitle' => 'Mark your physical card online\nSupport ATM Withdrawals and POS\ntransactions',
			'cards.card_actions.apply_virtual' => 'Apply for Virtual Card',
			'cards.card_actions.apply_virtual_subtitle' => 'Apply for virtual card online',
			'cards.card_actions.bind_physical' => 'Bind Physical Card',
			'cards.card_actions.bind_physical_subtitle' => 'Activate a card obtained from an\noffline agent',
			'common.retry' => 'Retry',
			'common.unknown' => 'Unknown',
			'common.copied_to_clipboard' => 'Copied to clipboard',
			'common.error' => 'Error',
			'common.ok' => 'OK',
			'common.gallery' => 'Gallery',
			'common.camera' => 'Camera',
			'common.share' => 'Share',
			'common.save' => 'Save',
			'common.more' => 'More',
			'common.failed_to_pick_image' => 'Failed to pick image',
			'common.email_not_found' => 'Email not found',
			'common.email_session_lost' => 'Email session lost',
			'common.please_enter_email' => 'Please enter your email',
			'common.error_prefix' => 'Error',
			'common.image_saved_to_gallery' => 'Image saved to gallery',
			'common.failed_to_save_image' => 'Failed to save image',
			'common.passwords_do_not_match' => 'Passwords do not match',
			'common.session_expired' => 'Session expired',
			'common.nickname_cannot_be_empty' => 'Nickname cannot be empty',
			'common.approved' => 'Approved',
			'common.new_password_length' => 'New password must be at least 6 characters',
			'deposit.deposit_usd' => 'Deposit USD',
			'deposit.select_method' => 'Select a Method',
			'deposit.deposited_note' => 'Deposited USD is not available for withdrawal',
			'deposit.on_chain_deposit' => 'On Chain Deposit',
			'deposit.binance_pay' => 'Binance Pay',
			'deposit.network' => 'Network',
			'deposit.share' => 'Share',
			'deposit.select_network' => 'Select Network',
			'deposit.fee' => 'Fee',
			'deposit.est_arrival' => 'Est. arrival',
			'deposit.address' => 'Address',
			'deposit.address_copied' => 'Address copied to clipboard',
			'deposit.minimum_deposit' => 'Minimum Deposit',
			'deposit.contract_address' => 'Contract Address',
			'deposit.send_only_network' => 'Send only {network} assets to this address. Sending other assets may result in permanent loss.',
			'send.scan_qr_code' => 'Scan QR Code',
			'send.scan_qr_to_transfer' => 'Scan the QR code to transfer',
			'send.receive' => 'Receive',
			'send.gallery' => 'Gallery',
			'send.select_country' => 'Select Country',
			'send.bank_account' => 'Bank Account',
			'send.country_region' => 'Country/Region',
			'send.next' => 'Next',
			'send.set_amount' => 'Set Amount',
			'send.continue_action' => 'Continue',
			'send.share_qr_code' => 'Share QR Code',
			'send.scan_to_pay' => 'Scan with the Blonix app to pay',
			'send.receive_crypto_wallet' => 'Receive crypto from Blonix users in your wallet',
			'send.receive_crypto_pay' => 'Receive crypto from Blonix app to pay',
			'send.edit_amount' => 'Edit Amount',
			'send.add_recipient' => 'Add Recipient',
			'send.recipient_name' => 'Recipient Name',
			'send.enter_name' => 'Enter Name',
			'send.bank_name' => 'Bank Name',
			'send.enter_bank_name' => 'Enter Bank Name',
			'send.swift_code' => 'SWIFT Code',
			'send.enter_swift_code' => 'Enter SWIFT Code',
			'send.account_number' => 'Account Number',
			'send.enter_account_number' => 'Enter Account Number',
			'send.qr_default_title' => 'BLONIX',
			'send.qr_default_subtitle' => 'Scan with the BLONIX App to pay',
			'send.payment_qr_code_subject' => 'BLONIX Payment QR Code',
			'send.pay_me_via_blonix' => 'Pay me {amount} {tokenSymbol} via BLONIX',
			'send.share_labels.save' => 'Save',
			'send.share_labels.x' => 'X',
			'send.share_labels.telegram' => 'Telegram',
			'send.share_labels.whatsapp' => 'Whatsapp',
			'send.share_labels.more' => 'More',
			'referral.invite_friends' => 'Invite Friends',
			'referral.invite_now' => 'Invite Now',
			'referral.how_to_refer' => 'How to Refer',
			'referral.refer_earn_up_to' => 'Refer & Earn Up \nto ',
			'referral.commission_label' => 'Commission',
			'referral.share_referral_link' => 'Share your referral link and start earning USDT rewards',
			'referral.claim' => 'Claim',
			'referral.ready_to_claim' => 'Ready To Claim',
			'referral.referral_code' => 'Referral Code',
			'referral.referral_link' => 'Referral Link',
			'referral.referral_rules' => 'Referral Rules',
			'referral.rules.how_to_refer_title' => 'How to refer successfully',
			'referral.rules.how_to_refer_content' => 'Your friends need to use your unique referral link or enter your referral ID during registration to establish a successful referral. Once the referral is done, it can\'t be changed. A referral relationship can\'t be established after users are already registered.',
			'referral.rules.how_to_earn_title' => 'How to earn commission',
			'referral.rules.how_to_earn_content' => 'Refer a friend, and you\'ll immediately receive commission when they activate their card. You\'ll also earn ongoing commissions on their transactions, settled after 30 days.\n\nAdditionally, we offer a Tier 2 referral program. You\'ll get more of the commission your friend earns when they refer others without affecting their earnings.',
			'referral.rules.how_to_earn_more_title' => 'How to earn more commissions',
			'referral.rules.how_to_earn_more_content' => 'Increase your rewards level to earn more commission.\n\nInvite friends to activate their cards and check your level anytime on the Referral page.',
			'referral.rules.related_statement_title' => 'Related statement',
			'referral.rules.related_statement_content' => 'We may change the terms and conditions of the referral program at any time, please be sure to check it regularly. If you continue to refer friends after we have made changes to the terms and conditions will mean that you have accepted the new terms.',
			'success_screen.payment_to' => 'Payment to',
			'success_screen.amount' => 'Amount',
			'success_screen.transition_info' => 'Transition Information',
			'success_screen.view_details' => 'View your transition details',
			'success_screen.back_home' => 'Back Home',
			_ => null,
		};
	}
}
