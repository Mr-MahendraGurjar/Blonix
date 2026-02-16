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
class TranslationsFr with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsFr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.fr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fr>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsFr _root = this; // ignore: unused_field

	@override 
	TranslationsFr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFr(meta: meta ?? this.$meta);

	// Translations
	@override late final _TranslationsWelcomeFr welcome = _TranslationsWelcomeFr._(_root);
	@override late final _TranslationsOnboardingFr onboarding = _TranslationsOnboardingFr._(_root);
	@override late final _TranslationsButtonsFr buttons = _TranslationsButtonsFr._(_root);
	@override late final _TranslationsAuthFr auth = _TranslationsAuthFr._(_root);
	@override late final _TranslationsDashboardFr dashboard = _TranslationsDashboardFr._(_root);
	@override late final _TranslationsEarnFr earn = _TranslationsEarnFr._(_root);
	@override late final _TranslationsProfileFr profile = _TranslationsProfileFr._(_root);
	@override late final _TranslationsVerificationFr verification = _TranslationsVerificationFr._(_root);
	@override late final _TranslationsCardDetailFr card_detail = _TranslationsCardDetailFr._(_root);
	@override late final _TranslationsCardSettingsFr card_settings = _TranslationsCardSettingsFr._(_root);
	@override late final _TranslationsLimitsFr limits = _TranslationsLimitsFr._(_root);
	@override late final _TranslationsCloseCardFr close_card = _TranslationsCloseCardFr._(_root);
	@override late final _TranslationsChangeCardNameFr change_card_name = _TranslationsChangeCardNameFr._(_root);
	@override late final _TranslationsBindCardFr bind_card = _TranslationsBindCardFr._(_root);
	@override late final _TranslationsSecurityFr security = _TranslationsSecurityFr._(_root);
	@override late final _TranslationsCreatePasskeyFr create_passkey = _TranslationsCreatePasskeyFr._(_root);
	@override late final _TranslationsCardsFr cards = _TranslationsCardsFr._(_root);
	@override late final _TranslationsBottomNavFr bottom_nav = _TranslationsBottomNavFr._(_root);
	@override late final _TranslationsHubFr hub = _TranslationsHubFr._(_root);
	@override late final _TranslationsSuccessScreenFr success_screen = _TranslationsSuccessScreenFr._(_root);
	@override late final _TranslationsBenefitsFr benefits = _TranslationsBenefitsFr._(_root);
	@override late final _TranslationsApplyCardFr apply_card = _TranslationsApplyCardFr._(_root);
	@override late final _TranslationsCommonFr common = _TranslationsCommonFr._(_root);
	@override late final _TranslationsDepositFr deposit = _TranslationsDepositFr._(_root);
	@override late final _TranslationsSendFr send = _TranslationsSendFr._(_root);
	@override late final _TranslationsReferralFr referral = _TranslationsReferralFr._(_root);
}

// Path: welcome
class _TranslationsWelcomeFr implements TranslationsWelcomeEn {
	_TranslationsWelcomeFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bienvenue sur Blonix';
}

// Path: onboarding
class _TranslationsOnboardingFr implements TranslationsOnboardingEn {
	_TranslationsOnboardingFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsOnboardingPage1Fr page1 = _TranslationsOnboardingPage1Fr._(_root);
	@override late final _TranslationsOnboardingPage2Fr page2 = _TranslationsOnboardingPage2Fr._(_root);
	@override late final _TranslationsOnboardingPage3Fr page3 = _TranslationsOnboardingPage3Fr._(_root);
}

// Path: buttons
class _TranslationsButtonsFr implements TranslationsButtonsEn {
	_TranslationsButtonsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get get_started => 'Commencer';
	@override String get login => 'Connexion';
	@override String get continue_action => 'Continuer';
	@override String get sign_up => 'S\'inscrire';
	@override String get register => 'S\'enregistrer';
	@override String get send => 'Envoyer';
	@override String get deposit => 'Dépôt';
	@override String get scan => 'Scanner';
	@override String get earn => 'Gagner';
	@override String get more => 'Plus';
	@override String get apply_now => 'Postuler Maintenant';
	@override String get go_referral => 'Aller au Parrainage';
	@override String get cancel => 'Annuler';
	@override String get logout => 'Déconnexion';
	@override String get withdraw => 'Retirer';
}

// Path: auth
class _TranslationsAuthFr implements TranslationsAuthEn {
	_TranslationsAuthFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsAuthSignInFr sign_in = _TranslationsAuthSignInFr._(_root);
	@override late final _TranslationsAuthSignUpFr sign_up = _TranslationsAuthSignUpFr._(_root);
	@override late final _TranslationsAuthLogoutDialogFr logout_dialog = _TranslationsAuthLogoutDialogFr._(_root);
	@override late final _TranslationsAuthBiometricFr biometric = _TranslationsAuthBiometricFr._(_root);
	@override late final _TranslationsAuthForgotPasswordFr forgot_password = _TranslationsAuthForgotPasswordFr._(_root);
	@override late final _TranslationsAuthOtpFr otp = _TranslationsAuthOtpFr._(_root);
	@override late final _TranslationsAuthResetPasswordFr reset_password = _TranslationsAuthResetPasswordFr._(_root);
	@override late final _TranslationsAuthMpinFr mpin = _TranslationsAuthMpinFr._(_root);
	@override late final _TranslationsAuthEnterMpinFr enter_mpin = _TranslationsAuthEnterMpinFr._(_root);
	@override late final _TranslationsAuthForgotMpinFr forgot_mpin = _TranslationsAuthForgotMpinFr._(_root);
	@override late final _TranslationsAuthPhoneLoginFr phone_login = _TranslationsAuthPhoneLoginFr._(_root);
}

// Path: dashboard
class _TranslationsDashboardFr implements TranslationsDashboardEn {
	_TranslationsDashboardFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mon Tableau de Bord';
	@override String get total_balance => 'SOLDE TOTAL';
	@override String get transaction_history => 'Historique des Transactions';
	@override String get monthly => 'Mensuel';
	@override late final _TranslationsDashboardApplyCardFr apply_card = _TranslationsDashboardApplyCardFr._(_root);
	@override late final _TranslationsDashboardPhysicalCardFr physical_card = _TranslationsDashboardPhysicalCardFr._(_root);
	@override late final _TranslationsDashboardTeamUpFr team_up = _TranslationsDashboardTeamUpFr._(_root);
	@override late final _TranslationsDashboardDepositFr deposit = _TranslationsDashboardDepositFr._(_root);
	@override late final _TranslationsDashboardSendFr send = _TranslationsDashboardSendFr._(_root);
}

// Path: earn
class _TranslationsEarnFr implements TranslationsEarnEn {
	_TranslationsEarnFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsEarnWithdrawFr withdraw = _TranslationsEarnWithdrawFr._(_root);
}

// Path: profile
class _TranslationsProfileFr implements TranslationsProfileEn {
	_TranslationsProfileFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Profil';
	@override String get loading => 'Chargement...';
	@override late final _TranslationsProfileReferralFr referral = _TranslationsProfileReferralFr._(_root);
	@override late final _TranslationsProfileSecurityFr security = _TranslationsProfileSecurityFr._(_root);
	@override late final _TranslationsProfilePaymentFr payment = _TranslationsProfilePaymentFr._(_root);
	@override late final _TranslationsProfileGeneralFr general = _TranslationsProfileGeneralFr._(_root);
	@override late final _TranslationsProfileActionFr action = _TranslationsProfileActionFr._(_root);
	@override String get change_email => 'Changer l\'Email';
	@override String get new_email_address => 'Nouvelle Adresse Email';
	@override String get enter_new_email => 'Entrez un nouvel email';
	@override String get otp_code => 'Code OTP';
	@override String get send_otp => 'Envoyer OTP';
	@override String get verify_update => 'Vérifier et Mettre à jour';
	@override String get uid => 'UID';
	@override String get set_nickname => 'Définir un Surnom';
	@override String get enter_nickname => 'Entrez un surnom';
	@override String get identity_verification => 'Vérification d\'Identité';
	@override String get account_verification => 'Vérification du Compte';
	@override String get save => 'Enregistrer';
	@override String get delete_account => 'Supprimer le Compte';
	@override String get profile => 'Profil';
	@override String get no_nickname => 'Aucun Surnom';
	@override String get uid_label => 'UID :';
	@override String get uid_copied => 'UID copié dans le presse-papiers';
}

// Path: verification
class _TranslationsVerificationFr implements TranslationsVerificationEn {
	_TranslationsVerificationFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vérification du compte';
	@override late final _TranslationsVerificationIntroFr intro = _TranslationsVerificationIntroFr._(_root);
	@override late final _TranslationsVerificationFormFr form = _TranslationsVerificationFormFr._(_root);
	@override late final _TranslationsVerificationScanFr scan = _TranslationsVerificationScanFr._(_root);
	@override late final _TranslationsVerificationStepsFr steps = _TranslationsVerificationStepsFr._(_root);
}

// Path: card_detail
class _TranslationsCardDetailFr implements TranslationsCardDetailEn {
	_TranslationsCardDetailFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get expiry_date => 'Date d\'expiration';
	@override String get card_holder => 'Titulaire de la carte';
	@override String get cvv_code => 'Code CVV';
	@override String get virtual_card => 'Carte virtuelle';
	@override String get physical_card => 'Carte physique';
}

// Path: card_settings
class _TranslationsCardSettingsFr implements TranslationsCardSettingsEn {
	_TranslationsCardSettingsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Paramètres';
	@override String get virtual_card => 'Carte virtuelle';
	@override String get physical_card => 'Carte physique';
	@override String get card_number_cvv => 'Numéro de carte et CVV';
	@override String get pin_atm => 'PIN / Mot de passe de retrait DAB';
	@override String get freeze_card => 'Geler la carte';
	@override String get limit => 'Limite';
	@override String get change_card_name => 'Changer le nom de la carte';
	@override String get close_card => 'Fermer la carte';
}

// Path: limits
class _TranslationsLimitsFr implements TranslationsLimitsEn {
	_TranslationsLimitsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Limites';
	@override String get non_atm => 'Transactions hors DAB';
	@override String get per_transaction => 'Limite par transaction';
	@override String get daily => 'Limite quotidienne';
	@override String get monthly => 'Limite mensuelle';
	@override String get yearly_limit => 'Limite Annuelle';
	@override String get failed_to_load => 'Échec du chargement des limites';
}

// Path: close_card
class _TranslationsCloseCardFr implements TranslationsCloseCardEn {
	_TranslationsCloseCardFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Fermer votre carte';
	@override String get attention => 'Attention :';
	@override String get point_1 => '1. L\'opération de fermeture de la carte est irréversible';
	@override String get point_2 => '2. Des frais de traitement de 2 USD seront facturés pour la fermeture de la carte';
	@override String get point_3 => '3. Veuillez noter qu\'avant de fermer la carte, le solde de la carte doit être maintenu à 2 USD pour payer les frais, sinon la fermeture de la carte échouera';
	@override String get confirm => 'Confirmer';
	@override String get closed_successfully => 'Carte fermée avec succès';
}

// Path: change_card_name
class _TranslationsChangeCardNameFr implements TranslationsChangeCardNameEn {
	_TranslationsChangeCardNameFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Changer le nom de la carte';
	@override String get description => 'Vous pouvez modifier le nom de cette carte, veuillez entrer ci-dessous';
	@override String get label => 'Nom de la carte';
	@override String get confirm => 'Confirmer';
	@override String get cancel => 'Annuler';
}

// Path: bind_card
class _TranslationsBindCardFr implements TranslationsBindCardEn {
	_TranslationsBindCardFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Lier votre carte';
	@override String get activation_code => 'Code d\'activation';
	@override String get activation_code_hint => 'Veuillez entrer';
	@override String get last_four_digits => 'Quatre derniers chiffres de la carte';
	@override String get last_four_digits_hint => 'Veuillez entrer';
	@override String get attention => 'Attention';
	@override late final _TranslationsBindCardPointsFr points = _TranslationsBindCardPointsFr._(_root);
	@override String get next => 'Suivant';
	@override String get confirm_title => 'Confirmer la Liaison de la Carte';
	@override String get card_details => 'Détails de la Carte';
	@override String get card_number => 'Numéro de Carte';
	@override String get contact_info => 'Informations de Contact';
	@override String get verify_info => 'Veuillez vérifier que toutes les informations sont correctes. Après avoir lié la carte avec succès, vos informations seront liées à cette carte.';
	@override String get bind_btn => 'Lier la Carte';
	@override String get bound_success => 'Carte liée et activée avec succès !';
	@override String get failed_card_id => 'Échec de la récupération de l\'ID de la carte';
	@override String get dont_go_back => 'Veuillez ne pas revenir en arrière jusqu\'à ce que le processus de votre carte soit terminé';
	@override String get exact_4_digits => 'Doit contenir exactement 4 chiffres';
	@override String get billing_req => 'L\'adresse de facturation est requise';
}

// Path: security
class _TranslationsSecurityFr implements TranslationsSecurityEn {
	_TranslationsSecurityFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sécurité';
	@override late final _TranslationsSecuritySecurityLevelFr security_level = _TranslationsSecuritySecurityLevelFr._(_root);
	@override late final _TranslationsSecurityAuthenticationMethodsFr authentication_methods = _TranslationsSecurityAuthenticationMethodsFr._(_root);
	@override late final _TranslationsSecurityPhoneAuthenticationFr phone_authentication = _TranslationsSecurityPhoneAuthenticationFr._(_root);
	@override late final _TranslationsSecurityAdvancedSecurityFr advanced_security = _TranslationsSecurityAdvancedSecurityFr._(_root);
	@override late final _TranslationsSecurityAccountManagementFr account_management = _TranslationsSecurityAccountManagementFr._(_root);
}

