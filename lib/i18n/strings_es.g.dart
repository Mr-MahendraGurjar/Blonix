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
class TranslationsEs with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEs({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.es,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <es>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	late final TranslationsEs _root = this; // ignore: unused_field

	@override 
	TranslationsEs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEs(meta: meta ?? this.$meta);

	// Translations
	@override late final _TranslationsWelcomeEs welcome = _TranslationsWelcomeEs._(_root);
	@override late final _TranslationsOnboardingEs onboarding = _TranslationsOnboardingEs._(_root);
	@override late final _TranslationsButtonsEs buttons = _TranslationsButtonsEs._(_root);
	@override late final _TranslationsAuthEs auth = _TranslationsAuthEs._(_root);
	@override late final _TranslationsDashboardEs dashboard = _TranslationsDashboardEs._(_root);
	@override late final _TranslationsEarnEs earn = _TranslationsEarnEs._(_root);
	@override late final _TranslationsProfileEs profile = _TranslationsProfileEs._(_root);
	@override late final _TranslationsVerificationEs verification = _TranslationsVerificationEs._(_root);
	@override late final _TranslationsCardDetailEs card_detail = _TranslationsCardDetailEs._(_root);
	@override late final _TranslationsCardSettingsEs card_settings = _TranslationsCardSettingsEs._(_root);
	@override late final _TranslationsLimitsEs limits = _TranslationsLimitsEs._(_root);
	@override late final _TranslationsCloseCardEs close_card = _TranslationsCloseCardEs._(_root);
	@override late final _TranslationsChangeCardNameEs change_card_name = _TranslationsChangeCardNameEs._(_root);
	@override late final _TranslationsBindCardEs bind_card = _TranslationsBindCardEs._(_root);
	@override late final _TranslationsSecurityEs security = _TranslationsSecurityEs._(_root);
	@override late final _TranslationsCreatePasskeyEs create_passkey = _TranslationsCreatePasskeyEs._(_root);
	@override late final _TranslationsCardsEs cards = _TranslationsCardsEs._(_root);
	@override late final _TranslationsBottomNavEs bottom_nav = _TranslationsBottomNavEs._(_root);
	@override late final _TranslationsHubEs hub = _TranslationsHubEs._(_root);
	@override late final _TranslationsSuccessScreenEs success_screen = _TranslationsSuccessScreenEs._(_root);
	@override late final _TranslationsBenefitsEs benefits = _TranslationsBenefitsEs._(_root);
	@override late final _TranslationsApplyCardEs apply_card = _TranslationsApplyCardEs._(_root);
	@override late final _TranslationsCommonEs common = _TranslationsCommonEs._(_root);
	@override late final _TranslationsDepositEs deposit = _TranslationsDepositEs._(_root);
	@override late final _TranslationsSendEs send = _TranslationsSendEs._(_root);
	@override late final _TranslationsReferralEs referral = _TranslationsReferralEs._(_root);
}

// Path: welcome
class _TranslationsWelcomeEs implements TranslationsWelcomeEn {
	_TranslationsWelcomeEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bienvenido a Blonix';
}

// Path: onboarding
class _TranslationsOnboardingEs implements TranslationsOnboardingEn {
	_TranslationsOnboardingEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsOnboardingPage1Es page1 = _TranslationsOnboardingPage1Es._(_root);
	@override late final _TranslationsOnboardingPage2Es page2 = _TranslationsOnboardingPage2Es._(_root);
	@override late final _TranslationsOnboardingPage3Es page3 = _TranslationsOnboardingPage3Es._(_root);
}

// Path: buttons
class _TranslationsButtonsEs implements TranslationsButtonsEn {
	_TranslationsButtonsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get get_started => 'Comenzar';
	@override String get login => 'Iniciar Sesión';
	@override String get continue_action => 'Continuar';
	@override String get sign_up => 'Regístrate';
	@override String get register => 'Registrar';
	@override String get send => 'Enviar';
	@override String get deposit => 'Depositar';
	@override String get scan => 'Escanear';
	@override String get earn => 'Ganar';
	@override String get more => 'Más';
	@override String get apply_now => 'Aplicar Ahora';
	@override String get go_referral => 'Ir a Referidos';
	@override String get cancel => 'Cancelar';
	@override String get logout => 'Cerrar Sesión';
	@override String get withdraw => 'Retirar';
}

// Path: auth
class _TranslationsAuthEs implements TranslationsAuthEn {
	_TranslationsAuthEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsAuthSignInEs sign_in = _TranslationsAuthSignInEs._(_root);
	@override late final _TranslationsAuthSignUpEs sign_up = _TranslationsAuthSignUpEs._(_root);
	@override late final _TranslationsAuthLogoutDialogEs logout_dialog = _TranslationsAuthLogoutDialogEs._(_root);
	@override late final _TranslationsAuthBiometricEs biometric = _TranslationsAuthBiometricEs._(_root);
	@override late final _TranslationsAuthForgotPasswordEs forgot_password = _TranslationsAuthForgotPasswordEs._(_root);
	@override late final _TranslationsAuthOtpEs otp = _TranslationsAuthOtpEs._(_root);
	@override late final _TranslationsAuthResetPasswordEs reset_password = _TranslationsAuthResetPasswordEs._(_root);
	@override late final _TranslationsAuthMpinEs mpin = _TranslationsAuthMpinEs._(_root);
	@override late final _TranslationsAuthEnterMpinEs enter_mpin = _TranslationsAuthEnterMpinEs._(_root);
	@override late final _TranslationsAuthForgotMpinEs forgot_mpin = _TranslationsAuthForgotMpinEs._(_root);
	@override late final _TranslationsAuthPhoneLoginEs phone_login = _TranslationsAuthPhoneLoginEs._(_root);
}

// Path: dashboard
class _TranslationsDashboardEs implements TranslationsDashboardEn {
	_TranslationsDashboardEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mi Panel';
	@override String get total_balance => 'BALANCE TOTAL';
	@override String get transaction_history => 'Historial de Transacciones';
	@override String get monthly => 'Mensual';
	@override late final _TranslationsDashboardApplyCardEs apply_card = _TranslationsDashboardApplyCardEs._(_root);
	@override late final _TranslationsDashboardPhysicalCardEs physical_card = _TranslationsDashboardPhysicalCardEs._(_root);
	@override late final _TranslationsDashboardTeamUpEs team_up = _TranslationsDashboardTeamUpEs._(_root);
	@override late final _TranslationsDashboardDepositEs deposit = _TranslationsDashboardDepositEs._(_root);
	@override late final _TranslationsDashboardSendEs send = _TranslationsDashboardSendEs._(_root);
}

// Path: earn
class _TranslationsEarnEs implements TranslationsEarnEn {
	_TranslationsEarnEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsEarnWithdrawEs withdraw = _TranslationsEarnWithdrawEs._(_root);
}

// Path: profile
class _TranslationsProfileEs implements TranslationsProfileEn {
	_TranslationsProfileEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Perfil';
	@override String get loading => 'Cargando...';
	@override late final _TranslationsProfileReferralEs referral = _TranslationsProfileReferralEs._(_root);
	@override late final _TranslationsProfileSecurityEs security = _TranslationsProfileSecurityEs._(_root);
	@override late final _TranslationsProfilePaymentEs payment = _TranslationsProfilePaymentEs._(_root);
	@override late final _TranslationsProfileGeneralEs general = _TranslationsProfileGeneralEs._(_root);
	@override late final _TranslationsProfileActionEs action = _TranslationsProfileActionEs._(_root);
	@override String get change_email => 'Cambiar Correo';
	@override String get new_email_address => 'Nueva Dirección de Correo';
	@override String get enter_new_email => 'Ingresa nuevo correo';
	@override String get otp_code => 'Código OTP';
	@override String get send_otp => 'Enviar OTP';
	@override String get verify_update => 'Verificar y Actualizar';
	@override String get uid => 'UID';
	@override String get set_nickname => 'Establecer Apodo';
	@override String get enter_nickname => 'Ingresa apodo';
	@override String get identity_verification => 'Verificación de Identidad';
	@override String get account_verification => 'Verificación de Cuenta';
	@override String get save => 'Guardar';
	@override String get delete_account => 'Eliminar Cuenta';
	@override String get profile => 'Perfil';
	@override String get no_nickname => 'Sin Apodo';
	@override String get uid_label => 'UID :';
	@override String get uid_copied => 'UID copiado al portapapeles';
}

// Path: verification
class _TranslationsVerificationEs implements TranslationsVerificationEn {
	_TranslationsVerificationEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verificación de Cuenta';
	@override late final _TranslationsVerificationIntroEs intro = _TranslationsVerificationIntroEs._(_root);
	@override late final _TranslationsVerificationFormEs form = _TranslationsVerificationFormEs._(_root);
	@override late final _TranslationsVerificationScanEs scan = _TranslationsVerificationScanEs._(_root);
	@override late final _TranslationsVerificationStepsEs steps = _TranslationsVerificationStepsEs._(_root);
}

// Path: card_detail
class _TranslationsCardDetailEs implements TranslationsCardDetailEn {
	_TranslationsCardDetailEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get expiry_date => 'Fecha de Expiración';
	@override String get card_holder => 'Titular de la Tarjeta';
	@override String get cvv_code => 'Código CVV';
	@override String get virtual_card => 'Tarjeta Virtual';
	@override String get physical_card => 'Tarjeta Física';
}

// Path: card_settings
class _TranslationsCardSettingsEs implements TranslationsCardSettingsEn {
	_TranslationsCardSettingsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajustes';
	@override String get virtual_card => 'Tarjeta Virtual';
	@override String get physical_card => 'Tarjeta Física';
	@override String get card_number_cvv => 'Número de Tarjeta y CVV';
	@override String get pin_atm => 'PIN / Contraseña de Retiro ATM';
	@override String get freeze_card => 'Congelar Tarjeta';
	@override String get limit => 'Límite';
	@override String get change_card_name => 'Cambiar Nombre de Tarjeta';
	@override String get close_card => 'Cerrar Tarjeta';
}

// Path: limits
class _TranslationsLimitsEs implements TranslationsLimitsEn {
	_TranslationsLimitsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Límites';
	@override String get non_atm => 'Transacciones No-ATM';
	@override String get per_transaction => 'Límite por Transacción';
	@override String get daily => 'Límite Diario';
	@override String get monthly => 'Límite Mensual';
	@override String get yearly_limit => 'Límite Anual';
	@override String get failed_to_load => 'Error al cargar límites';
}

// Path: close_card
class _TranslationsCloseCardEs implements TranslationsCloseCardEn {
	_TranslationsCloseCardEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cerrar Tu Tarjeta';
	@override String get attention => 'Atención:';
	@override String get point_1 => '1. La operación de cerrar la tarjeta es irreversible';
	@override String get point_2 => '2. Se cobrará una tarifa de manejo de 2 USD por cerrar la tarjeta';
	@override String get point_3 => '3. Tenga en cuenta que antes de cerrar la tarjeta, el saldo de la tarjeta debe mantenerse en 2 USD para pagar la tarifa, de lo contrario la tarjeta no se cerrará';
	@override String get confirm => 'Confirmar';
	@override String get closed_successfully => 'Tarjeta cerrada exitosamente';
}

// Path: change_card_name
class _TranslationsChangeCardNameEs implements TranslationsChangeCardNameEn {
	_TranslationsChangeCardNameEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cambiar Nombre de Tarjeta';
	@override String get description => 'Puedes editar el nombre de esta tarjeta, por favor ingresa abajo';
	@override String get label => 'Nombre de Tarjeta';
	@override String get confirm => 'Confirmar';
	@override String get cancel => 'Cancelar';
}

// Path: bind_card
class _TranslationsBindCardEs implements TranslationsBindCardEn {
	_TranslationsBindCardEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vincular Tu Tarjeta';
	@override String get activation_code => 'Código de Activación';
	@override String get activation_code_hint => 'Por favor Ingresa';
	@override String get last_four_digits => 'Últimos cuatro dígitos de la tarjeta';
	@override String get last_four_digits_hint => 'Por favor Ingresa';
	@override String get attention => 'Atención';
	@override late final _TranslationsBindCardPointsEs points = _TranslationsBindCardPointsEs._(_root);
	@override String get next => 'Siguiente';
	@override String get confirm_title => 'Confirmar Vinculación de Tarjeta';
	@override String get card_details => 'Detalles de la Tarjeta';
	@override String get card_number => 'Número de Tarjeta';
	@override String get contact_info => 'Información de Contacto';
	@override String get verify_info => 'Por favor verifica que toda la información sea correcta. Después de vincular la tarjeta exitosamente, tu información se vinculará a esta tarjeta.';
	@override String get bind_btn => 'Vincular Tarjeta';
	@override String get bound_success => '¡Tarjeta vinculada y activada exitosamente!';
	@override String get failed_card_id => 'Error al recuperar el ID de la tarjeta';
	@override String get dont_go_back => 'Por favor no regreses hasta que se complete el proceso de tu tarjeta';
	@override String get exact_4_digits => 'Debe ser exactamente 4 dígitos';
	@override String get billing_req => 'Se requiere dirección de facturación';
}

// Path: security
class _TranslationsSecurityEs implements TranslationsSecurityEn {
	_TranslationsSecurityEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Seguridad';
	@override late final _TranslationsSecuritySecurityLevelEs security_level = _TranslationsSecuritySecurityLevelEs._(_root);
	@override late final _TranslationsSecurityAuthenticationMethodsEs authentication_methods = _TranslationsSecurityAuthenticationMethodsEs._(_root);
	@override late final _TranslationsSecurityPhoneAuthenticationEs phone_authentication = _TranslationsSecurityPhoneAuthenticationEs._(_root);
	@override late final _TranslationsSecurityAdvancedSecurityEs advanced_security = _TranslationsSecurityAdvancedSecurityEs._(_root);
	@override late final _TranslationsSecurityAccountManagementEs account_management = _TranslationsSecurityAccountManagementEs._(_root);
}

// Path: create_passkey
class _TranslationsCreatePasskeyEs implements TranslationsCreatePasskeyEn {
	_TranslationsCreatePasskeyEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Crear Llave de Acceso';
	@override String get no_password_title => 'No se requiere contraseña ni código';
	@override String get no_password_subtitle => 'Accede a tu cuenta solo con tu reconocimiento facial o huella.';
	@override String get more_secure_title => 'Más seguro que una contraseña';
	@override String get more_secure_subtitle => 'Asegura la seguridad de los activos basado en tu dispositivo';
	@override String get cross_device_title => 'Uso entre dispositivos';
	@override String get cross_device_subtitle => 'Usa la misma llave de acceso en tus dispositivos sincronizados.';
	@override String get add_new_passkey => 'Agregar Nueva Llave de Acceso';
}

// Path: cards
class _TranslationsCardsEs implements TranslationsCardsEn {
	_TranslationsCardsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tarjetas';
	@override String get virtual_card => 'Tarjeta Virtual';
	@override String get physical_card => 'Tarjeta Física';
	@override String get card_balance => 'SALDO DE LA TARJETA';
	@override String get no_transactions => 'Aún no hay transacciones';
	@override String get load_more => 'Cargar Más';
	@override String get transaction_history => 'Historial de Transacciones';
	@override String get yearly => 'Anual';
	@override late final _TranslationsCardsActionsEs actions = _TranslationsCardsActionsEs._(_root);
	@override late final _TranslationsCardsTopUpEs top_up = _TranslationsCardsTopUpEs._(_root);
	@override late final _TranslationsCardsDetailsEs details = _TranslationsCardsDetailsEs._(_root);
	@override late final _TranslationsCardsDaysEs days = _TranslationsCardsDaysEs._(_root);
	@override late final _TranslationsCardsMonthsEs months = _TranslationsCardsMonthsEs._(_root);
	@override late final _TranslationsCardsTransactionStatusEs transaction_status = _TranslationsCardsTransactionStatusEs._(_root);
	@override late final _TranslationsCardsCardPinEs card_pin = _TranslationsCardsCardPinEs._(_root);
	@override late final _TranslationsCardsTransactionDetailEs transaction_detail = _TranslationsCardsTransactionDetailEs._(_root);
	@override late final _TranslationsCardsCardActionsEs card_actions = _TranslationsCardsCardActionsEs._(_root);
}

// Path: bottom_nav
class _TranslationsBottomNavEs implements TranslationsBottomNavEn {
	_TranslationsBottomNavEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get home => 'Inicio';
	@override String get card => 'Tarjeta';
	@override String get benefits => 'Beneficios';
	@override String get hub => 'Centro';
}

// Path: hub
class _TranslationsHubEs implements TranslationsHubEn {
	_TranslationsHubEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsHubCategoriesEs categories = _TranslationsHubCategoriesEs._(_root);
	@override late final _TranslationsHubItemsEs items = _TranslationsHubItemsEs._(_root);
	@override String get coming_soon => 'Próximamente';
	@override String get got_it => 'Entendido';
	@override String get working_hard => '¡Estamos trabajando duro para traerte esta función pronto. ¡Mantente atento a las actualizaciones!';
}

// Path: success_screen
class _TranslationsSuccessScreenEs implements TranslationsSuccessScreenEn {
	_TranslationsSuccessScreenEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get payment_to => 'Pago a';
	@override String get amount => 'Monto';
	@override String get transition_info => 'Información de Transacción';
	@override String get view_details => 'Ver detalles de tu transacción';
	@override String get back_home => 'Volver al Inicio';
}

// Path: benefits
class _TranslationsBenefitsEs implements TranslationsBenefitsEn {
	_TranslationsBenefitsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Beneficios';
	@override String get send_amount => 'Monto a Enviar';
	@override String get share_qr => 'Compartir Código QR';
	@override String get hot_picks => 'Selecciones Populares';
	@override String get refer_earn => 'Referir\n& Ganar';
	@override String get commission => '¡Hasta 40%\nComisión!';
	@override String get total_earned => 'Total Ganado (USDT)';
	@override String get friends_referred => 'Amigos Referidos';
	@override String get exclusive_offers => 'Ofertas Exclusivas';
	@override String get limited_sale => 'Venta Limitada\n30% descuento';
	@override String get lets_invite => 'Invitemos';
	@override String get referral_challenge => 'Desafío de\nReferidos';
	@override String get limited_offer => 'Oferta Limitada';
	@override String get use_p2p => 'Usar P2P';
	@override String get get_free => 'Obtener Gratis';
	@override String get card => 'Tarjeta';
	@override String get p2p_desc => '¡Oferta por tiempo limitado para obtener\nnuestra Tarjeta Blonix GRATIS!';
	@override String get last_period => 'Último Período: 25 - 12 - 2025';
}

// Path: apply_card
class _TranslationsApplyCardEs implements TranslationsApplyCardEn {
	_TranslationsApplyCardEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Orden de Solicitud de Tarjeta';
	@override String get in_progress => 'En Progreso';
	@override String get in_progress_desc => 'Tu solicitud está en proceso, recibirás una actualización pronto';
	@override String get back_home => 'Volver al Inicio';
	@override String get success => 'Solicitud Exitosa';
	@override String get success_desc => 'Tu solicitud se completó exitosamente,\npuedes comenzar a usar tu Tarjeta BLONIX';
	@override String get view_card => 'Ver Tarjeta';
	@override String get billing_address => 'Dirección de Facturación';
	@override String get postal_address => 'Dirección Postal';
	@override String get country_region => 'País o Región';
	@override String get search => 'Buscar';
	@override String get start_typing => 'Comienza a escribir para buscar';
	@override String get title_label => 'Título';
	@override String get first_name => 'Nombre';
	@override String get last_name => 'Apellido';
	@override String get city => 'Ciudad (Inglés)';
	@override String get province => 'Provincia/Estado';
	@override String get email => 'Correo Electrónico';
	@override String get required => 'Requerido';
	@override String get invalid_email => 'Correo inválido';
	@override String get address_label => 'Dirección (Inglés)';
	@override String get postal_code => 'Código Postal';
	@override String get phone_number => 'Número de Teléfono';
	@override String get continue_btn => 'Continuar';
	@override String get pay => 'Pagar';
	@override String get type => 'Tipo';
	@override String get virtual_card => 'Tarjeta Virtual';
	@override String get physical_card => 'Tarjeta Física';
	@override String get subtotal => 'Subtotal';
	@override String get promo_code => 'Código Promocional';
	@override String get enter_promo => 'Ingresar código promocional';
	@override String get discount => 'Descuento';
	@override String get total => 'Total';
	@override String get add_billing_err => 'Por favor agrega dirección de facturación';
	@override String get add_postal_err => 'Por favor agrega dirección postal';
	@override String get success_msg => 'Solicitud de tarjeta enviada exitosamente';
	@override String get add_billing_address => 'Por favor agrega dirección de facturación';
	@override String get add_postal_address => 'Por favor agrega dirección postal';
	@override String get auth_token_missing => 'Token de autenticación faltante';
	@override String get user_email_missing => 'Correo del usuario faltante. Por favor actualiza el perfil o ingrésalo en la dirección de facturación.';
	@override String get something_went_wrong => 'Algo salió mal';
}

// Path: common
class _TranslationsCommonEs implements TranslationsCommonEn {
	_TranslationsCommonEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get retry => 'Reintentar';
	@override String get unknown => 'Desconocido';
	@override String get copied_to_clipboard => 'Copiado al portapapeles';
	@override String get error => 'Error';
	@override String get ok => 'Aceptar';
	@override String get gallery => 'Galería';
	@override String get camera => 'Cámara';
	@override String get share => 'Compartir';
	@override String get save => 'Guardar';
	@override String get more => 'Más';
	@override String get failed_to_pick_image => 'Error al seleccionar imagen';
	@override String get email_not_found => 'Correo no encontrado';
	@override String get email_session_lost => 'Sesión de correo perdida';
	@override String get please_enter_email => 'Por favor ingrese su correo';
	@override String get error_prefix => 'Error';
	@override String get image_saved_to_gallery => 'Imagen guardada en la galería';
	@override String get failed_to_save_image => 'Error al guardar imagen';
	@override String get passwords_do_not_match => 'Las contraseñas no coinciden';
	@override String get session_expired => 'Sesión expirada';
	@override String get nickname_cannot_be_empty => 'El apodo no puede estar vacío';
	@override String get approved => 'Aprobado';
	@override String get new_password_length => 'La nueva contraseña debe tener al menos 6 caracteres';
}

// Path: deposit
class _TranslationsDepositEs implements TranslationsDepositEn {
	_TranslationsDepositEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get deposit_usd => 'Depositar USD';
	@override String get select_method => 'Seleccionar un Método';
	@override String get deposited_note => 'Los USD depositados no están disponibles para retiro';
	@override String get on_chain_deposit => 'Depósito en Cadena';
	@override String get binance_pay => 'Binance Pay';
	@override String get network => 'Red';
	@override String get share => 'Compartir';
	@override String get select_network => 'Seleccionar Red';
	@override String get fee => 'Tarifa';
	@override String get est_arrival => 'Llegada estimada';
	@override String get address => 'Dirección';
	@override String get address_copied => 'Dirección copiada al portapapeles';
	@override String get minimum_deposit => 'Depósito Mínimo';
	@override String get contract_address => 'Dirección del Contrato';
	@override String get send_only_network => 'Envía solo activos {network} a esta dirección. Enviar otros activos puede resultar en pérdida permanente.';
}

// Path: send
class _TranslationsSendEs implements TranslationsSendEn {
	_TranslationsSendEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get scan_qr_code => 'Escanear Código QR';
	@override String get scan_qr_to_transfer => 'Escanee el código QR para transferir';
	@override String get receive => 'Recibir';
	@override String get gallery => 'Galería';
	@override String get select_country => 'Seleccionar País';
	@override String get bank_account => 'Cuenta Bancaria';
	@override String get country_region => 'País/Región';
	@override String get next => 'Siguiente';
	@override String get set_amount => 'Establecer Monto';
	@override String get continue_action => 'Continuar';
	@override String get share_qr_code => 'Compartir Código QR';
	@override String get scan_to_pay => 'Escanee con la app Blonix para pagar';
	@override String get receive_crypto_wallet => 'Recibe cripto de usuarios de Blonix en tu billetera';
	@override String get receive_crypto_pay => 'Recibe cripto de la app Blonix para pagar';
	@override String get edit_amount => 'Editar Monto';
	@override String get add_recipient => 'Agregar Destinatario';
	@override String get recipient_name => 'Nombre del Destinatario';
	@override String get enter_name => 'Ingrese el Nombre';
	@override String get bank_name => 'Nombre del Banco';
	@override String get enter_bank_name => 'Ingrese el Nombre del Banco';
	@override String get swift_code => 'Código SWIFT';
	@override String get enter_swift_code => 'Ingrese el Código SWIFT';
	@override String get account_number => 'Número de Cuenta';
	@override String get enter_account_number => 'Ingrese el Número de Cuenta';
	@override late final _TranslationsSendShareLabelsEs share_labels = _TranslationsSendShareLabelsEs._(_root);
	@override String get qr_default_title => 'BLONIX';
	@override String get qr_default_subtitle => 'Guardar';
	@override String get payment_qr_code_subject => 'Código QR de pago BLONIX';
	@override String get pay_me_via_blonix => 'Págame {amount} {tokenSymbol} vía BLONIX';
}

// Path: referral
class _TranslationsReferralEs implements TranslationsReferralEn {
	_TranslationsReferralEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get invite_friends => 'Invitar Amigos';
	@override String get invite_now => 'Invitar Ahora';
	@override String get how_to_refer => 'Cómo Referir';
	@override String get refer_earn_up_to => 'Referir y Ganar Hasta \n';
	@override String get commission_label => 'Comisión';
	@override String get share_referral_link => 'Comparte tu enlace de referido y comienza a ganar recompensas USDT';
	@override String get claim => 'Reclamar';
	@override String get ready_to_claim => 'Listo para Reclamar';
	@override String get referral_code => 'Código de Referencia';
	@override String get referral_link => 'Enlace de Referencia';
	@override String get referral_rules => 'Reglas de Referencia';
	@override late final _TranslationsReferralRulesEs rules = _TranslationsReferralRulesEs._(_root);
}

// Path: onboarding.page1
class _TranslationsOnboardingPage1Es implements TranslationsOnboardingPage1En {
	_TranslationsOnboardingPage1Es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Solución de pago\ncrypto rápida y fácil.';
	@override String get description => 'Métodos de gasto y gestión financiera\natravés de bancos digitales';
}

// Path: onboarding.page2
class _TranslationsOnboardingPage2Es implements TranslationsOnboardingPage2En {
	_TranslationsOnboardingPage2Es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Transacciones seguras\nal alcance de tu mano';
	@override String get description => 'Métodos de gasto y gestión financiera\natravés de bancos digitales';
}

// Path: onboarding.page3
class _TranslationsOnboardingPage3Es implements TranslationsOnboardingPage3En {
	_TranslationsOnboardingPage3Es._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gestiona tu portafolio\ncrypto fácilmente';
	@override String get description => 'Métodos de gasto y gestión financiera\natravés de bancos digitales';
}

// Path: auth.sign_in
class _TranslationsAuthSignInEs implements TranslationsAuthSignInEn {
	_TranslationsAuthSignInEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Inicia sesión en tu cuenta';
	@override String get subtitle => 'Ingresa tu correo y contraseña para iniciar sesión';
	@override String get email_hint => 'correo@ejemplo.com';
	@override String get email_label => 'Correo Electrónico';
	@override String get password_hint => '***********';
	@override String get password_label => 'Contraseña';
	@override String get forgot_password => '¿Olvidaste tu contraseña?';
	@override String get no_account => '¿No tienes una cuenta?  ';
	@override String get or_login_with => 'O inicia sesión con';
	@override String get google_title => 'Google';
	@override String get phone_title => 'Número de Teléfono';
	@override late final _TranslationsAuthSignInValidatorsEs validators = _TranslationsAuthSignInValidatorsEs._(_root);
}

// Path: auth.sign_up
class _TranslationsAuthSignUpEs implements TranslationsAuthSignUpEn {
	_TranslationsAuthSignUpEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Regístrate';
	@override String get subtitle => '¡Crea una cuenta para continuar!';
	@override String get repeat_password_hint => '***********';
	@override String get repeat_password_label => 'Repetir Contraseña';
	@override String get already_account => '¿Ya tienes una cuenta? ';
	@override String get any_referral => '¿Alguna Referencia? ';
	@override String get apply_code => 'Aplicar Código';
	@override late final _TranslationsAuthSignUpReferalEs referal = _TranslationsAuthSignUpReferalEs._(_root);
	@override String get or_sign_up_with => 'O regístrate con';
	@override late final _TranslationsAuthSignUpValidatorsEs validators = _TranslationsAuthSignUpValidatorsEs._(_root);
}

// Path: auth.logout_dialog
class _TranslationsAuthLogoutDialogEs implements TranslationsAuthLogoutDialogEn {
	_TranslationsAuthLogoutDialogEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cerrar Sesión';
	@override String get content => '¿Estás seguro de que deseas cerrar sesión?';
}

// Path: auth.biometric
class _TranslationsAuthBiometricEs implements TranslationsAuthBiometricEn {
	_TranslationsAuthBiometricEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Desbloquear Blonix';
	@override String subtitle({required Object biometricType}) => 'Usa ${biometricType} para acceder a tu cuenta';
	@override late final _TranslationsAuthBiometricTypesEs types = _TranslationsAuthBiometricTypesEs._(_root);
	@override String get error_auth => 'Autenticación fallida. Por favor intenta de nuevo.';
	@override String get error_generic => 'Ocurrió un error. Por favor intenta de nuevo.';
	@override String get try_again => 'Intentar de Nuevo';
}

// Path: auth.forgot_password
class _TranslationsAuthForgotPasswordEs implements TranslationsAuthForgotPasswordEn {
	_TranslationsAuthForgotPasswordEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Olvidé mi Contraseña';
	@override String get subtitle => 'Ingresa tu correo para recibir un OTP para restablecer la contraseña';
	@override String get send_otp => 'Enviar OTP';
}

// Path: auth.otp
class _TranslationsAuthOtpEs implements TranslationsAuthOtpEn {
	_TranslationsAuthOtpEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verificación';
	@override String get subtitle => 'Te hemos enviado el código de verificación a tu correo';
	@override String get validator => 'Por favor ingresa un código válido de 6 dígitos';
	@override String get error_missing_password => 'Falta contraseña para el registro';
}

// Path: auth.reset_password
class _TranslationsAuthResetPasswordEs implements TranslationsAuthResetPasswordEn {
	_TranslationsAuthResetPasswordEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Restablecer Contraseña';
	@override String get subtitle => 'Ingresa una nueva contraseña e inicia sesión';
	@override String get new_password_label => 'Nueva Contraseña';
	@override String get confirm_password_label => '*Confirmar Nueva Contraseña';
	@override String get change_button => 'Cambiar Contraseña';
	@override late final _TranslationsAuthResetPasswordValidatorsEs validators = _TranslationsAuthResetPasswordValidatorsEs._(_root);
}

// Path: auth.mpin
class _TranslationsAuthMpinEs implements TranslationsAuthMpinEn {
	_TranslationsAuthMpinEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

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
class _TranslationsAuthEnterMpinEs implements TranslationsAuthEnterMpinEn {
	_TranslationsAuthEnterMpinEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enter mPin';
	@override String get subtitle => 'Enter mPin to get into the app';
	@override String get enter_mpin_label => 'Enter mPin';
	@override String get forgot_mpin => 'Forgot mPin?';
	@override String get pin_required => 'Please enter your 4-digit PIN';
	@override String get invalid_pin => 'Invalid PIN. Please try again.';
}

// Path: auth.forgot_mpin
class _TranslationsAuthForgotMpinEs implements TranslationsAuthForgotMpinEn {
	_TranslationsAuthForgotMpinEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Forgot mPin';
	@override String get subtitle => 'Reset your security PIN using OTP verification';
	@override String get send_otp => 'Send OTP';
	@override String get send_otp_description => 'We\'ll send an OTP to your registered email to reset your PIN';
	@override String get reset_pin => 'Reset Pin';
}

// Path: auth.phone_login
class _TranslationsAuthPhoneLoginEs implements TranslationsAuthPhoneLoginEn {
	_TranslationsAuthPhoneLoginEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Log In via Phone Number';
	@override String get subtitle => 'Enter your phone number to log in to your account';
	@override String get phone_label => 'Phone Number';
	@override String get phone_hint => 'Enter phone number';
	@override String get send_otp => 'Send OTP';
	@override String get no_account => 'Don\'t have an account? ';
	@override String get otp_subtitle => 'We\'ve sent you the verification code on your phone';
	@override late final _TranslationsAuthPhoneLoginValidatorsEs validators = _TranslationsAuthPhoneLoginValidatorsEs._(_root);
}

// Path: dashboard.apply_card
class _TranslationsDashboardApplyCardEs implements TranslationsDashboardApplyCardEn {
	_TranslationsDashboardApplyCardEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get apply_for => 'Solicitar';
	@override String get card_today => 'Tarjeta Hoy!';
	@override String get subtitle => 'Comienza tu viaje de gastos crypto hoy';
	@override String get title => 'Elegir Tarjeta';
	@override late final _TranslationsDashboardApplyCardVirtualCardEs virtual_card = _TranslationsDashboardApplyCardVirtualCardEs._(_root);
	@override late final _TranslationsDashboardApplyCardPhysicalCardEs physical_card = _TranslationsDashboardApplyCardPhysicalCardEs._(_root);
	@override String get apply_button => 'Solicitar Tarjeta • ';
	@override String get price => '10 USD';
	@override late final _TranslationsDashboardApplyCardErrorsEs errors = _TranslationsDashboardApplyCardErrorsEs._(_root);
}

// Path: dashboard.physical_card
class _TranslationsDashboardPhysicalCardEs implements TranslationsDashboardPhysicalCardEn {
	_TranslationsDashboardPhysicalCardEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => '¡Obtén tu tarjeta física ahora!';
	@override String get subtitle => 'Tenemos más de 20 tarjetas para que elijas. ¡Selecciona tu tarjeta ahora!';
}

// Path: dashboard.team_up
class _TranslationsDashboardTeamUpEs implements TranslationsDashboardTeamUpEn {
	_TranslationsDashboardTeamUpEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get deal => 'Oferta en Equipo';
	@override String get title => 'Únete para\n30% dto';
	@override String get subtitle => 'Únete con tus amigos y disfruten descuentos juntos';
}

// Path: dashboard.deposit
class _TranslationsDashboardDepositEs implements TranslationsDashboardDepositEn {
	_TranslationsDashboardDepositEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Depositar';
	@override String get amount_label => 'Monto del Depósito';
	@override String get enter_amount => 'Ingresar Monto';
	@override String get min_max_limit => '0.01 USD - 50000 USD';
	@override String get button => 'Enviar Dinero';
	@override String get get_code => 'Obtener Código';
	@override String get code_subtitle => 'Escanea el código QR para depositar';
	@override String get copy_address => 'Copiar Dirección';
	@override String get save_image => 'Guardar Imagen';
	@override String get deposit_code_title => 'Código de Depósito';
	@override String get enter_code_label => 'Ingresar Código de Depósito';
	@override String get code_hint => 'código';
	@override String get coming_soon => 'Próximamente';
	@override late final _TranslationsDashboardDepositSelectCurrencyEs select_currency = _TranslationsDashboardDepositSelectCurrencyEs._(_root);
}

// Path: dashboard.send
class _TranslationsDashboardSendEs implements TranslationsDashboardSendEn {
	_TranslationsDashboardSendEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enviar a Usuario Blonix';
	@override String get new_recipient => 'Nuevo Destinatario';
	@override String get recent_recipient => 'Destinatario Reciente';
	@override String get no_data => 'Sin Datos';
	@override String get next => 'Siguiente';
	@override String get receive => 'Recibir';
	@override late final _TranslationsDashboardSendTransferAmountEs transfer_amount = _TranslationsDashboardSendTransferAmountEs._(_root);
	@override String get recipient => 'Destinatario';
	@override String get success_title => 'Enviado Exitosamente';
	@override late final _TranslationsDashboardSendSendToBlonixUserEs send_to_blonix_user = _TranslationsDashboardSendSendToBlonixUserEs._(_root);
	@override late final _TranslationsDashboardSendPayoutEs payout = _TranslationsDashboardSendPayoutEs._(_root);
	@override String get add_recipient => 'Agregar Destinatario';
	@override String get recipient_name => 'Nombre del Destinatario';
	@override String get enter_name => 'Ingrese el Nombre';
	@override String get bank_name => 'Nombre del Banco';
	@override String get enter_bank_name => 'Ingrese el Nombre del Banco';
	@override String get swift_code => 'Código SWIFT';
	@override String get enter_swift_code => 'Ingrese el Código SWIFT';
	@override String get account_number => 'Número de Cuenta';
	@override String get enter_account_number => 'Ingrese el Número de Cuenta';
}

// Path: earn.withdraw
class _TranslationsEarnWithdrawEs implements TranslationsEarnWithdrawEn {
	_TranslationsEarnWithdrawEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Retirar';
	@override String get enter_amount => 'Ingresar Monto';
	@override String get select_network => 'Seleccionar Red';
	@override String get success_title => 'Retiro Exitoso';
	@override String get success_subtitle => 'Tu solicitud de retiro ha sido procesada exitosamente.';
	@override late final _TranslationsEarnWithdrawOnChainEs on_chain = _TranslationsEarnWithdrawOnChainEs._(_root);
	@override late final _TranslationsEarnWithdrawFiatEs fiat = _TranslationsEarnWithdrawFiatEs._(_root);
}

// Path: profile.referral
class _TranslationsProfileReferralEs implements TranslationsProfileReferralEn {
	_TranslationsProfileReferralEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Referidos';
	@override String get subtitle => 'Refiere y Gana hasta 40% de Comisión.';
}

// Path: profile.security
class _TranslationsProfileSecurityEs implements TranslationsProfileSecurityEn {
	_TranslationsProfileSecurityEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get header => 'Configuración de Seguridad';
	@override String get title => 'Seguridad';
	@override String get status => 'Medio';
	@override String get app_lock_desc => 'App Lock admite desbloqueo biométrico y contraseña de gestos. Usaremos el método de desbloqueo que habilite para verificar sus permisos.';
}

// Path: profile.payment
class _TranslationsProfilePaymentEs implements TranslationsProfilePaymentEn {
	_TranslationsProfilePaymentEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get header => 'Configuración de Pago';
	@override String get priority => 'Prioridad de Pago';
	@override String get account_priority => 'Prioridad de Cuenta';
	@override String get low_balance => 'Alerta de Saldo Bajo';
}

// Path: profile.general
class _TranslationsProfileGeneralEs implements TranslationsProfileGeneralEn {
	_TranslationsProfileGeneralEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get header => 'General';
	@override String get settings => 'Ajustes';
	@override String get language => 'Idioma';
	@override String get support => 'Centro de Soporte';
	@override String get community => 'Comunidad';
	@override String get share => 'Compartir';
	@override String get about => 'Sobre Nosotros';
	@override String get terms_and_conditions => 'Términos y Condiciones';
	@override String get privacy_policy => 'Política de Privacidad';
}

// Path: profile.action
class _TranslationsProfileActionEs implements TranslationsProfileActionEn {
	_TranslationsProfileActionEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get logout => 'Cerrar Sesión';
}

// Path: verification.intro
class _TranslationsVerificationIntroEs implements TranslationsVerificationIntroEn {
	_TranslationsVerificationIntroEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Prepárate para ID,\nEscaneo Facial, Verificación\nde Documentos';
	@override String get id_scan_title => 'Escaneo de ID';
	@override String get id_scan_desc => 'Por favor captura una imagen clara y completa';
	@override String get face_scan_title => 'Escaneo Facial';
	@override String get face_scan_desc => 'Asegúrate de que tu selfie coincida con tu foto de ID';
	@override String get button => 'Iniciar Verificación';
}

// Path: verification.form
class _TranslationsVerificationFormEs implements TranslationsVerificationFormEn {
	_TranslationsVerificationFormEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Escanear ID';
	@override String get subtitle => 'Por favor ingresa los siguientes detalles';
	@override String get first_name => 'Nombre';
	@override String get last_name => 'Apellido';
	@override String get dob => 'Fecha de Nacimiento';
	@override String get nationality => 'Nacionalidad';
	@override String get id_type => 'Tipo de ID';
	@override String get id_number => 'Número de ID';
	@override String get address => 'Dirección';
	@override String get city => 'Ciudad';
	@override String get country => 'País';
	@override String get post_code => 'Código Postal';
	@override late final _TranslationsVerificationFormHintEs hint = _TranslationsVerificationFormHintEs._(_root);
	@override String get button => 'Continuar';
}

// Path: verification.scan
class _TranslationsVerificationScanEs implements TranslationsVerificationScanEn {
	_TranslationsVerificationScanEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title_id => 'Escanear ID';
	@override String get desc_id => 'Por favor captura una imagen clara y completa';
	@override String get title_face => 'Escaneo Facial';
	@override String get desc_face => 'Asegúrate de que tu selfie coincida con tu foto de ID';
	@override String get step_front => 'Lado Frontal';
	@override String get step_back => 'Lado Trasero';
	@override String get upload_hint => 'Sube una foto clara del frente de tu ID';
	@override String get confirm => '¿Te gustaría continuar con la imagen?';
	@override String get capture_image => 'Capturar Imagen';
	@override String get capture_face => 'Capturar Rostro';
	@override String get take_again => 'Tomar de Nuevo';
	@override String get continue_action => 'Continuar';
	@override String get upload_id_back => 'Por favor suba la imagen del reverso de la identificación';
	@override String get upload_id_front => 'Por favor suba la imagen del frente de la identificación';
}

// Path: verification.steps
class _TranslationsVerificationStepsEs implements TranslationsVerificationStepsEn {
	_TranslationsVerificationStepsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get follow_steps => 'Sigue los pasos para verificar tu cuenta';
	@override String get personal_information => 'Información personal';
	@override String get kContinue => 'Continuar';
	@override String get start_over => 'Empezar de nuevo';
	@override String get go_to_home => 'Ir a Inicio';
	@override String get liveness_check => 'Verificación de Vida';
	@override String get follow_instructions => 'Por favor sigue las instrucciones en la pantalla.';
	@override String get camera => 'Cámara';
	@override String get gallery => 'Galería';
	@override String get coming_soon => 'Próximamente';
	@override String get step_coming_soon => 'Paso {currentStep} Próximamente';
	@override String get verified => 'Verificado';
	@override String get in_progress => 'En Proceso';
	@override String get rejected => 'Rechazado';
	@override String get verified_success => 'Tu identidad ha sido verificada exitosamente.';
	@override String get verification_under_process => 'La verificación está en proceso, te notificaremos pronto';
	@override String get verification_rejected => 'Tu verificación fue rechazada. Por favor contacta a soporte para asistencia.';
	@override String get facial_recognition => 'Reconocimiento Facial';
	@override String get continue_action => 'Continuar';
	@override String get kyc_submitted_successfully => 'KYC enviado exitosamente';
}

// Path: bind_card.points
class _TranslationsBindCardPointsEs implements TranslationsBindCardPointsEn {
	_TranslationsBindCardPointsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get p1 => '1. Después de vincular la tarjeta. se activará automáticamente. Por favor recarga antes de usar para evitar fallas en la transacción debido a saldo insuficiente y activación de control de riesgo.';
	@override String get p2 => '2. Por favor confirma que la información es correcta. Después de agregar la tarjeta con éxito, tu información de verificación se vinculará a esta tarjeta.';
	@override String get p3 => '3. El código de activación está en el empaque. ¡Por favor no deseches el empaque antes de la activación!';
}

// Path: security.security_level
class _TranslationsSecuritySecurityLevelEs implements TranslationsSecuritySecurityLevelEn {
	_TranslationsSecuritySecurityLevelEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nivel de Seguridad';
	@override String get subtitle => 'Mejora la seguridad de tu cuenta';
}

// Path: security.authentication_methods
class _TranslationsSecurityAuthenticationMethodsEs implements TranslationsSecurityAuthenticationMethodsEn {
	_TranslationsSecurityAuthenticationMethodsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Métodos de Autenticación';
	@override String get passkey => 'Llave de Acceso';
	@override String get google_authenticator => 'Google Authenticator';
	@override String get email => 'Correo';
	@override String get phone => 'Teléfono';
}

// Path: security.phone_authentication
class _TranslationsSecurityPhoneAuthenticationEs implements TranslationsSecurityPhoneAuthenticationEn {
	_TranslationsSecurityPhoneAuthenticationEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get add_phone_number => 'Agregar número de teléfono';
	@override String get change_phone_number => 'Cambiar número de teléfono';
	@override String get no_phone_number => 'No se ha agregado número de teléfono';
	@override String get phone_number_label => 'Número de Teléfono';
	@override String get phone_number_hint => 'Ingrese número de teléfono';
	@override String get phone_required => 'Por favor ingrese su número de teléfono';
	@override String get phone_invalid => 'Por favor ingrese un número de teléfono válido';
	@override String get verify_update => 'Verificar y Actualizar';
}

// Path: security.advanced_security
class _TranslationsSecurityAdvancedSecurityEs implements TranslationsSecurityAdvancedSecurityEn {
	_TranslationsSecurityAdvancedSecurityEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Seguridad Avanzada';
	@override String get devices => 'Dispositivos';
	@override String get change_password => 'Cambiar Contraseña';
	@override String get app_lock => 'Bloqueo de App';
	@override String get card_privacy_control => 'Control de Privacidad de Tarjeta';
	@override String get device => 'Dispositivo';
	@override String get no_devices_found => 'No se encontraron dispositivos';
	@override String get device_warning => 'Si detecta alguna actividad inusual, actualice su contraseña de inmediato para garantizar la seguridad de la cuenta. Después de actualizar, se cerrará la sesión en todos los dispositivos.';
	@override String get remove_device_confirm => '¿Está seguro de que desea eliminar este dispositivo? Esta acción no se puede deshacer.';
	@override String get remove_device => 'Eliminar Dispositivo';
	@override String get removing => 'Eliminando...';
	@override String get remove => 'Eliminar';
	@override String get logout_from_all_devices => 'Cerrar sesión en todos los dispositivos';
	@override String get app_lock_desc => 'El bloqueo de la aplicación admite desbloqueo biométrico y contraseña de gestos. Usaremos el método de desbloqueo que habilite para verificar sus permisos.';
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
class _TranslationsSecurityAccountManagementEs implements TranslationsSecurityAccountManagementEn {
	_TranslationsSecurityAccountManagementEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gestión de Cuenta';
	@override String get account_enabled => 'Cuenta Habilitada';
	@override String get delete_account => 'Eliminar Cuenta';
}

// Path: cards.actions
class _TranslationsCardsActionsEs implements TranslationsCardsActionsEn {
	_TranslationsCardsActionsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get top_up => 'Recargar';
	@override String get view => 'Ver';
	@override String get settings => 'Configuración';
	@override String get new_card => 'Nueva Tarjeta';
}

// Path: cards.top_up
class _TranslationsCardsTopUpEs implements TranslationsCardsTopUpEn {
	_TranslationsCardsTopUpEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Recargar';
	@override String get amount_label => 'Monto de Recarga';
	@override String get min_amount => 'Mín. 10 USD';
	@override String get fees => 'Tarifas';
	@override String get received_amount => 'Monto Recibido';
	@override String get confirm => 'Confirmar';
	@override String get max => 'Máx';
	@override String get success => 'Depósito Exitoso';
	@override String get error_generic => 'Algo salió mal';
}

// Path: cards.details
class _TranslationsCardsDetailsEs implements TranslationsCardsDetailsEn {
	_TranslationsCardsDetailsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Detalles de la Tarjeta';
	@override String get security_info_title => 'Información de Seguridad';
	@override String get security_info_desc => 'Estos detalles se recuperan de forma segura y solo son visibles hasta que abandone esta pantalla.';
	@override String get copy_number => 'Número de Tarjeta';
	@override String get copy_expiry => 'Fecha de Vencimiento';
	@override String get copy_cvv => 'Código CVV';
	@override String copied_success({required Object label}) => '${label} copiado al portapapeles';
}

// Path: cards.days
class _TranslationsCardsDaysEs implements TranslationsCardsDaysEn {
	_TranslationsCardsDaysEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get monday => 'Lunes';
	@override String get tuesday => 'Martes';
	@override String get wednesday => 'Miércoles';
	@override String get thursday => 'Jueves';
	@override String get friday => 'Viernes';
	@override String get saturday => 'Sábado';
	@override String get sunday => 'Domingo';
}

// Path: cards.months
class _TranslationsCardsMonthsEs implements TranslationsCardsMonthsEn {
	_TranslationsCardsMonthsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get jan => 'Ene';
	@override String get feb => 'Feb';
	@override String get mar => 'Mar';
	@override String get apr => 'Abr';
	@override String get may => 'May';
	@override String get jun => 'Jun';
	@override String get jul => 'Jul';
	@override String get aug => 'Ago';
	@override String get sep => 'Sep';
	@override String get oct => 'Oct';
	@override String get nov => 'Nov';
	@override String get dec => 'Dic';
}

// Path: cards.transaction_status
class _TranslationsCardsTransactionStatusEs implements TranslationsCardsTransactionStatusEn {
	_TranslationsCardsTransactionStatusEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get authorization => 'Autorización';
	@override String get completed => 'Completado';
	@override String get refunded => 'Reembolsado';
	@override String get failed => 'Fallido';
}

// Path: cards.card_pin
class _TranslationsCardsCardPinEs implements TranslationsCardsCardPinEn {
	_TranslationsCardsCardPinEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'PIN de Tarjeta';
	@override String get error_loading => 'Error al cargar PIN';
	@override String get attention => 'Atención';
	@override String get pin_required => 'PIN es requerido para retiros de cajeros automáticos o transacciones fuera de línea.';
	@override String get do_not_share => 'Para proteger la seguridad de tu tarjeta, no compartas tu PIN con otros.';
	@override String get change_limit => 'El código PIN solo puede cambiarse una vez cada 6 meses.';
	@override String get change_pin => 'Cambiar PIN';
}

// Path: cards.transaction_detail
class _TranslationsCardsTransactionDetailEs implements TranslationsCardsTransactionDetailEn {
	_TranslationsCardsTransactionDetailEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Detalles de Transacción';
	@override String get no_details => 'No hay detalles de transacción disponibles';
	@override String get retry => 'Reintentar';
	@override String get session_expired => 'Sesión expirada';
	@override String get payment_account => 'Cuenta de Pago';
	@override String get payment_method => 'Método de Pago';
	@override String get credit_account => 'Cuenta de Crédito';
	@override String get transaction_events => 'Eventos de Transacción';
	@override String get date => 'Fecha';
	@override String get card_number => 'Número de Tarjeta';
	@override String get mcc => 'MCC';
	@override String get eating_place => 'Lugar de Comida';
	@override String get type => 'Tipo';
	@override String get channel => 'Canal';
	@override String get merchant_country => 'País del Comerciante';
	@override String get transaction_id => 'ID de Transacción';
	@override String get principal => 'Principal';
	@override String get reversal => 'Reversión';
	@override String get refund => 'Reembolso';
}

// Path: cards.card_actions
class _TranslationsCardsCardActionsEs implements TranslationsCardsCardActionsEn {
	_TranslationsCardsCardActionsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get apply_physical => 'Solicitar Tarjeta Física';
	@override String get apply_physical_subtitle => 'Registra tu tarjeta física en línea\nSoporta retiros de cajeros automáticos y\ntransacciones POS';
	@override String get apply_virtual => 'Solicitar Tarjeta Virtual';
	@override String get apply_virtual_subtitle => 'Solicita una tarjeta virtual en línea';
	@override String get bind_physical => 'Vincular Tarjeta Física';
	@override String get bind_physical_subtitle => 'Activa una tarjeta obtenida de un\nagente fuera de línea';
}

// Path: hub.categories
class _TranslationsHubCategoriesEs implements TranslationsHubCategoriesEn {
	_TranslationsHubCategoriesEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get popular => 'Popular';
	@override String get card => 'Tarjeta';
	@override String get transaction => 'Transacción';
	@override String get support => 'Soporte';
}

// Path: hub.items
class _TranslationsHubItemsEs implements TranslationsHubItemsEn {
	_TranslationsHubItemsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get p2p => 'P2P';
	@override String get referral => 'Referido';
	@override String get gift => 'Regalo';
	@override String get vouchers => 'Vales';
	@override String get credit => 'Crédito';
	@override String get withdraw => 'Retirar';
	@override String get apply => 'Aplicar';
	@override String get priority => 'Prioridad';
	@override String get deposit => 'Depositar';
	@override String get earn => 'Ganar';
	@override String get send => 'Enviar';
	@override String get receive => 'Recibir';
	@override String get scan => 'Escanear';
	@override String get convert => 'Convertir';
	@override String get alert => 'Alerta';
	@override String get help => 'Ayuda';
	@override String get community => 'Comunidad';
	@override String get chat => 'Chat';
}

// Path: send.share_labels
class _TranslationsSendShareLabelsEs implements TranslationsSendShareLabelsEn {
	_TranslationsSendShareLabelsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get save => 'Guardar';
	@override String get x => 'X';
	@override String get telegram => 'Telegram';
	@override String get whatsapp => 'WhatsApp';
	@override String get more => 'Más';
}

// Path: referral.rules
class _TranslationsReferralRulesEs implements TranslationsReferralRulesEn {
	_TranslationsReferralRulesEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get how_to_refer_title => 'Cómo referir exitosamente';
	@override String get how_to_refer_content => 'Tus amigos deben usar tu enlace de referencia único o ingresar tu ID de referencia durante el registro para establecer una referencia exitosa. Una vez realizada la referencia, no se puede cambiar. No se puede establecer una relación de referencia después de que los usuarios ya estén registrados.';
	@override String get how_to_earn_title => 'Cómo ganar comisión';
	@override String get how_to_earn_content => 'Refiere a un amigo y recibirás comisión inmediatamente cuando active su tarjeta. También ganarás comisiones continuas en sus transacciones, liquidadas después de 30 días.\n\nAdemás, ofrecemos un programa de referencia de Nivel 2. Obtendrás más de la comisión que tu amigo gana cuando refiera a otros sin afectar sus ganancias.';
	@override String get how_to_earn_more_title => 'Cómo ganar más comisiones';
	@override String get how_to_earn_more_content => 'Aumenta tu nivel de recompensas para ganar más comisión.\n\nInvita amigos a activar sus tarjetas y verifica tu nivel en cualquier momento en la página de Referidos.';
	@override String get related_statement_title => 'Declaración relacionada';
	@override String get related_statement_content => 'Podemos cambiar los términos y condiciones del programa de referidos en cualquier momento, asegúrate de revisarlo regularmente. Si continúas refiriendo amigos después de que hayamos realizado cambios en los términos y condiciones, significará que has aceptado los nuevos términos.';
}

// Path: auth.sign_in.validators
class _TranslationsAuthSignInValidatorsEs implements TranslationsAuthSignInValidatorsEn {
	_TranslationsAuthSignInValidatorsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get email_required => 'Por favor ingresa tu correo';
	@override String get email_invalid => 'Por favor ingresa un correo válido';
	@override String get password_required => 'Por favor ingresa tu contraseña';
}

// Path: auth.sign_up.referal
class _TranslationsAuthSignUpReferalEs implements TranslationsAuthSignUpReferalEn {
	_TranslationsAuthSignUpReferalEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get do_you_have_a_referral_code => '¿Tienes un código de referencia?';
	@override String get enter_your_referral_code => 'Ingresa tu código de referencia para ganar recompensas';
	@override String get enter_referral_code => 'Ingresar Código de Referencia ';
	@override String get kContinue => 'Continuar';
	@override String get congratulations => '¡Felicidades!';
	@override String get you_have_earned => 'Has ganado';
}

// Path: auth.sign_up.validators
class _TranslationsAuthSignUpValidatorsEs implements TranslationsAuthSignUpValidatorsEn {
	_TranslationsAuthSignUpValidatorsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get password_length => 'La contraseña debe tener al menos 6 caracteres';
	@override String get repeat_password_required => 'Por favor repite tu contraseña';
	@override String get password_mismatch => 'Las contraseñas no coinciden';
}

// Path: auth.biometric.types
class _TranslationsAuthBiometricTypesEs implements TranslationsAuthBiometricTypesEn {
	_TranslationsAuthBiometricTypesEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get face_id => 'Face ID';
	@override String get fingerprint => 'Huella Digital';
	@override String get biometric => 'Biometría';
}

// Path: auth.reset_password.validators
class _TranslationsAuthResetPasswordValidatorsEs implements TranslationsAuthResetPasswordValidatorsEn {
	_TranslationsAuthResetPasswordValidatorsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get required => 'Por favor ingresa tu nueva contraseña';
	@override String get confirm_required => 'Por favor confirma tu contraseña';
	@override String get mismatch => 'Las contraseñas no coinciden';
}

// Path: auth.phone_login.validators
class _TranslationsAuthPhoneLoginValidatorsEs implements TranslationsAuthPhoneLoginValidatorsEn {
	_TranslationsAuthPhoneLoginValidatorsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get phone_required => 'Please enter your phone number';
	@override String get phone_invalid => 'Please enter a valid phone number';
}

// Path: dashboard.apply_card.virtual_card
class _TranslationsDashboardApplyCardVirtualCardEs implements TranslationsDashboardApplyCardVirtualCardEn {
	_TranslationsDashboardApplyCardVirtualCardEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tarjeta Virtual';
	@override String get subtitle => 'Paga sin contacto en línea o en tienda';
}

// Path: dashboard.apply_card.physical_card
class _TranslationsDashboardApplyCardPhysicalCardEs implements TranslationsDashboardApplyCardPhysicalCardEn {
	_TranslationsDashboardApplyCardPhysicalCardEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tarjeta Física';
	@override String get subtitle => 'Toca y Paga • Retiro en ATM';
}

// Path: dashboard.apply_card.errors
class _TranslationsDashboardApplyCardErrorsEs implements TranslationsDashboardApplyCardErrorsEn {
	_TranslationsDashboardApplyCardErrorsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get virtual_limit => 'Solo puedes tener hasta 2 tarjetas virtuales.';
	@override String get physical_limit => 'Solo puedes tener hasta 3 tarjetas físicas.';
	@override String get kyc_required => 'Completa la verificación de identidad (KYC) para solicitar una tarjeta.';
}

// Path: dashboard.deposit.select_currency
class _TranslationsDashboardDepositSelectCurrencyEs implements TranslationsDashboardDepositSelectCurrencyEn {
	_TranslationsDashboardDepositSelectCurrencyEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Seleccionar Moneda';
	@override late final _TranslationsDashboardDepositSelectCurrencyTabsEs tabs = _TranslationsDashboardDepositSelectCurrencyTabsEs._(_root);
	@override late final _TranslationsDashboardDepositSelectCurrencyLocalDescEs local_desc = _TranslationsDashboardDepositSelectCurrencyLocalDescEs._(_root);
}

// Path: dashboard.send.transfer_amount
class _TranslationsDashboardSendTransferAmountEs implements TranslationsDashboardSendTransferAmountEn {
	_TranslationsDashboardSendTransferAmountEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Monto de Transferencia';
	@override String get available => 'Saldo Disponible';
	@override String get add_note => 'Agregar Nota';
	@override String get confirm => 'Confirmar';
}

// Path: dashboard.send.send_to_blonix_user
class _TranslationsDashboardSendSendToBlonixUserEs implements TranslationsDashboardSendSendToBlonixUserEn {
	_TranslationsDashboardSendSendToBlonixUserEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enviar a Usuario Blonix';
	@override String get subtitle => 'Transferencia interna rápida, envía vía UID/Email/Teléfono';
}

// Path: dashboard.send.payout
class _TranslationsDashboardSendPayoutEs implements TranslationsDashboardSendPayoutEn {
	_TranslationsDashboardSendPayoutEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pago Fiat';
	@override String get subtitle => 'Envía Cripto y recibe fiat en tu cuenta bancaria o billetera electrónica';
	@override String get amount_label => 'Monto a Enviar';
	@override String get recipient_label => 'Destinatario Recibe';
	@override String get receive_with => 'Recibir con';
	@override String get select_recipient => 'Seleccionar/agregar destinatario';
	@override String get fee => 'Tarifa';
	@override String get estimated_arrival => 'Llegada Estimada ';
	@override String get check_recipient => 'Seleccionar destinatario para verificar';
	@override String get error_amount => 'Por favor ingresa un monto válido';
	@override String get available => 'Disponible 0 USDT';
}

// Path: earn.withdraw.on_chain
class _TranslationsEarnWithdrawOnChainEs implements TranslationsEarnWithdrawOnChainEn {
	_TranslationsEarnWithdrawOnChainEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Retiro en cadena';
	@override String get subtitle => 'Transferir crypto a una billetera externa';
}

// Path: earn.withdraw.fiat
class _TranslationsEarnWithdrawFiatEs implements TranslationsEarnWithdrawFiatEn {
	_TranslationsEarnWithdrawFiatEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pago Fiat';
	@override String get subtitle => 'Retirar Crypto y recibir fiat en tu cuenta bancaria';
}

// Path: verification.form.hint
class _TranslationsVerificationFormHintEs implements TranslationsVerificationFormHintEn {
	_TranslationsVerificationFormHintEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get first_name => 'Ingresa Nombre';
	@override String get last_name => 'Ingresa Apellido';
	@override String get date => 'Seleccionar Fecha';
	@override String get nationality => 'Seleccionar Nacionalidad';
	@override String get id_type => 'Seleccionar Tipo de ID';
	@override String get id_number => 'Ingresa Número de ID';
	@override String get address => 'Ingresa Dirección';
	@override String get city => 'Ingresa Ciudad';
	@override String get country => 'Ingresa País';
	@override String get post_code => 'Ingresa Código Postal';
}

// Path: dashboard.deposit.select_currency.tabs
class _TranslationsDashboardDepositSelectCurrencyTabsEs implements TranslationsDashboardDepositSelectCurrencyTabsEn {
	_TranslationsDashboardDepositSelectCurrencyTabsEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get all => 'Todas';
	@override String get crypto => 'Cripto';
	@override String get local => 'Moneda Local';
}

// Path: dashboard.deposit.select_currency.local_desc
class _TranslationsDashboardDepositSelectCurrencyLocalDescEs implements TranslationsDashboardDepositSelectCurrencyLocalDescEn {
	_TranslationsDashboardDepositSelectCurrencyLocalDescEs._(this._root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get sort_code => 'Código de Clasificación y Número de Cuenta';
	@override String get iban => 'IBAN y Swift/BIC';
}

/// The flat map containing all translations for locale <es>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'welcome.title' => 'Bienvenido a Blonix',
			'onboarding.page1.title' => 'Solución de pago\ncrypto rápida y fácil.',
			'onboarding.page1.description' => 'Métodos de gasto y gestión financiera\natravés de bancos digitales',
			'onboarding.page2.title' => 'Transacciones seguras\nal alcance de tu mano',
			'onboarding.page2.description' => 'Métodos de gasto y gestión financiera\natravés de bancos digitales',
			'onboarding.page3.title' => 'Gestiona tu portafolio\ncrypto fácilmente',
			'onboarding.page3.description' => 'Métodos de gasto y gestión financiera\natravés de bancos digitales',
			'buttons.get_started' => 'Comenzar',
			'buttons.login' => 'Iniciar Sesión',
			'buttons.continue_action' => 'Continuar',
			'buttons.sign_up' => 'Regístrate',
			'buttons.register' => 'Registrar',
			'buttons.send' => 'Enviar',
			'buttons.deposit' => 'Depositar',
			'buttons.scan' => 'Escanear',
			'buttons.earn' => 'Ganar',
			'buttons.more' => 'Más',
			'buttons.apply_now' => 'Aplicar Ahora',
			'buttons.go_referral' => 'Ir a Referidos',
			'buttons.cancel' => 'Cancelar',
			'buttons.logout' => 'Cerrar Sesión',
			'buttons.withdraw' => 'Retirar',
			'auth.sign_in.title' => 'Inicia sesión en tu cuenta',
			'auth.sign_in.subtitle' => 'Ingresa tu correo y contraseña para iniciar sesión',
			'auth.sign_in.email_hint' => 'correo@ejemplo.com',
			'auth.sign_in.email_label' => 'Correo Electrónico',
			'auth.sign_in.password_hint' => '***********',
			'auth.sign_in.password_label' => 'Contraseña',
			'auth.sign_in.forgot_password' => '¿Olvidaste tu contraseña?',
			'auth.sign_in.no_account' => '¿No tienes una cuenta?  ',
			'auth.sign_in.or_login_with' => 'O inicia sesión con',
			'auth.sign_in.google_title' => 'Google',
			'auth.sign_in.phone_title' => 'Número de Teléfono',
			'auth.sign_in.validators.email_required' => 'Por favor ingresa tu correo',
			'auth.sign_in.validators.email_invalid' => 'Por favor ingresa un correo válido',
			'auth.sign_in.validators.password_required' => 'Por favor ingresa tu contraseña',
			'auth.sign_up.title' => 'Regístrate',
			'auth.sign_up.subtitle' => '¡Crea una cuenta para continuar!',
			'auth.sign_up.repeat_password_hint' => '***********',
			'auth.sign_up.repeat_password_label' => 'Repetir Contraseña',
			'auth.sign_up.already_account' => '¿Ya tienes una cuenta? ',
			'auth.sign_up.any_referral' => '¿Alguna Referencia? ',
			'auth.sign_up.apply_code' => 'Aplicar Código',
			'auth.sign_up.referal.do_you_have_a_referral_code' => '¿Tienes un código de referencia?',
			'auth.sign_up.referal.enter_your_referral_code' => 'Ingresa tu código de referencia para ganar recompensas',
			'auth.sign_up.referal.enter_referral_code' => 'Ingresar Código de Referencia ',
			'auth.sign_up.referal.kContinue' => 'Continuar',
			'auth.sign_up.referal.congratulations' => '¡Felicidades!',
			'auth.sign_up.referal.you_have_earned' => 'Has ganado',
			'auth.sign_up.or_sign_up_with' => 'O regístrate con',
			'auth.sign_up.validators.password_length' => 'La contraseña debe tener al menos 6 caracteres',
			'auth.sign_up.validators.repeat_password_required' => 'Por favor repite tu contraseña',
			'auth.sign_up.validators.password_mismatch' => 'Las contraseñas no coinciden',
			'auth.logout_dialog.title' => 'Cerrar Sesión',
			'auth.logout_dialog.content' => '¿Estás seguro de que deseas cerrar sesión?',
			'auth.biometric.title' => 'Desbloquear Blonix',
			'auth.biometric.subtitle' => ({required Object biometricType}) => 'Usa ${biometricType} para acceder a tu cuenta',
			'auth.biometric.types.face_id' => 'Face ID',
			'auth.biometric.types.fingerprint' => 'Huella Digital',
			'auth.biometric.types.biometric' => 'Biometría',
			'auth.biometric.error_auth' => 'Autenticación fallida. Por favor intenta de nuevo.',
			'auth.biometric.error_generic' => 'Ocurrió un error. Por favor intenta de nuevo.',
			'auth.biometric.try_again' => 'Intentar de Nuevo',
			'auth.forgot_password.title' => 'Olvidé mi Contraseña',
			'auth.forgot_password.subtitle' => 'Ingresa tu correo para recibir un OTP para restablecer la contraseña',
			'auth.forgot_password.send_otp' => 'Enviar OTP',
			'auth.otp.title' => 'Verificación',
			'auth.otp.subtitle' => 'Te hemos enviado el código de verificación a tu correo',
			'auth.otp.validator' => 'Por favor ingresa un código válido de 6 dígitos',
			'auth.otp.error_missing_password' => 'Falta contraseña para el registro',
			'auth.reset_password.title' => 'Restablecer Contraseña',
			'auth.reset_password.subtitle' => 'Ingresa una nueva contraseña e inicia sesión',
			'auth.reset_password.new_password_label' => 'Nueva Contraseña',
			'auth.reset_password.confirm_password_label' => '*Confirmar Nueva Contraseña',
			'auth.reset_password.change_button' => 'Cambiar Contraseña',
			'auth.reset_password.validators.required' => 'Por favor ingresa tu nueva contraseña',
			'auth.reset_password.validators.confirm_required' => 'Por favor confirma tu contraseña',
			'auth.reset_password.validators.mismatch' => 'Las contraseñas no coinciden',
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
			'dashboard.title' => 'Mi Panel',
			'dashboard.total_balance' => 'BALANCE TOTAL',
			'dashboard.transaction_history' => 'Historial de Transacciones',
			'dashboard.monthly' => 'Mensual',
			'dashboard.apply_card.apply_for' => 'Solicitar',
			'dashboard.apply_card.card_today' => 'Tarjeta Hoy!',
			'dashboard.apply_card.subtitle' => 'Comienza tu viaje de gastos crypto hoy',
			'dashboard.apply_card.title' => 'Elegir Tarjeta',
			'dashboard.apply_card.virtual_card.title' => 'Tarjeta Virtual',
			'dashboard.apply_card.virtual_card.subtitle' => 'Paga sin contacto en línea o en tienda',
			'dashboard.apply_card.physical_card.title' => 'Tarjeta Física',
			'dashboard.apply_card.physical_card.subtitle' => 'Toca y Paga • Retiro en ATM',
			'dashboard.apply_card.apply_button' => 'Solicitar Tarjeta • ',
			'dashboard.apply_card.price' => '10 USD',
			'dashboard.apply_card.errors.virtual_limit' => 'Solo puedes tener hasta 2 tarjetas virtuales.',
			'dashboard.apply_card.errors.physical_limit' => 'Solo puedes tener hasta 3 tarjetas físicas.',
			'dashboard.apply_card.errors.kyc_required' => 'Completa la verificación de identidad (KYC) para solicitar una tarjeta.',
			'dashboard.physical_card.title' => '¡Obtén tu tarjeta física ahora!',
			'dashboard.physical_card.subtitle' => 'Tenemos más de 20 tarjetas para que elijas. ¡Selecciona tu tarjeta ahora!',
			'dashboard.team_up.deal' => 'Oferta en Equipo',
			'dashboard.team_up.title' => 'Únete para\n30% dto',
			'dashboard.team_up.subtitle' => 'Únete con tus amigos y disfruten descuentos juntos',
			'dashboard.deposit.title' => 'Depositar',
			'dashboard.deposit.amount_label' => 'Monto del Depósito',
			'dashboard.deposit.enter_amount' => 'Ingresar Monto',
			'dashboard.deposit.min_max_limit' => '0.01 USD - 50000 USD',
			'dashboard.deposit.button' => 'Enviar Dinero',
			'dashboard.deposit.get_code' => 'Obtener Código',
			'dashboard.deposit.code_subtitle' => 'Escanea el código QR para depositar',
			'dashboard.deposit.copy_address' => 'Copiar Dirección',
			'dashboard.deposit.save_image' => 'Guardar Imagen',
			'dashboard.deposit.deposit_code_title' => 'Código de Depósito',
			'dashboard.deposit.enter_code_label' => 'Ingresar Código de Depósito',
			'dashboard.deposit.code_hint' => 'código',
			'dashboard.deposit.coming_soon' => 'Próximamente',
			'dashboard.deposit.select_currency.title' => 'Seleccionar Moneda',
			'dashboard.deposit.select_currency.tabs.all' => 'Todas',
			'dashboard.deposit.select_currency.tabs.crypto' => 'Cripto',
			'dashboard.deposit.select_currency.tabs.local' => 'Moneda Local',
			'dashboard.deposit.select_currency.local_desc.sort_code' => 'Código de Clasificación y Número de Cuenta',
			'dashboard.deposit.select_currency.local_desc.iban' => 'IBAN y Swift/BIC',
			'dashboard.send.title' => 'Enviar a Usuario Blonix',
			'dashboard.send.new_recipient' => 'Nuevo Destinatario',
			'dashboard.send.recent_recipient' => 'Destinatario Reciente',
			'dashboard.send.no_data' => 'Sin Datos',
			'dashboard.send.next' => 'Siguiente',
			'dashboard.send.receive' => 'Recibir',
			'dashboard.send.transfer_amount.title' => 'Monto de Transferencia',
			'dashboard.send.transfer_amount.available' => 'Saldo Disponible',
			'dashboard.send.transfer_amount.add_note' => 'Agregar Nota',
			'dashboard.send.transfer_amount.confirm' => 'Confirmar',
			'dashboard.send.recipient' => 'Destinatario',
			'dashboard.send.success_title' => 'Enviado Exitosamente',
			'dashboard.send.send_to_blonix_user.title' => 'Enviar a Usuario Blonix',
			'dashboard.send.send_to_blonix_user.subtitle' => 'Transferencia interna rápida, envía vía UID/Email/Teléfono',
			'dashboard.send.payout.title' => 'Pago Fiat',
			'dashboard.send.payout.subtitle' => 'Envía Cripto y recibe fiat en tu cuenta bancaria o billetera electrónica',
			'dashboard.send.payout.amount_label' => 'Monto a Enviar',
			'dashboard.send.payout.recipient_label' => 'Destinatario Recibe',
			'dashboard.send.payout.receive_with' => 'Recibir con',
			'dashboard.send.payout.select_recipient' => 'Seleccionar/agregar destinatario',
			'dashboard.send.payout.fee' => 'Tarifa',
			'dashboard.send.payout.estimated_arrival' => 'Llegada Estimada ',
			'dashboard.send.payout.check_recipient' => 'Seleccionar destinatario para verificar',
			'dashboard.send.payout.error_amount' => 'Por favor ingresa un monto válido',
			'dashboard.send.payout.available' => 'Disponible 0 USDT',
			'dashboard.send.add_recipient' => 'Agregar Destinatario',
			'dashboard.send.recipient_name' => 'Nombre del Destinatario',
			'dashboard.send.enter_name' => 'Ingrese el Nombre',
			'dashboard.send.bank_name' => 'Nombre del Banco',
			'dashboard.send.enter_bank_name' => 'Ingrese el Nombre del Banco',
			'dashboard.send.swift_code' => 'Código SWIFT',
			'dashboard.send.enter_swift_code' => 'Ingrese el Código SWIFT',
			'dashboard.send.account_number' => 'Número de Cuenta',
			'dashboard.send.enter_account_number' => 'Ingrese el Número de Cuenta',
			'earn.withdraw.title' => 'Retirar',
			'earn.withdraw.enter_amount' => 'Ingresar Monto',
			'earn.withdraw.select_network' => 'Seleccionar Red',
			'earn.withdraw.success_title' => 'Retiro Exitoso',
			'earn.withdraw.success_subtitle' => 'Tu solicitud de retiro ha sido procesada exitosamente.',
			'earn.withdraw.on_chain.title' => 'Retiro en cadena',
			'earn.withdraw.on_chain.subtitle' => 'Transferir crypto a una billetera externa',
			'earn.withdraw.fiat.title' => 'Pago Fiat',
			'earn.withdraw.fiat.subtitle' => 'Retirar Crypto y recibir fiat en tu cuenta bancaria',
			'profile.title' => 'Perfil',
			'profile.loading' => 'Cargando...',
			'profile.referral.title' => 'Referidos',
			'profile.referral.subtitle' => 'Refiere y Gana hasta 40% de Comisión.',
			'profile.security.header' => 'Configuración de Seguridad',
			'profile.security.title' => 'Seguridad',
			'profile.security.status' => 'Medio',
			'profile.security.app_lock_desc' => 'App Lock admite desbloqueo biométrico y contraseña de gestos. Usaremos el método de desbloqueo que habilite para verificar sus permisos.',
			'profile.payment.header' => 'Configuración de Pago',
			'profile.payment.priority' => 'Prioridad de Pago',
			'profile.payment.account_priority' => 'Prioridad de Cuenta',
			'profile.payment.low_balance' => 'Alerta de Saldo Bajo',
			'profile.general.header' => 'General',
			'profile.general.settings' => 'Ajustes',
			'profile.general.language' => 'Idioma',
			'profile.general.support' => 'Centro de Soporte',
			'profile.general.community' => 'Comunidad',
			'profile.general.share' => 'Compartir',
			'profile.general.about' => 'Sobre Nosotros',
			'profile.general.terms_and_conditions' => 'Términos y Condiciones',
			'profile.general.privacy_policy' => 'Política de Privacidad',
			'profile.action.logout' => 'Cerrar Sesión',
			'profile.change_email' => 'Cambiar Correo',
			'profile.new_email_address' => 'Nueva Dirección de Correo',
			'profile.enter_new_email' => 'Ingresa nuevo correo',
			'profile.otp_code' => 'Código OTP',
			'profile.send_otp' => 'Enviar OTP',
			'profile.verify_update' => 'Verificar y Actualizar',
			'profile.uid' => 'UID',
			'profile.set_nickname' => 'Establecer Apodo',
			'profile.enter_nickname' => 'Ingresa apodo',
			'profile.identity_verification' => 'Verificación de Identidad',
			'profile.account_verification' => 'Verificación de Cuenta',
			'profile.save' => 'Guardar',
			'profile.delete_account' => 'Eliminar Cuenta',
			'profile.profile' => 'Perfil',
			'profile.no_nickname' => 'Sin Apodo',
			'profile.uid_label' => 'UID :',
			'profile.uid_copied' => 'UID copiado al portapapeles',
			'verification.title' => 'Verificación de Cuenta',
			'verification.intro.title' => 'Prepárate para ID,\nEscaneo Facial, Verificación\nde Documentos',
			'verification.intro.id_scan_title' => 'Escaneo de ID',
			'verification.intro.id_scan_desc' => 'Por favor captura una imagen clara y completa',
			'verification.intro.face_scan_title' => 'Escaneo Facial',
			'verification.intro.face_scan_desc' => 'Asegúrate de que tu selfie coincida con tu foto de ID',
			'verification.intro.button' => 'Iniciar Verificación',
			'verification.form.title' => 'Escanear ID',
			'verification.form.subtitle' => 'Por favor ingresa los siguientes detalles',
			'verification.form.first_name' => 'Nombre',
			'verification.form.last_name' => 'Apellido',
			'verification.form.dob' => 'Fecha de Nacimiento',
			'verification.form.nationality' => 'Nacionalidad',
			'verification.form.id_type' => 'Tipo de ID',
			'verification.form.id_number' => 'Número de ID',
			'verification.form.address' => 'Dirección',
			'verification.form.city' => 'Ciudad',
			'verification.form.country' => 'País',
			'verification.form.post_code' => 'Código Postal',
			'verification.form.hint.first_name' => 'Ingresa Nombre',
			'verification.form.hint.last_name' => 'Ingresa Apellido',
			'verification.form.hint.date' => 'Seleccionar Fecha',
			'verification.form.hint.nationality' => 'Seleccionar Nacionalidad',
			'verification.form.hint.id_type' => 'Seleccionar Tipo de ID',
			'verification.form.hint.id_number' => 'Ingresa Número de ID',
			'verification.form.hint.address' => 'Ingresa Dirección',
			'verification.form.hint.city' => 'Ingresa Ciudad',
			'verification.form.hint.country' => 'Ingresa País',
			'verification.form.hint.post_code' => 'Ingresa Código Postal',
			'verification.form.button' => 'Continuar',
			'verification.scan.title_id' => 'Escanear ID',
			'verification.scan.desc_id' => 'Por favor captura una imagen clara y completa',
			'verification.scan.title_face' => 'Escaneo Facial',
			'verification.scan.desc_face' => 'Asegúrate de que tu selfie coincida con tu foto de ID',
			'verification.scan.step_front' => 'Lado Frontal',
			'verification.scan.step_back' => 'Lado Trasero',
			'verification.scan.upload_hint' => 'Sube una foto clara del frente de tu ID',
			'verification.scan.confirm' => '¿Te gustaría continuar con la imagen?',
			'verification.scan.capture_image' => 'Capturar Imagen',
			'verification.scan.capture_face' => 'Capturar Rostro',
			'verification.scan.take_again' => 'Tomar de Nuevo',
			'verification.scan.continue_action' => 'Continuar',
			'verification.scan.upload_id_back' => 'Por favor suba la imagen del reverso de la identificación',
			'verification.scan.upload_id_front' => 'Por favor suba la imagen del frente de la identificación',
			'verification.steps.follow_steps' => 'Sigue los pasos para verificar tu cuenta',
			'verification.steps.personal_information' => 'Información personal',
			'verification.steps.kContinue' => 'Continuar',
			'verification.steps.start_over' => 'Empezar de nuevo',
			'verification.steps.go_to_home' => 'Ir a Inicio',
			'verification.steps.liveness_check' => 'Verificación de Vida',
			'verification.steps.follow_instructions' => 'Por favor sigue las instrucciones en la pantalla.',
			'verification.steps.camera' => 'Cámara',
			'verification.steps.gallery' => 'Galería',
			'verification.steps.coming_soon' => 'Próximamente',
			'verification.steps.step_coming_soon' => 'Paso {currentStep} Próximamente',
			'verification.steps.verified' => 'Verificado',
			'verification.steps.in_progress' => 'En Proceso',
			'verification.steps.rejected' => 'Rechazado',
			'verification.steps.verified_success' => 'Tu identidad ha sido verificada exitosamente.',
			'verification.steps.verification_under_process' => 'La verificación está en proceso, te notificaremos pronto',
			'verification.steps.verification_rejected' => 'Tu verificación fue rechazada. Por favor contacta a soporte para asistencia.',
			'verification.steps.facial_recognition' => 'Reconocimiento Facial',
			'verification.steps.continue_action' => 'Continuar',
			'verification.steps.kyc_submitted_successfully' => 'KYC enviado exitosamente',
			'card_detail.expiry_date' => 'Fecha de Expiración',
			'card_detail.card_holder' => 'Titular de la Tarjeta',
			'card_detail.cvv_code' => 'Código CVV',
			'card_detail.virtual_card' => 'Tarjeta Virtual',
			'card_detail.physical_card' => 'Tarjeta Física',
			'card_settings.title' => 'Ajustes',
			'card_settings.virtual_card' => 'Tarjeta Virtual',
			'card_settings.physical_card' => 'Tarjeta Física',
			'card_settings.card_number_cvv' => 'Número de Tarjeta y CVV',
			'card_settings.pin_atm' => 'PIN / Contraseña de Retiro ATM',
			'card_settings.freeze_card' => 'Congelar Tarjeta',
			'card_settings.limit' => 'Límite',
			'card_settings.change_card_name' => 'Cambiar Nombre de Tarjeta',
			'card_settings.close_card' => 'Cerrar Tarjeta',
			'limits.title' => 'Límites',
			'limits.non_atm' => 'Transacciones No-ATM',
			'limits.per_transaction' => 'Límite por Transacción',
			'limits.daily' => 'Límite Diario',
			'limits.monthly' => 'Límite Mensual',
			'limits.yearly_limit' => 'Límite Anual',
			'limits.failed_to_load' => 'Error al cargar límites',
			'close_card.title' => 'Cerrar Tu Tarjeta',
			'close_card.attention' => 'Atención:',
			'close_card.point_1' => '1. La operación de cerrar la tarjeta es irreversible',
			'close_card.point_2' => '2. Se cobrará una tarifa de manejo de 2 USD por cerrar la tarjeta',
			'close_card.point_3' => '3. Tenga en cuenta que antes de cerrar la tarjeta, el saldo de la tarjeta debe mantenerse en 2 USD para pagar la tarifa, de lo contrario la tarjeta no se cerrará',
			'close_card.confirm' => 'Confirmar',
			'close_card.closed_successfully' => 'Tarjeta cerrada exitosamente',
			'change_card_name.title' => 'Cambiar Nombre de Tarjeta',
			'change_card_name.description' => 'Puedes editar el nombre de esta tarjeta, por favor ingresa abajo',
			'change_card_name.label' => 'Nombre de Tarjeta',
			'change_card_name.confirm' => 'Confirmar',
			'change_card_name.cancel' => 'Cancelar',
			'bind_card.title' => 'Vincular Tu Tarjeta',
			'bind_card.activation_code' => 'Código de Activación',
			'bind_card.activation_code_hint' => 'Por favor Ingresa',
			'bind_card.last_four_digits' => 'Últimos cuatro dígitos de la tarjeta',
			'bind_card.last_four_digits_hint' => 'Por favor Ingresa',
			'bind_card.attention' => 'Atención',
			'bind_card.points.p1' => '1. Después de vincular la tarjeta. se activará automáticamente. Por favor recarga antes de usar para evitar fallas en la transacción debido a saldo insuficiente y activación de control de riesgo.',
			'bind_card.points.p2' => '2. Por favor confirma que la información es correcta. Después de agregar la tarjeta con éxito, tu información de verificación se vinculará a esta tarjeta.',
			'bind_card.points.p3' => '3. El código de activación está en el empaque. ¡Por favor no deseches el empaque antes de la activación!',
			'bind_card.next' => 'Siguiente',
			'bind_card.confirm_title' => 'Confirmar Vinculación de Tarjeta',
			'bind_card.card_details' => 'Detalles de la Tarjeta',
			'bind_card.card_number' => 'Número de Tarjeta',
			'bind_card.contact_info' => 'Información de Contacto',
			'bind_card.verify_info' => 'Por favor verifica que toda la información sea correcta. Después de vincular la tarjeta exitosamente, tu información se vinculará a esta tarjeta.',
			'bind_card.bind_btn' => 'Vincular Tarjeta',
			'bind_card.bound_success' => '¡Tarjeta vinculada y activada exitosamente!',
			'bind_card.failed_card_id' => 'Error al recuperar el ID de la tarjeta',
			'bind_card.dont_go_back' => 'Por favor no regreses hasta que se complete el proceso de tu tarjeta',
			'bind_card.exact_4_digits' => 'Debe ser exactamente 4 dígitos',
			'bind_card.billing_req' => 'Se requiere dirección de facturación',
			'security.title' => 'Seguridad',
			'security.security_level.title' => 'Nivel de Seguridad',
			'security.security_level.subtitle' => 'Mejora la seguridad de tu cuenta',
			'security.authentication_methods.title' => 'Métodos de Autenticación',
			'security.authentication_methods.passkey' => 'Llave de Acceso',
			'security.authentication_methods.google_authenticator' => 'Google Authenticator',
			'security.authentication_methods.email' => 'Correo',
			'security.authentication_methods.phone' => 'Teléfono',
			'security.phone_authentication.add_phone_number' => 'Agregar número de teléfono',
			'security.phone_authentication.change_phone_number' => 'Cambiar número de teléfono',
			'security.phone_authentication.no_phone_number' => 'No se ha agregado número de teléfono',
			'security.phone_authentication.phone_number_label' => 'Número de Teléfono',
			'security.phone_authentication.phone_number_hint' => 'Ingrese número de teléfono',
			'security.phone_authentication.phone_required' => 'Por favor ingrese su número de teléfono',
			'security.phone_authentication.phone_invalid' => 'Por favor ingrese un número de teléfono válido',
			'security.phone_authentication.verify_update' => 'Verificar y Actualizar',
			'security.advanced_security.title' => 'Seguridad Avanzada',
			'security.advanced_security.devices' => 'Dispositivos',
			'security.advanced_security.change_password' => 'Cambiar Contraseña',
			'security.advanced_security.app_lock' => 'Bloqueo de App',
			'security.advanced_security.card_privacy_control' => 'Control de Privacidad de Tarjeta',
			'security.advanced_security.device' => 'Dispositivo',
			'security.advanced_security.no_devices_found' => 'No se encontraron dispositivos',
			'security.advanced_security.device_warning' => 'Si detecta alguna actividad inusual, actualice su contraseña de inmediato para garantizar la seguridad de la cuenta. Después de actualizar, se cerrará la sesión en todos los dispositivos.',
			'security.advanced_security.remove_device_confirm' => '¿Está seguro de que desea eliminar este dispositivo? Esta acción no se puede deshacer.',
			'security.advanced_security.remove_device' => 'Eliminar Dispositivo',
			'security.advanced_security.removing' => 'Eliminando...',
			'security.advanced_security.remove' => 'Eliminar',
			'security.advanced_security.logout_from_all_devices' => 'Cerrar sesión en todos los dispositivos',
			'security.advanced_security.app_lock_desc' => 'El bloqueo de la aplicación admite desbloqueo biométrico y contraseña de gestos. Usaremos el método de desbloqueo que habilite para verificar sus permisos.',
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
			'security.account_management.title' => 'Gestión de Cuenta',
			'security.account_management.account_enabled' => 'Cuenta Habilitada',
			'security.account_management.delete_account' => 'Eliminar Cuenta',
			'create_passkey.title' => 'Crear Llave de Acceso',
			'create_passkey.no_password_title' => 'No se requiere contraseña ni código',
			'create_passkey.no_password_subtitle' => 'Accede a tu cuenta solo con tu reconocimiento facial o huella.',
			'create_passkey.more_secure_title' => 'Más seguro que una contraseña',
			'create_passkey.more_secure_subtitle' => 'Asegura la seguridad de los activos basado en tu dispositivo',
			'create_passkey.cross_device_title' => 'Uso entre dispositivos',
			'create_passkey.cross_device_subtitle' => 'Usa la misma llave de acceso en tus dispositivos sincronizados.',
			'create_passkey.add_new_passkey' => 'Agregar Nueva Llave de Acceso',
			'cards.title' => 'Tarjetas',
			'cards.virtual_card' => 'Tarjeta Virtual',
			'cards.physical_card' => 'Tarjeta Física',
			'cards.card_balance' => 'SALDO DE LA TARJETA',
			'cards.no_transactions' => 'Aún no hay transacciones',
			'cards.load_more' => 'Cargar Más',
			'cards.transaction_history' => 'Historial de Transacciones',
			'cards.yearly' => 'Anual',
			'cards.actions.top_up' => 'Recargar',
			'cards.actions.view' => 'Ver',
			'cards.actions.settings' => 'Configuración',
			'cards.actions.new_card' => 'Nueva Tarjeta',
			'cards.top_up.title' => 'Recargar',
			'cards.top_up.amount_label' => 'Monto de Recarga',
			'cards.top_up.min_amount' => 'Mín. 10 USD',
			'cards.top_up.fees' => 'Tarifas',
			'cards.top_up.received_amount' => 'Monto Recibido',
			'cards.top_up.confirm' => 'Confirmar',
			'cards.top_up.max' => 'Máx',
			'cards.top_up.success' => 'Depósito Exitoso',
			'cards.top_up.error_generic' => 'Algo salió mal',
			'cards.details.title' => 'Detalles de la Tarjeta',
			'cards.details.security_info_title' => 'Información de Seguridad',
			'cards.details.security_info_desc' => 'Estos detalles se recuperan de forma segura y solo son visibles hasta que abandone esta pantalla.',
			'cards.details.copy_number' => 'Número de Tarjeta',
			'cards.details.copy_expiry' => 'Fecha de Vencimiento',
			'cards.details.copy_cvv' => 'Código CVV',
			'cards.details.copied_success' => ({required Object label}) => '${label} copiado al portapapeles',
			'cards.days.monday' => 'Lunes',
			'cards.days.tuesday' => 'Martes',
			'cards.days.wednesday' => 'Miércoles',
			'cards.days.thursday' => 'Jueves',
			'cards.days.friday' => 'Viernes',
			'cards.days.saturday' => 'Sábado',
			'cards.days.sunday' => 'Domingo',
			'cards.months.jan' => 'Ene',
			'cards.months.feb' => 'Feb',
			'cards.months.mar' => 'Mar',
			'cards.months.apr' => 'Abr',
			'cards.months.may' => 'May',
			'cards.months.jun' => 'Jun',
			'cards.months.jul' => 'Jul',
			'cards.months.aug' => 'Ago',
			'cards.months.sep' => 'Sep',
			'cards.months.oct' => 'Oct',
			'cards.months.nov' => 'Nov',
			'cards.months.dec' => 'Dic',
			'cards.transaction_status.authorization' => 'Autorización',
			'cards.transaction_status.completed' => 'Completado',
			'cards.transaction_status.refunded' => 'Reembolsado',
			'cards.transaction_status.failed' => 'Fallido',
			'cards.card_pin.title' => 'PIN de Tarjeta',
			'cards.card_pin.error_loading' => 'Error al cargar PIN',
			'cards.card_pin.attention' => 'Atención',
			'cards.card_pin.pin_required' => 'PIN es requerido para retiros de cajeros automáticos o transacciones fuera de línea.',
			'cards.card_pin.do_not_share' => 'Para proteger la seguridad de tu tarjeta, no compartas tu PIN con otros.',
			'cards.card_pin.change_limit' => 'El código PIN solo puede cambiarse una vez cada 6 meses.',
			'cards.card_pin.change_pin' => 'Cambiar PIN',
			'cards.transaction_detail.title' => 'Detalles de Transacción',
			'cards.transaction_detail.no_details' => 'No hay detalles de transacción disponibles',
			'cards.transaction_detail.retry' => 'Reintentar',
			'cards.transaction_detail.session_expired' => 'Sesión expirada',
			'cards.transaction_detail.payment_account' => 'Cuenta de Pago',
			'cards.transaction_detail.payment_method' => 'Método de Pago',
			'cards.transaction_detail.credit_account' => 'Cuenta de Crédito',
			'cards.transaction_detail.transaction_events' => 'Eventos de Transacción',
			'cards.transaction_detail.date' => 'Fecha',
			'cards.transaction_detail.card_number' => 'Número de Tarjeta',
			'cards.transaction_detail.mcc' => 'MCC',
			'cards.transaction_detail.eating_place' => 'Lugar de Comida',
			'cards.transaction_detail.type' => 'Tipo',
			'cards.transaction_detail.channel' => 'Canal',
			'cards.transaction_detail.merchant_country' => 'País del Comerciante',
			'cards.transaction_detail.transaction_id' => 'ID de Transacción',
			'cards.transaction_detail.principal' => 'Principal',
			'cards.transaction_detail.reversal' => 'Reversión',
			'cards.transaction_detail.refund' => 'Reembolso',
			'cards.card_actions.apply_physical' => 'Solicitar Tarjeta Física',
			'cards.card_actions.apply_physical_subtitle' => 'Registra tu tarjeta física en línea\nSoporta retiros de cajeros automáticos y\ntransacciones POS',
			'cards.card_actions.apply_virtual' => 'Solicitar Tarjeta Virtual',
			'cards.card_actions.apply_virtual_subtitle' => 'Solicita una tarjeta virtual en línea',
			'cards.card_actions.bind_physical' => 'Vincular Tarjeta Física',
			'cards.card_actions.bind_physical_subtitle' => 'Activa una tarjeta obtenida de un\nagente fuera de línea',
			'bottom_nav.home' => 'Inicio',
			'bottom_nav.card' => 'Tarjeta',
			'bottom_nav.benefits' => 'Beneficios',
			'bottom_nav.hub' => 'Centro',
			'hub.categories.popular' => 'Popular',
			'hub.categories.card' => 'Tarjeta',
			'hub.categories.transaction' => 'Transacción',
			'hub.categories.support' => 'Soporte',
			'hub.items.p2p' => 'P2P',
			'hub.items.referral' => 'Referido',
			'hub.items.gift' => 'Regalo',
			'hub.items.vouchers' => 'Vales',
			'hub.items.credit' => 'Crédito',
			'hub.items.withdraw' => 'Retirar',
			'hub.items.apply' => 'Aplicar',
			'hub.items.priority' => 'Prioridad',
			'hub.items.deposit' => 'Depositar',
			'hub.items.earn' => 'Ganar',
			'hub.items.send' => 'Enviar',
			'hub.items.receive' => 'Recibir',
			'hub.items.scan' => 'Escanear',
			'hub.items.convert' => 'Convertir',
			'hub.items.alert' => 'Alerta',
			'hub.items.help' => 'Ayuda',
			'hub.items.community' => 'Comunidad',
			'hub.items.chat' => 'Chat',
			'hub.coming_soon' => 'Próximamente',
			'hub.got_it' => 'Entendido',
			'hub.working_hard' => '¡Estamos trabajando duro para traerte esta función pronto. ¡Mantente atento a las actualizaciones!',
			_ => null,
		} ?? switch (path) {
			'success_screen.payment_to' => 'Pago a',
			'success_screen.amount' => 'Monto',
			'success_screen.transition_info' => 'Información de Transacción',
			'success_screen.view_details' => 'Ver detalles de tu transacción',
			'success_screen.back_home' => 'Volver al Inicio',
			'benefits.title' => 'Beneficios',
			'benefits.send_amount' => 'Monto a Enviar',
			'benefits.share_qr' => 'Compartir Código QR',
			'benefits.hot_picks' => 'Selecciones Populares',
			'benefits.refer_earn' => 'Referir\n& Ganar',
			'benefits.commission' => '¡Hasta 40%\nComisión!',
			'benefits.total_earned' => 'Total Ganado (USDT)',
			'benefits.friends_referred' => 'Amigos Referidos',
			'benefits.exclusive_offers' => 'Ofertas Exclusivas',
			'benefits.limited_sale' => 'Venta Limitada\n30% descuento',
			'benefits.lets_invite' => 'Invitemos',
			'benefits.referral_challenge' => 'Desafío de\nReferidos',
			'benefits.limited_offer' => 'Oferta Limitada',
			'benefits.use_p2p' => 'Usar P2P',
			'benefits.get_free' => 'Obtener Gratis',
			'benefits.card' => 'Tarjeta',
			'benefits.p2p_desc' => '¡Oferta por tiempo limitado para obtener\nnuestra Tarjeta Blonix GRATIS!',
			'benefits.last_period' => 'Último Período: 25 - 12 - 2025',
			'apply_card.title' => 'Orden de Solicitud de Tarjeta',
			'apply_card.in_progress' => 'En Progreso',
			'apply_card.in_progress_desc' => 'Tu solicitud está en proceso, recibirás una actualización pronto',
			'apply_card.back_home' => 'Volver al Inicio',
			'apply_card.success' => 'Solicitud Exitosa',
			'apply_card.success_desc' => 'Tu solicitud se completó exitosamente,\npuedes comenzar a usar tu Tarjeta BLONIX',
			'apply_card.view_card' => 'Ver Tarjeta',
			'apply_card.billing_address' => 'Dirección de Facturación',
			'apply_card.postal_address' => 'Dirección Postal',
			'apply_card.country_region' => 'País o Región',
			'apply_card.search' => 'Buscar',
			'apply_card.start_typing' => 'Comienza a escribir para buscar',
			'apply_card.title_label' => 'Título',
			'apply_card.first_name' => 'Nombre',
			'apply_card.last_name' => 'Apellido',
			'apply_card.city' => 'Ciudad (Inglés)',
			'apply_card.province' => 'Provincia/Estado',
			'apply_card.email' => 'Correo Electrónico',
			'apply_card.required' => 'Requerido',
			'apply_card.invalid_email' => 'Correo inválido',
			'apply_card.address_label' => 'Dirección (Inglés)',
			'apply_card.postal_code' => 'Código Postal',
			'apply_card.phone_number' => 'Número de Teléfono',
			'apply_card.continue_btn' => 'Continuar',
			'apply_card.pay' => 'Pagar',
			'apply_card.type' => 'Tipo',
			'apply_card.virtual_card' => 'Tarjeta Virtual',
			'apply_card.physical_card' => 'Tarjeta Física',
			'apply_card.subtotal' => 'Subtotal',
			'apply_card.promo_code' => 'Código Promocional',
			'apply_card.enter_promo' => 'Ingresar código promocional',
			'apply_card.discount' => 'Descuento',
			'apply_card.total' => 'Total',
			'apply_card.add_billing_err' => 'Por favor agrega dirección de facturación',
			'apply_card.add_postal_err' => 'Por favor agrega dirección postal',
			'apply_card.success_msg' => 'Solicitud de tarjeta enviada exitosamente',
			'apply_card.add_billing_address' => 'Por favor agrega dirección de facturación',
			'apply_card.add_postal_address' => 'Por favor agrega dirección postal',
			'apply_card.auth_token_missing' => 'Token de autenticación faltante',
			'apply_card.user_email_missing' => 'Correo del usuario faltante. Por favor actualiza el perfil o ingrésalo en la dirección de facturación.',
			'apply_card.something_went_wrong' => 'Algo salió mal',
			'common.retry' => 'Reintentar',
			'common.unknown' => 'Desconocido',
			'common.copied_to_clipboard' => 'Copiado al portapapeles',
			'common.error' => 'Error',
			'common.ok' => 'Aceptar',
			'common.gallery' => 'Galería',
			'common.camera' => 'Cámara',
			'common.share' => 'Compartir',
			'common.save' => 'Guardar',
			'common.more' => 'Más',
			'common.failed_to_pick_image' => 'Error al seleccionar imagen',
			'common.email_not_found' => 'Correo no encontrado',
			'common.email_session_lost' => 'Sesión de correo perdida',
			'common.please_enter_email' => 'Por favor ingrese su correo',
			'common.error_prefix' => 'Error',
			'common.image_saved_to_gallery' => 'Imagen guardada en la galería',
			'common.failed_to_save_image' => 'Error al guardar imagen',
			'common.passwords_do_not_match' => 'Las contraseñas no coinciden',
			'common.session_expired' => 'Sesión expirada',
			'common.nickname_cannot_be_empty' => 'El apodo no puede estar vacío',
			'common.approved' => 'Aprobado',
			'common.new_password_length' => 'La nueva contraseña debe tener al menos 6 caracteres',
			'deposit.deposit_usd' => 'Depositar USD',
			'deposit.select_method' => 'Seleccionar un Método',
			'deposit.deposited_note' => 'Los USD depositados no están disponibles para retiro',
			'deposit.on_chain_deposit' => 'Depósito en Cadena',
			'deposit.binance_pay' => 'Binance Pay',
			'deposit.network' => 'Red',
			'deposit.share' => 'Compartir',
			'deposit.select_network' => 'Seleccionar Red',
			'deposit.fee' => 'Tarifa',
			'deposit.est_arrival' => 'Llegada estimada',
			'deposit.address' => 'Dirección',
			'deposit.address_copied' => 'Dirección copiada al portapapeles',
			'deposit.minimum_deposit' => 'Depósito Mínimo',
			'deposit.contract_address' => 'Dirección del Contrato',
			'deposit.send_only_network' => 'Envía solo activos {network} a esta dirección. Enviar otros activos puede resultar en pérdida permanente.',
			'send.scan_qr_code' => 'Escanear Código QR',
			'send.scan_qr_to_transfer' => 'Escanee el código QR para transferir',
			'send.receive' => 'Recibir',
			'send.gallery' => 'Galería',
			'send.select_country' => 'Seleccionar País',
			'send.bank_account' => 'Cuenta Bancaria',
			'send.country_region' => 'País/Región',
			'send.next' => 'Siguiente',
			'send.set_amount' => 'Establecer Monto',
			'send.continue_action' => 'Continuar',
			'send.share_qr_code' => 'Compartir Código QR',
			'send.scan_to_pay' => 'Escanee con la app Blonix para pagar',
			'send.receive_crypto_wallet' => 'Recibe cripto de usuarios de Blonix en tu billetera',
			'send.receive_crypto_pay' => 'Recibe cripto de la app Blonix para pagar',
			'send.edit_amount' => 'Editar Monto',
			'send.add_recipient' => 'Agregar Destinatario',
			'send.recipient_name' => 'Nombre del Destinatario',
			'send.enter_name' => 'Ingrese el Nombre',
			'send.bank_name' => 'Nombre del Banco',
			'send.enter_bank_name' => 'Ingrese el Nombre del Banco',
			'send.swift_code' => 'Código SWIFT',
			'send.enter_swift_code' => 'Ingrese el Código SWIFT',
			'send.account_number' => 'Número de Cuenta',
			'send.enter_account_number' => 'Ingrese el Número de Cuenta',
			'send.share_labels.save' => 'Guardar',
			'send.share_labels.x' => 'X',
			'send.share_labels.telegram' => 'Telegram',
			'send.share_labels.whatsapp' => 'WhatsApp',
			'send.share_labels.more' => 'Más',
			'send.qr_default_title' => 'BLONIX',
			'send.qr_default_subtitle' => 'Guardar',
			'send.payment_qr_code_subject' => 'Código QR de pago BLONIX',
			'send.pay_me_via_blonix' => 'Págame {amount} {tokenSymbol} vía BLONIX',
			'referral.invite_friends' => 'Invitar Amigos',
			'referral.invite_now' => 'Invitar Ahora',
			'referral.how_to_refer' => 'Cómo Referir',
			'referral.refer_earn_up_to' => 'Referir y Ganar Hasta \n',
			'referral.commission_label' => 'Comisión',
			'referral.share_referral_link' => 'Comparte tu enlace de referido y comienza a ganar recompensas USDT',
			'referral.claim' => 'Reclamar',
			'referral.ready_to_claim' => 'Listo para Reclamar',
			'referral.referral_code' => 'Código de Referencia',
			'referral.referral_link' => 'Enlace de Referencia',
			'referral.referral_rules' => 'Reglas de Referencia',
			'referral.rules.how_to_refer_title' => 'Cómo referir exitosamente',
			'referral.rules.how_to_refer_content' => 'Tus amigos deben usar tu enlace de referencia único o ingresar tu ID de referencia durante el registro para establecer una referencia exitosa. Una vez realizada la referencia, no se puede cambiar. No se puede establecer una relación de referencia después de que los usuarios ya estén registrados.',
			'referral.rules.how_to_earn_title' => 'Cómo ganar comisión',
			'referral.rules.how_to_earn_content' => 'Refiere a un amigo y recibirás comisión inmediatamente cuando active su tarjeta. También ganarás comisiones continuas en sus transacciones, liquidadas después de 30 días.\n\nAdemás, ofrecemos un programa de referencia de Nivel 2. Obtendrás más de la comisión que tu amigo gana cuando refiera a otros sin afectar sus ganancias.',
			'referral.rules.how_to_earn_more_title' => 'Cómo ganar más comisiones',
			'referral.rules.how_to_earn_more_content' => 'Aumenta tu nivel de recompensas para ganar más comisión.\n\nInvita amigos a activar sus tarjetas y verifica tu nivel en cualquier momento en la página de Referidos.',
			'referral.rules.related_statement_title' => 'Declaración relacionada',
			'referral.rules.related_statement_content' => 'Podemos cambiar los términos y condiciones del programa de referidos en cualquier momento, asegúrate de revisarlo regularmente. Si continúas refiriendo amigos después de que hayamos realizado cambios en los términos y condiciones, significará que has aceptado los nuevos términos.',
			_ => null,
		};
	}
}
