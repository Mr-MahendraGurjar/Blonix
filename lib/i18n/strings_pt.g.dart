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
class TranslationsPt with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsPt({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.pt,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <pt>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsPt _root = this; // ignore: unused_field

	@override 
	TranslationsPt $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsPt(meta: meta ?? this.$meta);

	// Translations
	@override late final _TranslationsWelcomePt welcome = _TranslationsWelcomePt._(_root);
	@override late final _TranslationsOnboardingPt onboarding = _TranslationsOnboardingPt._(_root);
	@override late final _TranslationsButtonsPt buttons = _TranslationsButtonsPt._(_root);
	@override late final _TranslationsAuthPt auth = _TranslationsAuthPt._(_root);
	@override late final _TranslationsDashboardPt dashboard = _TranslationsDashboardPt._(_root);
	@override late final _TranslationsEarnPt earn = _TranslationsEarnPt._(_root);
	@override late final _TranslationsProfilePt profile = _TranslationsProfilePt._(_root);
	@override late final _TranslationsVerificationPt verification = _TranslationsVerificationPt._(_root);
	@override late final _TranslationsCardDetailPt card_detail = _TranslationsCardDetailPt._(_root);
	@override late final _TranslationsCardSettingsPt card_settings = _TranslationsCardSettingsPt._(_root);
	@override late final _TranslationsLimitsPt limits = _TranslationsLimitsPt._(_root);
	@override late final _TranslationsCloseCardPt close_card = _TranslationsCloseCardPt._(_root);
	@override late final _TranslationsChangeCardNamePt change_card_name = _TranslationsChangeCardNamePt._(_root);
	@override late final _TranslationsBindCardPt bind_card = _TranslationsBindCardPt._(_root);
	@override late final _TranslationsSecurityPt security = _TranslationsSecurityPt._(_root);
	@override late final _TranslationsCreatePasskeyPt create_passkey = _TranslationsCreatePasskeyPt._(_root);
	@override late final _TranslationsCardsPt cards = _TranslationsCardsPt._(_root);
	@override late final _TranslationsBottomNavPt bottom_nav = _TranslationsBottomNavPt._(_root);
	@override late final _TranslationsHubPt hub = _TranslationsHubPt._(_root);
	@override late final _TranslationsSuccessScreenPt success_screen = _TranslationsSuccessScreenPt._(_root);
	@override late final _TranslationsBenefitsPt benefits = _TranslationsBenefitsPt._(_root);
	@override late final _TranslationsApplyCardPt apply_card = _TranslationsApplyCardPt._(_root);
	@override late final _TranslationsCommonPt common = _TranslationsCommonPt._(_root);
	@override late final _TranslationsDepositPt deposit = _TranslationsDepositPt._(_root);
	@override late final _TranslationsSendPt send = _TranslationsSendPt._(_root);
	@override late final _TranslationsReferralPt referral = _TranslationsReferralPt._(_root);
}

// Path: welcome
class _TranslationsWelcomePt implements TranslationsWelcomeEn {
	_TranslationsWelcomePt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bem-vindo ao Blonix';
}

// Path: onboarding
class _TranslationsOnboardingPt implements TranslationsOnboardingEn {
	_TranslationsOnboardingPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsOnboardingPage1Pt page1 = _TranslationsOnboardingPage1Pt._(_root);
	@override late final _TranslationsOnboardingPage2Pt page2 = _TranslationsOnboardingPage2Pt._(_root);
	@override late final _TranslationsOnboardingPage3Pt page3 = _TranslationsOnboardingPage3Pt._(_root);
}

// Path: buttons
class _TranslationsButtonsPt implements TranslationsButtonsEn {
	_TranslationsButtonsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get get_started => 'Começar';
	@override String get login => 'Entrar';
	@override String get continue_action => 'Continuar';
	@override String get sign_up => 'Inscrever-se';
	@override String get register => 'Registrar';
	@override String get send => 'Enviar';
	@override String get deposit => 'Depositar';
	@override String get scan => 'Escanear';
	@override String get earn => 'Ganhar';
	@override String get more => 'Mais';
	@override String get apply_now => 'Aplicar Agora';
	@override String get go_referral => 'Ir para Referências';
	@override String get cancel => 'Cancelar';
	@override String get logout => 'Sair';
	@override String get withdraw => 'Sacar';
}

// Path: auth
class _TranslationsAuthPt implements TranslationsAuthEn {
	_TranslationsAuthPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsAuthSignInPt sign_in = _TranslationsAuthSignInPt._(_root);
	@override late final _TranslationsAuthSignUpPt sign_up = _TranslationsAuthSignUpPt._(_root);
	@override late final _TranslationsAuthLogoutDialogPt logout_dialog = _TranslationsAuthLogoutDialogPt._(_root);
	@override late final _TranslationsAuthBiometricPt biometric = _TranslationsAuthBiometricPt._(_root);
	@override late final _TranslationsAuthForgotPasswordPt forgot_password = _TranslationsAuthForgotPasswordPt._(_root);
	@override late final _TranslationsAuthOtpPt otp = _TranslationsAuthOtpPt._(_root);
	@override late final _TranslationsAuthResetPasswordPt reset_password = _TranslationsAuthResetPasswordPt._(_root);
	@override late final _TranslationsAuthMpinPt mpin = _TranslationsAuthMpinPt._(_root);
	@override late final _TranslationsAuthEnterMpinPt enter_mpin = _TranslationsAuthEnterMpinPt._(_root);
	@override late final _TranslationsAuthForgotMpinPt forgot_mpin = _TranslationsAuthForgotMpinPt._(_root);
	@override late final _TranslationsAuthPhoneLoginPt phone_login = _TranslationsAuthPhoneLoginPt._(_root);
}

// Path: dashboard
class _TranslationsDashboardPt implements TranslationsDashboardEn {
	_TranslationsDashboardPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Meu Painel';
	@override String get total_balance => 'SALDO TOTAL';
	@override String get transaction_history => 'Histórico de Transações';
	@override String get monthly => 'Mensal';
	@override late final _TranslationsDashboardApplyCardPt apply_card = _TranslationsDashboardApplyCardPt._(_root);
	@override late final _TranslationsDashboardPhysicalCardPt physical_card = _TranslationsDashboardPhysicalCardPt._(_root);
	@override late final _TranslationsDashboardTeamUpPt team_up = _TranslationsDashboardTeamUpPt._(_root);
	@override late final _TranslationsDashboardDepositPt deposit = _TranslationsDashboardDepositPt._(_root);
	@override late final _TranslationsDashboardSendPt send = _TranslationsDashboardSendPt._(_root);
}

// Path: earn
class _TranslationsEarnPt implements TranslationsEarnEn {
	_TranslationsEarnPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsEarnWithdrawPt withdraw = _TranslationsEarnWithdrawPt._(_root);
}

// Path: profile
class _TranslationsProfilePt implements TranslationsProfileEn {
	_TranslationsProfilePt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Perfil';
	@override String get loading => 'Carregando...';
	@override late final _TranslationsProfileReferralPt referral = _TranslationsProfileReferralPt._(_root);
	@override late final _TranslationsProfileSecurityPt security = _TranslationsProfileSecurityPt._(_root);
	@override late final _TranslationsProfilePaymentPt payment = _TranslationsProfilePaymentPt._(_root);
	@override late final _TranslationsProfileGeneralPt general = _TranslationsProfileGeneralPt._(_root);
	@override late final _TranslationsProfileActionPt action = _TranslationsProfileActionPt._(_root);
	@override String get change_email => 'Alterar Email';
	@override String get new_email_address => 'Novo Endereço de Email';
	@override String get enter_new_email => 'Digite novo email';
	@override String get otp_code => 'Código OTP';
	@override String get send_otp => 'Enviar OTP';
	@override String get verify_update => 'Verificar e Atualizar';
	@override String get uid => 'UID';
	@override String get set_nickname => 'Definir Apelido';
	@override String get enter_nickname => 'Digite apelido';
	@override String get identity_verification => 'Verificação de Identidade';
	@override String get account_verification => 'Verificação de Conta';
	@override String get save => 'Salvar';
	@override String get delete_account => 'Excluir Conta';
	@override String get profile => 'Perfil';
	@override String get no_nickname => 'Sem Apelido';
	@override String get uid_label => 'UID :';
	@override String get uid_copied => 'UID copiado para a área de transferência';
}

// Path: verification
class _TranslationsVerificationPt implements TranslationsVerificationEn {
	_TranslationsVerificationPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verificação de Conta';
	@override late final _TranslationsVerificationIntroPt intro = _TranslationsVerificationIntroPt._(_root);
	@override late final _TranslationsVerificationFormPt form = _TranslationsVerificationFormPt._(_root);
	@override late final _TranslationsVerificationScanPt scan = _TranslationsVerificationScanPt._(_root);
	@override late final _TranslationsVerificationStepsPt steps = _TranslationsVerificationStepsPt._(_root);
}

// Path: card_detail
class _TranslationsCardDetailPt implements TranslationsCardDetailEn {
	_TranslationsCardDetailPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get expiry_date => 'Data de Validade';
	@override String get card_holder => 'Titular do Cartão';
	@override String get cvv_code => 'Código CVV';
	@override String get virtual_card => 'Cartão Virtual';
	@override String get physical_card => 'Cartão Físico';
}

// Path: card_settings
class _TranslationsCardSettingsPt implements TranslationsCardSettingsEn {
	_TranslationsCardSettingsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configurações';
	@override String get virtual_card => 'Cartão Virtual';
	@override String get physical_card => 'Cartão Físico';
	@override String get card_number_cvv => 'Número do Cartão e CVV';
	@override String get pin_atm => 'PIN / Senha de Saque em ATM';
	@override String get freeze_card => 'Congelar Cartão';
	@override String get limit => 'Limite';
	@override String get change_card_name => 'Alterar Nome do Cartão';
	@override String get close_card => 'Fechar Cartão';
}

// Path: limits
class _TranslationsLimitsPt implements TranslationsLimitsEn {
	_TranslationsLimitsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Limites';
	@override String get non_atm => 'Transações Não-ATM';
	@override String get per_transaction => 'Limite por Transação';
	@override String get daily => 'Limite Diário';
	@override String get monthly => 'Limite Mensal';
	@override String get yearly_limit => 'Limite Anual';
	@override String get failed_to_load => 'Falha ao carregar limites';
}

// Path: close_card
class _TranslationsCloseCardPt implements TranslationsCloseCardEn {
	_TranslationsCloseCardPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Fechar Seu Cartão';
	@override String get attention => 'Atenção:';
	@override String get point_1 => '1. A operação de fechar o cartão é irreversível';
	@override String get point_2 => '2. Será cobrada uma taxa de manuseio de 2 USD para fechar o cartão';
	@override String get point_3 => '3. Observe que antes de fechar o cartão, o saldo do cartão deve ser mantido em 2 USD para pagar a taxa, caso contrário, o fechamento do cartão falhará';
	@override String get confirm => 'Confirmar';
	@override String get closed_successfully => 'Cartão fechado com sucesso';
}

// Path: change_card_name
class _TranslationsChangeCardNamePt implements TranslationsChangeCardNameEn {
	_TranslationsChangeCardNamePt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alterar Nome do Cartão';
	@override String get description => 'Você pode editar o nome deste cartão, digite abaixo';
	@override String get label => 'Nome do Cartão';
	@override String get confirm => 'Confirmar';
	@override String get cancel => 'Cancelar';
}

// Path: bind_card
class _TranslationsBindCardPt implements TranslationsBindCardEn {
	_TranslationsBindCardPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vincular Seu Cartão';
	@override String get activation_code => 'Código de Ativação';
	@override String get activation_code_hint => 'Por favor, Digite';
	@override String get last_four_digits => 'Últimos quatro dígitos do cartão';
	@override String get last_four_digits_hint => 'Por favor, Digite';
	@override String get attention => 'Atenção';
	@override late final _TranslationsBindCardPointsPt points = _TranslationsBindCardPointsPt._(_root);
	@override String get next => 'Próximo';
	@override String get confirm_title => 'Confirmar Vinculação de Cartão';
	@override String get card_details => 'Detalhes do Cartão';
	@override String get card_number => 'Número do Cartão';
	@override String get contact_info => 'Informações de Contato';
	@override String get verify_info => 'Por favor, verifique se todas as informações estão corretas. Após vincular o cartão com sucesso, suas informações serão vinculadas a este cartão.';
	@override String get bind_btn => 'Vincular Cartão';
	@override String get bound_success => 'Cartão vinculado e ativado com sucesso!';
	@override String get failed_card_id => 'Falha ao recuperar ID do cartão';
	@override String get dont_go_back => 'Por favor, não volte até que o processo do cartão seja concluído';
	@override String get exact_4_digits => 'Deve ter exatamente 4 dígitos';
	@override String get billing_req => 'Endereço de cobrança é obrigatório';
}

// Path: security
class _TranslationsSecurityPt implements TranslationsSecurityEn {
	_TranslationsSecurityPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Segurança';
	@override late final _TranslationsSecuritySecurityLevelPt security_level = _TranslationsSecuritySecurityLevelPt._(_root);
	@override late final _TranslationsSecurityAuthenticationMethodsPt authentication_methods = _TranslationsSecurityAuthenticationMethodsPt._(_root);
	@override late final _TranslationsSecurityPhoneAuthenticationPt phone_authentication = _TranslationsSecurityPhoneAuthenticationPt._(_root);
	@override late final _TranslationsSecurityAdvancedSecurityPt advanced_security = _TranslationsSecurityAdvancedSecurityPt._(_root);
	@override late final _TranslationsSecurityAccountManagementPt account_management = _TranslationsSecurityAccountManagementPt._(_root);
}

// Path: create_passkey
class _TranslationsCreatePasskeyPt implements TranslationsCreatePasskeyEn {
	_TranslationsCreatePasskeyPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Criar Chave de Acesso';
	@override String get no_password_title => 'Nenhuma senha ou código de verificação necessário';
	@override String get no_password_subtitle => 'Acesse sua conta apenas com seu reconhecimento facial ou impressão digital.';
	@override String get more_secure_title => 'Mais seguro que uma senha';
	@override String get more_secure_subtitle => 'Garanta a segurança dos ativos com base no seu dispositivo';
	@override String get cross_device_title => 'Uso entre dispositivos';
	@override String get cross_device_subtitle => 'Use a mesma chave de acesso em seus dispositivos sincronizados.';
	@override String get add_new_passkey => 'Adicionar Nova Chave de Acesso';
}

// Path: cards
class _TranslationsCardsPt implements TranslationsCardsEn {
	_TranslationsCardsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cartões';
	@override String get virtual_card => 'Cartão Virtual';
	@override String get physical_card => 'Cartão Físico';
	@override String get card_balance => 'SALDO DO CARTÃO';
	@override String get no_transactions => 'Ainda não há transações';
	@override String get load_more => 'Carregar Mais';
	@override String get transaction_history => 'Histórico de Transações';
	@override String get yearly => 'Anual';
	@override late final _TranslationsCardsActionsPt actions = _TranslationsCardsActionsPt._(_root);
	@override late final _TranslationsCardsTopUpPt top_up = _TranslationsCardsTopUpPt._(_root);
	@override late final _TranslationsCardsDetailsPt details = _TranslationsCardsDetailsPt._(_root);
	@override late final _TranslationsCardsDaysPt days = _TranslationsCardsDaysPt._(_root);
	@override late final _TranslationsCardsMonthsPt months = _TranslationsCardsMonthsPt._(_root);
	@override late final _TranslationsCardsTransactionStatusPt transaction_status = _TranslationsCardsTransactionStatusPt._(_root);
	@override late final _TranslationsCardsCardPinPt card_pin = _TranslationsCardsCardPinPt._(_root);
	@override late final _TranslationsCardsTransactionDetailPt transaction_detail = _TranslationsCardsTransactionDetailPt._(_root);
	@override late final _TranslationsCardsCardActionsPt card_actions = _TranslationsCardsCardActionsPt._(_root);
}

// Path: bottom_nav
class _TranslationsBottomNavPt implements TranslationsBottomNavEn {
	_TranslationsBottomNavPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get home => 'Início';
	@override String get card => 'Cartão';
	@override String get benefits => 'Benefícios';
	@override String get hub => 'Central';
}

// Path: hub
class _TranslationsHubPt implements TranslationsHubEn {
	_TranslationsHubPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsHubCategoriesPt categories = _TranslationsHubCategoriesPt._(_root);
	@override late final _TranslationsHubItemsPt items = _TranslationsHubItemsPt._(_root);
	@override String get coming_soon => 'Em breve';
	@override String get got_it => 'Entendi';
	@override String get working_hard => 'Estamos trabalhando duro para trazer este recurso em breve. Fique atento às atualizações!';
}

// Path: success_screen
class _TranslationsSuccessScreenPt implements TranslationsSuccessScreenEn {
	_TranslationsSuccessScreenPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get payment_to => 'Pagamento para';
	@override String get amount => 'Valor';
	@override String get transition_info => 'Informações de Transição';
	@override String get view_details => 'Ver detalhes da sua transição';
	@override String get back_home => 'Voltar ao Início';
}

// Path: benefits
class _TranslationsBenefitsPt implements TranslationsBenefitsEn {
	_TranslationsBenefitsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Benefícios';
	@override String get send_amount => 'Valor a Enviar';
	@override String get share_qr => 'Compartilhar Código QR';
	@override String get hot_picks => 'Destaques';
	@override String get refer_earn => 'Indicar\n& Ganhar';
	@override String get commission => 'Até 40%\nComissão!';
	@override String get total_earned => 'Total Ganho (USDT)';
	@override String get friends_referred => 'Amigos Indicados';
	@override String get exclusive_offers => 'Ofertas Exclusivas';
	@override String get limited_sale => 'Venda Limitada \n30% de desconto';
	@override String get lets_invite => 'Vamos Convidar';
	@override String get referral_challenge => 'Desafio de\nIndicações';
	@override String get limited_offer => 'Oferta Limitada';
	@override String get use_p2p => 'Usar P2P';
	@override String get get_free => 'Obter Grátis';
	@override String get card => 'Cartão';
	@override String get p2p_desc => 'Oferta por tempo limitado para obter\nnosso Cartão Blonix GRÁTIS!';
	@override String get last_period => 'Último Período: 25 - 12 - 2025';
}

// Path: apply_card
class _TranslationsApplyCardPt implements TranslationsApplyCardEn {
	_TranslationsApplyCardPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pedido de Aplicação de Cartão';
	@override String get in_progress => 'Em Progresso';
	@override String get in_progress_desc => 'Sua aplicação está em processo, você receberá uma atualização em breve';
	@override String get back_home => 'Voltar ao Início';
	@override String get success => 'Aplicação Bem-Sucedida';
	@override String get success_desc => 'Sua aplicação foi concluída com sucesso,\nvocê pode começar a usar seu Cartão BLONIX';
	@override String get view_card => 'Ver Cartão';
	@override String get billing_address => 'Endereço de Cobrança';
	@override String get postal_address => 'Endereço Postal';
	@override String get country_region => 'País ou Região';
	@override String get search => 'Pesquisar';
	@override String get start_typing => 'Comece a digitar para pesquisar';
	@override String get title_label => 'Título';
	@override String get first_name => 'Primeiro Nome';
	@override String get last_name => 'Sobrenome';
	@override String get city => 'Cidade (Inglês)';
	@override String get province => 'Província/Estado';
	@override String get email => 'Email';
	@override String get required => 'Obrigatório';
	@override String get invalid_email => 'Email inválido';
	@override String get address_label => 'Endereço (Inglês)';
	@override String get postal_code => 'Código Postal';
	@override String get phone_number => 'Número de Telefone';
	@override String get continue_btn => 'Continuar';
	@override String get pay => 'Pagar';
	@override String get type => 'Tipo';
	@override String get virtual_card => 'Cartão Virtual';
	@override String get physical_card => 'Cartão Físico';
	@override String get subtotal => 'Subtotal';
	@override String get promo_code => 'Código Promocional';
	@override String get enter_promo => 'Digite o código promocional';
	@override String get discount => 'Desconto';
	@override String get total => 'Total';
	@override String get add_billing_err => 'Por favor, adicione o endereço de cobrança';
	@override String get add_postal_err => 'Por favor, adicione o endereço postal';
	@override String get success_msg => 'Aplicação de cartão enviada com sucesso';
	@override String get add_billing_address => 'Por favor, adicione o endereço de cobrança';
	@override String get add_postal_address => 'Por favor, adicione o endereço postal';
	@override String get auth_token_missing => 'Token de autenticação ausente';
	@override String get user_email_missing => 'Email do usuário ausente. Por favor, atualize o perfil ou digite no endereço de cobrança.';
	@override String get something_went_wrong => 'Algo deu errado';
}

// Path: common
class _TranslationsCommonPt implements TranslationsCommonEn {
	_TranslationsCommonPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get retry => 'Tentar novamente';
	@override String get unknown => 'Desconhecido';
	@override String get copied_to_clipboard => 'Copiado para a área de transferência';
	@override String get error => 'Erro';
	@override String get ok => 'OK';
	@override String get gallery => 'Galeria';
	@override String get camera => 'Câmera';
	@override String get share => 'Compartilhar';
	@override String get save => 'Salvar';
	@override String get more => 'Mais';
	@override String get failed_to_pick_image => 'Falha ao selecionar imagem';
	@override String get email_not_found => 'E-mail não encontrado';
	@override String get email_session_lost => 'Sessão de e-mail perdida';
	@override String get please_enter_email => 'Por favor, digite seu e-mail';
	@override String get error_prefix => 'Erro';
	@override String get image_saved_to_gallery => 'Imagem salva na galeria';
	@override String get failed_to_save_image => 'Falha ao salvar imagem';
	@override String get passwords_do_not_match => 'As senhas não coincidem';
	@override String get session_expired => 'Sessão expirada';
	@override String get nickname_cannot_be_empty => 'O apelido não pode estar vazio';
	@override String get approved => 'Aprovado';
	@override String get new_password_length => 'A nova senha deve ter pelo menos 6 caracteres';
}

// Path: deposit
class _TranslationsDepositPt implements TranslationsDepositEn {
	_TranslationsDepositPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get deposit_usd => 'Depositar USD';
	@override String get select_method => 'Selecionar um Método';
	@override String get deposited_note => 'USD depositado não está disponível para saque';
	@override String get on_chain_deposit => 'Depósito On-Chain';
	@override String get binance_pay => 'Binance Pay';
	@override String get network => 'Rede';
	@override String get share => 'Compartilhar';
	@override String get select_network => 'Selecionar Rede';
	@override String get fee => 'Taxa';
	@override String get est_arrival => 'Chegada estimada';
	@override String get address => 'Endereço';
	@override String get address_copied => 'Endereço copiado para a área de transferência';
	@override String get minimum_deposit => 'Depósito Mínimo';
	@override String get contract_address => 'Endereço do Contrato';
	@override String get send_only_network => 'Envie apenas ativos {network} para este endereço. Enviar outros ativos pode resultar em perda permanente.';
}

// Path: send
class _TranslationsSendPt implements TranslationsSendEn {
	_TranslationsSendPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get scan_qr_code => 'Escanear Código QR';
	@override String get scan_qr_to_transfer => 'Escaneie o código QR para transferir';
	@override String get receive => 'Receber';
	@override String get gallery => 'Galeria';
	@override String get select_country => 'Selecionar País';
	@override String get bank_account => 'Conta Bancária';
	@override String get country_region => 'País/Região';
	@override String get next => 'Próximo';
	@override String get set_amount => 'Definir Valor';
	@override String get continue_action => 'Continuar';
	@override String get share_qr_code => 'Compartilhar Código QR';
	@override String get scan_to_pay => 'Escaneie com o app Blonix para pagar';
	@override String get receive_crypto_wallet => 'Receba cripto de usuários Blonix na sua carteira';
	@override String get receive_crypto_pay => 'Receba cripto do app Blonix para pagar';
	@override String get edit_amount => 'Editar Valor';
	@override String get add_recipient => 'Adicionar Destinatário';
	@override String get recipient_name => 'Nome do Destinatário';
	@override String get enter_name => 'Digite o Nome';
	@override String get bank_name => 'Nome do Banco';
	@override String get enter_bank_name => 'Digite o Nome do Banco';
	@override String get swift_code => 'Código SWIFT';
	@override String get enter_swift_code => 'Digite o Código SWIFT';
	@override String get account_number => 'Número da Conta';
	@override String get enter_account_number => 'Digite o Número da Conta';
	@override late final _TranslationsSendShareLabelsPt share_labels = _TranslationsSendShareLabelsPt._(_root);
	@override String get qr_default_title => 'BLONIX';
	@override String get qr_default_subtitle => 'Salvar';
	@override String get payment_qr_code_subject => 'Código QR de pagamento BLONIX';
	@override String get pay_me_via_blonix => 'Pague-me {amount} {tokenSymbol} via BLONIX';
}

// Path: referral
class _TranslationsReferralPt implements TranslationsReferralEn {
	_TranslationsReferralPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get invite_friends => 'Convidar Amigos';
	@override String get invite_now => 'Convidar Agora';
	@override String get how_to_refer => 'Como Indicar';
	@override String get refer_earn_up_to => 'Indique e Ganhe Até \n';
	@override String get commission_label => 'Comissão';
	@override String get share_referral_link => 'Compartilhe seu link de indicação e comece a ganhar recompensas USDT';
	@override String get claim => 'Reivindicar';
	@override String get ready_to_claim => 'Pronto para Reivindicar';
	@override String get referral_code => 'Código de Indicação';
	@override String get referral_link => 'Link de Indicação';
	@override String get referral_rules => 'Regras de Indicação';
	@override late final _TranslationsReferralRulesPt rules = _TranslationsReferralRulesPt._(_root);
}

// Path: onboarding.page1
class _TranslationsOnboardingPage1Pt implements TranslationsOnboardingPage1En {
	_TranslationsOnboardingPage1Pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Solução de pagamento\ncrypto rápida e fácil.';
	@override String get description => 'Métodos de gastos e gestão financeira\natravés de bancos digitais';
}

// Path: onboarding.page2
class _TranslationsOnboardingPage2Pt implements TranslationsOnboardingPage2En {
	_TranslationsOnboardingPage2Pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Transações seguras\nna ponta dos dedos';
	@override String get description => 'Métodos de gastos e gestão financeira\natravés de bancos digitais';
}

// Path: onboarding.page3
class _TranslationsOnboardingPage3Pt implements TranslationsOnboardingPage3En {
	_TranslationsOnboardingPage3Pt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gerencie seu portfólio\ncrypto facilmente';
	@override String get description => 'Métodos de gastos e gestão financeira\natravés de bancos digitais';
}

// Path: auth.sign_in
class _TranslationsAuthSignInPt implements TranslationsAuthSignInEn {
	_TranslationsAuthSignInPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Entre na sua conta';
	@override String get subtitle => 'Digite seu e-mail e senha para entrar na sua conta';
	@override String get email_hint => 'mailali@gmail.com';
	@override String get email_label => 'E-mail';
	@override String get password_hint => '***********';
	@override String get password_label => 'Senha';
	@override String get forgot_password => 'Esqueceu a senha?';
	@override String get no_account => 'Não tem uma conta? ';
	@override String get or_login_with => 'Ou entre com';
	@override String get google_title => 'Google';
	@override String get phone_title => 'Número de Telefone';
	@override late final _TranslationsAuthSignInValidatorsPt validators = _TranslationsAuthSignInValidatorsPt._(_root);
}

// Path: auth.sign_up
class _TranslationsAuthSignUpPt implements TranslationsAuthSignUpEn {
	_TranslationsAuthSignUpPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Inscrever-se';
	@override String get subtitle => 'Crie uma conta para continuar!';
	@override String get repeat_password_hint => '***********';
	@override String get repeat_password_label => 'Repetir Senha';
	@override String get already_account => 'Já tem uma conta? ';
	@override String get any_referral => 'Alguma Indicação? ';
	@override String get apply_code => 'Aplicar Código';
	@override late final _TranslationsAuthSignUpReferalPt referal = _TranslationsAuthSignUpReferalPt._(_root);
	@override String get or_sign_up_with => 'Ou inscreva-se com';
	@override late final _TranslationsAuthSignUpValidatorsPt validators = _TranslationsAuthSignUpValidatorsPt._(_root);
}

// Path: auth.logout_dialog
class _TranslationsAuthLogoutDialogPt implements TranslationsAuthLogoutDialogEn {
	_TranslationsAuthLogoutDialogPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sair';
	@override String get content => 'Tem certeza de que deseja sair?';
}

// Path: auth.biometric
class _TranslationsAuthBiometricPt implements TranslationsAuthBiometricEn {
	_TranslationsAuthBiometricPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Desbloquear Blonix';
	@override String subtitle({required Object biometricType}) => 'Use ${biometricType} para acessar sua conta';
	@override late final _TranslationsAuthBiometricTypesPt types = _TranslationsAuthBiometricTypesPt._(_root);
	@override String get error_auth => 'Falha na autenticação. Por favor, tente novamente.';
	@override String get error_generic => 'Ocorreu um erro. Por favor, tente novamente.';
	@override String get try_again => 'Tentar Novamente';
}

// Path: auth.forgot_password
class _TranslationsAuthForgotPasswordPt implements TranslationsAuthForgotPasswordEn {
	_TranslationsAuthForgotPasswordPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Esqueci a Senha';
	@override String get subtitle => 'Digite seu e-mail para receber um OTP para redefinição de senha';
	@override String get send_otp => 'Enviar OTP';
}

// Path: auth.otp
class _TranslationsAuthOtpPt implements TranslationsAuthOtpEn {
	_TranslationsAuthOtpPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verificação';
	@override String get subtitle => 'Enviamos o código de verificação para o seu e-mail';
	@override String get validator => 'Por favor, digite um código válido de 6 dígitos';
	@override String get error_missing_password => 'Senha ausente para registro';
}

// Path: auth.reset_password
class _TranslationsAuthResetPasswordPt implements TranslationsAuthResetPasswordEn {
	_TranslationsAuthResetPasswordPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Redefinir Senha';
	@override String get subtitle => 'Digite uma nova senha e entre';
	@override String get new_password_label => 'Nova Senha';
	@override String get confirm_password_label => '*Confirmar Nova Senha';
	@override String get change_button => 'Alterar Senha';
	@override late final _TranslationsAuthResetPasswordValidatorsPt validators = _TranslationsAuthResetPasswordValidatorsPt._(_root);
}

// Path: auth.mpin
class _TranslationsAuthMpinPt implements TranslationsAuthMpinEn {
	_TranslationsAuthMpinPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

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
class _TranslationsAuthEnterMpinPt implements TranslationsAuthEnterMpinEn {
	_TranslationsAuthEnterMpinPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enter mPin';
	@override String get subtitle => 'Enter mPin to get into the app';
	@override String get enter_mpin_label => 'Enter mPin';
	@override String get forgot_mpin => 'Forgot mPin?';
	@override String get pin_required => 'Please enter your 4-digit PIN';
	@override String get invalid_pin => 'Invalid PIN. Please try again.';
}

// Path: auth.forgot_mpin
class _TranslationsAuthForgotMpinPt implements TranslationsAuthForgotMpinEn {
	_TranslationsAuthForgotMpinPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Forgot mPin';
	@override String get subtitle => 'Reset your security PIN using OTP verification';
	@override String get send_otp => 'Send OTP';
	@override String get send_otp_description => 'We\'ll send an OTP to your registered email to reset your PIN';
	@override String get reset_pin => 'Reset Pin';
}

// Path: auth.phone_login
class _TranslationsAuthPhoneLoginPt implements TranslationsAuthPhoneLoginEn {
	_TranslationsAuthPhoneLoginPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Log In via Phone Number';
	@override String get subtitle => 'Enter your phone number to log in to your account';
	@override String get phone_label => 'Phone Number';
	@override String get phone_hint => 'Enter phone number';
	@override String get send_otp => 'Send OTP';
	@override String get no_account => 'Don\'t have an account? ';
	@override String get otp_subtitle => 'We\'ve sent you the verification code on your phone';
	@override late final _TranslationsAuthPhoneLoginValidatorsPt validators = _TranslationsAuthPhoneLoginValidatorsPt._(_root);
}

// Path: dashboard.apply_card
class _TranslationsDashboardApplyCardPt implements TranslationsDashboardApplyCardEn {
	_TranslationsDashboardApplyCardPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get apply_for => 'Solicitar';
	@override String get card_today => 'Cartão Hoje!';
	@override String get subtitle => 'Comece sua jornada de gastos crypto hoje';
	@override String get title => 'Escolher Cartão';
	@override late final _TranslationsDashboardApplyCardVirtualCardPt virtual_card = _TranslationsDashboardApplyCardVirtualCardPt._(_root);
	@override late final _TranslationsDashboardApplyCardPhysicalCardPt physical_card = _TranslationsDashboardApplyCardPhysicalCardPt._(_root);
	@override String get apply_button => 'Solicitar Cartão • ';
	@override String get price => '10 USD';
	@override late final _TranslationsDashboardApplyCardErrorsPt errors = _TranslationsDashboardApplyCardErrorsPt._(_root);
}

// Path: dashboard.physical_card
class _TranslationsDashboardPhysicalCardPt implements TranslationsDashboardPhysicalCardEn {
	_TranslationsDashboardPhysicalCardPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Obtenha seu cartão físico agora!';
	@override String get subtitle => 'Temos mais de 20 cartões para você escolher. Selecione seu cartão agora!';
}

// Path: dashboard.team_up
class _TranslationsDashboardTeamUpPt implements TranslationsDashboardTeamUpEn {
	_TranslationsDashboardTeamUpPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get deal => 'Oferta em Equipe';
	@override String get title => 'Junte-se para\n30% de desconto';
	@override String get subtitle => 'Junte-se aos seus amigos e aproveitem descontos juntos';
}

// Path: dashboard.deposit
class _TranslationsDashboardDepositPt implements TranslationsDashboardDepositEn {
	_TranslationsDashboardDepositPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Depósito';
	@override String get amount_label => 'Valor do Depósito';
	@override String get enter_amount => 'Digite o Valor';
	@override String get min_max_limit => '0.01 USD - 50000 USD';
	@override String get button => 'Enviar Dinheiro';
	@override String get get_code => 'Obter Código';
	@override String get code_subtitle => 'Escaneie o código QR para depositar';
	@override String get copy_address => 'Copiar Endereço';
	@override String get save_image => 'Salvar Imagem';
	@override String get deposit_code_title => 'Código de Depósito';
	@override String get enter_code_label => 'Digite o Código de Depósito';
	@override String get code_hint => 'código';
	@override String get coming_soon => 'Em Breve';
	@override late final _TranslationsDashboardDepositSelectCurrencyPt select_currency = _TranslationsDashboardDepositSelectCurrencyPt._(_root);
}

// Path: dashboard.send
class _TranslationsDashboardSendPt implements TranslationsDashboardSendEn {
	_TranslationsDashboardSendPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enviar para Usuário Blonix';
	@override String get new_recipient => 'Novo Destinatário';
	@override String get recent_recipient => 'Destinatário Recente';
	@override String get no_data => 'Sem Dados';
	@override String get next => 'Próximo';
	@override String get receive => 'Receber';
	@override late final _TranslationsDashboardSendTransferAmountPt transfer_amount = _TranslationsDashboardSendTransferAmountPt._(_root);
	@override String get recipient => 'Destinatário';
	@override String get success_title => 'Enviado com sucesso';
	@override late final _TranslationsDashboardSendSendToBlonixUserPt send_to_blonix_user = _TranslationsDashboardSendSendToBlonixUserPt._(_root);
	@override late final _TranslationsDashboardSendPayoutPt payout = _TranslationsDashboardSendPayoutPt._(_root);
	@override String get add_recipient => 'Adicionar Destinatário';
	@override String get recipient_name => 'Nome do Destinatário';
	@override String get enter_name => 'Digite o Nome';
	@override String get bank_name => 'Nome do Banco';
	@override String get enter_bank_name => 'Digite o Nome do Banco';
	@override String get swift_code => 'Código SWIFT';
	@override String get enter_swift_code => 'Digite o Código SWIFT';
	@override String get account_number => 'Número da Conta';
	@override String get enter_account_number => 'Digite o Número da Conta';
}

// Path: earn.withdraw
class _TranslationsEarnWithdrawPt implements TranslationsEarnWithdrawEn {
	_TranslationsEarnWithdrawPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sacar';
	@override String get enter_amount => 'Digite o Valor';
	@override String get select_network => 'Selecionar Rede';
	@override String get success_title => 'Saque Bem-sucedido';
	@override String get success_subtitle => 'Sua solicitação de saque foi processada com sucesso.';
	@override late final _TranslationsEarnWithdrawOnChainPt on_chain = _TranslationsEarnWithdrawOnChainPt._(_root);
	@override late final _TranslationsEarnWithdrawFiatPt fiat = _TranslationsEarnWithdrawFiatPt._(_root);
}

// Path: profile.referral
class _TranslationsProfileReferralPt implements TranslationsProfileReferralEn {
	_TranslationsProfileReferralPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Referência';
	@override String get subtitle => 'Indique e Ganhe até 40% de Comissão.';
}

// Path: profile.security
class _TranslationsProfileSecurityPt implements TranslationsProfileSecurityEn {
	_TranslationsProfileSecurityPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get header => 'Configurações de Segurança';
	@override String get title => 'Segurança';
	@override String get status => 'Médio';
	@override String get app_lock_desc => 'App Lock suporta desbloqueio biométrico e senha de gestos. Usaremos o método de desbloqueio que você habilitar para verificar suas permissões.';
}

// Path: profile.payment
class _TranslationsProfilePaymentPt implements TranslationsProfilePaymentEn {
	_TranslationsProfilePaymentPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get header => 'Configurações de Pagamento';
	@override String get priority => 'Prioridade de Pagamento';
	@override String get account_priority => 'Prioridade da Conta';
	@override String get low_balance => 'Alerta de Saldo Baixo';
}

// Path: profile.general
class _TranslationsProfileGeneralPt implements TranslationsProfileGeneralEn {
	_TranslationsProfileGeneralPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get header => 'Geral';
	@override String get settings => 'Configurações';
	@override String get language => 'Idioma';
	@override String get support => 'Centro de Suporte';
	@override String get community => 'Comunidade';
	@override String get share => 'Compartilhar';
	@override String get about => 'Sobre Nós';
	@override String get terms_and_conditions => 'Termos e Condições';
	@override String get privacy_policy => 'Política de Privacidade';
}

// Path: profile.action
class _TranslationsProfileActionPt implements TranslationsProfileActionEn {
	_TranslationsProfileActionPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get logout => 'Sair';
}

// Path: verification.intro
class _TranslationsVerificationIntroPt implements TranslationsVerificationIntroEn {
	_TranslationsVerificationIntroPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Prepare-se para ID,\nEscaneamento Facial, Verificação\nde Documentos';
	@override String get id_scan_title => 'Escaneamento de ID';
	@override String get id_scan_desc => 'Por favor, capture uma imagem clara e completa';
	@override String get face_scan_title => 'Escaneamento Facial';
	@override String get face_scan_desc => 'Certifique-se de que sua selfie corresponda claramente à sua foto de ID';
	@override String get button => 'Iniciar Verificação';
}

// Path: verification.form
class _TranslationsVerificationFormPt implements TranslationsVerificationFormEn {
	_TranslationsVerificationFormPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Escanear ID';
	@override String get subtitle => 'Por favor, digite os seguintes detalhes';
	@override String get first_name => 'Nome';
	@override String get last_name => 'Sobrenome';
	@override String get dob => 'Data de Nascimento';
	@override String get nationality => 'Nacionalidade';
	@override String get id_type => 'Tipo de ID';
	@override String get id_number => 'Número de ID';
	@override String get address => 'Endereço';
	@override String get city => 'Cidade';
	@override String get country => 'País';
	@override String get post_code => 'Código Postal';
	@override late final _TranslationsVerificationFormHintPt hint = _TranslationsVerificationFormHintPt._(_root);
	@override String get button => 'Continuar';
}

// Path: verification.scan
class _TranslationsVerificationScanPt implements TranslationsVerificationScanEn {
	_TranslationsVerificationScanPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title_id => 'Escanear ID';
	@override String get desc_id => 'Por favor, capture uma imagem clara e completa';
	@override String get title_face => 'Escaneamento Facial';
	@override String get desc_face => 'Certifique-se de que sua selfie corresponda claramente à sua foto de ID';
	@override String get step_front => 'Lado da Frente';
	@override String get step_back => 'Lado Traseiro';
	@override String get upload_hint => 'Carregue uma foto clara da frente do seu ID';
	@override String get confirm => 'Gostaria de continuar com a imagem?';
	@override String get capture_image => 'Capturar Imagem';
	@override String get capture_face => 'Capturar Rosto';
	@override String get take_again => 'Tirar Novamente';
	@override String get continue_action => 'Continuar';
	@override String get upload_id_back => 'Por favor, faça upload da imagem do verso do documento de identidade';
	@override String get upload_id_front => 'Por favor, faça upload da imagem da frente do documento de identidade';
}

// Path: verification.steps
class _TranslationsVerificationStepsPt implements TranslationsVerificationStepsEn {
	_TranslationsVerificationStepsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get follow_steps => 'Siga os passos para verificar sua conta';
	@override String get personal_information => 'Informações pessoais';
	@override String get kContinue => 'Continuar';
	@override String get start_over => 'Começar de novo';
	@override String get go_to_home => 'Ir para Início';
	@override String get liveness_check => 'Verificação de Vida';
	@override String get follow_instructions => 'Por favor, siga as instruções na tela.';
	@override String get camera => 'Câmera';
	@override String get gallery => 'Galeria';
	@override String get coming_soon => 'Em Breve';
	@override String get step_coming_soon => 'Passo {currentStep} Em Breve';
	@override String get verified => 'Verificado';
	@override String get in_progress => 'Em Andamento';
	@override String get rejected => 'Rejeitado';
	@override String get verified_success => 'Sua identidade foi verificada com sucesso.';
	@override String get verification_under_process => 'A verificação está em processo, notificaremos você em breve';
	@override String get verification_rejected => 'Sua verificação foi rejeitada. Por favor, entre em contato com o suporte para assistência.';
	@override String get facial_recognition => 'Reconhecimento Facial';
	@override String get continue_action => 'Continuar';
	@override String get kyc_submitted_successfully => 'KYC enviado com sucesso';
}

// Path: bind_card.points
class _TranslationsBindCardPointsPt implements TranslationsBindCardPointsEn {
	_TranslationsBindCardPointsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get p1 => '1. Após vincular o cartão, ele será ativado automaticamente. Por favor, recarregue antes de usar para evitar falha na transação devido a saldo insuficiente e acionamento do controle de risco.';
	@override String get p2 => '2. Por favor, confirme se as informações estão corretas. Após adicionar o cartão com sucesso, suas informações de verificação serão vinculadas a este cartão.';
	@override String get p3 => '3. O código de ativação está na embalagem. Por favor, não descarte a embalagem antes da ativação!';
}

// Path: security.security_level
class _TranslationsSecuritySecurityLevelPt implements TranslationsSecuritySecurityLevelEn {
	_TranslationsSecuritySecurityLevelPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nível de Segurança';
	@override String get subtitle => 'Melhore a segurança da sua conta';
}

// Path: security.authentication_methods
class _TranslationsSecurityAuthenticationMethodsPt implements TranslationsSecurityAuthenticationMethodsEn {
	_TranslationsSecurityAuthenticationMethodsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Métodos de Autenticação';
	@override String get passkey => 'Chave de Acesso';
	@override String get google_authenticator => 'Google Authenticator';
	@override String get email => 'E-mail';
	@override String get phone => 'Telefone';
}

// Path: security.phone_authentication
class _TranslationsSecurityPhoneAuthenticationPt implements TranslationsSecurityPhoneAuthenticationEn {
	_TranslationsSecurityPhoneAuthenticationPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get add_phone_number => 'Adicionar número de telefone';
	@override String get change_phone_number => 'Alterar número de telefone';
	@override String get no_phone_number => 'Nenhum número de telefone adicionado';
	@override String get phone_number_label => 'Número de Telefone';
	@override String get phone_number_hint => 'Digite o número de telefone';
	@override String get phone_required => 'Por favor, insira seu número de telefone';
	@override String get phone_invalid => 'Por favor, insira um número de telefone válido';
	@override String get verify_update => 'Verificar e Atualizar';
}

// Path: security.advanced_security
class _TranslationsSecurityAdvancedSecurityPt implements TranslationsSecurityAdvancedSecurityEn {
	_TranslationsSecurityAdvancedSecurityPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Segurança Avançada';
	@override String get devices => 'Dispositivos';
	@override String get change_password => 'Alterar Senha';
	@override String get app_lock => 'Bloqueio do App';
	@override String get card_privacy_control => 'Controle de Privacidade do Cartão';
	@override String get device => 'Dispositivo';
	@override String get no_devices_found => 'Nenhum dispositivo encontrado';
	@override String get device_warning => 'Se você detectar alguma atividade incomum, atualize sua senha imediatamente para garantir a segurança da conta. Após a atualização, você será desconectado de todos os dispositivos.';
	@override String get remove_device_confirm => 'Tem certeza de que deseja remover este dispositivo? Esta ação não pode ser desfeita.';
	@override String get remove_device => 'Remover Dispositivo';
	@override String get removing => 'Removendo...';
	@override String get remove => 'Remover';
	@override String get logout_from_all_devices => 'Sair de todos os dispositivos';
	@override String get app_lock_desc => 'O bloqueio do aplicativo suporta desbloqueio biométrico e senha de gesto. Usaremos o método de desbloqueio que você habilitar para verificar suas permissões.';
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
class _TranslationsSecurityAccountManagementPt implements TranslationsSecurityAccountManagementEn {
	_TranslationsSecurityAccountManagementPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gestão da Conta';
	@override String get account_enabled => 'Conta Habilitada';
	@override String get delete_account => 'Excluir Conta';
}

// Path: cards.actions
class _TranslationsCardsActionsPt implements TranslationsCardsActionsEn {
	_TranslationsCardsActionsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get top_up => 'Recarregar';
	@override String get view => 'Ver';
	@override String get settings => 'Configurações';
	@override String get new_card => 'Novo Cartão';
}

// Path: cards.top_up
class _TranslationsCardsTopUpPt implements TranslationsCardsTopUpEn {
	_TranslationsCardsTopUpPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Recarregar';
	@override String get amount_label => 'Valor do Recarga';
	@override String get min_amount => 'Mín. 10 USD';
	@override String get fees => 'Taxas';
	@override String get received_amount => 'Valor Recebido';
	@override String get confirm => 'Confirmar';
	@override String get max => 'Máx';
	@override String get success => 'Depósito Bem-Sucedido';
	@override String get error_generic => 'Algo deu errado';
}

// Path: cards.details
class _TranslationsCardsDetailsPt implements TranslationsCardsDetailsEn {
	_TranslationsCardsDetailsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Detalhes do Cartão';
	@override String get security_info_title => 'Informações de Segurança';
	@override String get security_info_desc => 'Esses detalhes são recuperados com segurança e são visíveis apenas até você sair desta tela.';
	@override String get copy_number => 'Número do Cartão';
	@override String get copy_expiry => 'Data de Validade';
	@override String get copy_cvv => 'Código CVV';
	@override String copied_success({required Object label}) => '${label} copiado para a área de transferência';
}

// Path: cards.days
class _TranslationsCardsDaysPt implements TranslationsCardsDaysEn {
	_TranslationsCardsDaysPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get monday => 'Segunda-feira';
	@override String get tuesday => 'Terça-feira';
	@override String get wednesday => 'Quarta-feira';
	@override String get thursday => 'Quinta-feira';
	@override String get friday => 'Sexta-feira';
	@override String get saturday => 'Sábado';
	@override String get sunday => 'Domingo';
}

// Path: cards.months
class _TranslationsCardsMonthsPt implements TranslationsCardsMonthsEn {
	_TranslationsCardsMonthsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get jan => 'Jan';
	@override String get feb => 'Fev';
	@override String get mar => 'Mar';
	@override String get apr => 'Abr';
	@override String get may => 'Mai';
	@override String get jun => 'Jun';
	@override String get jul => 'Jul';
	@override String get aug => 'Ago';
	@override String get sep => 'Set';
	@override String get oct => 'Out';
	@override String get nov => 'Nov';
	@override String get dec => 'Dez';
}

// Path: cards.transaction_status
class _TranslationsCardsTransactionStatusPt implements TranslationsCardsTransactionStatusEn {
	_TranslationsCardsTransactionStatusPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get authorization => 'Autorização';
	@override String get completed => 'Concluído';
	@override String get refunded => 'Reembolsado';
	@override String get failed => 'Falhou';
}

// Path: cards.card_pin
class _TranslationsCardsCardPinPt implements TranslationsCardsCardPinEn {
	_TranslationsCardsCardPinPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'PIN do Cartão';
	@override String get error_loading => 'Erro ao carregar PIN';
	@override String get attention => 'Atenção';
	@override String get pin_required => 'PIN é necessário para saques em caixas eletrônicos ou transações offline.';
	@override String get do_not_share => 'Para proteger a segurança do seu cartão, não compartilhe seu PIN com outros.';
	@override String get change_limit => 'O código PIN pode ser alterado apenas uma vez a cada 6 meses.';
	@override String get change_pin => 'Alterar PIN';
}

// Path: cards.transaction_detail
class _TranslationsCardsTransactionDetailPt implements TranslationsCardsTransactionDetailEn {
	_TranslationsCardsTransactionDetailPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Detalhes da Transação';
	@override String get no_details => 'Nenhum detalhe de transação disponível';
	@override String get retry => 'Tentar novamente';
	@override String get session_expired => 'Sessão expirada';
	@override String get payment_account => 'Conta de Pagamento';
	@override String get payment_method => 'Método de Pagamento';
	@override String get credit_account => 'Conta de Crédito';
	@override String get transaction_events => 'Eventos da Transação';
	@override String get date => 'Data';
	@override String get card_number => 'Número do Cartão';
	@override String get mcc => 'MCC';
	@override String get eating_place => 'Local de Refeição';
	@override String get type => 'Tipo';
	@override String get channel => 'Canal';
	@override String get merchant_country => 'País do Comerciante';
	@override String get transaction_id => 'ID da Transação';
	@override String get principal => 'Principal';
	@override String get reversal => 'Reversão';
	@override String get refund => 'Reembolso';
}

// Path: cards.card_actions
class _TranslationsCardsCardActionsPt implements TranslationsCardsCardActionsEn {
	_TranslationsCardsCardActionsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get apply_physical => 'Solicitar Cartão Físico';
	@override String get apply_physical_subtitle => 'Registre seu cartão físico online\nSuporta saques em caixas eletrônicos e\ntransações POS';
	@override String get apply_virtual => 'Solicitar Cartão Virtual';
	@override String get apply_virtual_subtitle => 'Solicite um cartão virtual online';
	@override String get bind_physical => 'Vincular Cartão Físico';
	@override String get bind_physical_subtitle => 'Ative um cartão obtido de um\nagente offline';
}

// Path: hub.categories
class _TranslationsHubCategoriesPt implements TranslationsHubCategoriesEn {
	_TranslationsHubCategoriesPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get popular => 'Popular';
	@override String get card => 'Cartão';
	@override String get transaction => 'Transação';
	@override String get support => 'Suporte';
}

// Path: hub.items
class _TranslationsHubItemsPt implements TranslationsHubItemsEn {
	_TranslationsHubItemsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get p2p => 'P2P';
	@override String get referral => 'Indicação';
	@override String get gift => 'Presente';
	@override String get vouchers => 'Vales';
	@override String get credit => 'Crédito';
	@override String get withdraw => 'Sacar';
	@override String get apply => 'Aplicar';
	@override String get priority => 'Prioridade';
	@override String get deposit => 'Depósito';
	@override String get earn => 'Ganhar';
	@override String get send => 'Enviar';
	@override String get receive => 'Receber';
	@override String get scan => 'Escanear';
	@override String get convert => 'Converter';
	@override String get alert => 'Alerta';
	@override String get help => 'Ajuda';
	@override String get community => 'Comunidade';
	@override String get chat => 'Chat';
}

// Path: send.share_labels
class _TranslationsSendShareLabelsPt implements TranslationsSendShareLabelsEn {
	_TranslationsSendShareLabelsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get save => 'Salvar';
	@override String get x => 'X';
	@override String get telegram => 'Telegram';
	@override String get whatsapp => 'WhatsApp';
	@override String get more => 'Mais';
}

// Path: referral.rules
class _TranslationsReferralRulesPt implements TranslationsReferralRulesEn {
	_TranslationsReferralRulesPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get how_to_refer_title => 'Como indicar com sucesso';
	@override String get how_to_refer_content => 'Seus amigos precisam usar seu link de indicação exclusivo ou inserir seu ID de indicação durante o registro para estabelecer uma indicação bem-sucedida. Uma vez feita a indicação, ela não pode ser alterada. Uma relação de indicação não pode ser estabelecida após os usuários já estarem registrados.';
	@override String get how_to_earn_title => 'Como ganhar comissão';
	@override String get how_to_earn_content => 'Indique um amigo e você receberá comissão imediatamente quando ele ativar o cartão. Você também ganhará comissões contínuas em suas transações, liquidadas após 30 dias.\n\nAlém disso, oferecemos um programa de indicação de Nível 2. Você receberá mais da comissão que seu amigo ganha quando ele indicar outros, sem afetar seus ganhos.';
	@override String get how_to_earn_more_title => 'Como ganhar mais comissões';
	@override String get how_to_earn_more_content => 'Aumente seu nível de recompensas para ganhar mais comissão.\n\nConvide amigos para ativar seus cartões e verifique seu nível a qualquer momento na página de Indicação.';
	@override String get related_statement_title => 'Declaração relacionada';
	@override String get related_statement_content => 'Podemos alterar os termos e condições do programa de indicação a qualquer momento, certifique-se de verificá-lo regularmente. Se você continuar indicando amigos após termos feito alterações nos termos e condições, significará que você aceitou os novos termos.';
}

// Path: auth.sign_in.validators
class _TranslationsAuthSignInValidatorsPt implements TranslationsAuthSignInValidatorsEn {
	_TranslationsAuthSignInValidatorsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get email_required => 'Por favor, digite seu e-mail';
	@override String get email_invalid => 'Por favor, digite um e-mail válido';
	@override String get password_required => 'Por favor, digite sua senha';
}

// Path: auth.sign_up.referal
class _TranslationsAuthSignUpReferalPt implements TranslationsAuthSignUpReferalEn {
	_TranslationsAuthSignUpReferalPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get do_you_have_a_referral_code => 'Você tem um código de indicação?';
	@override String get enter_your_referral_code => 'Digite seu código de indicação para ganhar recompensas';
	@override String get enter_referral_code => 'Digitar Código de Indicação ';
	@override String get kContinue => 'Continuar';
	@override String get congratulations => 'Parabéns!';
	@override String get you_have_earned => 'Você ganhou';
}

// Path: auth.sign_up.validators
class _TranslationsAuthSignUpValidatorsPt implements TranslationsAuthSignUpValidatorsEn {
	_TranslationsAuthSignUpValidatorsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get password_length => 'A senha deve ter pelo menos 6 caracteres';
	@override String get repeat_password_required => 'Por favor, repita sua senha';
	@override String get password_mismatch => 'As senhas não coincidem';
}

// Path: auth.biometric.types
class _TranslationsAuthBiometricTypesPt implements TranslationsAuthBiometricTypesEn {
	_TranslationsAuthBiometricTypesPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get face_id => 'Face ID';
	@override String get fingerprint => 'Impressão Digital';
	@override String get biometric => 'Biometria';
}

// Path: auth.reset_password.validators
class _TranslationsAuthResetPasswordValidatorsPt implements TranslationsAuthResetPasswordValidatorsEn {
	_TranslationsAuthResetPasswordValidatorsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor, digite sua nova senha';
	@override String get confirm_required => 'Por favor, confirme sua senha';
	@override String get mismatch => 'As senhas não coincidem';
}

// Path: auth.phone_login.validators
class _TranslationsAuthPhoneLoginValidatorsPt implements TranslationsAuthPhoneLoginValidatorsEn {
	_TranslationsAuthPhoneLoginValidatorsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get phone_required => 'Please enter your phone number';
	@override String get phone_invalid => 'Please enter a valid phone number';
}

// Path: dashboard.apply_card.virtual_card
class _TranslationsDashboardApplyCardVirtualCardPt implements TranslationsDashboardApplyCardVirtualCardEn {
	_TranslationsDashboardApplyCardVirtualCardPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cartão Virtual';
	@override String get subtitle => 'Pague sem contato online ou na loja';
}

// Path: dashboard.apply_card.physical_card
class _TranslationsDashboardApplyCardPhysicalCardPt implements TranslationsDashboardApplyCardPhysicalCardEn {
	_TranslationsDashboardApplyCardPhysicalCardPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cartão Físico';
	@override String get subtitle => 'Toque e Pague • Saque em ATM';
}

// Path: dashboard.apply_card.errors
class _TranslationsDashboardApplyCardErrorsPt implements TranslationsDashboardApplyCardErrorsEn {
	_TranslationsDashboardApplyCardErrorsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get virtual_limit => 'Você só pode ter até 2 cartões virtuais.';
	@override String get physical_limit => 'Você só pode ter até 3 cartões físicos.';
	@override String get kyc_required => 'Conclua a verificação de identidade (KYC) para solicitar um cartão.';
}

// Path: dashboard.deposit.select_currency
class _TranslationsDashboardDepositSelectCurrencyPt implements TranslationsDashboardDepositSelectCurrencyEn {
	_TranslationsDashboardDepositSelectCurrencyPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Selecionar Moeda';
	@override late final _TranslationsDashboardDepositSelectCurrencyTabsPt tabs = _TranslationsDashboardDepositSelectCurrencyTabsPt._(_root);
	@override late final _TranslationsDashboardDepositSelectCurrencyLocalDescPt local_desc = _TranslationsDashboardDepositSelectCurrencyLocalDescPt._(_root);
}

// Path: dashboard.send.transfer_amount
class _TranslationsDashboardSendTransferAmountPt implements TranslationsDashboardSendTransferAmountEn {
	_TranslationsDashboardSendTransferAmountPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Valor da Transferência';
	@override String get available => 'Saldo Disponível';
	@override String get add_note => 'Adicionar Nota';
	@override String get confirm => 'Confirmar';
}

// Path: dashboard.send.send_to_blonix_user
class _TranslationsDashboardSendSendToBlonixUserPt implements TranslationsDashboardSendSendToBlonixUserEn {
	_TranslationsDashboardSendSendToBlonixUserPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enviar para Usuário Blonix';
	@override String get subtitle => 'Transferência interna rápida, envie via UID/Email/Telefone';
}

// Path: dashboard.send.payout
class _TranslationsDashboardSendPayoutPt implements TranslationsDashboardSendPayoutEn {
	_TranslationsDashboardSendPayoutPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pagamento Fiat';
	@override String get subtitle => 'Envie Cripto e receba fiat em sua conta bancária ou carteira eletrônica';
	@override String get amount_label => 'Valor a Enviar';
	@override String get recipient_label => 'Destinatário Recebe';
	@override String get receive_with => 'Receber com';
	@override String get select_recipient => 'Selecionar/adicionar destinatário';
	@override String get fee => 'Taxa';
	@override String get estimated_arrival => 'Chegada Estimada ';
	@override String get check_recipient => 'Selecionar destinatário para verificar';
	@override String get error_amount => 'Por favor, insira um valor válido';
	@override String get available => 'Disponível 0 USDT';
}

// Path: earn.withdraw.on_chain
class _TranslationsEarnWithdrawOnChainPt implements TranslationsEarnWithdrawOnChainEn {
	_TranslationsEarnWithdrawOnChainPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Saque on-chain';
	@override String get subtitle => 'Transferir crypto para um endereço de carteira externa';
}

// Path: earn.withdraw.fiat
class _TranslationsEarnWithdrawFiatPt implements TranslationsEarnWithdrawFiatEn {
	_TranslationsEarnWithdrawFiatPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pagamento Fiat';
	@override String get subtitle => 'Sacar Crypto e receber fiat em sua conta bancária';
}

// Path: verification.form.hint
class _TranslationsVerificationFormHintPt implements TranslationsVerificationFormHintEn {
	_TranslationsVerificationFormHintPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get first_name => 'Digite o Nome';
	@override String get last_name => 'Digite o Sobrenome';
	@override String get date => 'Selecionar Data';
	@override String get nationality => 'Selecionar Nacionalidade';
	@override String get id_type => 'Selecionar Tipo de ID';
	@override String get id_number => 'Digite o Número de ID';
	@override String get address => 'Digite o Endereço';
	@override String get city => 'Digite a Cidade';
	@override String get country => 'Digite o País';
	@override String get post_code => 'Digite o Código Postal';
}

// Path: dashboard.deposit.select_currency.tabs
class _TranslationsDashboardDepositSelectCurrencyTabsPt implements TranslationsDashboardDepositSelectCurrencyTabsEn {
	_TranslationsDashboardDepositSelectCurrencyTabsPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get all => 'Tudo';
	@override String get crypto => 'Cripto';
	@override String get local => 'Moeda Local';
}

// Path: dashboard.deposit.select_currency.local_desc
class _TranslationsDashboardDepositSelectCurrencyLocalDescPt implements TranslationsDashboardDepositSelectCurrencyLocalDescEn {
	_TranslationsDashboardDepositSelectCurrencyLocalDescPt._(this._root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get sort_code => 'Código de Ordenação e Número da Conta';
	@override String get iban => 'IBAN e Swift/BIC';
}

/// The flat map containing all translations for locale <pt>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsPt {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'welcome.title' => 'Bem-vindo ao Blonix',
			'onboarding.page1.title' => 'Solução de pagamento\ncrypto rápida e fácil.',
			'onboarding.page1.description' => 'Métodos de gastos e gestão financeira\natravés de bancos digitais',
			'onboarding.page2.title' => 'Transações seguras\nna ponta dos dedos',
			'onboarding.page2.description' => 'Métodos de gastos e gestão financeira\natravés de bancos digitais',
			'onboarding.page3.title' => 'Gerencie seu portfólio\ncrypto facilmente',
			'onboarding.page3.description' => 'Métodos de gastos e gestão financeira\natravés de bancos digitais',
			'buttons.get_started' => 'Começar',
			'buttons.login' => 'Entrar',
			'buttons.continue_action' => 'Continuar',
			'buttons.sign_up' => 'Inscrever-se',
			'buttons.register' => 'Registrar',
			'buttons.send' => 'Enviar',
			'buttons.deposit' => 'Depositar',
			'buttons.scan' => 'Escanear',
			'buttons.earn' => 'Ganhar',
			'buttons.more' => 'Mais',
			'buttons.apply_now' => 'Aplicar Agora',
			'buttons.go_referral' => 'Ir para Referências',
			'buttons.cancel' => 'Cancelar',
			'buttons.logout' => 'Sair',
			'buttons.withdraw' => 'Sacar',
			'auth.sign_in.title' => 'Entre na sua conta',
			'auth.sign_in.subtitle' => 'Digite seu e-mail e senha para entrar na sua conta',
			'auth.sign_in.email_hint' => 'mailali@gmail.com',
			'auth.sign_in.email_label' => 'E-mail',
			'auth.sign_in.password_hint' => '***********',
			'auth.sign_in.password_label' => 'Senha',
			'auth.sign_in.forgot_password' => 'Esqueceu a senha?',
			'auth.sign_in.no_account' => 'Não tem uma conta? ',
			'auth.sign_in.or_login_with' => 'Ou entre com',
			'auth.sign_in.google_title' => 'Google',
			'auth.sign_in.phone_title' => 'Número de Telefone',
			'auth.sign_in.validators.email_required' => 'Por favor, digite seu e-mail',
			'auth.sign_in.validators.email_invalid' => 'Por favor, digite um e-mail válido',
			'auth.sign_in.validators.password_required' => 'Por favor, digite sua senha',
			'auth.sign_up.title' => 'Inscrever-se',
			'auth.sign_up.subtitle' => 'Crie uma conta para continuar!',
			'auth.sign_up.repeat_password_hint' => '***********',
			'auth.sign_up.repeat_password_label' => 'Repetir Senha',
			'auth.sign_up.already_account' => 'Já tem uma conta? ',
			'auth.sign_up.any_referral' => 'Alguma Indicação? ',
			'auth.sign_up.apply_code' => 'Aplicar Código',
			'auth.sign_up.referal.do_you_have_a_referral_code' => 'Você tem um código de indicação?',
			'auth.sign_up.referal.enter_your_referral_code' => 'Digite seu código de indicação para ganhar recompensas',
			'auth.sign_up.referal.enter_referral_code' => 'Digitar Código de Indicação ',
			'auth.sign_up.referal.kContinue' => 'Continuar',
			'auth.sign_up.referal.congratulations' => 'Parabéns!',
			'auth.sign_up.referal.you_have_earned' => 'Você ganhou',
			'auth.sign_up.or_sign_up_with' => 'Ou inscreva-se com',
			'auth.sign_up.validators.password_length' => 'A senha deve ter pelo menos 6 caracteres',
			'auth.sign_up.validators.repeat_password_required' => 'Por favor, repita sua senha',
			'auth.sign_up.validators.password_mismatch' => 'As senhas não coincidem',
			'auth.logout_dialog.title' => 'Sair',
			'auth.logout_dialog.content' => 'Tem certeza de que deseja sair?',
			'auth.biometric.title' => 'Desbloquear Blonix',
			'auth.biometric.subtitle' => ({required Object biometricType}) => 'Use ${biometricType} para acessar sua conta',
			'auth.biometric.types.face_id' => 'Face ID',
			'auth.biometric.types.fingerprint' => 'Impressão Digital',
			'auth.biometric.types.biometric' => 'Biometria',
			'auth.biometric.error_auth' => 'Falha na autenticação. Por favor, tente novamente.',
			'auth.biometric.error_generic' => 'Ocorreu um erro. Por favor, tente novamente.',
			'auth.biometric.try_again' => 'Tentar Novamente',
			'auth.forgot_password.title' => 'Esqueci a Senha',
			'auth.forgot_password.subtitle' => 'Digite seu e-mail para receber um OTP para redefinição de senha',
			'auth.forgot_password.send_otp' => 'Enviar OTP',
			'auth.otp.title' => 'Verificação',
			'auth.otp.subtitle' => 'Enviamos o código de verificação para o seu e-mail',
			'auth.otp.validator' => 'Por favor, digite um código válido de 6 dígitos',
			'auth.otp.error_missing_password' => 'Senha ausente para registro',
			'auth.reset_password.title' => 'Redefinir Senha',
			'auth.reset_password.subtitle' => 'Digite uma nova senha e entre',
			'auth.reset_password.new_password_label' => 'Nova Senha',
			'auth.reset_password.confirm_password_label' => '*Confirmar Nova Senha',
			'auth.reset_password.change_button' => 'Alterar Senha',
			'auth.reset_password.validators.required' => 'Por favor, digite sua nova senha',
			'auth.reset_password.validators.confirm_required' => 'Por favor, confirme sua senha',
			'auth.reset_password.validators.mismatch' => 'As senhas não coincidem',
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
			'dashboard.title' => 'Meu Painel',
			'dashboard.total_balance' => 'SALDO TOTAL',
			'dashboard.transaction_history' => 'Histórico de Transações',
			'dashboard.monthly' => 'Mensal',
			'dashboard.apply_card.apply_for' => 'Solicitar',
			'dashboard.apply_card.card_today' => 'Cartão Hoje!',
			'dashboard.apply_card.subtitle' => 'Comece sua jornada de gastos crypto hoje',
			'dashboard.apply_card.title' => 'Escolher Cartão',
			'dashboard.apply_card.virtual_card.title' => 'Cartão Virtual',
			'dashboard.apply_card.virtual_card.subtitle' => 'Pague sem contato online ou na loja',
			'dashboard.apply_card.physical_card.title' => 'Cartão Físico',
			'dashboard.apply_card.physical_card.subtitle' => 'Toque e Pague • Saque em ATM',
			'dashboard.apply_card.apply_button' => 'Solicitar Cartão • ',
			'dashboard.apply_card.price' => '10 USD',
			'dashboard.apply_card.errors.virtual_limit' => 'Você só pode ter até 2 cartões virtuais.',
			'dashboard.apply_card.errors.physical_limit' => 'Você só pode ter até 3 cartões físicos.',
			'dashboard.apply_card.errors.kyc_required' => 'Conclua a verificação de identidade (KYC) para solicitar um cartão.',
			'dashboard.physical_card.title' => 'Obtenha seu cartão físico agora!',
			'dashboard.physical_card.subtitle' => 'Temos mais de 20 cartões para você escolher. Selecione seu cartão agora!',
			'dashboard.team_up.deal' => 'Oferta em Equipe',
			'dashboard.team_up.title' => 'Junte-se para\n30% de desconto',
			'dashboard.team_up.subtitle' => 'Junte-se aos seus amigos e aproveitem descontos juntos',
			'dashboard.deposit.title' => 'Depósito',
			'dashboard.deposit.amount_label' => 'Valor do Depósito',
			'dashboard.deposit.enter_amount' => 'Digite o Valor',
			'dashboard.deposit.min_max_limit' => '0.01 USD - 50000 USD',
			'dashboard.deposit.button' => 'Enviar Dinheiro',
			'dashboard.deposit.get_code' => 'Obter Código',
			'dashboard.deposit.code_subtitle' => 'Escaneie o código QR para depositar',
			'dashboard.deposit.copy_address' => 'Copiar Endereço',
			'dashboard.deposit.save_image' => 'Salvar Imagem',
			'dashboard.deposit.deposit_code_title' => 'Código de Depósito',
			'dashboard.deposit.enter_code_label' => 'Digite o Código de Depósito',
			'dashboard.deposit.code_hint' => 'código',
			'dashboard.deposit.coming_soon' => 'Em Breve',
			'dashboard.deposit.select_currency.title' => 'Selecionar Moeda',
			'dashboard.deposit.select_currency.tabs.all' => 'Tudo',
			'dashboard.deposit.select_currency.tabs.crypto' => 'Cripto',
			'dashboard.deposit.select_currency.tabs.local' => 'Moeda Local',
			'dashboard.deposit.select_currency.local_desc.sort_code' => 'Código de Ordenação e Número da Conta',
			'dashboard.deposit.select_currency.local_desc.iban' => 'IBAN e Swift/BIC',
			'dashboard.send.title' => 'Enviar para Usuário Blonix',
			'dashboard.send.new_recipient' => 'Novo Destinatário',
			'dashboard.send.recent_recipient' => 'Destinatário Recente',
			'dashboard.send.no_data' => 'Sem Dados',
			'dashboard.send.next' => 'Próximo',
			'dashboard.send.receive' => 'Receber',
			'dashboard.send.transfer_amount.title' => 'Valor da Transferência',
			'dashboard.send.transfer_amount.available' => 'Saldo Disponível',
			'dashboard.send.transfer_amount.add_note' => 'Adicionar Nota',
			'dashboard.send.transfer_amount.confirm' => 'Confirmar',
			'dashboard.send.recipient' => 'Destinatário',
			'dashboard.send.success_title' => 'Enviado com sucesso',
			'dashboard.send.send_to_blonix_user.title' => 'Enviar para Usuário Blonix',
			'dashboard.send.send_to_blonix_user.subtitle' => 'Transferência interna rápida, envie via UID/Email/Telefone',
			'dashboard.send.payout.title' => 'Pagamento Fiat',
			'dashboard.send.payout.subtitle' => 'Envie Cripto e receba fiat em sua conta bancária ou carteira eletrônica',
			'dashboard.send.payout.amount_label' => 'Valor a Enviar',
			'dashboard.send.payout.recipient_label' => 'Destinatário Recebe',
			'dashboard.send.payout.receive_with' => 'Receber com',
			'dashboard.send.payout.select_recipient' => 'Selecionar/adicionar destinatário',
			'dashboard.send.payout.fee' => 'Taxa',
			'dashboard.send.payout.estimated_arrival' => 'Chegada Estimada ',
			'dashboard.send.payout.check_recipient' => 'Selecionar destinatário para verificar',
			'dashboard.send.payout.error_amount' => 'Por favor, insira um valor válido',
			'dashboard.send.payout.available' => 'Disponível 0 USDT',
			'dashboard.send.add_recipient' => 'Adicionar Destinatário',
			'dashboard.send.recipient_name' => 'Nome do Destinatário',
			'dashboard.send.enter_name' => 'Digite o Nome',
			'dashboard.send.bank_name' => 'Nome do Banco',
			'dashboard.send.enter_bank_name' => 'Digite o Nome do Banco',
			'dashboard.send.swift_code' => 'Código SWIFT',
			'dashboard.send.enter_swift_code' => 'Digite o Código SWIFT',
			'dashboard.send.account_number' => 'Número da Conta',
			'dashboard.send.enter_account_number' => 'Digite o Número da Conta',
			'earn.withdraw.title' => 'Sacar',
			'earn.withdraw.enter_amount' => 'Digite o Valor',
			'earn.withdraw.select_network' => 'Selecionar Rede',
			'earn.withdraw.success_title' => 'Saque Bem-sucedido',
			'earn.withdraw.success_subtitle' => 'Sua solicitação de saque foi processada com sucesso.',
			'earn.withdraw.on_chain.title' => 'Saque on-chain',
			'earn.withdraw.on_chain.subtitle' => 'Transferir crypto para um endereço de carteira externa',
			'earn.withdraw.fiat.title' => 'Pagamento Fiat',
			'earn.withdraw.fiat.subtitle' => 'Sacar Crypto e receber fiat em sua conta bancária',
			'profile.title' => 'Perfil',
			'profile.loading' => 'Carregando...',
			'profile.referral.title' => 'Referência',
			'profile.referral.subtitle' => 'Indique e Ganhe até 40% de Comissão.',
			'profile.security.header' => 'Configurações de Segurança',
			'profile.security.title' => 'Segurança',
			'profile.security.status' => 'Médio',
			'profile.security.app_lock_desc' => 'App Lock suporta desbloqueio biométrico e senha de gestos. Usaremos o método de desbloqueio que você habilitar para verificar suas permissões.',
			'profile.payment.header' => 'Configurações de Pagamento',
			'profile.payment.priority' => 'Prioridade de Pagamento',
			'profile.payment.account_priority' => 'Prioridade da Conta',
			'profile.payment.low_balance' => 'Alerta de Saldo Baixo',
			'profile.general.header' => 'Geral',
			'profile.general.settings' => 'Configurações',
			'profile.general.language' => 'Idioma',
			'profile.general.support' => 'Centro de Suporte',
			'profile.general.community' => 'Comunidade',
			'profile.general.share' => 'Compartilhar',
			'profile.general.about' => 'Sobre Nós',
			'profile.general.terms_and_conditions' => 'Termos e Condições',
			'profile.general.privacy_policy' => 'Política de Privacidade',
			'profile.action.logout' => 'Sair',
			'profile.change_email' => 'Alterar Email',
			'profile.new_email_address' => 'Novo Endereço de Email',
			'profile.enter_new_email' => 'Digite novo email',
			'profile.otp_code' => 'Código OTP',
			'profile.send_otp' => 'Enviar OTP',
			'profile.verify_update' => 'Verificar e Atualizar',
			'profile.uid' => 'UID',
			'profile.set_nickname' => 'Definir Apelido',
			'profile.enter_nickname' => 'Digite apelido',
			'profile.identity_verification' => 'Verificação de Identidade',
			'profile.account_verification' => 'Verificação de Conta',
			'profile.save' => 'Salvar',
			'profile.delete_account' => 'Excluir Conta',
			'profile.profile' => 'Perfil',
			'profile.no_nickname' => 'Sem Apelido',
			'profile.uid_label' => 'UID :',
			'profile.uid_copied' => 'UID copiado para a área de transferência',
			'verification.title' => 'Verificação de Conta',
			'verification.intro.title' => 'Prepare-se para ID,\nEscaneamento Facial, Verificação\nde Documentos',
			'verification.intro.id_scan_title' => 'Escaneamento de ID',
			'verification.intro.id_scan_desc' => 'Por favor, capture uma imagem clara e completa',
			'verification.intro.face_scan_title' => 'Escaneamento Facial',
			'verification.intro.face_scan_desc' => 'Certifique-se de que sua selfie corresponda claramente à sua foto de ID',
			'verification.intro.button' => 'Iniciar Verificação',
			'verification.form.title' => 'Escanear ID',
			'verification.form.subtitle' => 'Por favor, digite os seguintes detalhes',
			'verification.form.first_name' => 'Nome',
			'verification.form.last_name' => 'Sobrenome',
			'verification.form.dob' => 'Data de Nascimento',
			'verification.form.nationality' => 'Nacionalidade',
			'verification.form.id_type' => 'Tipo de ID',
			'verification.form.id_number' => 'Número de ID',
			'verification.form.address' => 'Endereço',
			'verification.form.city' => 'Cidade',
			'verification.form.country' => 'País',
			'verification.form.post_code' => 'Código Postal',
			'verification.form.hint.first_name' => 'Digite o Nome',
			'verification.form.hint.last_name' => 'Digite o Sobrenome',
			'verification.form.hint.date' => 'Selecionar Data',
			'verification.form.hint.nationality' => 'Selecionar Nacionalidade',
			'verification.form.hint.id_type' => 'Selecionar Tipo de ID',
			'verification.form.hint.id_number' => 'Digite o Número de ID',
			'verification.form.hint.address' => 'Digite o Endereço',
			'verification.form.hint.city' => 'Digite a Cidade',
			'verification.form.hint.country' => 'Digite o País',
			'verification.form.hint.post_code' => 'Digite o Código Postal',
			'verification.form.button' => 'Continuar',
			'verification.scan.title_id' => 'Escanear ID',
			'verification.scan.desc_id' => 'Por favor, capture uma imagem clara e completa',
			'verification.scan.title_face' => 'Escaneamento Facial',
			'verification.scan.desc_face' => 'Certifique-se de que sua selfie corresponda claramente à sua foto de ID',
			'verification.scan.step_front' => 'Lado da Frente',
			'verification.scan.step_back' => 'Lado Traseiro',
			'verification.scan.upload_hint' => 'Carregue uma foto clara da frente do seu ID',
			'verification.scan.confirm' => 'Gostaria de continuar com a imagem?',
			'verification.scan.capture_image' => 'Capturar Imagem',
			'verification.scan.capture_face' => 'Capturar Rosto',
			'verification.scan.take_again' => 'Tirar Novamente',
			'verification.scan.continue_action' => 'Continuar',
			'verification.scan.upload_id_back' => 'Por favor, faça upload da imagem do verso do documento de identidade',
			'verification.scan.upload_id_front' => 'Por favor, faça upload da imagem da frente do documento de identidade',
			'verification.steps.follow_steps' => 'Siga os passos para verificar sua conta',
			'verification.steps.personal_information' => 'Informações pessoais',
			'verification.steps.kContinue' => 'Continuar',
			'verification.steps.start_over' => 'Começar de novo',
			'verification.steps.go_to_home' => 'Ir para Início',
			'verification.steps.liveness_check' => 'Verificação de Vida',
			'verification.steps.follow_instructions' => 'Por favor, siga as instruções na tela.',
			'verification.steps.camera' => 'Câmera',
			'verification.steps.gallery' => 'Galeria',
			'verification.steps.coming_soon' => 'Em Breve',
			'verification.steps.step_coming_soon' => 'Passo {currentStep} Em Breve',
			'verification.steps.verified' => 'Verificado',
			'verification.steps.in_progress' => 'Em Andamento',
			'verification.steps.rejected' => 'Rejeitado',
			'verification.steps.verified_success' => 'Sua identidade foi verificada com sucesso.',
			'verification.steps.verification_under_process' => 'A verificação está em processo, notificaremos você em breve',
			'verification.steps.verification_rejected' => 'Sua verificação foi rejeitada. Por favor, entre em contato com o suporte para assistência.',
			'verification.steps.facial_recognition' => 'Reconhecimento Facial',
			'verification.steps.continue_action' => 'Continuar',
			'verification.steps.kyc_submitted_successfully' => 'KYC enviado com sucesso',
			'card_detail.expiry_date' => 'Data de Validade',
			'card_detail.card_holder' => 'Titular do Cartão',
			'card_detail.cvv_code' => 'Código CVV',
			'card_detail.virtual_card' => 'Cartão Virtual',
			'card_detail.physical_card' => 'Cartão Físico',
			'card_settings.title' => 'Configurações',
			'card_settings.virtual_card' => 'Cartão Virtual',
			'card_settings.physical_card' => 'Cartão Físico',
			'card_settings.card_number_cvv' => 'Número do Cartão e CVV',
			'card_settings.pin_atm' => 'PIN / Senha de Saque em ATM',
			'card_settings.freeze_card' => 'Congelar Cartão',
			'card_settings.limit' => 'Limite',
			'card_settings.change_card_name' => 'Alterar Nome do Cartão',
			'card_settings.close_card' => 'Fechar Cartão',
			'limits.title' => 'Limites',
			'limits.non_atm' => 'Transações Não-ATM',
			'limits.per_transaction' => 'Limite por Transação',
			'limits.daily' => 'Limite Diário',
			'limits.monthly' => 'Limite Mensal',
			'limits.yearly_limit' => 'Limite Anual',
			'limits.failed_to_load' => 'Falha ao carregar limites',
			'close_card.title' => 'Fechar Seu Cartão',
			'close_card.attention' => 'Atenção:',
			'close_card.point_1' => '1. A operação de fechar o cartão é irreversível',
			'close_card.point_2' => '2. Será cobrada uma taxa de manuseio de 2 USD para fechar o cartão',
			'close_card.point_3' => '3. Observe que antes de fechar o cartão, o saldo do cartão deve ser mantido em 2 USD para pagar a taxa, caso contrário, o fechamento do cartão falhará',
			'close_card.confirm' => 'Confirmar',
			'close_card.closed_successfully' => 'Cartão fechado com sucesso',
			'change_card_name.title' => 'Alterar Nome do Cartão',
			'change_card_name.description' => 'Você pode editar o nome deste cartão, digite abaixo',
			'change_card_name.label' => 'Nome do Cartão',
			'change_card_name.confirm' => 'Confirmar',
			'change_card_name.cancel' => 'Cancelar',
			'bind_card.title' => 'Vincular Seu Cartão',
			'bind_card.activation_code' => 'Código de Ativação',
			'bind_card.activation_code_hint' => 'Por favor, Digite',
			'bind_card.last_four_digits' => 'Últimos quatro dígitos do cartão',
			'bind_card.last_four_digits_hint' => 'Por favor, Digite',
			'bind_card.attention' => 'Atenção',
			'bind_card.points.p1' => '1. Após vincular o cartão, ele será ativado automaticamente. Por favor, recarregue antes de usar para evitar falha na transação devido a saldo insuficiente e acionamento do controle de risco.',
			'bind_card.points.p2' => '2. Por favor, confirme se as informações estão corretas. Após adicionar o cartão com sucesso, suas informações de verificação serão vinculadas a este cartão.',
			'bind_card.points.p3' => '3. O código de ativação está na embalagem. Por favor, não descarte a embalagem antes da ativação!',
			'bind_card.next' => 'Próximo',
			'bind_card.confirm_title' => 'Confirmar Vinculação de Cartão',
			'bind_card.card_details' => 'Detalhes do Cartão',
			'bind_card.card_number' => 'Número do Cartão',
			'bind_card.contact_info' => 'Informações de Contato',
			'bind_card.verify_info' => 'Por favor, verifique se todas as informações estão corretas. Após vincular o cartão com sucesso, suas informações serão vinculadas a este cartão.',
			'bind_card.bind_btn' => 'Vincular Cartão',
			'bind_card.bound_success' => 'Cartão vinculado e ativado com sucesso!',
			'bind_card.failed_card_id' => 'Falha ao recuperar ID do cartão',
			'bind_card.dont_go_back' => 'Por favor, não volte até que o processo do cartão seja concluído',
			'bind_card.exact_4_digits' => 'Deve ter exatamente 4 dígitos',
			'bind_card.billing_req' => 'Endereço de cobrança é obrigatório',
			'security.title' => 'Segurança',
			'security.security_level.title' => 'Nível de Segurança',
			'security.security_level.subtitle' => 'Melhore a segurança da sua conta',
			'security.authentication_methods.title' => 'Métodos de Autenticação',
			'security.authentication_methods.passkey' => 'Chave de Acesso',
			'security.authentication_methods.google_authenticator' => 'Google Authenticator',
			'security.authentication_methods.email' => 'E-mail',
			'security.authentication_methods.phone' => 'Telefone',
			'security.phone_authentication.add_phone_number' => 'Adicionar número de telefone',
			'security.phone_authentication.change_phone_number' => 'Alterar número de telefone',
			'security.phone_authentication.no_phone_number' => 'Nenhum número de telefone adicionado',
			'security.phone_authentication.phone_number_label' => 'Número de Telefone',
			'security.phone_authentication.phone_number_hint' => 'Digite o número de telefone',
			'security.phone_authentication.phone_required' => 'Por favor, insira seu número de telefone',
			'security.phone_authentication.phone_invalid' => 'Por favor, insira um número de telefone válido',
			'security.phone_authentication.verify_update' => 'Verificar e Atualizar',
			'security.advanced_security.title' => 'Segurança Avançada',
			'security.advanced_security.devices' => 'Dispositivos',
			'security.advanced_security.change_password' => 'Alterar Senha',
			'security.advanced_security.app_lock' => 'Bloqueio do App',
			'security.advanced_security.card_privacy_control' => 'Controle de Privacidade do Cartão',
			'security.advanced_security.device' => 'Dispositivo',
			'security.advanced_security.no_devices_found' => 'Nenhum dispositivo encontrado',
			'security.advanced_security.device_warning' => 'Se você detectar alguma atividade incomum, atualize sua senha imediatamente para garantir a segurança da conta. Após a atualização, você será desconectado de todos os dispositivos.',
			'security.advanced_security.remove_device_confirm' => 'Tem certeza de que deseja remover este dispositivo? Esta ação não pode ser desfeita.',
			'security.advanced_security.remove_device' => 'Remover Dispositivo',
			'security.advanced_security.removing' => 'Removendo...',
			'security.advanced_security.remove' => 'Remover',
			'security.advanced_security.logout_from_all_devices' => 'Sair de todos os dispositivos',
			'security.advanced_security.app_lock_desc' => 'O bloqueio do aplicativo suporta desbloqueio biométrico e senha de gesto. Usaremos o método de desbloqueio que você habilitar para verificar suas permissões.',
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
			'security.account_management.title' => 'Gestão da Conta',
			'security.account_management.account_enabled' => 'Conta Habilitada',
			'security.account_management.delete_account' => 'Excluir Conta',
			'create_passkey.title' => 'Criar Chave de Acesso',
			'create_passkey.no_password_title' => 'Nenhuma senha ou código de verificação necessário',
			'create_passkey.no_password_subtitle' => 'Acesse sua conta apenas com seu reconhecimento facial ou impressão digital.',
			'create_passkey.more_secure_title' => 'Mais seguro que uma senha',
			'create_passkey.more_secure_subtitle' => 'Garanta a segurança dos ativos com base no seu dispositivo',
			'create_passkey.cross_device_title' => 'Uso entre dispositivos',
			'create_passkey.cross_device_subtitle' => 'Use a mesma chave de acesso em seus dispositivos sincronizados.',
			'create_passkey.add_new_passkey' => 'Adicionar Nova Chave de Acesso',
			'cards.title' => 'Cartões',
			'cards.virtual_card' => 'Cartão Virtual',
			'cards.physical_card' => 'Cartão Físico',
			'cards.card_balance' => 'SALDO DO CARTÃO',
			'cards.no_transactions' => 'Ainda não há transações',
			'cards.load_more' => 'Carregar Mais',
			'cards.transaction_history' => 'Histórico de Transações',
			'cards.yearly' => 'Anual',
			'cards.actions.top_up' => 'Recarregar',
			'cards.actions.view' => 'Ver',
			'cards.actions.settings' => 'Configurações',
			'cards.actions.new_card' => 'Novo Cartão',
			'cards.top_up.title' => 'Recarregar',
			'cards.top_up.amount_label' => 'Valor do Recarga',
			'cards.top_up.min_amount' => 'Mín. 10 USD',
			'cards.top_up.fees' => 'Taxas',
			'cards.top_up.received_amount' => 'Valor Recebido',
			'cards.top_up.confirm' => 'Confirmar',
			'cards.top_up.max' => 'Máx',
			'cards.top_up.success' => 'Depósito Bem-Sucedido',
			'cards.top_up.error_generic' => 'Algo deu errado',
			'cards.details.title' => 'Detalhes do Cartão',
			'cards.details.security_info_title' => 'Informações de Segurança',
			'cards.details.security_info_desc' => 'Esses detalhes são recuperados com segurança e são visíveis apenas até você sair desta tela.',
			'cards.details.copy_number' => 'Número do Cartão',
			'cards.details.copy_expiry' => 'Data de Validade',
			'cards.details.copy_cvv' => 'Código CVV',
			'cards.details.copied_success' => ({required Object label}) => '${label} copiado para a área de transferência',
			'cards.days.monday' => 'Segunda-feira',
			'cards.days.tuesday' => 'Terça-feira',
			'cards.days.wednesday' => 'Quarta-feira',
			'cards.days.thursday' => 'Quinta-feira',
			'cards.days.friday' => 'Sexta-feira',
			'cards.days.saturday' => 'Sábado',
			'cards.days.sunday' => 'Domingo',
			'cards.months.jan' => 'Jan',
			'cards.months.feb' => 'Fev',
			'cards.months.mar' => 'Mar',
			'cards.months.apr' => 'Abr',
			'cards.months.may' => 'Mai',
			'cards.months.jun' => 'Jun',
			'cards.months.jul' => 'Jul',
			'cards.months.aug' => 'Ago',
			'cards.months.sep' => 'Set',
			'cards.months.oct' => 'Out',
			'cards.months.nov' => 'Nov',
			'cards.months.dec' => 'Dez',
			'cards.transaction_status.authorization' => 'Autorização',
			'cards.transaction_status.completed' => 'Concluído',
			'cards.transaction_status.refunded' => 'Reembolsado',
			'cards.transaction_status.failed' => 'Falhou',
			'cards.card_pin.title' => 'PIN do Cartão',
			'cards.card_pin.error_loading' => 'Erro ao carregar PIN',
			'cards.card_pin.attention' => 'Atenção',
			'cards.card_pin.pin_required' => 'PIN é necessário para saques em caixas eletrônicos ou transações offline.',
			'cards.card_pin.do_not_share' => 'Para proteger a segurança do seu cartão, não compartilhe seu PIN com outros.',
			'cards.card_pin.change_limit' => 'O código PIN pode ser alterado apenas uma vez a cada 6 meses.',
			'cards.card_pin.change_pin' => 'Alterar PIN',
			'cards.transaction_detail.title' => 'Detalhes da Transação',
			'cards.transaction_detail.no_details' => 'Nenhum detalhe de transação disponível',
			'cards.transaction_detail.retry' => 'Tentar novamente',
			'cards.transaction_detail.session_expired' => 'Sessão expirada',
			'cards.transaction_detail.payment_account' => 'Conta de Pagamento',
			'cards.transaction_detail.payment_method' => 'Método de Pagamento',
			'cards.transaction_detail.credit_account' => 'Conta de Crédito',
			'cards.transaction_detail.transaction_events' => 'Eventos da Transação',
			'cards.transaction_detail.date' => 'Data',
			'cards.transaction_detail.card_number' => 'Número do Cartão',
			'cards.transaction_detail.mcc' => 'MCC',
			'cards.transaction_detail.eating_place' => 'Local de Refeição',
			'cards.transaction_detail.type' => 'Tipo',
			'cards.transaction_detail.channel' => 'Canal',
			'cards.transaction_detail.merchant_country' => 'País do Comerciante',
			'cards.transaction_detail.transaction_id' => 'ID da Transação',
			'cards.transaction_detail.principal' => 'Principal',
			'cards.transaction_detail.reversal' => 'Reversão',
			'cards.transaction_detail.refund' => 'Reembolso',
			'cards.card_actions.apply_physical' => 'Solicitar Cartão Físico',
			'cards.card_actions.apply_physical_subtitle' => 'Registre seu cartão físico online\nSuporta saques em caixas eletrônicos e\ntransações POS',
			'cards.card_actions.apply_virtual' => 'Solicitar Cartão Virtual',
			'cards.card_actions.apply_virtual_subtitle' => 'Solicite um cartão virtual online',
			'cards.card_actions.bind_physical' => 'Vincular Cartão Físico',
			'cards.card_actions.bind_physical_subtitle' => 'Ative um cartão obtido de um\nagente offline',
			'bottom_nav.home' => 'Início',
			'bottom_nav.card' => 'Cartão',
			'bottom_nav.benefits' => 'Benefícios',
			'bottom_nav.hub' => 'Central',
			'hub.categories.popular' => 'Popular',
			'hub.categories.card' => 'Cartão',
			'hub.categories.transaction' => 'Transação',
			'hub.categories.support' => 'Suporte',
			'hub.items.p2p' => 'P2P',
			'hub.items.referral' => 'Indicação',
			'hub.items.gift' => 'Presente',
			'hub.items.vouchers' => 'Vales',
			'hub.items.credit' => 'Crédito',
			'hub.items.withdraw' => 'Sacar',
			'hub.items.apply' => 'Aplicar',
			'hub.items.priority' => 'Prioridade',
			'hub.items.deposit' => 'Depósito',
			'hub.items.earn' => 'Ganhar',
			'hub.items.send' => 'Enviar',
			'hub.items.receive' => 'Receber',
			'hub.items.scan' => 'Escanear',
			'hub.items.convert' => 'Converter',
			'hub.items.alert' => 'Alerta',
			'hub.items.help' => 'Ajuda',
			'hub.items.community' => 'Comunidade',
			'hub.items.chat' => 'Chat',
			'hub.coming_soon' => 'Em breve',
			'hub.got_it' => 'Entendi',
			'hub.working_hard' => 'Estamos trabalhando duro para trazer este recurso em breve. Fique atento às atualizações!',
			_ => null,
		} ?? switch (path) {
			'success_screen.payment_to' => 'Pagamento para',
			'success_screen.amount' => 'Valor',
			'success_screen.transition_info' => 'Informações de Transição',
			'success_screen.view_details' => 'Ver detalhes da sua transição',
			'success_screen.back_home' => 'Voltar ao Início',
			'benefits.title' => 'Benefícios',
			'benefits.send_amount' => 'Valor a Enviar',
			'benefits.share_qr' => 'Compartilhar Código QR',
			'benefits.hot_picks' => 'Destaques',
			'benefits.refer_earn' => 'Indicar\n& Ganhar',
			'benefits.commission' => 'Até 40%\nComissão!',
			'benefits.total_earned' => 'Total Ganho (USDT)',
			'benefits.friends_referred' => 'Amigos Indicados',
			'benefits.exclusive_offers' => 'Ofertas Exclusivas',
			'benefits.limited_sale' => 'Venda Limitada \n30% de desconto',
			'benefits.lets_invite' => 'Vamos Convidar',
			'benefits.referral_challenge' => 'Desafio de\nIndicações',
			'benefits.limited_offer' => 'Oferta Limitada',
			'benefits.use_p2p' => 'Usar P2P',
			'benefits.get_free' => 'Obter Grátis',
			'benefits.card' => 'Cartão',
			'benefits.p2p_desc' => 'Oferta por tempo limitado para obter\nnosso Cartão Blonix GRÁTIS!',
			'benefits.last_period' => 'Último Período: 25 - 12 - 2025',
			'apply_card.title' => 'Pedido de Aplicação de Cartão',
			'apply_card.in_progress' => 'Em Progresso',
			'apply_card.in_progress_desc' => 'Sua aplicação está em processo, você receberá uma atualização em breve',
			'apply_card.back_home' => 'Voltar ao Início',
			'apply_card.success' => 'Aplicação Bem-Sucedida',
			'apply_card.success_desc' => 'Sua aplicação foi concluída com sucesso,\nvocê pode começar a usar seu Cartão BLONIX',
			'apply_card.view_card' => 'Ver Cartão',
			'apply_card.billing_address' => 'Endereço de Cobrança',
			'apply_card.postal_address' => 'Endereço Postal',
			'apply_card.country_region' => 'País ou Região',
			'apply_card.search' => 'Pesquisar',
			'apply_card.start_typing' => 'Comece a digitar para pesquisar',
			'apply_card.title_label' => 'Título',
			'apply_card.first_name' => 'Primeiro Nome',
			'apply_card.last_name' => 'Sobrenome',
			'apply_card.city' => 'Cidade (Inglês)',
			'apply_card.province' => 'Província/Estado',
			'apply_card.email' => 'Email',
			'apply_card.required' => 'Obrigatório',
			'apply_card.invalid_email' => 'Email inválido',
			'apply_card.address_label' => 'Endereço (Inglês)',
			'apply_card.postal_code' => 'Código Postal',
			'apply_card.phone_number' => 'Número de Telefone',
			'apply_card.continue_btn' => 'Continuar',
			'apply_card.pay' => 'Pagar',
			'apply_card.type' => 'Tipo',
			'apply_card.virtual_card' => 'Cartão Virtual',
			'apply_card.physical_card' => 'Cartão Físico',
			'apply_card.subtotal' => 'Subtotal',
			'apply_card.promo_code' => 'Código Promocional',
			'apply_card.enter_promo' => 'Digite o código promocional',
			'apply_card.discount' => 'Desconto',
			'apply_card.total' => 'Total',
			'apply_card.add_billing_err' => 'Por favor, adicione o endereço de cobrança',
			'apply_card.add_postal_err' => 'Por favor, adicione o endereço postal',
			'apply_card.success_msg' => 'Aplicação de cartão enviada com sucesso',
			'apply_card.add_billing_address' => 'Por favor, adicione o endereço de cobrança',
			'apply_card.add_postal_address' => 'Por favor, adicione o endereço postal',
			'apply_card.auth_token_missing' => 'Token de autenticação ausente',
			'apply_card.user_email_missing' => 'Email do usuário ausente. Por favor, atualize o perfil ou digite no endereço de cobrança.',
			'apply_card.something_went_wrong' => 'Algo deu errado',
			'common.retry' => 'Tentar novamente',
			'common.unknown' => 'Desconhecido',
			'common.copied_to_clipboard' => 'Copiado para a área de transferência',
			'common.error' => 'Erro',
			'common.ok' => 'OK',
			'common.gallery' => 'Galeria',
			'common.camera' => 'Câmera',
			'common.share' => 'Compartilhar',
			'common.save' => 'Salvar',
			'common.more' => 'Mais',
			'common.failed_to_pick_image' => 'Falha ao selecionar imagem',
			'common.email_not_found' => 'E-mail não encontrado',
			'common.email_session_lost' => 'Sessão de e-mail perdida',
			'common.please_enter_email' => 'Por favor, digite seu e-mail',
			'common.error_prefix' => 'Erro',
			'common.image_saved_to_gallery' => 'Imagem salva na galeria',
			'common.failed_to_save_image' => 'Falha ao salvar imagem',
			'common.passwords_do_not_match' => 'As senhas não coincidem',
			'common.session_expired' => 'Sessão expirada',
			'common.nickname_cannot_be_empty' => 'O apelido não pode estar vazio',
			'common.approved' => 'Aprovado',
			'common.new_password_length' => 'A nova senha deve ter pelo menos 6 caracteres',
			'deposit.deposit_usd' => 'Depositar USD',
			'deposit.select_method' => 'Selecionar um Método',
			'deposit.deposited_note' => 'USD depositado não está disponível para saque',
			'deposit.on_chain_deposit' => 'Depósito On-Chain',
			'deposit.binance_pay' => 'Binance Pay',
			'deposit.network' => 'Rede',
			'deposit.share' => 'Compartilhar',
			'deposit.select_network' => 'Selecionar Rede',
			'deposit.fee' => 'Taxa',
			'deposit.est_arrival' => 'Chegada estimada',
			'deposit.address' => 'Endereço',
			'deposit.address_copied' => 'Endereço copiado para a área de transferência',
			'deposit.minimum_deposit' => 'Depósito Mínimo',
			'deposit.contract_address' => 'Endereço do Contrato',
			'deposit.send_only_network' => 'Envie apenas ativos {network} para este endereço. Enviar outros ativos pode resultar em perda permanente.',
			'send.scan_qr_code' => 'Escanear Código QR',
			'send.scan_qr_to_transfer' => 'Escaneie o código QR para transferir',
			'send.receive' => 'Receber',
			'send.gallery' => 'Galeria',
			'send.select_country' => 'Selecionar País',
			'send.bank_account' => 'Conta Bancária',
			'send.country_region' => 'País/Região',
			'send.next' => 'Próximo',
			'send.set_amount' => 'Definir Valor',
			'send.continue_action' => 'Continuar',
			'send.share_qr_code' => 'Compartilhar Código QR',
			'send.scan_to_pay' => 'Escaneie com o app Blonix para pagar',
			'send.receive_crypto_wallet' => 'Receba cripto de usuários Blonix na sua carteira',
			'send.receive_crypto_pay' => 'Receba cripto do app Blonix para pagar',
			'send.edit_amount' => 'Editar Valor',
			'send.add_recipient' => 'Adicionar Destinatário',
			'send.recipient_name' => 'Nome do Destinatário',
			'send.enter_name' => 'Digite o Nome',
			'send.bank_name' => 'Nome do Banco',
			'send.enter_bank_name' => 'Digite o Nome do Banco',
			'send.swift_code' => 'Código SWIFT',
			'send.enter_swift_code' => 'Digite o Código SWIFT',
			'send.account_number' => 'Número da Conta',
			'send.enter_account_number' => 'Digite o Número da Conta',
			'send.share_labels.save' => 'Salvar',
			'send.share_labels.x' => 'X',
			'send.share_labels.telegram' => 'Telegram',
			'send.share_labels.whatsapp' => 'WhatsApp',
			'send.share_labels.more' => 'Mais',
			'send.qr_default_title' => 'BLONIX',
			'send.qr_default_subtitle' => 'Salvar',
			'send.payment_qr_code_subject' => 'Código QR de pagamento BLONIX',
			'send.pay_me_via_blonix' => 'Pague-me {amount} {tokenSymbol} via BLONIX',
			'referral.invite_friends' => 'Convidar Amigos',
			'referral.invite_now' => 'Convidar Agora',
			'referral.how_to_refer' => 'Como Indicar',
			'referral.refer_earn_up_to' => 'Indique e Ganhe Até \n',
			'referral.commission_label' => 'Comissão',
			'referral.share_referral_link' => 'Compartilhe seu link de indicação e comece a ganhar recompensas USDT',
			'referral.claim' => 'Reivindicar',
			'referral.ready_to_claim' => 'Pronto para Reivindicar',
			'referral.referral_code' => 'Código de Indicação',
			'referral.referral_link' => 'Link de Indicação',
			'referral.referral_rules' => 'Regras de Indicação',
			'referral.rules.how_to_refer_title' => 'Como indicar com sucesso',
			'referral.rules.how_to_refer_content' => 'Seus amigos precisam usar seu link de indicação exclusivo ou inserir seu ID de indicação durante o registro para estabelecer uma indicação bem-sucedida. Uma vez feita a indicação, ela não pode ser alterada. Uma relação de indicação não pode ser estabelecida após os usuários já estarem registrados.',
			'referral.rules.how_to_earn_title' => 'Como ganhar comissão',
			'referral.rules.how_to_earn_content' => 'Indique um amigo e você receberá comissão imediatamente quando ele ativar o cartão. Você também ganhará comissões contínuas em suas transações, liquidadas após 30 dias.\n\nAlém disso, oferecemos um programa de indicação de Nível 2. Você receberá mais da comissão que seu amigo ganha quando ele indicar outros, sem afetar seus ganhos.',
			'referral.rules.how_to_earn_more_title' => 'Como ganhar mais comissões',
			'referral.rules.how_to_earn_more_content' => 'Aumente seu nível de recompensas para ganhar mais comissão.\n\nConvide amigos para ativar seus cartões e verifique seu nível a qualquer momento na página de Indicação.',
			'referral.rules.related_statement_title' => 'Declaração relacionada',
			'referral.rules.related_statement_content' => 'Podemos alterar os termos e condições do programa de indicação a qualquer momento, certifique-se de verificá-lo regularmente. Se você continuar indicando amigos após termos feito alterações nos termos e condições, significará que você aceitou os novos termos.',
			_ => null,
		};
	}
}