// Path: create_passkey
class _TranslationsCreatePasskeyFr implements TranslationsCreatePasskeyEn {
	_TranslationsCreatePasskeyFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Créer une clé d\'accès';
	@override String get no_password_title => 'Aucun mot de passe ou code de vérification requis';
	@override String get no_password_subtitle => 'Accédez à votre compte avec votre reconnaissance faciale ou votre empreinte digitale.';
	@override String get more_secure_title => 'Plus sécurisé qu\'un mot de passe';
	@override String get more_secure_subtitle => 'Assurez la sécurité des actifs en fonction de votre appareil';
	@override String get cross_device_title => 'Utilisation multi-appareils';
	@override String get cross_device_subtitle => 'Utilisez la même clé d\'accès sur vos appareils synchronisés.';
	@override String get add_new_passkey => 'Ajouter une nouvelle clé d\'accès';
}

// Path: cards
class _TranslationsCardsFr implements TranslationsCardsEn {
	_TranslationsCardsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cartes';
	@override String get virtual_card => 'Carte Virtuelle';
	@override String get physical_card => 'Carte Physique';
	@override String get card_balance => 'SOLDE DE LA CARTE';
	@override String get no_transactions => 'Aucune transaction pour le moment';
	@override String get load_more => 'Charger Plus';
	@override String get transaction_history => 'Historique des Transactions';
	@override String get yearly => 'Annuel';
	@override late final _TranslationsCardsActionsFr actions = _TranslationsCardsActionsFr._(_root);
	@override late final _TranslationsCardsTopUpFr top_up = _TranslationsCardsTopUpFr._(_root);
	@override late final _TranslationsCardsDetailsFr details = _TranslationsCardsDetailsFr._(_root);
	@override late final _TranslationsCardsDaysFr days = _TranslationsCardsDaysFr._(_root);
	@override late final _TranslationsCardsMonthsFr months = _TranslationsCardsMonthsFr._(_root);
	@override late final _TranslationsCardsTransactionStatusFr transaction_status = _TranslationsCardsTransactionStatusFr._(_root);
	@override late final _TranslationsCardsCardPinFr card_pin = _TranslationsCardsCardPinFr._(_root);
	@override late final _TranslationsCardsTransactionDetailFr transaction_detail = _TranslationsCardsTransactionDetailFr._(_root);
	@override late final _TranslationsCardsCardActionsFr card_actions = _TranslationsCardsCardActionsFr._(_root);
}

// Path: bottom_nav
class _TranslationsBottomNavFr implements TranslationsBottomNavEn {
	_TranslationsBottomNavFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get home => 'Accueil';
	@override String get card => 'Carte';
	@override String get benefits => 'Avantages';
	@override String get hub => 'Centre';
}

// Path: hub
class _TranslationsHubFr implements TranslationsHubEn {
	_TranslationsHubFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsHubCategoriesFr categories = _TranslationsHubCategoriesFr._(_root);
	@override late final _TranslationsHubItemsFr items = _TranslationsHubItemsFr._(_root);
	@override String get coming_soon => 'Bientôt disponible';
	@override String get got_it => 'Compris';
	@override String get working_hard => 'Nous travaillons dur pour vous apporter cette fonctionnalité bientôt. Restez à l\'écoute pour les mises à jour !';
}

// Path: success_screen
class _TranslationsSuccessScreenFr implements TranslationsSuccessScreenEn {
	_TranslationsSuccessScreenFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get payment_to => 'Paiement à';
	@override String get amount => 'Montant';
	@override String get transition_info => 'Informations de Transaction';
	@override String get view_details => 'Voir les détails de votre transaction';
	@override String get back_home => 'Retour à l\'Accueil';
}

// Path: benefits
class _TranslationsBenefitsFr implements TranslationsBenefitsEn {
	_TranslationsBenefitsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Avantages';
	@override String get send_amount => 'Montant à Envoyer';
	@override String get share_qr => 'Partager le Code QR';
	@override String get hot_picks => 'Sélections Populaires';
	@override String get refer_earn => 'Parrainer\n& Gagner';
	@override String get commission => 'Jusqu\'à 40%\nCommission!';
	@override String get total_earned => 'Total Gagné (USDT)';
	@override String get friends_referred => 'Amis Parrainés';
	@override String get exclusive_offers => 'Offres Exclusives';
	@override String get limited_sale => 'Vente Limitée\n30% de réduction';
	@override String get lets_invite => 'Inviter';
	@override String get referral_challenge => 'Défi de\nParrainage';
	@override String get limited_offer => 'Offre Limitée';
	@override String get use_p2p => 'Utiliser P2P';
	@override String get get_free => 'Obtenir Gratuitement';
	@override String get card => 'Carte';
	@override String get p2p_desc => 'Offre à durée limitée pour obtenir\nnotre Carte Blonix GRATUITEMENT!';
	@override String get last_period => 'Dernière Période: 25 - 12 - 2025';
}

// Path: apply_card
class _TranslationsApplyCardFr implements TranslationsApplyCardEn {
	_TranslationsApplyCardFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Commande de Demande de Carte';
	@override String get in_progress => 'En Cours';
	@override String get in_progress_desc => 'Votre demande est en cours de traitement, vous recevrez une mise à jour bientôt';
	@override String get back_home => 'Retour à l\'Accueil';
	@override String get success => 'Demande Réussie';
	@override String get success_desc => 'Votre demande est complétée avec succès,\nvous pouvez commencer à utiliser votre Carte BLONIX';
	@override String get view_card => 'Voir la Carte';
	@override String get billing_address => 'Adresse de Facturation';
	@override String get postal_address => 'Adresse Postale';
	@override String get country_region => 'Pays ou Région';
	@override String get search => 'Rechercher';
	@override String get start_typing => 'Commencez à taper pour rechercher';
	@override String get title_label => 'Titre';
	@override String get first_name => 'Prénom';
	@override String get last_name => 'Nom de Famille';
	@override String get city => 'Ville (Anglais)';
	@override String get province => 'Province/État';
	@override String get email => 'Email';
	@override String get required => 'Requis';
	@override String get invalid_email => 'Email invalide';
	@override String get address_label => 'Adresse (Anglais)';
	@override String get postal_code => 'Code Postal';
	@override String get phone_number => 'Numéro de Téléphone';
	@override String get continue_btn => 'Continuer';
	@override String get pay => 'Payer';
	@override String get type => 'Type';
	@override String get virtual_card => 'Carte Virtuelle';
	@override String get physical_card => 'Carte Physique';
	@override String get subtotal => 'Sous-total';
	@override String get promo_code => 'Code Promo';
	@override String get enter_promo => 'Entrer le code promo';
	@override String get discount => 'Réduction';
	@override String get total => 'Total';
	@override String get add_billing_err => 'Veuillez ajouter une adresse de facturation';
	@override String get add_postal_err => 'Veuillez ajouter une adresse postale';
	@override String get success_msg => 'Demande de carte soumise avec succès';
	@override String get add_billing_address => 'Veuillez ajouter une adresse de facturation';
	@override String get add_postal_address => 'Veuillez ajouter une adresse postale';
	@override String get auth_token_missing => 'Token d\'authentification manquant';
	@override String get user_email_missing => 'Email utilisateur manquant. Veuillez mettre à jour le profil ou l\'entrer dans l\'adresse de facturation.';
	@override String get something_went_wrong => 'Quelque chose s\'est mal passé';
}

// Path: common
class _TranslationsCommonFr implements TranslationsCommonEn {
	_TranslationsCommonFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get retry => 'Réessayer';
	@override String get unknown => 'Inconnu';
	@override String get copied_to_clipboard => 'Copié dans le presse-papiers';
	@override String get error => 'Erreur';
	@override String get ok => 'OK';
	@override String get gallery => 'Galerie';
	@override String get camera => 'Caméra';
	@override String get share => 'Partager';
	@override String get save => 'Enregistrer';
	@override String get more => 'Plus';
	@override String get failed_to_pick_image => 'Échec de la sélection de l\'image';
	@override String get email_not_found => 'E-mail introuvable';
	@override String get email_session_lost => 'Session e-mail perdue';
	@override String get please_enter_email => 'Veuillez entrer votre e-mail';
	@override String get error_prefix => 'Erreur';
	@override String get image_saved_to_gallery => 'Image enregistrée dans la galerie';
	@override String get failed_to_save_image => 'Échec de l\'enregistrement de l\'image';
	@override String get passwords_do_not_match => 'Les mots de passe ne correspondent pas';
	@override String get session_expired => 'Session expirée';
	@override String get nickname_cannot_be_empty => 'Le surnom ne peut pas être vide';
	@override String get approved => 'Approuvé';
	@override String get new_password_length => 'Le nouveau mot de passe doit contenir au moins 6 caractères';
}

// Path: deposit
class _TranslationsDepositFr implements TranslationsDepositEn {
	_TranslationsDepositFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get deposit_usd => 'Déposer USD';
	@override String get select_method => 'Sélectionner une Méthode';
	@override String get deposited_note => 'Les USD déposés ne sont pas disponibles pour retrait';
	@override String get on_chain_deposit => 'Dépôt sur Chaîne';
	@override String get binance_pay => 'Binance Pay';
	@override String get network => 'Réseau';
	@override String get share => 'Partager';
	@override String get select_network => 'Sélectionner le Réseau';
	@override String get fee => 'Frais';
	@override String get est_arrival => 'Arrivée estimée';
	@override String get address => 'Adresse';
	@override String get address_copied => 'Adresse copiée dans le presse-papiers';
	@override String get minimum_deposit => 'Dépôt Minimum';
	@override String get contract_address => 'Adresse du Contrat';
	@override String get send_only_network => 'Envoyez uniquement les actifs {network} à cette adresse. Envoyer d\'autres actifs peut entraîner une perte permanente.';
}

// Path: send
class _TranslationsSendFr implements TranslationsSendEn {
	_TranslationsSendFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get scan_qr_code => 'Scanner le Code QR';
	@override String get scan_qr_to_transfer => 'Scannez le code QR pour transférer';
	@override String get receive => 'Recevoir';
	@override String get gallery => 'Galerie';
	@override String get select_country => 'Sélectionner le Pays';
	@override String get bank_account => 'Compte Bancaire';
	@override String get country_region => 'Pays/Région';
	@override String get next => 'Suivant';
	@override String get set_amount => 'Définir le Montant';
	@override String get continue_action => 'Continuer';
	@override String get share_qr_code => 'Partager le Code QR';
	@override String get scan_to_pay => 'Scannez avec l\'application Blonix pour payer';
	@override String get receive_crypto_wallet => 'Recevez des cryptos des utilisateurs Blonix dans votre portefeuille';
	@override String get receive_crypto_pay => 'Recevez des cryptos de l\'application Blonix pour payer';
	@override String get edit_amount => 'Modifier le Montant';
	@override String get add_recipient => 'Ajouter un Destinataire';
	@override String get recipient_name => 'Nom du Destinataire';
	@override String get enter_name => 'Entrez le Nom';
	@override String get bank_name => 'Nom de la Banque';
	@override String get enter_bank_name => 'Entrez le Nom de la Banque';
	@override String get swift_code => 'Code SWIFT';
	@override String get enter_swift_code => 'Entrez le Code SWIFT';
	@override String get account_number => 'Numéro de Compte';
	@override String get enter_account_number => 'Entrez le Numéro de Compte';
	@override late final _TranslationsSendShareLabelsFr share_labels = _TranslationsSendShareLabelsFr._(_root);
	@override String get qr_default_title => 'BLONIX';
	@override String get qr_default_subtitle => 'Enregistrer';
	@override String get payment_qr_code_subject => 'Code QR de paiement BLONIX';
	@override String get pay_me_via_blonix => 'Payez-moi {amount} {tokenSymbol} via BLONIX';
}

// Path: referral
class _TranslationsReferralFr implements TranslationsReferralEn {
	_TranslationsReferralFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get invite_friends => 'Inviter des Amis';
	@override String get invite_now => 'Inviter Maintenant';
	@override String get how_to_refer => 'Comment Parrainer';
	@override String get refer_earn_up_to => 'Parrainer et Gagner Jusqu\'à \n';
	@override String get commission_label => 'Commission';
	@override String get share_referral_link => 'Partagez votre lien de parrainage et commencez à gagner des récompenses USDT';
	@override String get claim => 'Réclamer';
	@override String get ready_to_claim => 'Prêt à Réclamer';
	@override String get referral_code => 'Code de Parrainage';
	@override String get referral_link => 'Lien de Parrainage';
	@override String get referral_rules => 'Règles de Parrainage';
	@override late final _TranslationsReferralRulesFr rules = _TranslationsReferralRulesFr._(_root);
}

// Path: onboarding.page1
class _TranslationsOnboardingPage1Fr implements TranslationsOnboardingPage1En {
	_TranslationsOnboardingPage1Fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Solution de paiement\ncrypto rapide et facile.';
	@override String get description => 'Méthodes de dépenses et gestion financière\nvia les banques numériques';
}

// Path: onboarding.page2
class _TranslationsOnboardingPage2Fr implements TranslationsOnboardingPage2En {
	_TranslationsOnboardingPage2Fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Transactions sécurisées\nà portée de main';
	@override String get description => 'Méthodes de dépenses et gestion financière\nvia les banques numériques';
}

// Path: onboarding.page3
class _TranslationsOnboardingPage3Fr implements TranslationsOnboardingPage3En {
	_TranslationsOnboardingPage3Fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gérez votre portefeuille\ncrypto facilement';
	@override String get description => 'Méthodes de dépenses et gestion financière\nvia les banques numériques';
}

// Path: auth.sign_in
class _TranslationsAuthSignInFr implements TranslationsAuthSignInEn {
	_TranslationsAuthSignInFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Connectez-vous à votre compte';
	@override String get subtitle => 'Entrez votre email et mot de passe pour vous connecter';
	@override String get email_hint => 'mailali@gmail.com';
	@override String get email_label => 'Email';
	@override String get password_hint => '***********';
	@override String get password_label => 'Mot de passe';
	@override String get forgot_password => 'Mot de passe oublié ?';
	@override String get no_account => 'Pas de compte ?  ';
	@override String get or_login_with => 'Ou connectez-vous avec';
	@override String get google_title => 'Google';
	@override String get phone_title => 'Numéro de téléphone';
	@override late final _TranslationsAuthSignInValidatorsFr validators = _TranslationsAuthSignInValidatorsFr._(_root);
}

// Path: auth.sign_up
class _TranslationsAuthSignUpFr implements TranslationsAuthSignUpEn {
	_TranslationsAuthSignUpFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'S\'inscrire';
	@override String get subtitle => 'Créez un compte pour continuer !';
	@override String get repeat_password_hint => '***********';
	@override String get repeat_password_label => 'Répéter le mot de passe';
	@override String get already_account => 'Vous avez déjà un compte ? ';
	@override String get any_referral => 'Un Parrainage ? ';
	@override String get apply_code => 'Appliquer le Code';
	@override late final _TranslationsAuthSignUpReferalFr referal = _TranslationsAuthSignUpReferalFr._(_root);
	@override String get or_sign_up_with => 'Ou inscrivez-vous avec';
	@override late final _TranslationsAuthSignUpValidatorsFr validators = _TranslationsAuthSignUpValidatorsFr._(_root);
}

// Path: auth.logout_dialog
class _TranslationsAuthLogoutDialogFr implements TranslationsAuthLogoutDialogEn {
	_TranslationsAuthLogoutDialogFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Déconnexion';
	@override String get content => 'Êtes-vous sûr de vouloir vous déconnecter ?';
}

// Path: auth.biometric
class _TranslationsAuthBiometricFr implements TranslationsAuthBiometricEn {
	_TranslationsAuthBiometricFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Déverrouiller Blonix';
	@override String subtitle({required Object biometricType}) => 'Utilisez ${biometricType} pour accéder à votre compte';
	@override late final _TranslationsAuthBiometricTypesFr types = _TranslationsAuthBiometricTypesFr._(_root);
	@override String get error_auth => 'L\'authentification a échoué. Veuillez réessayer.';
	@override String get error_generic => 'Une erreur est survenue. Veuillez réessayer.';
	@override String get try_again => 'Réessayer';
}

// Path: auth.forgot_password
class _TranslationsAuthForgotPasswordFr implements TranslationsAuthForgotPasswordEn {
	_TranslationsAuthForgotPasswordFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mot de passe oublié';
	@override String get subtitle => 'Entrez votre email pour recevoir un OTP pour la réinitialisation';
	@override String get send_otp => 'Envoyer OTP';
}

// Path: auth.otp
class _TranslationsAuthOtpFr implements TranslationsAuthOtpEn {
	_TranslationsAuthOtpFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vérification';
	@override String get subtitle => 'Nous avons envoyé le code de vérification sur votre email';
	@override String get validator => 'Veuillez entrer un code valide à 6 chiffres';
	@override String get error_missing_password => 'Mot de passe manquant pour l\'inscription';
}

// Path: auth.reset_password
class _TranslationsAuthResetPasswordFr implements TranslationsAuthResetPasswordEn {
	_TranslationsAuthResetPasswordFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Réinitialiser le mot de passe';
	@override String get subtitle => 'Entrez un nouveau mot de passe et connectez-vous';
	@override String get new_password_label => 'Nouveau mot de passe';
	@override String get confirm_password_label => '*Confirmer le nouveau mot de passe';
	@override String get change_button => 'Changer le mot de passe';
	@override late final _TranslationsAuthResetPasswordValidatorsFr validators = _TranslationsAuthResetPasswordValidatorsFr._(_root);
}

// Path: auth.mpin
class _TranslationsAuthMpinFr implements TranslationsAuthMpinEn {
	_TranslationsAuthMpinFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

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
class _TranslationsAuthEnterMpinFr implements TranslationsAuthEnterMpinEn {
	_TranslationsAuthEnterMpinFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enter mPin';
	@override String get subtitle => 'Enter mPin to get into the app';
	@override String get enter_mpin_label => 'Enter mPin';
	@override String get forgot_mpin => 'Forgot mPin?';
	@override String get pin_required => 'Please enter your 4-digit PIN';
	@override String get invalid_pin => 'Invalid PIN. Please try again.';
}

// Path: auth.forgot_mpin
class _TranslationsAuthForgotMpinFr implements TranslationsAuthForgotMpinEn {
	_TranslationsAuthForgotMpinFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Forgot mPin';
	@override String get subtitle => 'Reset your security PIN using OTP verification';
	@override String get send_otp => 'Send OTP';
	@override String get send_otp_description => 'We\'ll send an OTP to your registered email to reset your PIN';
	@override String get reset_pin => 'Reset Pin';
}

// Path: auth.phone_login
class _TranslationsAuthPhoneLoginFr implements TranslationsAuthPhoneLoginEn {
	_TranslationsAuthPhoneLoginFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Log In via Phone Number';
	@override String get subtitle => 'Enter your phone number to log in to your account';
	@override String get phone_label => 'Phone Number';
	@override String get phone_hint => 'Enter phone number';
	@override String get send_otp => 'Send OTP';
	@override String get no_account => 'Don\'t have an account? ';
	@override String get otp_subtitle => 'We\'ve sent you the verification code on your phone';
	@override late final _TranslationsAuthPhoneLoginValidatorsFr validators = _TranslationsAuthPhoneLoginValidatorsFr._(_root);
}

// Path: dashboard.apply_card
class _TranslationsDashboardApplyCardFr implements TranslationsDashboardApplyCardEn {
	_TranslationsDashboardApplyCardFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get apply_for => 'Demander une';
	@override String get card_today => 'Carte Aujourd\'hui !';
	@override String get subtitle => 'Commencez votre voyage de dépenses crypto aujourd\'hui';
	@override String get title => 'Choisir une Carte';
	@override late final _TranslationsDashboardApplyCardVirtualCardFr virtual_card = _TranslationsDashboardApplyCardVirtualCardFr._(_root);
	@override late final _TranslationsDashboardApplyCardPhysicalCardFr physical_card = _TranslationsDashboardApplyCardPhysicalCardFr._(_root);
	@override String get apply_button => 'Demander Carte • ';
	@override String get price => '10 USD';
	@override late final _TranslationsDashboardApplyCardErrorsFr errors = _TranslationsDashboardApplyCardErrorsFr._(_root);
}

// Path: dashboard.physical_card
class _TranslationsDashboardPhysicalCardFr implements TranslationsDashboardPhysicalCardEn {
	_TranslationsDashboardPhysicalCardFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Obtenez votre carte physique maintenant !';
	@override String get subtitle => 'Nous avons plus de 20 cartes à choisir. Sélectionnez votre carte maintenant !';
}

// Path: dashboard.team_up
class _TranslationsDashboardTeamUpFr implements TranslationsDashboardTeamUpEn {
	_TranslationsDashboardTeamUpFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get deal => 'Offre d\'Équipe';
	@override String get title => 'Faites équipe pour\n30% de réduction';
	@override String get subtitle => 'Rejoignez vos amis et profitez de réductions ensemble';
}

// Path: dashboard.deposit
class _TranslationsDashboardDepositFr implements TranslationsDashboardDepositEn {
	_TranslationsDashboardDepositFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dépôt';
	@override String get amount_label => 'Montant du Dépôt';
	@override String get enter_amount => 'Entrer le Montant';
	@override String get min_max_limit => '0.01 USD - 50000 USD';
	@override String get button => 'Envoyer de l\'argent';
	@override String get get_code => 'Obtenir le Code';
	@override String get code_subtitle => 'Scannez le code QR pour déposer';
	@override String get copy_address => 'Copier l\'Adresse';
	@override String get save_image => 'Enregistrer l\'Image';
	@override String get deposit_code_title => 'Code de Dépôt';
	@override String get enter_code_label => 'Entrez le Code de Dépôt';
	@override String get code_hint => 'code';
	@override String get coming_soon => 'Bientôt Disponible';
	@override late final _TranslationsDashboardDepositSelectCurrencyFr select_currency = _TranslationsDashboardDepositSelectCurrencyFr._(_root);
}

// Path: dashboard.send
class _TranslationsDashboardSendFr implements TranslationsDashboardSendEn {
	_TranslationsDashboardSendFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Envoyer à un utilisateur Blonix';
	@override String get new_recipient => 'Nouveau Destinataire';
	@override String get recent_recipient => 'Destinataire Récent';
	@override String get no_data => 'Aucune Donnée';
	@override String get next => 'Suivant';
	@override String get receive => 'Recevoir';
	@override late final _TranslationsDashboardSendTransferAmountFr transfer_amount = _TranslationsDashboardSendTransferAmountFr._(_root);
	@override String get recipient => 'Destinataire';
	@override String get success_title => 'Envoyé avec succès';
	@override late final _TranslationsDashboardSendSendToBlonixUserFr send_to_blonix_user = _TranslationsDashboardSendSendToBlonixUserFr._(_root);
	@override late final _TranslationsDashboardSendPayoutFr payout = _TranslationsDashboardSendPayoutFr._(_root);
	@override String get add_recipient => 'Ajouter un Destinataire';
	@override String get recipient_name => 'Nom du Destinataire';
	@override String get enter_name => 'Entrez le Nom';
	@override String get bank_name => 'Nom de la Banque';
	@override String get enter_bank_name => 'Entrez le Nom de la Banque';
	@override String get swift_code => 'Code SWIFT';
	@override String get enter_swift_code => 'Entrez le Code SWIFT';
	@override String get account_number => 'Numéro de Compte';
	@override String get enter_account_number => 'Entrez le Numéro de Compte';
}

// Path: earn.withdraw
class _TranslationsEarnWithdrawFr implements TranslationsEarnWithdrawEn {
	_TranslationsEarnWithdrawFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Retirer';
	@override String get enter_amount => 'Entrer le Montant';
	@override String get select_network => 'Sélectionner le Réseau';
	@override String get success_title => 'Retrait Réussi';
	@override String get success_subtitle => 'Votre demande de retrait a été traitée avec succès.';
	@override late final _TranslationsEarnWithdrawOnChainFr on_chain = _TranslationsEarnWithdrawOnChainFr._(_root);
	@override late final _TranslationsEarnWithdrawFiatFr fiat = _TranslationsEarnWithdrawFiatFr._(_root);
}

// Path: profile.referral
class _TranslationsProfileReferralFr implements TranslationsProfileReferralEn {
	_TranslationsProfileReferralFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Parrainage';
	@override String get subtitle => 'Parrainez & Gagnez jusqu\'à 40% de Commission.';
}

// Path: profile.security
class _TranslationsProfileSecurityFr implements TranslationsProfileSecurityEn {
	_TranslationsProfileSecurityFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get header => 'Paramètres de Sécurité';
	@override String get title => 'Sécurité';
	@override String get status => 'Moyen';
	@override String get app_lock_desc => 'App Lock prend en charge le déverrouillage biométrique et le mot de passe gestuel. Nous utiliserons la méthode de déverrouillage que vous activez pour vérifier vos autorisations.';
}

// Path: profile.payment
class _TranslationsProfilePaymentFr implements TranslationsProfilePaymentEn {
	_TranslationsProfilePaymentFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get header => 'Paramètres de Paiement';
	@override String get priority => 'Priorité de Paiement';
	@override String get account_priority => 'Priorité de Compte';
	@override String get low_balance => 'Alerte de Solde Bas';
}

// Path: profile.general
class _TranslationsProfileGeneralFr implements TranslationsProfileGeneralEn {
	_TranslationsProfileGeneralFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get header => 'Général';
	@override String get settings => 'Paramètres';
	@override String get language => 'Langue';
	@override String get support => 'Centre de Support';
	@override String get community => 'Communauté';
	@override String get share => 'Partager';
	@override String get about => 'À Propos de Nous';
	@override String get terms_and_conditions => 'Termes et Conditions';
	@override String get privacy_policy => 'Politique de Confidentialité';
}

// Path: profile.action
class _TranslationsProfileActionFr implements TranslationsProfileActionEn {
	_TranslationsProfileActionFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get logout => 'Déconnexion';
}

// Path: verification.intro
class _TranslationsVerificationIntroFr implements TranslationsVerificationIntroEn {
	_TranslationsVerificationIntroFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Préparez-vous pour l\'ID,\nle scan du visage, la vérification\ndes documents';
	@override String get id_scan_title => 'Scan d\'ID';
	@override String get id_scan_desc => 'Veuillez capturer une image claire et complète';
	@override String get face_scan_title => 'Scan du visage';
	@override String get face_scan_desc => 'Assurez-vous que votre selfie correspond clairement à votre photo d\'identité';
	@override String get button => 'Commencer la vérification';
}

// Path: verification.form
class _TranslationsVerificationFormFr implements TranslationsVerificationFormEn {
	_TranslationsVerificationFormFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Scanner l\'ID';
	@override String get subtitle => 'Veuillez entrer les détails suivants';
	@override String get first_name => 'Prénom';
	@override String get last_name => 'Nom';
	@override String get dob => 'Date de naissance';
	@override String get nationality => 'Nationalité';
	@override String get id_type => 'Type d\'ID';
	@override String get id_number => 'Numéro d\'ID';
	@override String get address => 'Adresse';
	@override String get city => 'Ville';
	@override String get country => 'Pays';
	@override String get post_code => 'Code postal';
	@override late final _TranslationsVerificationFormHintFr hint = _TranslationsVerificationFormHintFr._(_root);
	@override String get button => 'Continuer';
}

// Path: verification.scan
class _TranslationsVerificationScanFr implements TranslationsVerificationScanEn {
	_TranslationsVerificationScanFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title_id => 'Scanner l\'ID';
	@override String get desc_id => 'Veuillez capturer une image claire et complète';
	@override String get title_face => 'Scan du visage';
	@override String get desc_face => 'Assurez-vous que votre selfie correspond clairement à votre photo d\'identité';
	@override String get step_front => 'Face avant';
	@override String get step_back => 'Côté Arrière';
	@override String get upload_hint => 'Téléchargez une photo claire du recto de votre ID';
	@override String get confirm => 'Voulez-vous continuer avec l\'image ?';
	@override String get capture_image => 'Capturer l\'image';
	@override String get capture_face => 'Capturer le visage';
	@override String get take_again => 'Reprendre';
	@override String get continue_action => 'Continuer';
	@override String get upload_id_back => 'Veuillez télécharger l\'image du verso de la pièce d\'identité';
	@override String get upload_id_front => 'Veuillez télécharger l\'image du recto de la pièce d\'identité';
}

// Path: verification.steps
class _TranslationsVerificationStepsFr implements TranslationsVerificationStepsEn {
	_TranslationsVerificationStepsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get follow_steps => 'Suivez les étapes pour vérifier votre compte';
	@override String get personal_information => 'Informations personnelles';
	@override String get kContinue => 'Continuer';
	@override String get start_over => 'Recommencer';
	@override String get go_to_home => 'Aller à l\'Accueil';
	@override String get liveness_check => 'Vérification de Vivacité';
	@override String get follow_instructions => 'Veuillez suivre les instructions à l\'écran.';
	@override String get camera => 'Caméra';
	@override String get gallery => 'Galerie';
	@override String get coming_soon => 'Bientôt Disponible';
	@override String get step_coming_soon => 'Étape {currentStep} Bientôt Disponible';
	@override String get verified => 'Vérifié';
	@override String get in_progress => 'En Cours';
	@override String get rejected => 'Rejeté';
	@override String get verified_success => 'Votre identité a été vérifiée avec succès.';
	@override String get verification_under_process => 'La vérification est en cours, nous vous notifierons bientôt';
	@override String get verification_rejected => 'Votre vérification a été rejetée. Veuillez contacter le support pour obtenir de l\'aide.';
	@override String get facial_recognition => 'Reconnaissance Faciale';
	@override String get continue_action => 'Continuer';
	@override String get kyc_submitted_successfully => 'KYC soumis avec succès';
}

// Path: bind_card.points
class _TranslationsBindCardPointsFr implements TranslationsBindCardPointsEn {
	_TranslationsBindCardPointsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get p1 => '1. Après avoir lié la carte, elle sera automatiquement activée. Veuillez recharger avant utilisation pour éviter l\'échec de la transaction en raison d\'un solde insuffisant et le déclenchement du contrôle des risques.';
	@override String get p2 => '2. Veuillez confirmer que les informations sont correctes. Après avoir ajouté la carte avec succès, vos informations de vérification seront liées à cette carte.';
	@override String get p3 => '3. Le code d\'activation est sur l\'emballage. Veuillez ne pas jeter l\'emballage avant l\'activation !';
}

// Path: security.security_level
class _TranslationsSecuritySecurityLevelFr implements TranslationsSecuritySecurityLevelEn {
	_TranslationsSecuritySecurityLevelFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Niveau de sécurité';
	@override String get subtitle => 'Améliorez la sécurité de votre compte';
}

// Path: security.authentication_methods
class _TranslationsSecurityAuthenticationMethodsFr implements TranslationsSecurityAuthenticationMethodsEn {
	_TranslationsSecurityAuthenticationMethodsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Méthodes d\'authentification';
	@override String get passkey => 'Clé d\'accès';
	@override String get google_authenticator => 'Google Authenticator';
	@override String get email => 'Email';
	@override String get phone => 'Téléphone';
}

// Path: security.phone_authentication
class _TranslationsSecurityPhoneAuthenticationFr implements TranslationsSecurityPhoneAuthenticationEn {
	_TranslationsSecurityPhoneAuthenticationFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get add_phone_number => 'Ajouter un numéro de téléphone';
	@override String get change_phone_number => 'Changer le numéro de téléphone';
	@override String get no_phone_number => 'Aucun numéro de téléphone ajouté';
	@override String get phone_number_label => 'Numéro de Téléphone';
	@override String get phone_number_hint => 'Entrez le numéro de téléphone';
	@override String get phone_required => 'Veuillez entrer votre numéro de téléphone';
	@override String get phone_invalid => 'Veuillez entrer un numéro de téléphone valide';
	@override String get verify_update => 'Vérifier et Mettre à jour';
}

// Path: security.advanced_security
class _TranslationsSecurityAdvancedSecurityFr implements TranslationsSecurityAdvancedSecurityEn {
	_TranslationsSecurityAdvancedSecurityFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sécurité avancée';
	@override String get devices => 'Appareils';
	@override String get change_password => 'Changer le mot de passe';
	@override String get app_lock => 'Verrouillage de l\'application';
	@override String get card_privacy_control => 'Contrôle de confidentialité de la carte';
	@override String get device => 'Appareil';
	@override String get no_devices_found => 'Aucun appareil trouvé';
	@override String get device_warning => 'Si vous détectez une activité inhabituelle, mettez à jour votre mot de passe immédiatement pour assurer la sécurité du compte. Après la mise à jour, vous serez déconnecté de tous les appareils.';
	@override String get remove_device_confirm => 'Êtes-vous sûr de vouloir supprimer cet appareil ? Cette action ne peut pas être annulée.';
	@override String get remove_device => 'Supprimer l\'Appareil';
	@override String get removing => 'Suppression...';
	@override String get remove => 'Supprimer';
	@override String get logout_from_all_devices => 'Déconnexion de tous les appareils';
	@override String get app_lock_desc => 'Le verrouillage de l\'application prend en charge le déverrouillage biométrique et le mot de passe gestuel. Nous utiliserons la méthode de déverrouillage que vous activez pour vérifier vos autorisations.';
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
class _TranslationsSecurityAccountManagementFr implements TranslationsSecurityAccountManagementEn {
	_TranslationsSecurityAccountManagementFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gestion du compte';
	@override String get account_enabled => 'Compte activé';
	@override String get delete_account => 'Supprimer le compte';
}

// Path: cards.actions
class _TranslationsCardsActionsFr implements TranslationsCardsActionsEn {
	_TranslationsCardsActionsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get top_up => 'Recharger';
	@override String get view => 'Voir';
	@override String get settings => 'Paramètres';
	@override String get new_card => 'Nouvelle Carte';
}

// Path: cards.top_up
class _TranslationsCardsTopUpFr implements TranslationsCardsTopUpEn {
	_TranslationsCardsTopUpFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Recharger';
	@override String get amount_label => 'Montant de Recharge';
	@override String get min_amount => 'Min. 10 USD';
	@override String get fees => 'Frais';
	@override String get received_amount => 'Montant Reçu';
	@override String get confirm => 'Confirmer';
	@override String get max => 'Max';
	@override String get success => 'Dépôt Réussi';
	@override String get error_generic => 'Quelque chose s\'est mal passé';
}

// Path: cards.details
class _TranslationsCardsDetailsFr implements TranslationsCardsDetailsEn {
	_TranslationsCardsDetailsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Détails de la Carte';
	@override String get security_info_title => 'Informations de Sécurité';
	@override String get security_info_desc => 'Ces détails sont récupérés en toute sécurité et ne sont visibles que jusqu\'à ce que vous quittiez cet écran.';
	@override String get copy_number => 'Numéro de Carte';
	@override String get copy_expiry => 'Date d\'Expiration';
	@override String get copy_cvv => 'Code CVV';
	@override String copied_success({required Object label}) => '${label} copié dans le presse-papiers';
}

// Path: cards.days
class _TranslationsCardsDaysFr implements TranslationsCardsDaysEn {
	_TranslationsCardsDaysFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get monday => 'Lundi';
	@override String get tuesday => 'Mardi';
	@override String get wednesday => 'Mercredi';
	@override String get thursday => 'Jeudi';
	@override String get friday => 'Vendredi';
	@override String get saturday => 'Samedi';
	@override String get sunday => 'Dimanche';
}

// Path: cards.months
class _TranslationsCardsMonthsFr implements TranslationsCardsMonthsEn {
	_TranslationsCardsMonthsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get jan => 'Jan';
	@override String get feb => 'Fév';
	@override String get mar => 'Mar';
	@override String get apr => 'Avr';
	@override String get may => 'Mai';
	@override String get jun => 'Juin';
	@override String get jul => 'Juil';
	@override String get aug => 'Aoû';
	@override String get sep => 'Sep';
	@override String get oct => 'Oct';
	@override String get nov => 'Nov';
	@override String get dec => 'Déc';
}

// Path: cards.transaction_status
class _TranslationsCardsTransactionStatusFr implements TranslationsCardsTransactionStatusEn {
	_TranslationsCardsTransactionStatusFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get authorization => 'Autorisation';
	@override String get completed => 'Terminé';
	@override String get refunded => 'Remboursé';
	@override String get failed => 'Échoué';
}

// Path: cards.card_pin
class _TranslationsCardsCardPinFr implements TranslationsCardsCardPinEn {
	_TranslationsCardsCardPinFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'PIN de Carte';
	@override String get error_loading => 'Erreur lors du chargement du PIN';
	@override String get attention => 'Attention';
	@override String get pin_required => 'Le PIN est requis pour les retraits aux guichets automatiques ou les transactions hors ligne.';
	@override String get do_not_share => 'Pour protéger la sécurité de votre carte, ne partagez pas votre PIN avec d\'autres.';
	@override String get change_limit => 'Le code PIN ne peut être modifié qu\'une fois tous les 6 mois.';
	@override String get change_pin => 'Changer le PIN';
}

// Path: cards.transaction_detail
class _TranslationsCardsTransactionDetailFr implements TranslationsCardsTransactionDetailEn {
	_TranslationsCardsTransactionDetailFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Détails de la Transaction';
	@override String get no_details => 'Aucun détail de transaction disponible';
	@override String get retry => 'Réessayer';
	@override String get session_expired => 'Session expirée';
	@override String get payment_account => 'Compte de Paiement';
	@override String get payment_method => 'Méthode de Paiement';
	@override String get credit_account => 'Compte de Crédit';
	@override String get transaction_events => 'Événements de Transaction';
	@override String get date => 'Date';
	@override String get card_number => 'Numéro de Carte';
	@override String get mcc => 'MCC';
	@override String get eating_place => 'Lieu de Repas';
	@override String get type => 'Type';
	@override String get channel => 'Canal';
	@override String get merchant_country => 'Pays du Commerçant';
	@override String get transaction_id => 'ID de Transaction';
	@override String get principal => 'Principal';
	@override String get reversal => 'Inversion';
	@override String get refund => 'Remboursement';
}

// Path: cards.card_actions
class _TranslationsCardsCardActionsFr implements TranslationsCardsCardActionsEn {
	_TranslationsCardsCardActionsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get apply_physical => 'Demander une Carte Physique';
	@override String get apply_physical_subtitle => 'Enregistrez votre carte physique en ligne\nPrend en charge les retraits aux guichets automatiques\net les transactions POS';
	@override String get apply_virtual => 'Demander une Carte Virtuelle';
	@override String get apply_virtual_subtitle => 'Demandez une carte virtuelle en ligne';
	@override String get bind_physical => 'Lier une Carte Physique';
	@override String get bind_physical_subtitle => 'Activez une carte obtenue auprès d\'un\nagent hors ligne';
}

// Path: hub.categories
class _TranslationsHubCategoriesFr implements TranslationsHubCategoriesEn {
	_TranslationsHubCategoriesFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get popular => 'Populaire';
	@override String get card => 'Carte';
	@override String get transaction => 'Transaction';
	@override String get support => 'Support';
}

// Path: hub.items
class _TranslationsHubItemsFr implements TranslationsHubItemsEn {
	_TranslationsHubItemsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get p2p => 'P2P';
	@override String get referral => 'Parrainage';
	@override String get gift => 'Cadeau';
	@override String get vouchers => 'Bons';
	@override String get credit => 'Crédit';
	@override String get withdraw => 'Retirer';
	@override String get apply => 'Postuler';
	@override String get priority => 'Priorité';
	@override String get deposit => 'Dépôt';
	@override String get earn => 'Gagner';
	@override String get send => 'Envoyer';
	@override String get receive => 'Recevoir';
	@override String get scan => 'Scanner';
	@override String get convert => 'Convertir';
	@override String get alert => 'Alerte';
	@override String get help => 'Aide';
	@override String get community => 'Communauté';
	@override String get chat => 'Chat';
}

// Path: send.share_labels
class _TranslationsSendShareLabelsFr implements TranslationsSendShareLabelsEn {
	_TranslationsSendShareLabelsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get save => 'Enregistrer';
	@override String get x => 'X';
	@override String get telegram => 'Telegram';
	@override String get whatsapp => 'WhatsApp';
	@override String get more => 'Plus';
}

// Path: referral.rules
class _TranslationsReferralRulesFr implements TranslationsReferralRulesEn {
	_TranslationsReferralRulesFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get how_to_refer_title => 'Comment parrainer avec succès';
	@override String get how_to_refer_content => 'Vos amis doivent utiliser votre lien de parrainage unique ou entrer votre ID de parrainage lors de l\'inscription pour établir un parrainage réussi. Une fois le parrainage effectué, il ne peut pas être modifié. Une relation de parrainage ne peut pas être établie après que les utilisateurs sont déjà inscrits.';
	@override String get how_to_earn_title => 'Comment gagner une commission';
	@override String get how_to_earn_content => 'Parrainez un ami et vous recevrez immédiatement une commission lorsqu\'il activera sa carte. Vous gagnerez également des commissions continues sur ses transactions, réglées après 30 jours.\n\nDe plus, nous proposons un programme de parrainage de niveau 2. Vous obtiendrez plus de la commission que votre ami gagne lorsqu\'il parraine d\'autres personnes sans affecter ses gains.';
	@override String get how_to_earn_more_title => 'Comment gagner plus de commissions';
	@override String get how_to_earn_more_content => 'Augmentez votre niveau de récompenses pour gagner plus de commission.\n\nInvitez des amis à activer leurs cartes et vérifiez votre niveau à tout moment sur la page Parrainage.';
	@override String get related_statement_title => 'Déclaration associée';
	@override String get related_statement_content => 'Nous pouvons modifier les termes et conditions du programme de parrainage à tout moment, veuillez le vérifier régulièrement. Si vous continuez à parrainer des amis après que nous ayons modifié les termes et conditions, cela signifiera que vous avez accepté les nouveaux termes.';
}

// Path: auth.sign_in.validators
class _TranslationsAuthSignInValidatorsFr implements TranslationsAuthSignInValidatorsEn {
	_TranslationsAuthSignInValidatorsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get email_required => 'Veuillez entrer votre email';
	@override String get email_invalid => 'Veuillez entrer un email valide';
	@override String get password_required => 'Veuillez entrer votre mot de passe';
}

// Path: auth.sign_up.referal
class _TranslationsAuthSignUpReferalFr implements TranslationsAuthSignUpReferalEn {
	_TranslationsAuthSignUpReferalFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get do_you_have_a_referral_code => 'Avez-vous un code de parrainage ?';
	@override String get enter_your_referral_code => 'Entrez votre code de parrainage pour gagner des récompenses';
	@override String get enter_referral_code => 'Entrer le Code de Parrainage ';
	@override String get kContinue => 'Continuer';
	@override String get congratulations => 'Félicitations !';
	@override String get you_have_earned => 'Vous avez gagné';
}

// Path: auth.sign_up.validators
class _TranslationsAuthSignUpValidatorsFr implements TranslationsAuthSignUpValidatorsEn {
	_TranslationsAuthSignUpValidatorsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get password_length => 'Le mot de passe doit contenir au moins 6 caractères';
	@override String get repeat_password_required => 'Veuillez répéter votre mot de passe';
	@override String get password_mismatch => 'Les mots de passe ne correspondent pas';
}

// Path: auth.biometric.types
class _TranslationsAuthBiometricTypesFr implements TranslationsAuthBiometricTypesEn {
	_TranslationsAuthBiometricTypesFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get face_id => 'Face ID';
	@override String get fingerprint => 'Empreinte digitale';
	@override String get biometric => 'Biométrie';
}

// Path: auth.reset_password.validators
class _TranslationsAuthResetPasswordValidatorsFr implements TranslationsAuthResetPasswordValidatorsEn {
	_TranslationsAuthResetPasswordValidatorsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Veuillez entrer votre nouveau mot de passe';
	@override String get confirm_required => 'Veuillez confirmer votre mot de passe';
	@override String get mismatch => 'Les mots de passe ne correspondent pas';
}

// Path: auth.phone_login.validators
class _TranslationsAuthPhoneLoginValidatorsFr implements TranslationsAuthPhoneLoginValidatorsEn {
	_TranslationsAuthPhoneLoginValidatorsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get phone_required => 'Please enter your phone number';
	@override String get phone_invalid => 'Please enter a valid phone number';
}

// Path: dashboard.apply_card.virtual_card
class _TranslationsDashboardApplyCardVirtualCardFr implements TranslationsDashboardApplyCardVirtualCardEn {
	_TranslationsDashboardApplyCardVirtualCardFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Carte Virtuelle';
	@override String get subtitle => 'Payez sans contact en ligne ou en magasin';
}

// Path: dashboard.apply_card.physical_card
class _TranslationsDashboardApplyCardPhysicalCardFr implements TranslationsDashboardApplyCardPhysicalCardEn {
	_TranslationsDashboardApplyCardPhysicalCardFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Carte Physique';
	@override String get subtitle => 'Touchez & Payez • Retrait DAB';
}

// Path: dashboard.apply_card.errors
class _TranslationsDashboardApplyCardErrorsFr implements TranslationsDashboardApplyCardErrorsEn {
	_TranslationsDashboardApplyCardErrorsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get virtual_limit => 'Vous ne pouvez avoir que jusqu\'à 2 cartes virtuelles.';
	@override String get physical_limit => 'Vous ne pouvez avoir que jusqu\'à 3 cartes physiques.';
	@override String get kyc_required => 'Veuillez compléter la vérification d\'identité (KYC) pour demander une carte.';
}

// Path: dashboard.deposit.select_currency
class _TranslationsDashboardDepositSelectCurrencyFr implements TranslationsDashboardDepositSelectCurrencyEn {
	_TranslationsDashboardDepositSelectCurrencyFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sélectionner la Devise';
	@override late final _TranslationsDashboardDepositSelectCurrencyTabsFr tabs = _TranslationsDashboardDepositSelectCurrencyTabsFr._(_root);
	@override late final _TranslationsDashboardDepositSelectCurrencyLocalDescFr local_desc = _TranslationsDashboardDepositSelectCurrencyLocalDescFr._(_root);
}

// Path: dashboard.send.transfer_amount
class _TranslationsDashboardSendTransferAmountFr implements TranslationsDashboardSendTransferAmountEn {
	_TranslationsDashboardSendTransferAmountFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Montant du Transfert';
	@override String get available => 'Solde Disponible';
	@override String get add_note => 'Ajouter une Note';
	@override String get confirm => 'Confirmer';
}

// Path: dashboard.send.send_to_blonix_user
class _TranslationsDashboardSendSendToBlonixUserFr implements TranslationsDashboardSendSendToBlonixUserEn {
	_TranslationsDashboardSendSendToBlonixUserFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Envoyer à un utilisateur Blonix';
	@override String get subtitle => 'Transfert interne rapide, envoyez via UID/Email/Téléphone';
}

// Path: dashboard.send.payout
class _TranslationsDashboardSendPayoutFr implements TranslationsDashboardSendPayoutEn {
	_TranslationsDashboardSendPayoutFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Paiement Fiat';
	@override String get subtitle => 'Envoyez des cryptos et recevez des fiat sur votre compte bancaire ou portefeuille électronique';
	@override String get amount_label => 'Montant à envoyer';
	@override String get recipient_label => 'Le destinataire reçoit';
	@override String get receive_with => 'Recevoir avec';
	@override String get select_recipient => 'Sélectionner/ajouter un destinataire';
	@override String get fee => 'Frais';
	@override String get estimated_arrival => 'Arrivée estimée ';
	@override String get check_recipient => 'Sélectionner un destinataire pour vérifier';
	@override String get error_amount => 'Veuillez entrer un montant valide';
	@override String get available => 'Disponible 0 USDT';
}

// Path: earn.withdraw.on_chain
class _TranslationsEarnWithdrawOnChainFr implements TranslationsEarnWithdrawOnChainEn {
	_TranslationsEarnWithdrawOnChainFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Retrait on-chain';
	@override String get subtitle => 'Transférer des cryptos vers une adresse de portefeuille externe';
}

// Path: earn.withdraw.fiat
class _TranslationsEarnWithdrawFiatFr implements TranslationsEarnWithdrawFiatEn {
	_TranslationsEarnWithdrawFiatFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Paiement Fiat';
	@override String get subtitle => 'Retirer des cryptos et recevoir des fiats sur votre compte bancaire';
}

// Path: verification.form.hint
class _TranslationsVerificationFormHintFr implements TranslationsVerificationFormHintEn {
	_TranslationsVerificationFormHintFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get first_name => 'Entrer le prénom';
	@override String get last_name => 'Entrer le nom';
	@override String get date => 'Sélectionner la date';
	@override String get nationality => 'Sélectionner la nationalité';
	@override String get id_type => 'Sélectionner le type d\'ID';
	@override String get id_number => 'Entrer le numéro d\'ID';
	@override String get address => 'Entrer l\'adresse';
	@override String get city => 'Entrer la ville';
	@override String get country => 'Entrer le pays';
	@override String get post_code => 'Entrer le code postal';
}

// Path: dashboard.deposit.select_currency.tabs
class _TranslationsDashboardDepositSelectCurrencyTabsFr implements TranslationsDashboardDepositSelectCurrencyTabsEn {
	_TranslationsDashboardDepositSelectCurrencyTabsFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get all => 'Tout';
	@override String get crypto => 'Crypto';
	@override String get local => 'Devise Locale';
}

// Path: dashboard.deposit.select_currency.local_desc
class _TranslationsDashboardDepositSelectCurrencyLocalDescFr implements TranslationsDashboardDepositSelectCurrencyLocalDescEn {
	_TranslationsDashboardDepositSelectCurrencyLocalDescFr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get sort_code => 'Code de Tri et Numéro de Compte';
	@override String get iban => 'IBAN et Swift/BIC';
}

/// The flat map containing all translations for locale <fr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsFr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'welcome.title' => 'Bienvenue sur Blonix',
			'onboarding.page1.title' => 'Solution de paiement\ncrypto rapide et facile.',
			'onboarding.page1.description' => 'Méthodes de dépenses et gestion financière\nvia les banques numériques',
			'onboarding.page2.title' => 'Transactions sécurisées\nà portée de main',
			'onboarding.page2.description' => 'Méthodes de dépenses et gestion financière\nvia les banques numériques',
			'onboarding.page3.title' => 'Gérez votre portefeuille\ncrypto facilement',
			'onboarding.page3.description' => 'Méthodes de dépenses et gestion financière\nvia les banques numériques',
			'buttons.get_started' => 'Commencer',
			'buttons.login' => 'Connexion',
			'buttons.continue_action' => 'Continuer',
			'buttons.sign_up' => 'S\'inscrire',
			'buttons.register' => 'S\'enregistrer',
			'buttons.send' => 'Envoyer',
			'buttons.deposit' => 'Dépôt',
			'buttons.scan' => 'Scanner',
			'buttons.earn' => 'Gagner',
			'buttons.more' => 'Plus',
			'buttons.apply_now' => 'Postuler Maintenant',
			'buttons.go_referral' => 'Aller au Parrainage',
			'buttons.cancel' => 'Annuler',
			'buttons.logout' => 'Déconnexion',
			'buttons.withdraw' => 'Retirer',
			'auth.sign_in.title' => 'Connectez-vous à votre compte',
			'auth.sign_in.subtitle' => 'Entrez votre email et mot de passe pour vous connecter',
			'auth.sign_in.email_hint' => 'mailali@gmail.com',
			'auth.sign_in.email_label' => 'Email',
			'auth.sign_in.password_hint' => '***********',
			'auth.sign_in.password_label' => 'Mot de passe',
			'auth.sign_in.forgot_password' => 'Mot de passe oublié ?',
			'auth.sign_in.no_account' => 'Pas de compte ?  ',
			'auth.sign_in.or_login_with' => 'Ou connectez-vous avec',
			'auth.sign_in.google_title' => 'Google',
			'auth.sign_in.phone_title' => 'Numéro de téléphone',
			'auth.sign_in.validators.email_required' => 'Veuillez entrer votre email',
			'auth.sign_in.validators.email_invalid' => 'Veuillez entrer un email valide',
			'auth.sign_in.validators.password_required' => 'Veuillez entrer votre mot de passe',
			'auth.sign_up.title' => 'S\'inscrire',
			'auth.sign_up.subtitle' => 'Créez un compte pour continuer !',
			'auth.sign_up.repeat_password_hint' => '***********',
			'auth.sign_up.repeat_password_label' => 'Répéter le mot de passe',
			'auth.sign_up.already_account' => 'Vous avez déjà un compte ? ',
			'auth.sign_up.any_referral' => 'Un Parrainage ? ',
			'auth.sign_up.apply_code' => 'Appliquer le Code',
			'auth.sign_up.referal.do_you_have_a_referral_code' => 'Avez-vous un code de parrainage ?',
			'auth.sign_up.referal.enter_your_referral_code' => 'Entrez votre code de parrainage pour gagner des récompenses',
			'auth.sign_up.referal.enter_referral_code' => 'Entrer le Code de Parrainage ',
			'auth.sign_up.referal.kContinue' => 'Continuer',
			'auth.sign_up.referal.congratulations' => 'Félicitations !',
			'auth.sign_up.referal.you_have_earned' => 'Vous avez gagné',
			'auth.sign_up.or_sign_up_with' => 'Ou inscrivez-vous avec',
			'auth.sign_up.validators.password_length' => 'Le mot de passe doit contenir au moins 6 caractères',
			'auth.sign_up.validators.repeat_password_required' => 'Veuillez répéter votre mot de passe',
			'auth.sign_up.validators.password_mismatch' => 'Les mots de passe ne correspondent pas',
			'auth.logout_dialog.title' => 'Déconnexion',
			'auth.logout_dialog.content' => 'Êtes-vous sûr de vouloir vous déconnecter ?',
			'auth.biometric.title' => 'Déverrouiller Blonix',
			'auth.biometric.subtitle' => ({required Object biometricType}) => 'Utilisez ${biometricType} pour accéder à votre compte',
			'auth.biometric.types.face_id' => 'Face ID',
			'auth.biometric.types.fingerprint' => 'Empreinte digitale',
			'auth.biometric.types.biometric' => 'Biométrie',
			'auth.biometric.error_auth' => 'L\'authentification a échoué. Veuillez réessayer.',
			'auth.biometric.error_generic' => 'Une erreur est survenue. Veuillez réessayer.',
			'auth.biometric.try_again' => 'Réessayer',
			'auth.forgot_password.title' => 'Mot de passe oublié',
			'auth.forgot_password.subtitle' => 'Entrez votre email pour recevoir un OTP pour la réinitialisation',
			'auth.forgot_password.send_otp' => 'Envoyer OTP',
			'auth.otp.title' => 'Vérification',
			'auth.otp.subtitle' => 'Nous avons envoyé le code de vérification sur votre email',
			'auth.otp.validator' => 'Veuillez entrer un code valide à 6 chiffres',
			'auth.otp.error_missing_password' => 'Mot de passe manquant pour l\'inscription',
			'auth.reset_password.title' => 'Réinitialiser le mot de passe',
			'auth.reset_password.subtitle' => 'Entrez un nouveau mot de passe et connectez-vous',
			'auth.reset_password.new_password_label' => 'Nouveau mot de passe',
			'auth.reset_password.confirm_password_label' => '*Confirmer le nouveau mot de passe',
			'auth.reset_password.change_button' => 'Changer le mot de passe',
			'auth.reset_password.validators.required' => 'Veuillez entrer votre nouveau mot de passe',
			'auth.reset_password.validators.confirm_required' => 'Veuillez confirmer votre mot de passe',
			'auth.reset_password.validators.mismatch' => 'Les mots de passe ne correspondent pas',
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
			'dashboard.title' => 'Mon Tableau de Bord',
			'dashboard.total_balance' => 'SOLDE TOTAL',
			'dashboard.transaction_history' => 'Historique des Transactions',
			'dashboard.monthly' => 'Mensuel',
			'dashboard.apply_card.apply_for' => 'Demander une',
			'dashboard.apply_card.card_today' => 'Carte Aujourd\'hui !',
			'dashboard.apply_card.subtitle' => 'Commencez votre voyage de dépenses crypto aujourd\'hui',
			'dashboard.apply_card.title' => 'Choisir une Carte',
			'dashboard.apply_card.virtual_card.title' => 'Carte Virtuelle',
			'dashboard.apply_card.virtual_card.subtitle' => 'Payez sans contact en ligne ou en magasin',
			'dashboard.apply_card.physical_card.title' => 'Carte Physique',
			'dashboard.apply_card.physical_card.subtitle' => 'Touchez & Payez • Retrait DAB',
			'dashboard.apply_card.apply_button' => 'Demander Carte • ',
			'dashboard.apply_card.price' => '10 USD',
			'dashboard.apply_card.errors.virtual_limit' => 'Vous ne pouvez avoir que jusqu\'à 2 cartes virtuelles.',
			'dashboard.apply_card.errors.physical_limit' => 'Vous ne pouvez avoir que jusqu\'à 3 cartes physiques.',
			'dashboard.apply_card.errors.kyc_required' => 'Veuillez compléter la vérification d\'identité (KYC) pour demander une carte.',
			'dashboard.physical_card.title' => 'Obtenez votre carte physique maintenant !',
			'dashboard.physical_card.subtitle' => 'Nous avons plus de 20 cartes à choisir. Sélectionnez votre carte maintenant !',
			'dashboard.team_up.deal' => 'Offre d\'Équipe',
			'dashboard.team_up.title' => 'Faites équipe pour\n30% de réduction',
			'dashboard.team_up.subtitle' => 'Rejoignez vos amis et profitez de réductions ensemble',
			'dashboard.deposit.title' => 'Dépôt',
			'dashboard.deposit.amount_label' => 'Montant du Dépôt',
			'dashboard.deposit.enter_amount' => 'Entrer le Montant',
			'dashboard.deposit.min_max_limit' => '0.01 USD - 50000 USD',
			'dashboard.deposit.button' => 'Envoyer de l\'argent',
			'dashboard.deposit.get_code' => 'Obtenir le Code',
			'dashboard.deposit.code_subtitle' => 'Scannez le code QR pour déposer',
			'dashboard.deposit.copy_address' => 'Copier l\'Adresse',
			'dashboard.deposit.save_image' => 'Enregistrer l\'Image',
			'dashboard.deposit.deposit_code_title' => 'Code de Dépôt',
			'dashboard.deposit.enter_code_label' => 'Entrez le Code de Dépôt',
			'dashboard.deposit.code_hint' => 'code',
			'dashboard.deposit.coming_soon' => 'Bientôt Disponible',
			'dashboard.deposit.select_currency.title' => 'Sélectionner la Devise',
			'dashboard.deposit.select_currency.tabs.all' => 'Tout',
			'dashboard.deposit.select_currency.tabs.crypto' => 'Crypto',
			'dashboard.deposit.select_currency.tabs.local' => 'Devise Locale',
			'dashboard.deposit.select_currency.local_desc.sort_code' => 'Code de Tri et Numéro de Compte',
			'dashboard.deposit.select_currency.local_desc.iban' => 'IBAN et Swift/BIC',
			'dashboard.send.title' => 'Envoyer à un utilisateur Blonix',
			'dashboard.send.new_recipient' => 'Nouveau Destinataire',
			'dashboard.send.recent_recipient' => 'Destinataire Récent',
			'dashboard.send.no_data' => 'Aucune Donnée',
			'dashboard.send.next' => 'Suivant',
			'dashboard.send.receive' => 'Recevoir',
			'dashboard.send.transfer_amount.title' => 'Montant du Transfert',
			'dashboard.send.transfer_amount.available' => 'Solde Disponible',
			'dashboard.send.transfer_amount.add_note' => 'Ajouter une Note',
			'dashboard.send.transfer_amount.confirm' => 'Confirmer',
			'dashboard.send.recipient' => 'Destinataire',
			'dashboard.send.success_title' => 'Envoyé avec succès',
			'dashboard.send.send_to_blonix_user.title' => 'Envoyer à un utilisateur Blonix',
			'dashboard.send.send_to_blonix_user.subtitle' => 'Transfert interne rapide, envoyez via UID/Email/Téléphone',
			'dashboard.send.payout.title' => 'Paiement Fiat',
			'dashboard.send.payout.subtitle' => 'Envoyez des cryptos et recevez des fiat sur votre compte bancaire ou portefeuille électronique',
			'dashboard.send.payout.amount_label' => 'Montant à envoyer',
			'dashboard.send.payout.recipient_label' => 'Le destinataire reçoit',
			'dashboard.send.payout.receive_with' => 'Recevoir avec',
			'dashboard.send.payout.select_recipient' => 'Sélectionner/ajouter un destinataire',
			'dashboard.send.payout.fee' => 'Frais',
			'dashboard.send.payout.estimated_arrival' => 'Arrivée estimée ',
			'dashboard.send.payout.check_recipient' => 'Sélectionner un destinataire pour vérifier',
			'dashboard.send.payout.error_amount' => 'Veuillez entrer un montant valide',
			'dashboard.send.payout.available' => 'Disponible 0 USDT',
			'dashboard.send.add_recipient' => 'Ajouter un Destinataire',
			'dashboard.send.recipient_name' => 'Nom du Destinataire',
			'dashboard.send.enter_name' => 'Entrez le Nom',
			'dashboard.send.bank_name' => 'Nom de la Banque',
			'dashboard.send.enter_bank_name' => 'Entrez le Nom de la Banque',
			'dashboard.send.swift_code' => 'Code SWIFT',
			'dashboard.send.enter_swift_code' => 'Entrez le Code SWIFT',
			'dashboard.send.account_number' => 'Numéro de Compte',
			'dashboard.send.enter_account_number' => 'Entrez le Numéro de Compte',
			'earn.withdraw.title' => 'Retirer',
			'earn.withdraw.enter_amount' => 'Entrer le Montant',
			'earn.withdraw.select_network' => 'Sélectionner le Réseau',
			'earn.withdraw.success_title' => 'Retrait Réussi',
			'earn.withdraw.success_subtitle' => 'Votre demande de retrait a été traitée avec succès.',
			'earn.withdraw.on_chain.title' => 'Retrait on-chain',
			'earn.withdraw.on_chain.subtitle' => 'Transférer des cryptos vers une adresse de portefeuille externe',
			'earn.withdraw.fiat.title' => 'Paiement Fiat',
			'earn.withdraw.fiat.subtitle' => 'Retirer des cryptos et recevoir des fiats sur votre compte bancaire',
			'profile.title' => 'Profil',
			'profile.loading' => 'Chargement...',
			'profile.referral.title' => 'Parrainage',
			'profile.referral.subtitle' => 'Parrainez & Gagnez jusqu\'à 40% de Commission.',
			'profile.security.header' => 'Paramètres de Sécurité',
			'profile.security.title' => 'Sécurité',
			'profile.security.status' => 'Moyen',
			'profile.security.app_lock_desc' => 'App Lock prend en charge le déverrouillage biométrique et le mot de passe gestuel. Nous utiliserons la méthode de déverrouillage que vous activez pour vérifier vos autorisations.',
			'profile.payment.header' => 'Paramètres de Paiement',
			'profile.payment.priority' => 'Priorité de Paiement',
			'profile.payment.account_priority' => 'Priorité de Compte',
			'profile.payment.low_balance' => 'Alerte de Solde Bas',
			'profile.general.header' => 'Général',
			'profile.general.settings' => 'Paramètres',
			'profile.general.language' => 'Langue',
			'profile.general.support' => 'Centre de Support',
			'profile.general.community' => 'Communauté',
			'profile.general.share' => 'Partager',
			'profile.general.about' => 'À Propos de Nous',
			'profile.general.terms_and_conditions' => 'Termes et Conditions',
			'profile.general.privacy_policy' => 'Politique de Confidentialité',
			'profile.action.logout' => 'Déconnexion',
			'profile.change_email' => 'Changer l\'Email',
			'profile.new_email_address' => 'Nouvelle Adresse Email',
			'profile.enter_new_email' => 'Entrez un nouvel email',
			'profile.otp_code' => 'Code OTP',
			'profile.send_otp' => 'Envoyer OTP',
			'profile.verify_update' => 'Vérifier et Mettre à jour',
			'profile.uid' => 'UID',
			'profile.set_nickname' => 'Définir un Surnom',
			'profile.enter_nickname' => 'Entrez un surnom',
			'profile.identity_verification' => 'Vérification d\'Identité',
			'profile.account_verification' => 'Vérification du Compte',
			'profile.save' => 'Enregistrer',
			'profile.delete_account' => 'Supprimer le Compte',
			'profile.profile' => 'Profil',
			'profile.no_nickname' => 'Aucun Surnom',
			'profile.uid_label' => 'UID :',
			'profile.uid_copied' => 'UID copié dans le presse-papiers',
			'verification.title' => 'Vérification du compte',
			'verification.intro.title' => 'Préparez-vous pour l\'ID,\nle scan du visage, la vérification\ndes documents',
			'verification.intro.id_scan_title' => 'Scan d\'ID',
			'verification.intro.id_scan_desc' => 'Veuillez capturer une image claire et complète',
			'verification.intro.face_scan_title' => 'Scan du visage',
			'verification.intro.face_scan_desc' => 'Assurez-vous que votre selfie correspond clairement à votre photo d\'identité',
			'verification.intro.button' => 'Commencer la vérification',
			'verification.form.title' => 'Scanner l\'ID',
			'verification.form.subtitle' => 'Veuillez entrer les détails suivants',
			'verification.form.first_name' => 'Prénom',
			'verification.form.last_name' => 'Nom',
			'verification.form.dob' => 'Date de naissance',
			'verification.form.nationality' => 'Nationalité',
			'verification.form.id_type' => 'Type d\'ID',
			'verification.form.id_number' => 'Numéro d\'ID',
			'verification.form.address' => 'Adresse',
			'verification.form.city' => 'Ville',
			'verification.form.country' => 'Pays',
			'verification.form.post_code' => 'Code postal',
			'verification.form.hint.first_name' => 'Entrer le prénom',
			'verification.form.hint.last_name' => 'Entrer le nom',
			'verification.form.hint.date' => 'Sélectionner la date',
			'verification.form.hint.nationality' => 'Sélectionner la nationalité',
			'verification.form.hint.id_type' => 'Sélectionner le type d\'ID',
			'verification.form.hint.id_number' => 'Entrer le numéro d\'ID',
			'verification.form.hint.address' => 'Entrer l\'adresse',
			'verification.form.hint.city' => 'Entrer la ville',
			'verification.form.hint.country' => 'Entrer le pays',
			'verification.form.hint.post_code' => 'Entrer le code postal',
			'verification.form.button' => 'Continuer',
			'verification.scan.title_id' => 'Scanner l\'ID',
			'verification.scan.desc_id' => 'Veuillez capturer une image claire et complète',
			'verification.scan.title_face' => 'Scan du visage',
			'verification.scan.desc_face' => 'Assurez-vous que votre selfie correspond clairement à votre photo d\'identité',
			'verification.scan.step_front' => 'Face avant',
			'verification.scan.step_back' => 'Côté Arrière',
			'verification.scan.upload_hint' => 'Téléchargez une photo claire du recto de votre ID',
			'verification.scan.confirm' => 'Voulez-vous continuer avec l\'image ?',
			'verification.scan.capture_image' => 'Capturer l\'image',
			'verification.scan.capture_face' => 'Capturer le visage',
			'verification.scan.take_again' => 'Reprendre',
			'verification.scan.continue_action' => 'Continuer',
			'verification.scan.upload_id_back' => 'Veuillez télécharger l\'image du verso de la pièce d\'identité',
			'verification.scan.upload_id_front' => 'Veuillez télécharger l\'image du recto de la pièce d\'identité',
			'verification.steps.follow_steps' => 'Suivez les étapes pour vérifier votre compte',
			'verification.steps.personal_information' => 'Informations personnelles',
			'verification.steps.kContinue' => 'Continuer',
			'verification.steps.start_over' => 'Recommencer',
			'verification.steps.go_to_home' => 'Aller à l\'Accueil',
			'verification.steps.liveness_check' => 'Vérification de Vivacité',
			'verification.steps.follow_instructions' => 'Veuillez suivre les instructions à l\'écran.',
			'verification.steps.camera' => 'Caméra',
			'verification.steps.gallery' => 'Galerie',
			'verification.steps.coming_soon' => 'Bientôt Disponible',
			'verification.steps.step_coming_soon' => 'Étape {currentStep} Bientôt Disponible',
			'verification.steps.verified' => 'Vérifié',
			'verification.steps.in_progress' => 'En Cours',
			'verification.steps.rejected' => 'Rejeté',
			'verification.steps.verified_success' => 'Votre identité a été vérifiée avec succès.',
			'verification.steps.verification_under_process' => 'La vérification est en cours, nous vous notifierons bientôt',
			'verification.steps.verification_rejected' => 'Votre vérification a été rejetée. Veuillez contacter le support pour obtenir de l\'aide.',
			'verification.steps.facial_recognition' => 'Reconnaissance Faciale',
			'verification.steps.continue_action' => 'Continuer',
			'verification.steps.kyc_submitted_successfully' => 'KYC soumis avec succès',
			'card_detail.expiry_date' => 'Date d\'expiration',
			'card_detail.card_holder' => 'Titulaire de la carte',
			'card_detail.cvv_code' => 'Code CVV',
			'card_detail.virtual_card' => 'Carte virtuelle',
			'card_detail.physical_card' => 'Carte physique',
			'card_settings.title' => 'Paramètres',
			'card_settings.virtual_card' => 'Carte virtuelle',
			'card_settings.physical_card' => 'Carte physique',
			'card_settings.card_number_cvv' => 'Numéro de carte et CVV',
			'card_settings.pin_atm' => 'PIN / Mot de passe de retrait DAB',
			'card_settings.freeze_card' => 'Geler la carte',
			'card_settings.limit' => 'Limite',
			'card_settings.change_card_name' => 'Changer le nom de la carte',
			'card_settings.close_card' => 'Fermer la carte',
			'limits.title' => 'Limites',
			'limits.non_atm' => 'Transactions hors DAB',
			'limits.per_transaction' => 'Limite par transaction',
			'limits.daily' => 'Limite quotidienne',
			'limits.monthly' => 'Limite mensuelle',
			'limits.yearly_limit' => 'Limite Annuelle',
			'limits.failed_to_load' => 'Échec du chargement des limites',
			'close_card.title' => 'Fermer votre carte',
			'close_card.attention' => 'Attention :',
			'close_card.point_1' => '1. L\'opération de fermeture de la carte est irréversible',
			'close_card.point_2' => '2. Des frais de traitement de 2 USD seront facturés pour la fermeture de la carte',
			'close_card.point_3' => '3. Veuillez noter qu\'avant de fermer la carte, le solde de la carte doit être maintenu à 2 USD pour payer les frais, sinon la fermeture de la carte échouera',
			'close_card.confirm' => 'Confirmer',
			'close_card.closed_successfully' => 'Carte fermée avec succès',
			'change_card_name.title' => 'Changer le nom de la carte',
			'change_card_name.description' => 'Vous pouvez modifier le nom de cette carte, veuillez entrer ci-dessous',
			'change_card_name.label' => 'Nom de la carte',
			'change_card_name.confirm' => 'Confirmer',
			'change_card_name.cancel' => 'Annuler',
			'bind_card.title' => 'Lier votre carte',
			'bind_card.activation_code' => 'Code d\'activation',
			'bind_card.activation_code_hint' => 'Veuillez entrer',
			'bind_card.last_four_digits' => 'Quatre derniers chiffres de la carte',
			'bind_card.last_four_digits_hint' => 'Veuillez entrer',
			'bind_card.attention' => 'Attention',
			'bind_card.points.p1' => '1. Après avoir lié la carte, elle sera automatiquement activée. Veuillez recharger avant utilisation pour éviter l\'échec de la transaction en raison d\'un solde insuffisant et le déclenchement du contrôle des risques.',
			'bind_card.points.p2' => '2. Veuillez confirmer que les informations sont correctes. Après avoir ajouté la carte avec succès, vos informations de vérification seront liées à cette carte.',
			'bind_card.points.p3' => '3. Le code d\'activation est sur l\'emballage. Veuillez ne pas jeter l\'emballage avant l\'activation !',
			'bind_card.next' => 'Suivant',
			'bind_card.confirm_title' => 'Confirmer la Liaison de la Carte',
			'bind_card.card_details' => 'Détails de la Carte',
			'bind_card.card_number' => 'Numéro de Carte',
			'bind_card.contact_info' => 'Informations de Contact',
			'bind_card.verify_info' => 'Veuillez vérifier que toutes les informations sont correctes. Après avoir lié la carte avec succès, vos informations seront liées à cette carte.',
			'bind_card.bind_btn' => 'Lier la Carte',
			'bind_card.bound_success' => 'Carte liée et activée avec succès !',
			'bind_card.failed_card_id' => 'Échec de la récupération de l\'ID de la carte',
			'bind_card.dont_go_back' => 'Veuillez ne pas revenir en arrière jusqu\'à ce que le processus de votre carte soit terminé',
			'bind_card.exact_4_digits' => 'Doit contenir exactement 4 chiffres',
			'bind_card.billing_req' => 'L\'adresse de facturation est requise',
			'security.title' => 'Sécurité',
			'security.security_level.title' => 'Niveau de sécurité',
			'security.security_level.subtitle' => 'Améliorez la sécurité de votre compte',
			'security.authentication_methods.title' => 'Méthodes d\'authentification',
			'security.authentication_methods.passkey' => 'Clé d\'accès',
			'security.authentication_methods.google_authenticator' => 'Google Authenticator',
			'security.authentication_methods.email' => 'Email',
			'security.authentication_methods.phone' => 'Téléphone',
			'security.phone_authentication.add_phone_number' => 'Ajouter un numéro de téléphone',
			'security.phone_authentication.change_phone_number' => 'Changer le numéro de téléphone',
			'security.phone_authentication.no_phone_number' => 'Aucun numéro de téléphone ajouté',
			'security.phone_authentication.phone_number_label' => 'Numéro de Téléphone',
			'security.phone_authentication.phone_number_hint' => 'Entrez le numéro de téléphone',
			'security.phone_authentication.phone_required' => 'Veuillez entrer votre numéro de téléphone',
			'security.phone_authentication.phone_invalid' => 'Veuillez entrer un numéro de téléphone valide',
			'security.phone_authentication.verify_update' => 'Vérifier et Mettre à jour',
			'security.advanced_security.title' => 'Sécurité avancée',
			'security.advanced_security.devices' => 'Appareils',
			'security.advanced_security.change_password' => 'Changer le mot de passe',
			'security.advanced_security.app_lock' => 'Verrouillage de l\'application',
			'security.advanced_security.card_privacy_control' => 'Contrôle de confidentialité de la carte',
			'security.advanced_security.device' => 'Appareil',
			'security.advanced_security.no_devices_found' => 'Aucun appareil trouvé',
			'security.advanced_security.device_warning' => 'Si vous détectez une activité inhabituelle, mettez à jour votre mot de passe immédiatement pour assurer la sécurité du compte. Après la mise à jour, vous serez déconnecté de tous les appareils.',
			'security.advanced_security.remove_device_confirm' => 'Êtes-vous sûr de vouloir supprimer cet appareil ? Cette action ne peut pas être annulée.',
			'security.advanced_security.remove_device' => 'Supprimer l\'Appareil',
			'security.advanced_security.removing' => 'Suppression...',
			'security.advanced_security.remove' => 'Supprimer',
			'security.advanced_security.logout_from_all_devices' => 'Déconnexion de tous les appareils',
			'security.advanced_security.app_lock_desc' => 'Le verrouillage de l\'application prend en charge le déverrouillage biométrique et le mot de passe gestuel. Nous utiliserons la méthode de déverrouillage que vous activez pour vérifier vos autorisations.',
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
			'security.account_management.title' => 'Gestion du compte',
			'security.account_management.account_enabled' => 'Compte activé',
			'security.account_management.delete_account' => 'Supprimer le compte',
			'create_passkey.title' => 'Créer une clé d\'accès',
			'create_passkey.no_password_title' => 'Aucun mot de passe ou code de vérification requis',
			'create_passkey.no_password_subtitle' => 'Accédez à votre compte avec votre reconnaissance faciale ou votre empreinte digitale.',
			'create_passkey.more_secure_title' => 'Plus sécurisé qu\'un mot de passe',
			'create_passkey.more_secure_subtitle' => 'Assurez la sécurité des actifs en fonction de votre appareil',
			'create_passkey.cross_device_title' => 'Utilisation multi-appareils',
			'create_passkey.cross_device_subtitle' => 'Utilisez la même clé d\'accès sur vos appareils synchronisés.',
			'create_passkey.add_new_passkey' => 'Ajouter une nouvelle clé d\'accès',
			'cards.title' => 'Cartes',
			'cards.virtual_card' => 'Carte Virtuelle',
			'cards.physical_card' => 'Carte Physique',
			'cards.card_balance' => 'SOLDE DE LA CARTE',
			'cards.no_transactions' => 'Aucune transaction pour le moment',
			'cards.load_more' => 'Charger Plus',
			'cards.transaction_history' => 'Historique des Transactions',
			'cards.yearly' => 'Annuel',
			'cards.actions.top_up' => 'Recharger',
			'cards.actions.view' => 'Voir',
			'cards.actions.settings' => 'Paramètres',
			'cards.actions.new_card' => 'Nouvelle Carte',
			'cards.top_up.title' => 'Recharger',
			'cards.top_up.amount_label' => 'Montant de Recharge',
			'cards.top_up.min_amount' => 'Min. 10 USD',
			'cards.top_up.fees' => 'Frais',
			'cards.top_up.received_amount' => 'Montant Reçu',
			'cards.top_up.confirm' => 'Confirmer',
			'cards.top_up.max' => 'Max',
			'cards.top_up.success' => 'Dépôt Réussi',
			'cards.top_up.error_generic' => 'Quelque chose s\'est mal passé',
			'cards.details.title' => 'Détails de la Carte',
			'cards.details.security_info_title' => 'Informations de Sécurité',
			'cards.details.security_info_desc' => 'Ces détails sont récupérés en toute sécurité et ne sont visibles que jusqu\'à ce que vous quittiez cet écran.',
			'cards.details.copy_number' => 'Numéro de Carte',
			'cards.details.copy_expiry' => 'Date d\'Expiration',
			'cards.details.copy_cvv' => 'Code CVV',
			'cards.details.copied_success' => ({required Object label}) => '${label} copié dans le presse-papiers',
			'cards.days.monday' => 'Lundi',
			'cards.days.tuesday' => 'Mardi',
			'cards.days.wednesday' => 'Mercredi',
			'cards.days.thursday' => 'Jeudi',
			'cards.days.friday' => 'Vendredi',
			'cards.days.saturday' => 'Samedi',
			'cards.days.sunday' => 'Dimanche',
			'cards.months.jan' => 'Jan',
			'cards.months.feb' => 'Fév',
			'cards.months.mar' => 'Mar',
			'cards.months.apr' => 'Avr',
			'cards.months.may' => 'Mai',
			'cards.months.jun' => 'Juin',
			'cards.months.jul' => 'Juil',
			'cards.months.aug' => 'Aoû',
			'cards.months.sep' => 'Sep',
			'cards.months.oct' => 'Oct',
			'cards.months.nov' => 'Nov',
			'cards.months.dec' => 'Déc',
			'cards.transaction_status.authorization' => 'Autorisation',
			'cards.transaction_status.completed' => 'Terminé',
			'cards.transaction_status.refunded' => 'Remboursé',
			'cards.transaction_status.failed' => 'Échoué',
			'cards.card_pin.title' => 'PIN de Carte',
			'cards.card_pin.error_loading' => 'Erreur lors du chargement du PIN',
			'cards.card_pin.attention' => 'Attention',
			'cards.card_pin.pin_required' => 'Le PIN est requis pour les retraits aux guichets automatiques ou les transactions hors ligne.',
			'cards.card_pin.do_not_share' => 'Pour protéger la sécurité de votre carte, ne partagez pas votre PIN avec d\'autres.',
			'cards.card_pin.change_limit' => 'Le code PIN ne peut être modifié qu\'une fois tous les 6 mois.',
			'cards.card_pin.change_pin' => 'Changer le PIN',
			'cards.transaction_detail.title' => 'Détails de la Transaction',
			'cards.transaction_detail.no_details' => 'Aucun détail de transaction disponible',
			'cards.transaction_detail.retry' => 'Réessayer',
			'cards.transaction_detail.session_expired' => 'Session expirée',
			'cards.transaction_detail.payment_account' => 'Compte de Paiement',
			'cards.transaction_detail.payment_method' => 'Méthode de Paiement',
			'cards.transaction_detail.credit_account' => 'Compte de Crédit',
			'cards.transaction_detail.transaction_events' => 'Événements de Transaction',
			'cards.transaction_detail.date' => 'Date',
			'cards.transaction_detail.card_number' => 'Numéro de Carte',
			'cards.transaction_detail.mcc' => 'MCC',
			'cards.transaction_detail.eating_place' => 'Lieu de Repas',
			'cards.transaction_detail.type' => 'Type',
			'cards.transaction_detail.channel' => 'Canal',
			'cards.transaction_detail.merchant_country' => 'Pays du Commerçant',
			'cards.transaction_detail.transaction_id' => 'ID de Transaction',
			'cards.transaction_detail.principal' => 'Principal',
			'cards.transaction_detail.reversal' => 'Inversion',
			'cards.transaction_detail.refund' => 'Remboursement',
			'cards.card_actions.apply_physical' => 'Demander une Carte Physique',
			'cards.card_actions.apply_physical_subtitle' => 'Enregistrez votre carte physique en ligne\nPrend en charge les retraits aux guichets automatiques\net les transactions POS',
			'cards.card_actions.apply_virtual' => 'Demander une Carte Virtuelle',
			'cards.card_actions.apply_virtual_subtitle' => 'Demandez une carte virtuelle en ligne',
			'cards.card_actions.bind_physical' => 'Lier une Carte Physique',
			'cards.card_actions.bind_physical_subtitle' => 'Activez une carte obtenue auprès d\'un\nagent hors ligne',
			'bottom_nav.home' => 'Accueil',
			'bottom_nav.card' => 'Carte',
			'bottom_nav.benefits' => 'Avantages',
			'bottom_nav.hub' => 'Centre',
			'hub.categories.popular' => 'Populaire',
			'hub.categories.card' => 'Carte',
			'hub.categories.transaction' => 'Transaction',
			'hub.categories.support' => 'Support',
			'hub.items.p2p' => 'P2P',
			'hub.items.referral' => 'Parrainage',
			'hub.items.gift' => 'Cadeau',
			'hub.items.vouchers' => 'Bons',
			'hub.items.credit' => 'Crédit',
			'hub.items.withdraw' => 'Retirer',
			'hub.items.apply' => 'Postuler',
			'hub.items.priority' => 'Priorité',
			'hub.items.deposit' => 'Dépôt',
			'hub.items.earn' => 'Gagner',
			'hub.items.send' => 'Envoyer',
			'hub.items.receive' => 'Recevoir',
			'hub.items.scan' => 'Scanner',
			'hub.items.convert' => 'Convertir',
			'hub.items.alert' => 'Alerte',
			'hub.items.help' => 'Aide',
			'hub.items.community' => 'Communauté',
			'hub.items.chat' => 'Chat',
			'hub.coming_soon' => 'Bientôt disponible',
			'hub.got_it' => 'Compris',
			'hub.working_hard' => 'Nous travaillons dur pour vous apporter cette fonctionnalité bientôt. Restez à l\'écoute pour les mises à jour !',
			_ => null,
		} ?? switch (path) {
			'success_screen.payment_to' => 'Paiement à',
			'success_screen.amount' => 'Montant',
			'success_screen.transition_info' => 'Informations de Transaction',
			'success_screen.view_details' => 'Voir les détails de votre transaction',
			'success_screen.back_home' => 'Retour à l\'Accueil',
			'benefits.title' => 'Avantages',
			'benefits.send_amount' => 'Montant à Envoyer',
			'benefits.share_qr' => 'Partager le Code QR',
			'benefits.hot_picks' => 'Sélections Populaires',
			'benefits.refer_earn' => 'Parrainer\n& Gagner',
			'benefits.commission' => 'Jusqu\'à 40%\nCommission!',
			'benefits.total_earned' => 'Total Gagné (USDT)',
			'benefits.friends_referred' => 'Amis Parrainés',
			'benefits.exclusive_offers' => 'Offres Exclusives',
			'benefits.limited_sale' => 'Vente Limitée\n30% de réduction',
			'benefits.lets_invite' => 'Inviter',
			'benefits.referral_challenge' => 'Défi de\nParrainage',
			'benefits.limited_offer' => 'Offre Limitée',
			'benefits.use_p2p' => 'Utiliser P2P',
			'benefits.get_free' => 'Obtenir Gratuitement',
			'benefits.card' => 'Carte',
			'benefits.p2p_desc' => 'Offre à durée limitée pour obtenir\nnotre Carte Blonix GRATUITEMENT!',
			'benefits.last_period' => 'Dernière Période: 25 - 12 - 2025',
			'apply_card.title' => 'Commande de Demande de Carte',
			'apply_card.in_progress' => 'En Cours',
			'apply_card.in_progress_desc' => 'Votre demande est en cours de traitement, vous recevrez une mise à jour bientôt',
			'apply_card.back_home' => 'Retour à l\'Accueil',
			'apply_card.success' => 'Demande Réussie',
			'apply_card.success_desc' => 'Votre demande est complétée avec succès,\nvous pouvez commencer à utiliser votre Carte BLONIX',
			'apply_card.view_card' => 'Voir la Carte',
			'apply_card.billing_address' => 'Adresse de Facturation',
			'apply_card.postal_address' => 'Adresse Postale',
			'apply_card.country_region' => 'Pays ou Région',
			'apply_card.search' => 'Rechercher',
			'apply_card.start_typing' => 'Commencez à taper pour rechercher',
			'apply_card.title_label' => 'Titre',
			'apply_card.first_name' => 'Prénom',
			'apply_card.last_name' => 'Nom de Famille',
			'apply_card.city' => 'Ville (Anglais)',
			'apply_card.province' => 'Province/État',
			'apply_card.email' => 'Email',
			'apply_card.required' => 'Requis',
			'apply_card.invalid_email' => 'Email invalide',
			'apply_card.address_label' => 'Adresse (Anglais)',
			'apply_card.postal_code' => 'Code Postal',
			'apply_card.phone_number' => 'Numéro de Téléphone',
			'apply_card.continue_btn' => 'Continuer',
			'apply_card.pay' => 'Payer',
			'apply_card.type' => 'Type',
			'apply_card.virtual_card' => 'Carte Virtuelle',
			'apply_card.physical_card' => 'Carte Physique',
			'apply_card.subtotal' => 'Sous-total',
			'apply_card.promo_code' => 'Code Promo',
			'apply_card.enter_promo' => 'Entrer le code promo',
			'apply_card.discount' => 'Réduction',
			'apply_card.total' => 'Total',
			'apply_card.add_billing_err' => 'Veuillez ajouter une adresse de facturation',
			'apply_card.add_postal_err' => 'Veuillez ajouter une adresse postale',
			'apply_card.success_msg' => 'Demande de carte soumise avec succès',
			'apply_card.add_billing_address' => 'Veuillez ajouter une adresse de facturation',
			'apply_card.add_postal_address' => 'Veuillez ajouter une adresse postale',
			'apply_card.auth_token_missing' => 'Token d\'authentification manquant',
			'apply_card.user_email_missing' => 'Email utilisateur manquant. Veuillez mettre à jour le profil ou l\'entrer dans l\'adresse de facturation.',
			'apply_card.something_went_wrong' => 'Quelque chose s\'est mal passé',
			'common.retry' => 'Réessayer',
			'common.unknown' => 'Inconnu',
			'common.copied_to_clipboard' => 'Copié dans le presse-papiers',
			'common.error' => 'Erreur',
			'common.ok' => 'OK',
			'common.gallery' => 'Galerie',
			'common.camera' => 'Caméra',
			'common.share' => 'Partager',
			'common.save' => 'Enregistrer',
			'common.more' => 'Plus',
			'common.failed_to_pick_image' => 'Échec de la sélection de l\'image',
			'common.email_not_found' => 'E-mail introuvable',
			'common.email_session_lost' => 'Session e-mail perdue',
			'common.please_enter_email' => 'Veuillez entrer votre e-mail',
			'common.error_prefix' => 'Erreur',
			'common.image_saved_to_gallery' => 'Image enregistrée dans la galerie',
			'common.failed_to_save_image' => 'Échec de l\'enregistrement de l\'image',
			'common.passwords_do_not_match' => 'Les mots de passe ne correspondent pas',
			'common.session_expired' => 'Session expirée',
			'common.nickname_cannot_be_empty' => 'Le surnom ne peut pas être vide',
			'common.approved' => 'Approuvé',
			'common.new_password_length' => 'Le nouveau mot de passe doit contenir au moins 6 caractères',
			'deposit.deposit_usd' => 'Déposer USD',
			'deposit.select_method' => 'Sélectionner une Méthode',
			'deposit.deposited_note' => 'Les USD déposés ne sont pas disponibles pour retrait',
			'deposit.on_chain_deposit' => 'Dépôt sur Chaîne',
			'deposit.binance_pay' => 'Binance Pay',
			'deposit.network' => 'Réseau',
			'deposit.share' => 'Partager',
			'deposit.select_network' => 'Sélectionner le Réseau',
			'deposit.fee' => 'Frais',
			'deposit.est_arrival' => 'Arrivée estimée',
			'deposit.address' => 'Adresse',
			'deposit.address_copied' => 'Adresse copiée dans le presse-papiers',
			'deposit.minimum_deposit' => 'Dépôt Minimum',
			'deposit.contract_address' => 'Adresse du Contrat',
			'deposit.send_only_network' => 'Envoyez uniquement les actifs {network} à cette adresse. Envoyer d\'autres actifs peut entraîner une perte permanente.',
			'send.scan_qr_code' => 'Scanner le Code QR',
			'send.scan_qr_to_transfer' => 'Scannez le code QR pour transférer',
			'send.receive' => 'Recevoir',
			'send.gallery' => 'Galerie',
			'send.select_country' => 'Sélectionner le Pays',
			'send.bank_account' => 'Compte Bancaire',
			'send.country_region' => 'Pays/Région',
			'send.next' => 'Suivant',
			'send.set_amount' => 'Définir le Montant',
			'send.continue_action' => 'Continuer',
			'send.share_qr_code' => 'Partager le Code QR',
			'send.scan_to_pay' => 'Scannez avec l\'application Blonix pour payer',
			'send.receive_crypto_wallet' => 'Recevez des cryptos des utilisateurs Blonix dans votre portefeuille',
			'send.receive_crypto_pay' => 'Recevez des cryptos de l\'application Blonix pour payer',
			'send.edit_amount' => 'Modifier le Montant',
			'send.add_recipient' => 'Ajouter un Destinataire',
			'send.recipient_name' => 'Nom du Destinataire',
			'send.enter_name' => 'Entrez le Nom',
			'send.bank_name' => 'Nom de la Banque',
			'send.enter_bank_name' => 'Entrez le Nom de la Banque',
			'send.swift_code' => 'Code SWIFT',
			'send.enter_swift_code' => 'Entrez le Code SWIFT',
			'send.account_number' => 'Numéro de Compte',
			'send.enter_account_number' => 'Entrez le Numéro de Compte',
			'send.share_labels.save' => 'Enregistrer',
			'send.share_labels.x' => 'X',
			'send.share_labels.telegram' => 'Telegram',
			'send.share_labels.whatsapp' => 'WhatsApp',
			'send.share_labels.more' => 'Plus',
			'send.qr_default_title' => 'BLONIX',
			'send.qr_default_subtitle' => 'Enregistrer',
			'send.payment_qr_code_subject' => 'Code QR de paiement BLONIX',
			'send.pay_me_via_blonix' => 'Payez-moi {amount} {tokenSymbol} via BLONIX',
			'referral.invite_friends' => 'Inviter des Amis',
			'referral.invite_now' => 'Inviter Maintenant',
			'referral.how_to_refer' => 'Comment Parrainer',
			'referral.refer_earn_up_to' => 'Parrainer et Gagner Jusqu\'à \n',
			'referral.commission_label' => 'Commission',
			'referral.share_referral_link' => 'Partagez votre lien de parrainage et commencez à gagner des récompenses USDT',
			'referral.claim' => 'Réclamer',
			'referral.ready_to_claim' => 'Prêt à Réclamer',
			'referral.referral_code' => 'Code de Parrainage',
			'referral.referral_link' => 'Lien de Parrainage',
			'referral.referral_rules' => 'Règles de Parrainage',
			'referral.rules.how_to_refer_title' => 'Comment parrainer avec succès',
			'referral.rules.how_to_refer_content' => 'Vos amis doivent utiliser votre lien de parrainage unique ou entrer votre ID de parrainage lors de l\'inscription pour établir un parrainage réussi. Une fois le parrainage effectué, il ne peut pas être modifié. Une relation de parrainage ne peut pas être établie après que les utilisateurs sont déjà inscrits.',
			'referral.rules.how_to_earn_title' => 'Comment gagner une commission',
			'referral.rules.how_to_earn_content' => 'Parrainez un ami et vous recevrez immédiatement une commission lorsqu\'il activera sa carte. Vous gagnerez également des commissions continues sur ses transactions, réglées après 30 jours.\n\nDe plus, nous proposons un programme de parrainage de niveau 2. Vous obtiendrez plus de la commission que votre ami gagne lorsqu\'il parraine d\'autres personnes sans affecter ses gains.',
			'referral.rules.how_to_earn_more_title' => 'Comment gagner plus de commissions',
			'referral.rules.how_to_earn_more_content' => 'Augmentez votre niveau de récompenses pour gagner plus de commission.\n\nInvitez des amis à activer leurs cartes et vérifiez votre niveau à tout moment sur la page Parrainage.',
			'referral.rules.related_statement_title' => 'Déclaration associée',
			'referral.rules.related_statement_content' => 'Nous pouvons modifier les termes et conditions du programme de parrainage à tout moment, veuillez le vérifier régulièrement. Si vous continuez à parrainer des amis après que nous ayons modifié les termes et conditions, cela signifiera que vous avez accepté les nouveaux termes.',
			_ => null,
		};
	}
}
