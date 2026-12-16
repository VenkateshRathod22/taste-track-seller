// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Taste Track Vendedor';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonSaving => 'Guardando…';

  @override
  String get commonContinue => 'Continuar';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get commonDone => 'Listo';

  @override
  String get commonEdit => 'Editar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonBack => 'Atrás';

  @override
  String get commonNext => 'Siguiente';

  @override
  String get commonSeeAll => 'Ver todo';

  @override
  String get commonSaved => 'Guardado';

  @override
  String get commonError => 'Algo salió mal';

  @override
  String get commonLoading => 'Cargando…';

  @override
  String get commonOptional => 'Opcional';

  @override
  String get commonToday => 'Hoy';

  @override
  String get commonYesterday => 'Ayer';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageSubtitle =>
      'Elige el idioma de la app. Los nombres de los productos de tu tienda se mantienen como los escribiste.';

  @override
  String get languageApplied => 'Idioma actualizado';

  @override
  String get prodTitle => 'Productos';

  @override
  String get prodSnapToList => 'Foto a anuncio';

  @override
  String get prodAddProduct => 'Añadir producto';

  @override
  String get prodEditProduct => 'Editar producto';

  @override
  String get prodCoverImage => 'Cover image';

  @override
  String get prodOtherImageSubTitle => 'Add up to 5 images.';

  @override
  String get prodFilterAll => 'Todos';

  @override
  String get prodFilterActive => 'Activos';

  @override
  String get prodFilterOut => 'Agotados';

  @override
  String get prodFilterPaused => 'En pausa';

  @override
  String get prodEmptyActiveTitle => 'No hay productos activos';

  @override
  String get prodEmptyActiveBody => 'Publica un anuncio para empezar a vender.';

  @override
  String get prodEmptyOutTitle => 'Nada agotado';

  @override
  String get prodEmptyOutBody => 'Los productos agotados aparecerán aquí.';

  @override
  String get prodEmptyPausedTitle => 'No hay productos en pausa';

  @override
  String get prodEmptyPausedBody =>
      'Los anuncios en pausa aparecerán en esta pestaña.';

  @override
  String get prodEmptyAllTitle => 'Aún no hay productos';

  @override
  String get prodEmptyAllBody =>
      'Añade un producto manualmente o usa Foto a anuncio para crear uno a partir de una foto.';

  @override
  String get prodLoadFailedTitle => 'No se pudieron cargar los productos';

  @override
  String get prodOutOfStock => 'Agotado';

  @override
  String prodStockLeft(int count) {
    return 'Quedan $count';
  }

  @override
  String prodInStock(int count) {
    return '$count en stock';
  }

  @override
  String get prodAiBadge => 'IA';

  @override
  String get prodStatusActive => 'Activo';

  @override
  String get prodStatusPaused => 'En pausa';

  @override
  String get prodStatusOutOfStock => 'Agotado';

  @override
  String get prodStatusDraft => 'Borrador';

  @override
  String get prodAddPhoto => 'Añadir foto del producto';

  @override
  String get prodChangePhoto => 'Cambiar';

  @override
  String get prodSectionBasics => 'Datos básicos';

  @override
  String get prodFieldTitle => 'Título';

  @override
  String get prodFieldTitleHint => 'Nombre del producto';

  @override
  String get prodFieldDescription => 'Descripción';

  @override
  String get prodFieldDescriptionHint => 'Lo que los compradores deben saber';

  @override
  String get prodSectionPricing => 'Precios';

  @override
  String get prodFieldSalePrice => 'Precio de venta';

  @override
  String get prodFieldOriginalPrice => 'Precio original';

  @override
  String get prodPricingHelp =>
      'Fija un precio original más alto que el de venta para mostrar un descuento.';

  @override
  String get prodSectionInventory => 'Inventario';

  @override
  String get prodFieldStock => 'Stock';

  @override
  String get prodFieldSku => 'SKU';

  @override
  String get prodFieldTags => 'Etiquetas';

  @override
  String get prodFieldTagsHint =>
      'Separadas por comas, ej. orgánico, más vendido';

  @override
  String get prodSectionListing => 'Anuncio';

  @override
  String get prodFieldStatus => 'Estado';

  @override
  String get prodFieldCategory => 'Categoría';

  @override
  String get prodSelectCategoryHint => 'Selecciona una categoría';

  @override
  String get prodSelectCategoryTitle => 'Seleccionar categoría';

  @override
  String get prodNoCategories => 'No hay categorías disponibles';

  @override
  String get prodSectionOptions => 'Variantes y adicionales';

  @override
  String get prodOptionsHelp =>
      'Usa variantes para una sola elección (talla, color). Usa adicionales para extras que los compradores puedan combinar.';

  @override
  String get prodAddVariation => 'Añadir variante';

  @override
  String get prodAddAddons => 'Añadir adicionales';

  @override
  String get prodGroupVariation => 'Variante';

  @override
  String get prodGroupAddons => 'Adicionales';

  @override
  String get prodGroupNameHintAddons => 'Nombre del grupo, ej. Toppings';

  @override
  String get prodGroupNameHintVariation => 'Nombre del grupo, ej. Talla';

  @override
  String get prodDefaultVariationName => 'Talla';

  @override
  String get prodSingleChoice => 'Elección única';

  @override
  String get prodMultiChoice => 'Elección múltiple';

  @override
  String get prodRequiredForCheckout => 'Obligatorio para el pago';

  @override
  String get prodOptionNameHint => 'Nombre de la opción';

  @override
  String get prodOptionValueHint => 'Valor, ej. Grande';

  @override
  String get prodOptionPriceHint => 'Precio +/-';

  @override
  String get prodAddOption => 'Añadir opción';

  @override
  String get prodSaveProduct => 'Guardar producto';

  @override
  String get prodErrorOriginalPriceInvalid =>
      'Ingresa un precio original válido o déjalo en blanco.';

  @override
  String get prodErrorOriginalPriceLow =>
      'El precio original debe ser mayor que el precio de venta.';

  @override
  String get prodErrorSelectCategory => 'Selecciona una categoría.';

  @override
  String get prodSnackCreated => 'Producto añadido';

  @override
  String get prodSnackUpdated => 'Producto actualizado';

  @override
  String get snapTitle => 'Foto a anuncio';

  @override
  String get snapAiBadge => 'IA';

  @override
  String get snapDiscard => 'Descartar';

  @override
  String get snapPublish => 'Publicar anuncio';

  @override
  String get snapCamera => 'Cámara';

  @override
  String get snapGallery => 'Galería';

  @override
  String get snapAnalyzing => 'Analizando tu foto…';

  @override
  String get snapAiUnavailable =>
      'Snap to List aún no está disponible. Añade tú mismo los detalles del producto.';

  @override
  String get snapAnalyzingSub => 'Redactando título, descripción y precio';

  @override
  String get snapDraftReady =>
      'Borrador generado — revisa y edita antes de publicar.';

  @override
  String get snapFieldTitle => 'Título';

  @override
  String get snapFieldCategory => 'Categoría';

  @override
  String get snapFieldSuggestedPrice => 'Precio sugerido';

  @override
  String get snapFieldDescription => 'Descripción';

  @override
  String snapBenchmark(String price, int percent) {
    return 'Sugerido $price · $percent% de confianza';
  }

  @override
  String get snapErrorSelectCategory => 'Selecciona una categoría.';

  @override
  String get snapPublished => 'Anuncio publicado';

  @override
  String get earnTitle => 'Ganancias';

  @override
  String get earnAvailableBalance => 'Saldo disponible';

  @override
  String get earnMinimumPayout => 'Pago mínimo';

  @override
  String get earnWithdraw => 'Retirar';

  @override
  String get earnPayoutHistory => 'Historial de pagos';

  @override
  String get earnNoPayouts => 'Aún no hay pagos';

  @override
  String get earnRequestPayout => 'Solicitar pago';

  @override
  String get earnSubmitting => 'Enviando…';

  @override
  String get earnConfirmWithdraw => 'Confirmar retiro';

  @override
  String get earnPayoutRequestedTitle => 'Pago solicitado';

  @override
  String get earnPayoutRequestedBody => 'Lo procesaremos en breve';

  @override
  String get earnInvalidAmount => 'Ingresa un monto válido.';

  @override
  String get earnPayoutFallback => 'Pago';

  @override
  String get earnStatusPending => 'Pendiente de revisión';

  @override
  String get earnStatusApproved => 'Aprobado';

  @override
  String get earnStatusPaid => 'Pagado';

  @override
  String get earnStatusRejected => 'Rechazado';

  @override
  String get earnStatusCancelled => 'Cancelado';

  @override
  String get revTitle => 'Reseñas';

  @override
  String revCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reseñas',
      one: '1 reseña',
    );
    return '$_temp0';
  }

  @override
  String get revFilterAll => 'Todas';

  @override
  String get revFilterFiveStar => '5 ★';

  @override
  String get revFilterWithPhotos => 'Con fotos';

  @override
  String get revEmptyTitle => 'Aún no hay reseñas';

  @override
  String get revEmptyBody =>
      'Las reseñas de clientes aparecerán aquí cuando los compradores dejen su opinión.';

  @override
  String get revYouReplied => 'Respondiste';

  @override
  String get revReply => 'Responder';

  @override
  String get revReplyTitle => 'Responder a la reseña';

  @override
  String get revReplyHint => 'Escribe una respuesta reflexiva…';

  @override
  String get revSendReply => 'Enviar respuesta';

  @override
  String get revReplySentTitle => 'Respuesta enviada';

  @override
  String get revReplySentBody => 'Tu respuesta ya está publicada';

  @override
  String get revReplyEmpty => 'Escribe primero una respuesta.';

  @override
  String get revCustomerFallback => 'Cliente';

  @override
  String get revProductFallback => 'Producto';

  @override
  String get revAgoNow => 'Ahora mismo';

  @override
  String get profStoreFallback => 'Tienda';

  @override
  String get profSellerFallback => 'Vendedor';

  @override
  String get profStatusActive => 'Vendedor activo';

  @override
  String get profStatusPending => 'Revisión pendiente';

  @override
  String get profStatusDraft => 'Configuración incompleta';

  @override
  String get profStatusSuspended => 'Suspendido';

  @override
  String get profRating => 'Calificación';

  @override
  String get profOrders => 'Pedidos';

  @override
  String get profResponse => 'Respuesta';

  @override
  String profResponseHours(int hours) {
    return '~$hours h';
  }

  @override
  String profResponseMinutes(int minutes) {
    return '~$minutes min';
  }

  @override
  String get profSectionStore => 'Tienda';

  @override
  String get profSectionAccount => 'Cuenta';

  @override
  String get profStoreDetails => 'Detalles de la tienda';

  @override
  String get profReviews => 'Reseñas';

  @override
  String get profAddProduct => 'Añadir producto';

  @override
  String get profPayoutSettings => 'Configuración de pagos';

  @override
  String get profDocuments => 'Documentos';

  @override
  String get profSignOut => 'Cerrar sesión';

  @override
  String get profStoreName => 'Nombre de la tienda';

  @override
  String get profBusinessType => 'Tipo de negocio';

  @override
  String get profDescription => 'Descripción';

  @override
  String get profStoreNameRequired => 'El nombre de la tienda es obligatorio.';

  @override
  String get profStoreUpdated => 'Detalles de la tienda actualizados';

  @override
  String profCurrentAccount(String account) {
    return 'Cuenta actual $account';
  }

  @override
  String get profAccountHolder => 'Titular de la cuenta';

  @override
  String get profBankName => 'Nombre del banco';

  @override
  String get profBankRequired =>
      'Ingresa el titular de la cuenta, el nombre del banco y el número de cuenta.';

  @override
  String get profSaveBank => 'Guardar cuenta bancaria';

  @override
  String get profPayoutUpdated => 'Cuenta de pago actualizada';

  @override
  String get navHome => 'Inicio';

  @override
  String get navProducts => 'Productos';

  @override
  String get navOrders => 'Pedidos';

  @override
  String get navEarnings => 'Ganancias';

  @override
  String get navProfile => 'Perfil';

  @override
  String get ordTitle => 'Pedidos';

  @override
  String get ordStatusNew => 'Nuevo';

  @override
  String get ordStatusPreparing => 'En preparación';

  @override
  String get ordStatusReady => 'Listo';

  @override
  String get ordStatusDone => 'Completado';

  @override
  String get ordEmpty => 'No hay pedidos aquí';

  @override
  String get ordLoadFailed => 'No se pudieron cargar los pedidos';

  @override
  String get ordActionFailed =>
      'No se pudo actualizar el pedido. Inténtalo de nuevo.';

  @override
  String get ordReject => 'Rechazar';

  @override
  String get ordAccept => 'Aceptar pedido';

  @override
  String get ordMarkReady => 'Marcar como listo para recoger';

  @override
  String ordFirstItemAndMore(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title + $count más',
      one: '$title + 1 más',
    );
    return '$_temp0';
  }

  @override
  String ordItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artículos',
      one: '1 artículo',
    );
    return '$_temp0';
  }

  @override
  String get ordNoItems => 'Sin artículos';

  @override
  String ordNumber(String number) {
    return 'Pedido n.º $number';
  }

  @override
  String ordPlacedAgo(String ago) {
    return 'Realizado $ago';
  }

  @override
  String ordItemsHeader(int count) {
    return 'Artículos · $count';
  }

  @override
  String ordQtyTimesPrice(int qty, String price) {
    return 'Cant. $qty × $price';
  }

  @override
  String get ordSummary => 'Resumen';

  @override
  String get ordSubtotal => 'Subtotal';

  @override
  String get ordDelivery => 'Entrega';

  @override
  String get ordFree => 'Gratis';

  @override
  String get ordDiscount => 'Descuento';

  @override
  String get ordTotal => 'Total';

  @override
  String get ordFulfilment => 'Preparación';

  @override
  String get ordRiderAfterAccept =>
      'Se asignará un repartidor tras tu aceptación';

  @override
  String get ordRiderPending => 'Esperando la asignación de un repartidor';

  @override
  String ordRiderAssigned(String name) {
    return 'Repartidor: $name';
  }

  @override
  String get ordPaymentCash => 'Pago contra entrega';

  @override
  String get ordPaymentCard => 'Tarjeta';

  @override
  String get ordPaymentWallet => 'Billetera';

  @override
  String get ordPaymentPrepaid => 'Prepagado';

  @override
  String get ordCustomerFallback => 'Cliente';

  @override
  String get ordTimeJustNow => 'Justo ahora';

  @override
  String ordTimeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count min',
    );
    return '$_temp0';
  }

  @override
  String ordTimeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count h',
    );
    return '$_temp0';
  }

  @override
  String ordTimeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count d',
    );
    return '$_temp0';
  }

  @override
  String get dashGreetingMorning => 'Buenos días';

  @override
  String get dashGreetingAfternoon => 'Buenas tardes';

  @override
  String get dashGreetingEvening => 'Buenas noches';

  @override
  String get dashStoreFallback => 'Tienda';

  @override
  String get dashOrdersToday => 'Pedidos de hoy';

  @override
  String get dashActiveListings => 'Anuncios activos';

  @override
  String get dashPending => 'Pendiente';

  @override
  String get dashInsightsBadge => 'RESUMEN DE LA TIENDA';

  @override
  String get dashInsightPendingTitle => 'Pedidos pendientes';

  @override
  String dashInsightPendingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tienes $count pedidos nuevos por aceptar.',
      one: 'Tienes 1 pedido nuevo por aceptar.',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightLowStockTitle => 'Alerta de stock bajo';

  @override
  String dashInsightLowStockBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anuncios tienen 5 unidades o menos — reabastece pronto.',
      one: '1 anuncio tiene 5 unidades o menos — reabastece pronto.',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightGoodDayTitle => 'Buen día hasta ahora';

  @override
  String dashInsightGoodDayBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Has recibido $count pedidos hoy. Mantén tus anuncios actualizados.',
      one: 'Has recibido 1 pedido hoy. Mantén tus anuncios actualizados.',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightReadyTitle => 'Listo para pedidos';

  @override
  String get dashInsightReadyBody =>
      'No hay pedidos pendientes. Revisa el stock y usa Foto a anuncio para ampliar tu catálogo.';

  @override
  String get dashReviewOrders => 'Revisar pedidos';

  @override
  String get dashRestock => 'Reabastecer';

  @override
  String dashLowStockCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count productos con poco stock',
      one: '1 producto con poco stock',
    );
    return '$_temp0';
  }

  @override
  String dashLowStockItem(String name, int count) {
    return '$name · quedan $count';
  }

  @override
  String get dashRecentOrders => 'Pedidos recientes';

  @override
  String get dashNoOrdersTitle => 'Aún no hay pedidos';

  @override
  String get dashNoOrdersBody =>
      'Cuando los compradores hagan un pedido, aparecerá aquí.';

  @override
  String get dashAddProducts => 'Añadir productos';

  @override
  String get dashLoadFailed => 'No se pudo cargar tu panel';

  @override
  String get notifTitle => 'Notificaciones';

  @override
  String get notifMarkAllRead => 'Marcar todo como leído';

  @override
  String get notifEmptyTitle => 'Aún no hay notificaciones';

  @override
  String get notifEmptyBody =>
      'Los nuevos pedidos y actualizaciones importantes aparecerán aquí.';

  @override
  String get notifFallbackTitle => 'Notificación';

  @override
  String get notifNewOrderTitle => 'Nuevo pedido recibido';

  @override
  String notifNewOrderBody(String number, String amount) {
    return 'Pedido n.º $number · $amount';
  }

  @override
  String get notifChannelName => 'Notificaciones de pedidos';

  @override
  String get notifChannelDescription =>
      'Notificaciones de nuevos pedidos del vendedor';

  @override
  String get onbPhoneHeroBody =>
      'Publica con una foto, llega a compradores cercanos y cobra rápido.';

  @override
  String get onbOtpHeroTitle => 'Ingresa el código';

  @override
  String onbOtpHeroBody(String phone) {
    return 'Enviamos un código de 6 dígitos a $phone.';
  }

  @override
  String get onbPhoneFormTitle => 'Ingresa tu teléfono';

  @override
  String get onbPhoneFormSubtitle =>
      'Te enviaremos un código de 6 dígitos para verificarlo.';

  @override
  String get onbPleaseWait => 'Espera un momento…';

  @override
  String get onbOrContinueWith => 'o continúa con';

  @override
  String get onbOtpFormTitle => 'Código de verificación';

  @override
  String get onbOtpFormSubtitle =>
      'Ingresa el código de 6 dígitos que te enviamos.';

  @override
  String get onbVerifying => 'Verificando…';

  @override
  String get onbVerifyAndContinue => 'Verificar y continuar';

  @override
  String get onbLegalJoiner => ' y ';

  @override
  String get onbSellerTerms => 'Términos del vendedor';

  @override
  String get onbPrivacyPolicy => 'Política de privacidad';

  @override
  String get onbAgreeJoiner => ' y ';

  @override
  String get onbSearchCountry => 'Buscar país';

  @override
  String onbInvalidPhoneForCountry(String country) {
    return 'Ingresa un número de teléfono válido para $country.';
  }

  @override
  String get onbEnterOtp => 'Ingresa el código de 6 dígitos.';

  @override
  String get onbCreateTitle => 'Crea tu cuenta';

  @override
  String get onbCreateSubtitle =>
      'Algunos datos sobre ti — luego configurarás tu tienda.';

  @override
  String get onbFullName => 'Nombre completo';

  @override
  String get onbEmail => 'Correo electrónico';

  @override
  String get onbPhone => 'Teléfono';

  @override
  String get onbVerifiedPhone => 'Teléfono verificado';

  @override
  String get onbVerified => 'Verificado';

  @override
  String get onbCreateAccountContinue => 'Crear cuenta y continuar';

  @override
  String get onbErrFullName => 'Ingresa tu nombre completo.';

  @override
  String get onbErrAgreeTerms =>
      'Acepta los Términos del vendedor y la Política de privacidad.';

  @override
  String onbStepOf(int step, int total) {
    return 'PASO $step DE $total';
  }

  @override
  String get onbStepDetails => 'Detalles';

  @override
  String get onbStepDocuments => 'Documentos';

  @override
  String get onbStepReview => 'Revisión';

  @override
  String get onbBizTitle => 'Cuéntanos sobre tu tienda';

  @override
  String get onbBizSubtitle =>
      'Esto es lo que los compradores verán en tu escaparate.';

  @override
  String get onbStoreName => 'Nombre de la tienda';

  @override
  String get onbCategory => 'Categoría';

  @override
  String get onbBusinessType => 'Tipo de negocio';

  @override
  String get onbTypeIndividual => 'Individual';

  @override
  String get onbTypeRegistered => 'Empresa registrada';

  @override
  String get onbPickupAddress => 'Dirección de recogida';

  @override
  String get onbAddressHint => 'Calle, ciudad';

  @override
  String get onbShortBio => 'Biografía breve';

  @override
  String get onbBioHint => 'Describe tu tienda';

  @override
  String get onbContinueToDocuments => 'Continuar a documentos';

  @override
  String get onbErrStoreName => 'Ingresa el nombre de tu tienda.';

  @override
  String get onbErrCategory => 'Selecciona una categoría.';

  @override
  String get onbErrAddressMissing =>
      'Busca y selecciona una dirección de recogida.';

  @override
  String get onbErrAddressPick => 'Elige una dirección de las sugerencias.';

  @override
  String get onbDocsTitle => 'Verifica tu identidad';

  @override
  String get onbDocGovId => 'Identificación oficial';

  @override
  String get onbDocGovIdDone => 'Documento de identidad · subido';

  @override
  String get onbBadgeUploaded => 'Subido';

  @override
  String get onbUpload => 'Subir';

  @override
  String get onbDocSelfie => 'Verificación con selfie';

  @override
  String get onbDocSelfieDone => 'Selfie · subida';

  @override
  String get onbDocSelfieHint => 'Tómate una selfie con tu cámara';

  @override
  String get onbStart => 'Comenzar';

  @override
  String get onbDocRegistration => 'Registro del negocio';

  @override
  String get onbDocRegistrationDone => 'Licencia comercial · subida';

  @override
  String get onbDocRegistrationHint => 'Foto de tu licencia · obligatorio';

  @override
  String get onbDocBank => 'Cuenta bancaria';

  @override
  String get onbDocBankHint => 'Para los pagos · obligatorio';

  @override
  String get onbAdd => 'Añadir';

  @override
  String get onbAccountHolder => 'Titular de la cuenta';

  @override
  String get onbBankName => 'Nombre del banco';

  @override
  String get onbSaveBank => 'Guardar cuenta bancaria';

  @override
  String get onbDocsEncrypted =>
      'Tus documentos están cifrados y se usan solo para verificación — nunca se muestran en tu escaparate.';

  @override
  String get onbSubmitting => 'Enviando…';

  @override
  String get onbSubmitForReview => 'Enviar para revisión';

  @override
  String get onbErrBankFields =>
      'Ingresa el titular de la cuenta, el nombre del banco y el número de cuenta.';

  @override
  String get onbErrDocsIncomplete =>
      'Sube tu identificación, tómate una selfie, sube el registro del negocio y añade una cuenta bancaria para continuar.';

  @override
  String get onbReviewTitle => 'Estamos verificando tu cuenta';

  @override
  String get onbReviewBody =>
      'Tus documentos están con nuestro equipo. Te avisaremos en cuanto seas aprobado.';

  @override
  String get onbReviewEta => 'Normalmente en 1–2 días hábiles';

  @override
  String get onbProgress => 'PROGRESO';

  @override
  String get onbStepDetailsSubmitted => 'Datos enviados';

  @override
  String get onbStepDetailsSubmittedSub => 'Perfil de la tienda completo';

  @override
  String get onbStepDocsReceived => 'Documentos recibidos';

  @override
  String get onbStepDocsReceivedSub =>
      'Identificación y datos bancarios subidos';

  @override
  String get onbStepUnderReview => 'En revisión';

  @override
  String get onbStepUnderReviewSub =>
      'Nuestro equipo está verificando tus documentos';

  @override
  String get onbStepActivated => 'Cuenta activada';

  @override
  String get onbStepActivatedSub => 'Sal en vivo y empieza a recibir pedidos';

  @override
  String get onbStepNow => 'Ahora';

  @override
  String get onbStepReady => 'Lista';

  @override
  String get onbStepReviewPassed => 'Revisión superada';

  @override
  String get onbStepReviewPassedSub => 'Tus documentos están verificados';

  @override
  String get onbApprovedTitle => '¡Estás aprobado!';

  @override
  String get onbApprovedBody =>
      'Tu tienda está lista para publicarse. Te llevamos allí.';

  @override
  String get onbChecking => 'Comprobando…';

  @override
  String get onbRefreshStatus => 'Actualizar estado';

  @override
  String get authInvalidPhone => 'Ingresa un número de teléfono válido.';

  @override
  String get authInvalidCode => 'Ese código es incorrecto. Inténtalo de nuevo.';

  @override
  String get authCodeExpired => 'Este código expiró. Solicita uno nuevo.';

  @override
  String get authTooManyRequests => 'Demasiados intentos. Inténtalo más tarde.';

  @override
  String get authSignInCancelled => 'El inicio de sesión se canceló.';

  @override
  String get authAccountExistsDifferentCredential =>
      'Esta cuenta ya existe con un método de inicio de sesión diferente.';

  @override
  String get authVerificationUnavailable =>
      'La verificación por teléfono no está disponible en este momento. Inténtalo más tarde.';

  @override
  String get authSignInUnavailable =>
      'El inicio de sesión no está disponible en este momento. Inténtalo más tarde.';

  @override
  String get authFailed => 'La autenticación falló.';

  @override
  String get authSessionInvalid =>
      'No pudimos verificar tu inicio de sesión. Inténtalo de nuevo.';

  @override
  String get authPhoneUsedByCustomer =>
      'Este número de teléfono se usa para una cuenta de cliente. Usa un número diferente para registrarte como vendedor.';

  @override
  String get authPhoneUsedByDelivery =>
      'Este número de teléfono se usa para una cuenta de repartidor. Usa un número diferente para registrarte como vendedor.';

  @override
  String get authPhoneDifferentAccountType =>
      'Este número de teléfono ya está registrado con un tipo de cuenta diferente.';

  @override
  String get authPhoneVerificationFailed =>
      'La verificación del teléfono falló.';

  @override
  String get authGoogleCancelled =>
      'El inicio de sesión con Google se canceló.';

  @override
  String get snapFieldStock => 'Stock';

  @override
  String get snapStockHint => '¿Cuántos tienes?';

  @override
  String get snapChooseCategory => 'Elige una categoría';

  @override
  String get snapErrorStock => 'Indica cuántos tienes en stock.';

  @override
  String get snapNoCategories =>
      'No se pudieron cargar las categorías. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get earnLoadFailedTitle => 'No se pudieron cargar tus ganancias';

  @override
  String get earnNet30Days => 'Neto · últimos 30 días';

  @override
  String get earnPendingPayouts => 'Pagos en curso';

  @override
  String get earnClearing => 'En compensación';

  @override
  String earnClearingHint(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
    );
    return 'Las ganancias estarán disponibles para retirar $_temp0 después de la entrega.';
  }

  @override
  String earnPayoutSchedule(String cycle) {
    return 'Calendario de pagos: $cycle';
  }

  @override
  String get earnCycleManual => 'a solicitud';

  @override
  String get earnCycleWeekly => 'semanal';

  @override
  String get earnCycleBiweekly => 'cada 2 semanas';

  @override
  String get earnCycleMonthly => 'mensual';

  @override
  String earnBelowMinimumNotice(String minimum) {
    return 'Necesitas al menos $minimum disponibles para retirar.';
  }

  @override
  String get earnNothingToWithdraw =>
      'Aún no hay nada disponible para retirar.';

  @override
  String earnWithdrawAvailable(String available) {
    return 'Disponible para retirar: $available';
  }

  @override
  String earnWithdrawMinimum(String minimum) {
    return 'Pago mínimo: $minimum';
  }

  @override
  String earnAmountBelowMinimum(String minimum) {
    return 'El pago mínimo es $minimum.';
  }

  @override
  String earnAmountAboveAvailable(String available) {
    return 'Puedes retirar hasta $available.';
  }

  @override
  String earnRequestedOn(String date) {
    return 'Solicitado el $date';
  }

  @override
  String earnPaidOn(String date) {
    return 'Pagado el $date';
  }

  @override
  String earnRejectionReason(String reason) {
    return 'Motivo: $reason';
  }

  @override
  String get earnLoadMoreFailed =>
      'No se pudo cargar más. Toca para reintentar.';

  @override
  String get ledgerTitle => 'Transacciones';

  @override
  String get ledgerSubtitle => 'Cada ganancia, reversión y pago';

  @override
  String get ledgerEmptyTitle => 'Aún no hay transacciones';

  @override
  String get ledgerEmptyBody =>
      'Las ganancias de los pedidos entregados aparecerán aquí.';

  @override
  String get ledgerLoadFailed => 'No se pudieron cargar tus transacciones';

  @override
  String get ledgerTypeSale => 'Ganancia de pedido';

  @override
  String get ledgerTypeSaleReversal => 'Pedido revertido';

  @override
  String get ledgerTypeAdjustment => 'Ajuste';

  @override
  String get ledgerTypePayout => 'Pago';

  @override
  String get ledgerTypePayoutReversal => 'Pago devuelto';

  @override
  String ledgerOrderRef(String number) {
    return 'Pedido n.º $number';
  }

  @override
  String ledgerBalanceAfter(String amount) {
    return 'Saldo $amount';
  }

  @override
  String get revLoadFailedTitle => 'No se pudieron cargar las reseñas';

  @override
  String get revSending => 'Enviando…';

  @override
  String get revNoRatingYet => 'Aún sin calificación';

  @override
  String revAgoMinutesV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count min',
      one: 'hace 1 min',
    );
    return '$_temp0';
  }

  @override
  String revAgoHoursV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count h',
      one: 'hace 1 h',
    );
    return '$_temp0';
  }

  @override
  String revAgoDaysV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count d',
      one: 'hace 1 d',
    );
    return '$_temp0';
  }

  @override
  String revAgoWeeksV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hace $count sem.',
      one: 'hace 1 sem.',
    );
    return '$_temp0';
  }

  @override
  String get prodFilterDrafts => 'Borradores';

  @override
  String get prodEmptyDraftsTitle => 'No hay borradores';

  @override
  String get prodEmptyDraftsBody =>
      'Los productos que guardes como borradores aparecerán aquí.';

  @override
  String get prodDeleteTitle => '¿Eliminar este producto?';

  @override
  String prodDeleteBody(String title) {
    return '“$title” se eliminará de tu tienda. Esto no se puede deshacer.';
  }

  @override
  String get prodDeleted => 'Producto eliminado';

  @override
  String get prodDeleteFailed =>
      'No se pudo eliminar el producto. Inténtalo de nuevo.';

  @override
  String get prodDeleteProduct => 'Eliminar producto';

  @override
  String get prodMoreActions => 'Más acciones';

  @override
  String get prodRemovePhoto => 'Quitar';

  @override
  String get prodUploadingPhoto => 'Subiendo foto…';

  @override
  String get prodPhotoPickFailed =>
      'No se pudieron abrir tus fotos. Revisa el acceso a fotos en Ajustes e inténtalo de nuevo.';

  @override
  String get prodPhotoUploadFailed =>
      'No se pudo subir la foto. Inténtalo de nuevo.';

  @override
  String get prodWaitForUpload => 'Espera a que termine de subirse la foto.';

  @override
  String get prodErrorTitleRequired => 'Ingresa un título.';

  @override
  String get prodErrorPriceInvalid => 'Ingresa un precio válido.';

  @override
  String get prodErrorStockInvalid => 'Ingresa un número entero, 0 o más.';

  @override
  String get prodErrorAmountInvalid => 'Ingresa un monto válido.';

  @override
  String get prodErrorFixFields => 'Revisa los campos resaltados.';

  @override
  String get prodOptionAvailable => 'Disponible';

  @override
  String get prodOptionUnavailable => 'No disponible';

  @override
  String get prodLoadMoreFailed => 'No se pudieron cargar más productos.';

  @override
  String get snapPickFailed =>
      'No se pudo abrir la cámara ni tus fotos. Revisa los permisos en Ajustes.';

  @override
  String get snapPublishing => 'Publicando…';

  @override
  String get snapAnalyzeFailed =>
      'No se pudo analizar la foto. Inténtalo de nuevo o elige otra.';

  @override
  String get ordStatusCancelled => 'Cancelado';

  @override
  String get ordStatusRejected => 'Rechazado';

  @override
  String get ordStatusAccepted => 'Aceptado';

  @override
  String get ordStatusPickedUp => 'Recogido';

  @override
  String get ordStatusOnTheWay => 'En camino';

  @override
  String get ordStatusDelivered => 'Entregado';

  @override
  String get ordMarkPreparing => 'Empezar a preparar';

  @override
  String get ordMarkReadyShort => 'Listo';

  @override
  String get ordRejectTitle => '¿Rechazar este pedido?';

  @override
  String get ordRejectBody =>
      'Se notificará al cliente. Elige un motivo para que sepa qué pasó.';

  @override
  String get ordRejectReasonOutOfStock => 'Artículos agotados';

  @override
  String get ordRejectReasonTooBusy =>
      'La tienda está muy ocupada en este momento';

  @override
  String get ordRejectReasonClosing => 'La tienda cierra pronto';

  @override
  String get ordRejectReasonItemIssue => 'Problema con un artículo o precio';

  @override
  String get ordRejectReasonOther => 'Otro motivo';

  @override
  String get ordRejectNoteHint => 'Añade una nota para el cliente (opcional)';

  @override
  String get ordRejectConfirm => 'Rechazar pedido';

  @override
  String get ordAcceptTitle => '¿Cuánto tiempo de preparación?';

  @override
  String get ordAcceptBody =>
      'El cliente ve esto como el tiempo hasta que el pedido esté listo.';

  @override
  String ordPrepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String get ordPrepStoreDefault => 'Tu tiempo habitual';

  @override
  String ordAcceptWithTime(String time) {
    return 'Aceptar · $time';
  }

  @override
  String get ordCallCustomer => 'Llamar al cliente';

  @override
  String get ordCallRider => 'Llamar al repartidor';

  @override
  String get ordCallFailed => 'No se pudo iniciar la llamada';

  @override
  String ordItemNote(String note) {
    return 'Nota: $note';
  }

  @override
  String get ordDeliveryNotes => 'Notas de entrega';

  @override
  String get ordYourEarning => 'Tu ganancia';

  @override
  String get ordCommission => 'Comisión de la plataforma';

  @override
  String ordReasonLabel(String reason) {
    return 'Motivo: $reason';
  }

  @override
  String get ordNotFoundTitle => 'Pedido no encontrado';

  @override
  String get ordNotFoundBody =>
      'Este pedido puede haber sido eliminado o pertenecer a otra tienda.';

  @override
  String get ordLoadOneFailed => 'No se pudo cargar este pedido';

  @override
  String get ordLoadMoreFailed => 'No se pudieron cargar más pedidos';

  @override
  String ordBrandDelivery(String brand) {
    return 'Entrega $brand';
  }

  @override
  String get ordRiderStatusAssigned => 'Repartidor asignado';

  @override
  String get ordRiderStatusHeadingToPickup => 'En camino a tu tienda';

  @override
  String get ordRiderStatusAtPickup => 'En tu tienda';

  @override
  String get ordRiderStatusHeadingToDropoff => 'En camino al cliente';

  @override
  String get ordEmptyNew => 'No hay pedidos nuevos por ahora';

  @override
  String get ordEmptyCancelled => 'No hay pedidos cancelados o rechazados';

  @override
  String get dashEarningsToday => 'Ganancias de hoy';

  @override
  String get dashVerifiedStore => 'Tienda verificada';

  @override
  String notifNewOrderBodyNumber(String number) {
    return 'Pedido n.º $number';
  }

  @override
  String get notifUpdatesChannelName => 'Actualizaciones de la tienda';

  @override
  String get notifUpdatesChannelDescription =>
      'Cambios de pedidos, pagos, reseñas y otras actualizaciones de la tienda';

  @override
  String get notifOrderUpdateTitle => 'Actualización de pedido';

  @override
  String get notifOrderCancelledTitle => 'Pedido cancelado';

  @override
  String get notifPayoutTitle => 'Actualización de pago';

  @override
  String get notifReviewTitle => 'Nueva reseña';

  @override
  String get common2ServerError =>
      'Nuestro servidor tiene problemas. Inténtalo de nuevo en un momento.';

  @override
  String get common2Offline =>
      'No se pudo conectar con el servidor. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String common2CannotOpen(String url) {
    return 'No se pudo abrir $url';
  }

  @override
  String get common2Change => 'Cambiar';

  @override
  String get common2Remove => 'Quitar';

  @override
  String get authSessionExpired =>
      'Tu sesión ha terminado. Vuelve a iniciar sesión.';

  @override
  String get authAccountBanned =>
      'Esta cuenta ha sido suspendida. Contacta con soporte para obtener ayuda.';

  @override
  String uiAppTitle(String app) {
    return '$app Vendedor';
  }

  @override
  String uiLanguageAppliedBody(String language) {
    return 'La aplicación ahora está en $language.';
  }

  @override
  String get uiOfflineTitle => 'No se puede conectar en este momento';

  @override
  String onbPhoneHeroTitleBrand(String app) {
    return 'Empieza a vender en $app';
  }

  @override
  String onbLegalContinuePrefixBrand(String app) {
    return 'Al continuar, aceptas, para $app, los ';
  }

  @override
  String onbAgreePrefixBrand(String app) {
    return 'Acepto, para $app, los ';
  }

  @override
  String onbLegalSuffixBrand(String app) {
    return '.';
  }

  @override
  String onbCreateKickerBrand(String app) {
    return 'Bienvenido a $app';
  }

  @override
  String onbDocsSubtitleBrand(String app) {
    return 'Verificamos a cada vendedor para mantener $app seguro. Normalmente se revisa en 1–2 días hábiles.';
  }

  @override
  String get onbDocGovIdHintFull =>
      'Identificación nacional, pasaporte o licencia de conducir';

  @override
  String get onbOtpResend => 'Reenviar código';

  @override
  String onbOtpResendIn(int seconds) {
    return 'Reenviar código en $seconds s';
  }

  @override
  String get onbOtpResent => 'Te enviamos un nuevo código.';

  @override
  String get onbRejectedTitle => 'Tu solicitud necesita cambios';

  @override
  String onbRejectedReason(String reason) {
    return 'Motivo: $reason';
  }

  @override
  String get onbRejectedBody =>
      'Corrige los elementos marcados abajo y vuelve a enviar.';

  @override
  String get onbDocRejected => 'Rechazado';

  @override
  String onbDocRejectedReason(String reason) {
    return 'Rechazado: $reason. Sube uno nuevo.';
  }

  @override
  String get onbDocRejectedNoReason => 'Rechazado. Sube uno nuevo.';

  @override
  String get onbReupload => 'Volver a subir';

  @override
  String get onbDocInReview => 'En revisión';

  @override
  String get onbDocApproved => 'Aprobado';

  @override
  String get onbUploading => 'Subiendo…';

  @override
  String get onbDocsViewTitle => 'Tus documentos';

  @override
  String get onbDocsViewSubtitle =>
      'Lo que enviaste para verificación y el estado de cada elemento.';

  @override
  String get onbDocsLockedNote =>
      'Los documentos no se pueden cambiar después de la aprobación. Contacta con soporte si algo necesita actualizarse.';

  @override
  String get onbDocsPendingNote =>
      'Tus documentos están en revisión. Si nuestro equipo necesita cambios, podrás actualizarlos aquí.';

  @override
  String get onbEditBusinessDetails => 'Editar datos del negocio';

  @override
  String get onbReviewAutoRefresh =>
      'Esta página se actualiza sola, y te avisaremos en cuanto seas aprobado.';

  @override
  String get onbViewDocuments => 'Ver documentos enviados';

  @override
  String get onbSuspendedTitle => 'Tu tienda está suspendida';

  @override
  String get onbSuspendedBody =>
      'Mientras está suspendida no puedes recibir pedidos ni gestionar tu tienda. Contacta con soporte para saber por qué y cómo reactivarla.';

  @override
  String get onbEmailSupport => 'Soporte por correo';

  @override
  String get onbCallSupport => 'Llamar a soporte';

  @override
  String get onbNoSupportContact =>
      'Los datos de contacto de soporte no están disponibles en este momento. Inténtalo de nuevo más tarde.';

  @override
  String get profBankCode => 'Código bancario (SWIFT / routing)';

  @override
  String get profAccountNumberIban => 'Número de cuenta o IBAN';

  @override
  String get profAppearance => 'Apariencia';

  @override
  String get profAppearanceSubtitle =>
      'Elige cómo se ve la app. El valor del sistema sigue la configuración de tu dispositivo.';

  @override
  String get profAppearanceSystem => 'Valor del sistema';

  @override
  String get profAppearanceLight => 'Claro';

  @override
  String get profAppearanceDark => 'Oscuro';

  @override
  String get profLogo => 'Logo y foto de portada';

  @override
  String get profUploadLogo => 'Subir logo';

  @override
  String get profAddCover => 'Añadir foto de portada (opcional)';

  @override
  String get profAcceptingOrders => 'Aceptando pedidos';

  @override
  String get profAcceptingOrdersOn =>
      'Los compradores pueden pedir en tu tienda.';

  @override
  String get profAcceptingOrdersOff =>
      'En pausa — los compradores no pueden hacer nuevos pedidos.';

  @override
  String get profPrepTime => 'Tiempo de preparación';

  @override
  String get profPrepTimeHint =>
      'Cuánto tiempo sueles necesitar antes de que un pedido esté listo para recoger.';

  @override
  String profMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get prodOptStock => 'Stock';

  @override
  String get prodOptStockHint => 'Deja vacío para no hacer seguimiento';

  @override
  String get prodOptStockInvalid =>
      'Ingresa un número entero de 0 a 100000, o déjalo vacío';

  @override
  String get prodOptOutOfStock => 'Agotado';

  @override
  String prodOptStockLeft(int count) {
    return 'Quedan $count';
  }

  @override
  String get hoursTitle => 'Horario de atención';

  @override
  String get hoursSetSwitch => 'Establecer horario de atención';

  @override
  String get hoursSetSwitchOn =>
      'Los compradores solo pueden pedir mientras estás abierto.';

  @override
  String get hoursSetSwitchOff =>
      'No establecido — tu tienda se considera siempre abierta.';

  @override
  String get hoursOpen => 'Abierto';

  @override
  String get hoursClosed => 'Cerrado';

  @override
  String get hoursClosedAllDay => 'Cerrado todo el día';

  @override
  String get hoursOpen24 => 'Abierto 24 horas';

  @override
  String get hoursAddRange => 'Añadir horario';

  @override
  String get hoursRemoveRange => 'Quitar este horario';

  @override
  String get hoursCopyToAll => 'Copiar a todos los días';

  @override
  String hoursCopiedToAll(String day) {
    return 'El horario de $day ahora se aplica a todos los días.';
  }

  @override
  String get hoursOpens => 'Abre';

  @override
  String get hoursCloses => 'Cierra';

  @override
  String hoursRangeNextDay(String range) {
    return '$range (día siguiente)';
  }

  @override
  String get hoursNextDayShort => 'Día siguiente';

  @override
  String hoursMaxRanges(int count) {
    return 'Hasta $count franjas horarias al día.';
  }

  @override
  String get hoursErrOverlap =>
      'Este horario se superpone con otra franja ese día.';

  @override
  String hoursErrTooMany(int count) {
    return 'Un día puede tener como máximo $count franjas horarias.';
  }

  @override
  String get hoursFixErrors =>
      'Corrige los horarios resaltados antes de guardar.';

  @override
  String get hoursSaved => 'Horario de atención actualizado.';

  @override
  String get hoursDiscardTitle => '¿Descartar los cambios?';

  @override
  String get hoursDiscardBody =>
      'Tus cambios en el horario de atención no se han guardado.';

  @override
  String get hoursDiscard => 'Descartar';

  @override
  String get hoursKeepEditing => 'Seguir editando';

  @override
  String hoursTimezone(String zone) {
    return 'Los horarios están en la hora de $zone.';
  }

  @override
  String get hoursPauseHint =>
      'La pausa detiene los nuevos pedidos incluso durante el horario de atención.';

  @override
  String get hoursSummaryNotSet => 'No establecido · siempre abierto';

  @override
  String hoursSummaryToday(String hours) {
    return 'Hoy $hours';
  }

  @override
  String get hoursSummaryClosedToday => 'Cerrado hoy';

  @override
  String hoursSummaryClosedDays(String days) {
    return 'Cerrado $days';
  }

  @override
  String get hoursSummaryAlwaysOpen => 'Abierto 24 horas, todos los días';

  @override
  String get hoursStatusPaused => 'En pausa';

  @override
  String get hoursStatusPausedBody => 'no acepta nuevos pedidos';

  @override
  String hoursUntil(String time) {
    return 'hasta las $time';
  }

  @override
  String hoursOpensAt(String time) {
    return 'abre a las $time';
  }

  @override
  String get hoursNoSetHours => 'sin horario establecido';

  @override
  String get hoursManage => 'Gestionar';

  @override
  String get ledgerTypeRefundClawback => 'Reembolso al cliente';

  @override
  String ledgerRefundOf(String amount) {
    return 'Tu parte de un reembolso de $amount';
  }

  @override
  String get ledgerSubtitleWithRefunds =>
      'Cada ganancia, reembolso, reversión y pago';

  @override
  String get ordMoneyCustomerPaid => 'Pagado por el cliente';

  @override
  String get ordMoneyYourPayout => 'Tu pago';

  @override
  String get ordMoneyPayment => 'Pago';

  @override
  String get ordMoneyRefundedFull => 'Reembolsado al cliente';

  @override
  String get ordMoneyRefundedPartly => 'Reembolsado parcialmente al cliente';

  @override
  String get ordMoneyStatusPaid => 'Pagado';

  @override
  String get ordMoneyStatusRefunded => 'Reembolsado';

  @override
  String get ordMoneyStatusFailed => 'Pago fallido';

  @override
  String get ordMoneyStatusCollect => 'Cobrar al entregar';

  @override
  String get ordMoneyStatusPending => 'Esperando pago';

  @override
  String get ordMoneyFundedByYou => 'Financiado por ti';

  @override
  String get ordMoneyFundedByPlatform => 'Financiado por la plataforma';

  @override
  String get ordMoneyCofunded => 'Financiado conjuntamente';

  @override
  String get ordMoneyNotEarned => 'No ganado';

  @override
  String get ordMoneyNotEarnedRejected =>
      'Rechazaste este pedido, así que no se te acredita nada.';

  @override
  String get ordMoneyNotEarnedCancelled =>
      'Este pedido se canceló, así que no se te acredita nada.';

  @override
  String get ordMoneyItems => 'Artículos';

  @override
  String get ordMoneyShopDiscount => 'Descuento financiado por ti';

  @override
  String ordMoneyCommissionRate(String rate) {
    return 'Comisión ($rate%)';
  }

  @override
  String get ordMoneyRefundShare => 'Reembolso descontado de tus ganancias';

  @override
  String get ordMoneyAfterRefunds => 'Pago después de reembolsos';

  @override
  String ordMoneyPlatformNote(String amount) {
    return 'La plataforma pagó $amount del descuento, y la tarifa de envío va para el repartidor — ninguno de los dos sale de tu pago.';
  }

  @override
  String get ordMoneyDeliveryNote =>
      'La tarifa de envío va para el repartidor y no forma parte de tu pago.';

  @override
  String get ordTlTitle => 'Cronología';

  @override
  String get ordTlPlaced => 'Pedido realizado';

  @override
  String get ordTlAccepted => 'Aceptado';

  @override
  String get ordTlReady => 'Listo para recoger';

  @override
  String get ordTlPickedUp => 'Recogido por el repartidor';

  @override
  String get ordTlDelivered => 'Entregado';

  @override
  String get ordTlCancelled => 'Cancelado';

  @override
  String get ordTlRejected => 'Rechazado';

  @override
  String ordTlPrepTook(int minutes) {
    return 'Preparado en $minutes min';
  }

  @override
  String get ordPrepCustom => 'Otro';

  @override
  String get ordPrepCustomHint => 'Minutos';

  @override
  String get ordPrepCustomSuffix => 'min';

  @override
  String ordPrepCustomInvalid(int max) {
    return 'Ingresa de 1 a $max minutos';
  }

  @override
  String get alarmChannelName => 'Alarma de pedido nuevo';

  @override
  String get alarmChannelDescription =>
      'Alerta fuerte y repetitiva para pedidos nuevos';

  @override
  String get alarmNewOrderTitle => '¡Pedido nuevo!';

  @override
  String alarmNewOrdersTitle(int count) {
    return '¡$count pedidos nuevos!';
  }

  @override
  String get alarmBody =>
      'Un cliente está esperando. Acepta o rechaza el pedido para detener la alarma.';

  @override
  String get alarmOpenOrder => 'Abrir pedido';

  @override
  String get alarmSilence => 'Silenciar';

  @override
  String get alarmSettingsTitle => 'Alarma de pedidos';

  @override
  String get alarmSettingsIntro =>
      'Cómo te avisa la app sobre pedidos nuevos mientras está abierta.';

  @override
  String get alarmSettingsEnabled => 'Sonar con pedidos nuevos';

  @override
  String get alarmSettingsEnabledBody =>
      'Reproduce un sonido fuerte y repetitivo con una alerta de pantalla completa hasta que aceptes, rechaces o abras el pedido.';

  @override
  String get alarmSettingsSound => 'Sonido';

  @override
  String get alarmSoundBell => 'Campana fuerte';

  @override
  String get alarmSoundChime => 'Campanilla';

  @override
  String get alarmSettingsVolume => 'Volumen';

  @override
  String get alarmSettingsTest => 'Probar';

  @override
  String get alarmSettingsVibrate => 'Vibrar';

  @override
  String get alarmSettingsKeepAwake =>
      'Mantener la pantalla encendida mientras está abierta';

  @override
  String get alarmSettingsKeepAwakeBody =>
      'La pantalla permanece encendida mientras tu tienda recibe pedidos y la app está abierta.';

  @override
  String get alarmSettingsBackgroundNote =>
      'Cuando la app está cerrada, los pedidos nuevos llegan como notificaciones. Mantén las notificaciones permitidas para esta app para no perderte ninguno.';

  @override
  String get busyButton => '¿Ocupado?';

  @override
  String busyBadge(int minutes) {
    return '+$minutes min';
  }

  @override
  String get busyTitle => '¿Demasiado ocupado ahora?';

  @override
  String get busyBody =>
      'Tómate un descanso breve de pedidos nuevos o date más tiempo de preparación. Ambos terminan por sí solos.';

  @override
  String get busySwitchOff =>
      'Tu tienda está pausada en la configuración de la tienda. Reactiva los pedidos ahí.';

  @override
  String busyPausedUntil(String time) {
    return 'Pausado · vuelve a las $time';
  }

  @override
  String get busyResumeNow => 'Reanudar ahora';

  @override
  String get busyPauseHeader => 'Pausar pedidos nuevos por';

  @override
  String busyPauseMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get busyPauseTomorrow => 'Hasta la apertura de mañana';

  @override
  String get busyPrepTitle => 'Modo ocupado';

  @override
  String get busyPrepBody =>
      'Añade 15 minutos a tu tiempo de preparación durante la próxima hora.';

  @override
  String busyPrepActive(int minutes, String time) {
    return '+$minutes min de preparación hasta las $time';
  }

  @override
  String get busyPrepStart => '+15 min';

  @override
  String get busyPrepEnd => 'Finalizar';

  @override
  String get insTitle => 'Estadísticas';

  @override
  String get insEntryBody => 'Ventas, más vendidos y horas de más actividad';

  @override
  String get insRangeToday => 'Hoy';

  @override
  String get insRange7d => '7 días';

  @override
  String get insRange30d => '30 días';

  @override
  String get insRangeCustom => 'Personalizado';

  @override
  String get insRangeTooLong => 'Elige un rango de máximo 92 días';

  @override
  String get insSales => 'Ventas';

  @override
  String get insOrders => 'Pedidos';

  @override
  String get insAvgOrder => 'Pedido promedio';

  @override
  String get insEarnings => 'Tus ganancias';

  @override
  String get insSalesByDay => 'Ventas por día';

  @override
  String get insOrdersByHour => 'Pedidos por hora';

  @override
  String insBestDay(String day, String amount) {
    return 'Mejor día: $day · $amount';
  }

  @override
  String insOrdersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pedidos',
      one: '1 pedido',
    );
    return '$_temp0';
  }

  @override
  String get insOperations => 'Operaciones';

  @override
  String get insAcceptance => 'Tasa de aceptación';

  @override
  String get insPrepTime => 'Tiempo promedio de preparación';

  @override
  String insMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get insCancellation => 'Cancelados o rechazados';

  @override
  String get insOrdersPlaced => 'Pedidos recibidos';

  @override
  String get insBusyTimes => 'Horas de más actividad';

  @override
  String get insTopItems => 'Más vendidos';

  @override
  String insSoldQty(int qty) {
    return '$qty vendidos';
  }

  @override
  String get insRatings => 'Calificaciones';

  @override
  String insReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reseñas',
      one: '1 reseña',
    );
    return '$_temp0';
  }

  @override
  String get insNoSales => 'No hubo ventas en este período.';

  @override
  String get insNoReviews => 'No hubo reseñas en este período.';

  @override
  String get insEmptyTitle => 'Aún no hay nada que mostrar';

  @override
  String get insEmptyBody =>
      'Las cifras aparecerán aquí cuando lleguen pedidos en este período.';

  @override
  String get insLoadFailed => 'No se pudieron cargar las estadísticas';

  @override
  String get accountDeleteTitle => 'Eliminar cuenta';

  @override
  String accountDeleteIntro(int days) {
    return 'Tu cuenta se elimina $days días después de que confirmes. Hasta entonces puedes iniciar sesión y cancelar.';
  }

  @override
  String get accountDeleteIntroNow =>
      'Tu cuenta se elimina poco después de que confirmes.';

  @override
  String get accountDeleteWhatGoes => 'Qué eliminamos';

  @override
  String get accountDeleteWhatStays => 'Qué conservamos';

  @override
  String get accountDeleteBlockedTitle => 'Termina esto primero';

  @override
  String accountDeleteWalletWarning(String amount) {
    return 'Tu billetera todavía tiene $amount. Al eliminar tu cuenta renuncias a ese saldo y no podrá reembolsarse después.';
  }

  @override
  String get accountDeleteWalletConsent =>
      'Entiendo que perderé el saldo de mi billetera';

  @override
  String get accountDeleteReasonLabel => '¿Por qué te vas? (opcional)';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'Escribe $word para confirmar';
  }

  @override
  String get accountDeleteConfirmWord => 'ELIMINAR';

  @override
  String get accountDeleteButton => 'Eliminar mi cuenta';

  @override
  String get accountDeleteCodeTitle => 'Confirma que eres tú';

  @override
  String accountDeleteCodeBody(String phone) {
    return 'Ingresa el código de 6 dígitos que enviamos a $phone.';
  }

  @override
  String get accountDeleteCodeButton => 'Confirmar y eliminar';

  @override
  String get accountDeletePendingTitle => 'Eliminación programada';

  @override
  String accountDeletePendingBody(String date) {
    return 'Tu cuenta se eliminará el $date. Todavía puedes cambiar de opinión hasta entonces.';
  }

  @override
  String get accountDeleteCancelButton => 'Cancelar eliminación';

  @override
  String get accountDeleteCancelled =>
      'Eliminación cancelada. Tu cuenta sigue activa.';

  @override
  String accountDeleteScheduledToast(String date) {
    return 'Tu cuenta se eliminará el $date. Inicia sesión antes de esa fecha para cancelar.';
  }

  @override
  String get accountDeleteReauthNeeded =>
      'Confirma que eres tú iniciando sesión de nuevo.';

  @override
  String get accountDeletePromptTitle =>
      'Tu cuenta está programada para eliminarse';

  @override
  String accountDeletePromptBody(String date) {
    return 'Se eliminará el $date. ¿Quieres conservarla?';
  }

  @override
  String get accountDeleteKeepButton => 'Conservar mi cuenta';

  @override
  String get accountDeleteContinueButton => 'Continuar con la eliminación';

  @override
  String get accountDeleteLoadFailed =>
      'No se pudieron cargar los detalles de tu cuenta. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get accountDeleteWalletTitle => 'Billetera';

  @override
  String get profDeleteAccount => 'Eliminar cuenta';

  @override
  String get authPhoneInUseOtherAccount =>
      'Este número de teléfono pertenece a otra cuenta que inicia sesión de otra forma. Inicia sesión de esa forma o usa otro número.';

  @override
  String get authEmailInUseOtherAccount =>
      'Este correo electrónico pertenece a otra cuenta que inicia sesión de otra forma. Inicia sesión con ese método (por ejemplo, tu número de teléfono).';

  @override
  String get pushPrimerTitle => 'No te pierdas pedidos nuevos';

  @override
  String get pushPrimerBody =>
      'Activa las notificaciones para que los pedidos nuevos te lleguen incluso con la app cerrada. Los clientes esperan que los aceptes.';

  @override
  String get pushPrimerAllow => 'Activar notificaciones';

  @override
  String get pushPrimerLater => 'Ahora no';

  @override
  String get bankStatusVerified => 'Verificado';

  @override
  String get bankStatusPending => 'En revisión';

  @override
  String get bankStatusRejected => 'Rechazado';

  @override
  String get bankFirstNotice =>
      'Añade la cuenta a la que deben ir tus pagos. La verificamos antes del primer pago.';

  @override
  String get bankPendingNotice =>
      'Estamos verificando esta cuenta. Podrás solicitar pagos una vez que esté verificada.';

  @override
  String get bankRejectedNotice =>
      'No se pudo verificar esta cuenta. Revisa los datos y guárdalos de nuevo.';

  @override
  String get bankReverifyNotice =>
      'Cambiar estos datos envía la cuenta de nuevo a verificación. Los pagos se pausan hasta que se verifique de nuevo.';

  @override
  String get bankSavedReverify =>
      'Guardado. Tu nueva cuenta se verificará antes del próximo pago.';

  @override
  String get earnNoBankNotice => 'Añade una cuenta bancaria para retirar';

  @override
  String get earnBankPendingNotice =>
      'Tu cuenta bancaria se está verificando — los retiros se habilitan cuando esté verificada';

  @override
  String get earnBankRejectedNotice =>
      'No se pudo verificar tu cuenta bancaria — actualízala para poder retirar';

  @override
  String get earnRefunds30Days => 'Reembolsos descontados · últimos 30 días';

  @override
  String get helpSection => 'Ayuda';

  @override
  String get helpSupport => 'Ayuda y soporte';

  @override
  String get helpBody =>
      '¿Preguntas sobre pedidos, pagos o tu tienda? Contáctanos.';

  @override
  String get helpTerms => 'Términos de servicio';

  @override
  String get helpPrivacy => 'Política de privacidad';

  @override
  String get quickAvailableLabel => 'Disponible para pedir';

  @override
  String quickBackAt(String time) {
    return 'Agotado · vuelve $time';
  }

  @override
  String get quickSoldOutBadge => 'Agotado';

  @override
  String get quickLockedBadge => 'Retirado de la venta';

  @override
  String get quickLockedTitle => 'Retirado de la venta por la plataforma';

  @override
  String get quickLockedBody =>
      'La plataforma retiró este producto de la venta. Aún puedes editarlo, pero solo soporte puede volver a ponerlo a la venta.';

  @override
  String quickLockedReason(String reason) {
    return 'Motivo: $reason. Contacta a soporte para volver a ponerlo a la venta.';
  }

  @override
  String get quickMarkSoldOut => 'Marcar como agotado';

  @override
  String get quickMarkSoldOutBody => 'Hasta que lo vuelvas a activar';

  @override
  String get quickSoldOutToday => 'Agotado hasta mañana';

  @override
  String get quickSoldOutTodayBody => 'Vuelve por sí solo cuando abras mañana';

  @override
  String get quickMarkAvailable => 'Marcar como disponible';

  @override
  String get quickOptionOn => 'Opción disponible';

  @override
  String get quickOptionOff => 'Opción agotada';

  @override
  String get quickRestockTitle => '¿Volver a ponerlo a la venta?';

  @override
  String get quickRestockBody =>
      'Añadiste stock a un producto marcado como agotado. Actívalo para que los clientes puedan pedirlo de nuevo.';

  @override
  String get quickRestockKeep => 'Mantener agotado';

  @override
  String get quickRestockActivate => 'Activar';

  @override
  String get quickSearchHint => 'Buscar productos o SKU';

  @override
  String get quickSearchEmptyTitle => 'No hay productos coincidentes';

  @override
  String get quickSearchEmptyBody => 'Prueba con otro nombre o SKU.';

  @override
  String get quickStockUntracked => 'Sin seguimiento de stock';

  @override
  String get quickTrackStock => 'Seguimiento de stock';

  @override
  String get quickTrackStockOn =>
      'Se agota automáticamente cuando el conteo llega a cero.';

  @override
  String get quickTrackStockOff =>
      'No se lleva un conteo — permanece disponible hasta que lo marques como agotado.';

  @override
  String zoneInside(String zone) {
    return 'Zona de entrega: $zone';
  }

  @override
  String get zoneOutside =>
      'Esta dirección está fuera de nuestras zonas de entrega, así que es posible que los clientes aún no vean tu tienda.';

  @override
  String get engRevMore => 'Más';

  @override
  String get engRevReport => 'Reportar reseña';

  @override
  String get engRevReported => 'Reportado';

  @override
  String get engRevHiddenByTeam =>
      'Ocultado por nuestro equipo — los clientes no la ven y no cuenta para tu calificación.';

  @override
  String get engRevReportTitle => 'Reportar esta reseña';

  @override
  String get engRevReportBody =>
      'Nuestro equipo revisa cada reporte. Las reseñas que incumplen las normas se ocultan.';

  @override
  String get engRevReportNoteHint =>
      'Añade detalles para nuestro equipo (opcional)';

  @override
  String get engRevReportSend => 'Enviar reporte';

  @override
  String get engRevReportedTitle => 'Reporte enviado';

  @override
  String get engRevReportedBody => 'Gracias — nuestro equipo lo revisará.';

  @override
  String get engRevReasonSpam => 'Spam o publicidad';

  @override
  String get engRevReasonOffensive => 'Ofensivo o abusivo';

  @override
  String get engRevReasonFake => 'Falso o engañoso';

  @override
  String get engRevReasonIrrelevant => 'No trata sobre mi tienda o productos';

  @override
  String get engRevReasonPersonalInfo => 'Comparte información personal';

  @override
  String get engRevReasonOther => 'Otra cosa';

  @override
  String get rxAdd => 'Añadir';

  @override
  String get rxAddUnavailable =>
      'Añadir un medicamento que no puedes suministrar';

  @override
  String get rxAlreadyVerified =>
      'Esta receta ya está verificada. Acepta el pedido desde Pedidos.';

  @override
  String get rxApprove => 'Receta OK';

  @override
  String get rxApprovedBefore => 'Aprobada antes';

  @override
  String get rxBuildQuote => 'Crear una cotización';

  @override
  String get rxCurrentQuote => 'Cotización actual';

  @override
  String get rxDeskTitle => 'Recetas';

  @override
  String get rxEmptyQuoted => 'Las cotizaciones que envíes aparecerán aquí.';

  @override
  String get rxEmptyRequests => 'No hay solicitudes de cotización por ahora.';

  @override
  String get rxEmptyVerify => 'No hay pedidos esperando revisión de receta.';

  @override
  String rxInsteadOf(String name) {
    return 'En lugar de $name';
  }

  @override
  String get rxLess => 'Uno menos';

  @override
  String get rxLineUnavailable => 'No disponible';

  @override
  String get rxMarkSubstitute => 'Sustituto de…';

  @override
  String get rxMore => 'Uno más';

  @override
  String get rxNearbyBadge => 'Cercana';

  @override
  String get rxNewBadge => 'Nuevo';

  @override
  String get rxNewQuote => 'Enviar una nueva cotización';

  @override
  String get rxNoFiles => 'No se subieron páginas.';

  @override
  String get rxNoLongerPending => 'Esta receta ya no necesita acción.';

  @override
  String get rxNotSubstitute => 'No es un sustituto';

  @override
  String rxOpenPage(int number) {
    return 'Abrir página $number';
  }

  @override
  String get rxOrderItems => 'Artículos del pedido';

  @override
  String get rxOrderPrescriptions => 'Receta';

  @override
  String get rxOrderRejected => 'Pedido rechazado. Se reembolsa al cliente.';

  @override
  String rxPatientAge(int years) {
    return '$years años';
  }

  @override
  String get rxPatientCustomer => 'Cliente';

  @override
  String get rxProductRequires => 'Requiere receta';

  @override
  String get rxProductRequiresHelp =>
      'Los clientes deben adjuntar una receta, y tú la revisas antes de aceptar el pedido.';

  @override
  String get rxQuoteAcceptedBadge => 'Pedido';

  @override
  String get rxQuoteDeclinedBadge => 'Rechazada';

  @override
  String get rxQuoteExpiredBadge => 'Vencida';

  @override
  String get rxQuoteNotesHint => 'Nota para el cliente (opcional)';

  @override
  String get rxQuoteSent => 'Cotización enviada al cliente.';

  @override
  String get rxQuoteSentBadge => 'Cotización enviada';

  @override
  String get rxReject => 'Rechazar';

  @override
  String get rxRejectAlsoPrescription =>
      'La receta también se rechaza y se pide al cliente que la vuelva a subir.';

  @override
  String get rxRejectConfirm => 'Rechazar';

  @override
  String get rxRejectNote => 'Nota para el cliente (opcional)';

  @override
  String get rxRejectNoteRequired => 'Indica el motivo (obligatorio)';

  @override
  String get rxRejectTitle => '¿Por qué la rechazas?';

  @override
  String get rxRejectedBadge => 'Rechazada';

  @override
  String get rxRemoveLine => 'Quitar';

  @override
  String get rxRequestRejected =>
      'Receta rechazada. Se pide al cliente que la vuelva a subir.';

  @override
  String rxRequestTitle(int id) {
    return 'Receta #$id';
  }

  @override
  String get rxSearchProducts => 'Buscar tus productos';

  @override
  String get rxSendQuote => 'Enviar cotización';

  @override
  String rxSendQuoteTotal(String total) {
    return 'Enviar cotización · $total';
  }

  @override
  String get rxSubstituteFor => '¿A qué medicamento recetado sustituye?';

  @override
  String get rxSubstituteHint => 'p. ej. Augmentin 625';

  @override
  String get rxTabQuoted => 'Cotizadas';

  @override
  String get rxTabRequests => 'Solicitudes de cotización';

  @override
  String get rxTabVerify => 'Por verificar';

  @override
  String get rxUnavailableHint => 'Nombre del medicamento';

  @override
  String get rxVerified => 'Receta verificada. Ya puedes aceptar el pedido.';

  @override
  String get rxVerifiedBadge => 'Verificada';

  @override
  String get rxVerifyBadge => 'Revisar receta';

  @override
  String get rxVerifyCta => 'Revisar receta';

  @override
  String get rxVerifyTitle => 'Revisar receta';

  @override
  String get ordMoneyTaxYouRemit =>
      'Impuesto cobrado (lo pagas tú a la oficina de impuestos)';

  @override
  String get ordMoneyTaxPlatformRemits =>
      'Impuesto incluido en el precio (lo paga la plataforma)';

  @override
  String get supportTicketsTitle => 'Mis solicitudes de soporte';

  @override
  String get supportNewTicket => 'Nueva solicitud';

  @override
  String get supportTicketsEmptyBody =>
      'Aún no hay solicitudes de soporte. Pregúntanos sobre pedidos, pagos, tus productos o tu cuenta — te respondemos aquí.';

  @override
  String get supportLoadFailed =>
      'No pudimos cargar esto. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get supportRetry => 'Intentar de nuevo';

  @override
  String get supportShowMore => 'Mostrar más';

  @override
  String get supportNewTitle => 'Contactar a soporte';

  @override
  String get supportWhatAbout => '¿De qué se trata?';

  @override
  String supportAboutOrder(String number) {
    return 'Sobre el pedido $number';
  }

  @override
  String get supportMessageLabel => 'Describe el problema';

  @override
  String get supportMessageHint => 'Cuéntanos qué pasó. Las fotos ayudan.';

  @override
  String get supportAddPhoto => 'Añadir foto';

  @override
  String get supportRemovePhoto => 'Quitar foto';

  @override
  String get supportSend => 'Enviar';

  @override
  String get supportSendRequest => 'Enviar solicitud';

  @override
  String get supportMessageTooShort =>
      'Por favor, escribe un poco más para poder ayudarte.';

  @override
  String get supportChooseCategory => 'Elige de qué trata tu solicitud.';

  @override
  String get supportSendFailed => 'No pudimos enviar eso. Inténtalo de nuevo.';

  @override
  String get supportReplyHint => 'Escribe una respuesta…';

  @override
  String get supportClose => 'Cerrar';

  @override
  String get supportReopen => 'Reabrir';

  @override
  String get supportClosedNote =>
      'Esta solicitud está cerrada. Reábrela si todavía necesitas ayuda.';

  @override
  String get supportYou => 'Tú';

  @override
  String get supportAgent => 'Soporte';

  @override
  String get supportStatusOpen => 'Esperando a soporte';

  @override
  String get supportStatusPending => 'Soporte respondió';

  @override
  String get supportStatusResolved => 'Resuelto';

  @override
  String get supportStatusClosed => 'Cerrado';

  @override
  String get alarmBackgroundNoteAndroid =>
      'Con la app en segundo plano, un pedido nuevo suena como una notificación de alarma hasta por 3 minutos, incluso en la pantalla de bloqueo (sin los detalles del pedido). Mantén las notificaciones permitidas y la optimización de batería desactivada para esta app.';

  @override
  String get alarmBackgroundNoteIos =>
      'Con la app en segundo plano o el teléfono bloqueado, el iPhone reproduce el sonido de pedido nuevo una sola vez como notificación urgente; no puede seguir sonando. Mantén las notificaciones y las alertas urgentes permitidas, y mantén la app abierta en el mostrador mientras la tienda esté abierta.';

  @override
  String get alarmBatteryPromptTitle => 'No te pierdas pedidos nuevos';

  @override
  String get alarmBatteryPromptBody =>
      'Android puede retrasar las alertas de pedidos para ahorrar batería mientras el teléfono está inactivo. Permite que la app se ejecute sin restricciones de batería para que los pedidos nuevos suenen de inmediato.';

  @override
  String get alarmBatteryPromptAllow => 'Permitir';

  @override
  String get alarmBatteryPromptLater => 'Ahora no';

  @override
  String get alarmBgTitle => 'Pedido nuevo';

  @override
  String get alarmBgBody =>
      'Un cliente está esperando. Abre la app para aceptar o rechazar el pedido.';

  @override
  String get alarmOpen => 'Abrir';

  @override
  String get alarmReadyTitle => 'Es posible que la alarma no se escuche';

  @override
  String get alarmReadyNotifications =>
      'Las notificaciones están desactivadas para esta app, así que los pedidos nuevos llegan en silencio.';

  @override
  String get alarmReadyChannel =>
      'Las notificaciones de \"Alarma de pedido nuevo\" están silenciadas o desactivadas.';

  @override
  String get alarmReadyBattery =>
      'La optimización de batería puede retrasar las alertas de pedidos nuevos mientras el teléfono está inactivo.';

  @override
  String get alarmReadyFullScreen =>
      'Las alertas de pantalla completa están desactivadas, por lo que la alarma no puede encender la pantalla de un teléfono bloqueado.';

  @override
  String get alarmReadyFix => 'Corregir';

  @override
  String get alarmShow => 'Mostrar';

  @override
  String alarmMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pedidos nuevos más están esperando',
      one: '1 pedido nuevo más está esperando',
    );
    return '$_temp0';
  }

  @override
  String get onbAccountMenu => 'Cuenta';

  @override
  String get ordCancelOrder => 'Cancelar pedido';

  @override
  String get ordCancelTitle => '¿Cancelar este pedido?';

  @override
  String get ordCancelBody =>
      'Ya lo aceptaste. Se reembolsa al cliente y se le informa el motivo. Las cancelaciones frecuentes pueden afectar tu tienda.';

  @override
  String get ordCancelKeep => 'Mantener pedido';

  @override
  String get ordCancelConfirm => 'Cancelar pedido';

  @override
  String get ordCancelReasonItemUnavailable => 'Un artículo no está disponible';

  @override
  String get ordCancelReasonClosing => 'La tienda tiene que cerrar';

  @override
  String get ordGetHelp => 'Obtener ayuda con este pedido';

  @override
  String get ordRiderStatusAtDropoff => 'En la puerta del cliente';

  @override
  String get ordRiderStatusReturning =>
      'Entrega fallida · devolviendo los artículos';

  @override
  String get ordRiderStatusReturned => 'Artículos devueltos a la tienda';

  @override
  String get profZoneReviewTitle => 'Cambio de zona enviado para revisión';

  @override
  String get profZoneReviewBody =>
      'Tu tienda permanece en su zona actual hasta que nuestro equipo apruebe el cambio.';

  @override
  String profZoneReviewBodyZone(String zone) {
    return 'Solicitado: $zone. Tu tienda permanece en su zona actual hasta que nuestro equipo apruebe el cambio.';
  }

  @override
  String get profZoneReviewWithdraw => 'Retirar solicitud';

  @override
  String get rxClaimTitle => 'Tomar esta solicitud';

  @override
  String get rxClaimBody =>
      'Las farmacias cercanas pueden ver esta solicitud. Tómala para cotizarla tú mismo y ver los datos completos del paciente.';

  @override
  String get rxClaimAction => 'Tomar solicitud';

  @override
  String get rxPrivacyNote =>
      'Solo se muestran las iniciales y un rango de edad hasta que tu farmacia tome la solicitud.';

  @override
  String rxPatientAgeBand(String band) {
    return 'Edad $band';
  }

  @override
  String rxHiddenFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos están esperando.',
      one: '1 archivo está esperando.',
    );
    return '$_temp0';
  }

  @override
  String get rxClaimedNote =>
      'Tu farmacia tiene esta solicitud. Envía una cotización en 30 minutos o volverá a las farmacias cercanas.';

  @override
  String get rxReleaseAction => 'Devolver';

  @override
  String get prodSectionSpecs => 'Especificaciones';

  @override
  String get prodSpecsHelp =>
      'Se muestran en la página del producto. Deja vacías las que no sepas.';

  @override
  String get prodSpecNotSet => 'Sin indicar';

  @override
  String get commonYes => 'Sí';

  @override
  String get commonNo => 'No';

  @override
  String ordScheduledFor(String slot) {
    return 'Programado · $slot';
  }

  @override
  String get posTitle => 'Punto de venta';

  @override
  String get posEntryBody =>
      'Vende en el mostrador: escanea, cobra en efectivo o con tarjeta e imprime recibos';

  @override
  String get posLock => 'Bloquear';

  @override
  String get posSetupTitle => 'Configura tu caja';

  @override
  String get posSetupBody =>
      'Serás el encargado de la caja. Añade cajeros más tarde, cada uno con su propio PIN.';

  @override
  String get posSetupNameHint => 'Tu nombre';

  @override
  String get posSetupPinHint => 'PIN (de 4 a 6 dígitos)';

  @override
  String get posSetupPinAgainHint => 'Repite el PIN';

  @override
  String get posSetupPinRule => 'Ingresa tu nombre y un PIN de 4 a 6 dígitos.';

  @override
  String get posSetupPinMismatch => 'Los dos PIN no coinciden.';

  @override
  String get posSetupStart => 'Empezar a vender';

  @override
  String get posDefaultTillName => 'Mostrador principal';

  @override
  String get posTillNameHint => 'Nombre de la caja';

  @override
  String get posPickTillTitle => '¿Qué caja es esta?';

  @override
  String get posPickTillBody =>
      'Elige la caja que es este dispositivo o añade una nueva.';

  @override
  String get posAddTill => 'Añadir una caja';

  @override
  String get posAdd => 'Añadir';

  @override
  String get posShiftOpen => 'Turno abierto';

  @override
  String get posWhoIsSelling => '¿Quién está en la caja?';

  @override
  String get posManager => 'Encargado';

  @override
  String get posCashier => 'Cajero';

  @override
  String posHelloName(String name) {
    return 'Hola, $name';
  }

  @override
  String get posEnterPin => 'Ingresa tu PIN';

  @override
  String get posNotYou => '¿No eres tú?';

  @override
  String get posPinDelete => 'Borrar';

  @override
  String get posPinEnter => 'Entrar';

  @override
  String get posOpenShiftTitle => 'Abrir un turno';

  @override
  String posOpenShiftBody(String name, String till) {
    return '$name en $till. Cuenta el efectivo del cajón para empezar.';
  }

  @override
  String get posOpenShift => 'Abrir turno';

  @override
  String get posSales => 'Ventas';

  @override
  String get posShift => 'Turno';

  @override
  String get posSettings => 'Ajustes de la caja';

  @override
  String get posSearchHint => 'Busca o escanea un producto';

  @override
  String get posAll => 'Todos';

  @override
  String get posNoProducts =>
      'Aún no hay productos para vender. Añade productos primero.';

  @override
  String get posNoMatch => 'Sin resultados';

  @override
  String get posOutOfStock => 'Agotado';

  @override
  String posCodeNotFound(String code) {
    return 'Nada en tu tienda tiene el código $code';
  }

  @override
  String get posScanTitle => 'Escanear un código de barras';

  @override
  String get posScanBody => 'Coloca el código dentro del marco';

  @override
  String get posRequired => 'obligatorio';

  @override
  String posAddForPrice(String price) {
    return 'Añadir · $price';
  }

  @override
  String get posCart => 'Carrito';

  @override
  String posViewCart(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artículos',
      one: '1 artículo',
    );
    return '$_temp0 · $total';
  }

  @override
  String get posCartEmpty => 'Escanea o toca productos para empezar una venta';

  @override
  String get posWalkIn => 'Cliente en tienda';

  @override
  String get posAddCustomer => 'Añadir cliente';

  @override
  String get posAddCustomerBody =>
      'Su venta aparecerá en sus pedidos de Taste Track';

  @override
  String get posPhoneHint => 'Número de teléfono';

  @override
  String get posFindCustomer => 'Buscar cliente';

  @override
  String get posCustomerNotFound => 'Ningún cliente tiene este número';

  @override
  String get posCustomer => 'Cliente';

  @override
  String get posMore => 'Más';

  @override
  String get posParkedSales => 'Ventas en espera';

  @override
  String get posParkSale => 'Poner esta venta en espera';

  @override
  String get posPark => 'En espera';

  @override
  String get posParkLabelHint =>
      'Ponle nombre (opcional), p. ej. chaqueta azul';

  @override
  String get posParked => 'Venta en espera';

  @override
  String get posNoParked => 'No hay ventas en espera';

  @override
  String posParkedItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count líneas',
      one: '1 línea',
    );
    return '$_temp0';
  }

  @override
  String get posResume => 'Retomar';

  @override
  String get posFinishCurrentFirst =>
      'Termina o pon en espera la venta actual primero';

  @override
  String get posClearCart => 'Vaciar carrito';

  @override
  String posPriceChanged(String price) {
    return 'Precio $price';
  }

  @override
  String posPercentOffShort(String percent) {
    return '$percent% de descuento';
  }

  @override
  String posAmountOffShort(String amount) {
    return '$amount de descuento';
  }

  @override
  String get posPriceNeedsManager =>
      'Se pedirá a un encargado que apruebe el nuevo precio';

  @override
  String get posSubtotal => 'Subtotal';

  @override
  String get posDiscount => 'Descuento';

  @override
  String get posDiscountApplied => 'Descuento aplicado';

  @override
  String get posSaleDiscount => 'Descuento en la venta';

  @override
  String get posTax => 'Impuesto';

  @override
  String get posTaxIncluded => 'Impuesto incluido';

  @override
  String get posRounding => 'Redondeo';

  @override
  String get posTotal => 'Total';

  @override
  String get posCharge => 'Cobrar';

  @override
  String get posPercentOff => '% de descuento';

  @override
  String get posAmountOff => 'Importe de descuento';

  @override
  String get posNewPrice => 'Nuevo precio';

  @override
  String get posReasonHint => 'Motivo (opcional)';

  @override
  String get posRemove => 'Quitar';

  @override
  String get posApply => 'Aplicar';

  @override
  String get posApprovalTitle => 'Aprobación del encargado';

  @override
  String get posApprovalBody => 'Un encargado ingresa su PIN para permitirlo';

  @override
  String get posTotalDue => 'Total a pagar';

  @override
  String posRoundedBy(String amount) {
    return 'Redondeado en $amount por pago en efectivo';
  }

  @override
  String get posCash => 'Efectivo';

  @override
  String get posCardMachine => 'Datáfono';

  @override
  String get posSplit => 'Dividir';

  @override
  String get posOnCard => 'Con tarjeta';

  @override
  String get posSlipReference => 'Número del comprobante (opcional)';

  @override
  String get posCashReceived => 'Efectivo recibido';

  @override
  String posCashPart(String amount) {
    return 'Parte en efectivo: $amount';
  }

  @override
  String get posExact => 'Exacto';

  @override
  String get posChangeDue => 'Cambio';

  @override
  String get posStillDue => 'Falta por pagar';

  @override
  String get posTakePayment => 'Cobrar';

  @override
  String get posSaleComplete => 'Venta completada';

  @override
  String get posPrint => 'Imprimir';

  @override
  String get posSendReceipt => 'Enviar recibo';

  @override
  String get posNewSale => 'Nueva venta';

  @override
  String posReceiptShareText(String store, String url) {
    return 'Tu recibo de $store: $url';
  }

  @override
  String get posLinkCopied => 'Enlace del recibo copiado';

  @override
  String get posReceiptNumber => 'Recibo';

  @override
  String posReceiptTaxNo(String number) {
    return 'N.º fiscal $number';
  }

  @override
  String get posChange => 'Cambio';

  @override
  String get posRefunded => 'Reembolsado';

  @override
  String get posPartlyRefunded => 'Reembolso parcial';

  @override
  String get posSearchReceipt => 'Número de recibo';

  @override
  String get posThisShift => 'Este turno';

  @override
  String get posAllSales => 'Todas las ventas';

  @override
  String get posNoSales => 'Aún no hay ventas';

  @override
  String get posLoadMore => 'Cargar más';

  @override
  String get posRefund => 'Reembolso';

  @override
  String get posRefundDone => 'Reembolso hecho';

  @override
  String posReturnableOf(int left, int total) {
    return 'Se pueden devolver $left de $total';
  }

  @override
  String get posCashFromDrawer => 'Efectivo del cajón';

  @override
  String get posBackOnShelf => 'De vuelta al estante';

  @override
  String get posBackOnShelfBody =>
      'Devuelve los artículos al stock. Desactívalo si están dañados.';

  @override
  String posRefundAmount(String amount) {
    return 'Reembolsar $amount';
  }

  @override
  String get posPickItemsToReturn => 'Elige los artículos que se devuelven';

  @override
  String get posZReport => 'Informe Z';

  @override
  String get posShiftSummary => 'Turno';

  @override
  String get posOpenedAt => 'Apertura';

  @override
  String get posClosedAt => 'Cierre';

  @override
  String get posSalesCount => 'Ventas';

  @override
  String get posGrossSales => 'Ventas totales';

  @override
  String get posDiscounts => 'Descuentos';

  @override
  String posRefundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reembolsos',
      one: '1 reembolso',
    );
    return '$_temp0';
  }

  @override
  String get posByPayment => 'Por forma de pago';

  @override
  String get posByCashier => 'Por cajero';

  @override
  String get posDrawer => 'Cajón de efectivo';

  @override
  String get posOpeningFloat => 'Fondo inicial';

  @override
  String get posCashSales => 'Ventas en efectivo';

  @override
  String get posPayIn => 'Ingreso';

  @override
  String get posPayOut => 'Retiro';

  @override
  String get posCashDrop => 'Entrega de efectivo';

  @override
  String get posCashRefunds => 'Reembolsos en efectivo';

  @override
  String get posExpectedCash => 'Esperado en el cajón';

  @override
  String get posCountedCash => 'Contado';

  @override
  String get posDifference => 'Diferencia';

  @override
  String get posCloseShift => 'Cerrar turno';

  @override
  String get posCountDrawer => 'Cuenta el efectivo del cajón';

  @override
  String get posCountMatches => 'El conteo coincide';

  @override
  String posCountOffBy(String amount) {
    return 'Diferencia de $amount';
  }

  @override
  String get posCloseNotesHint =>
      'Notas (obligatorias si el conteo no coincide)';

  @override
  String get posShiftClosed => 'Turno cerrado';

  @override
  String get posDone => 'Listo';

  @override
  String get posSave => 'Guardar';

  @override
  String get posPrinter => 'Impresora de recibos';

  @override
  String get posNoPrinter => 'Aún no hay impresora';

  @override
  String get posPrinterBluetooth => 'Bluetooth';

  @override
  String get posPrinterLan => 'Red';

  @override
  String get posChoosePrinter => 'Elegir impresora';

  @override
  String get posTestPrint => 'Impresión de prueba';

  @override
  String get posTestPrintBody => 'Taste Track POS\nImpresora conectada';

  @override
  String get posPrinterHelp =>
      'Primero vincula la impresora en los ajustes de Bluetooth del teléfono. Los dispositivos Sunmi muestran su impresora integrada como InnerPrinter.';

  @override
  String get posPrinterIpHint =>
      'Dirección de la impresora, p. ej. 192.168.1.50';

  @override
  String get posNoPairedPrinters =>
      'No hay impresoras vinculadas. Vincula una en los ajustes de Bluetooth y vuelve.';

  @override
  String get posPrinterNotSet =>
      'Configura una impresora de recibos en los ajustes de la caja';

  @override
  String get posPrinterUnreachable =>
      'No se pudo conectar con la impresora. Comprueba que esté encendida y vinculada.';

  @override
  String get posStaff => 'Cajeros';

  @override
  String posCashierCap(String percent) {
    return 'Cajero · descuentos de hasta $percent%';
  }

  @override
  String get posResetPin => 'Cambiar PIN';

  @override
  String posResetPinFor(String name) {
    return 'Nuevo PIN para $name';
  }

  @override
  String get posAddCashier => 'Añadir un cajero';

  @override
  String get posManagerBody =>
      'Puede aprobar descuentos, reembolsos y efectivo, y gestionar al personal';

  @override
  String get posDiscountCap => 'El descuento máximo que puede dar';

  @override
  String get posPermRefund => 'Reembolsos';

  @override
  String get posPermPrice => 'Cambiar precios';

  @override
  String get posPermCash => 'Ingresos y retiros';

  @override
  String get posPermVariance => 'Cerrar un turno con diferencia';

  @override
  String get posStaffAdded => 'Cajero añadido';

  @override
  String get ordPickup => 'Recogida';

  @override
  String get ordHandedOver => 'Entregado';

  @override
  String get storePickupTitle => 'Los clientes pueden recoger';

  @override
  String get storePickupBody =>
      'Sin gastos de envío ni repartidor. Entregas el pedido en el mostrador.';

  @override
  String get storePickupInstructionsHint => 'Dónde recoger, p. ej. mostrador 2';

  @override
  String get posScanPass => 'Escanea su código de Taste Track';

  @override
  String get posPassExpired =>
      'Ese código ha caducado. Pide al cliente que lo muestre de nuevo.';

  @override
  String posCustomerAdded(String name) {
    return '$name añadido a la venta';
  }

  @override
  String posWalletAvailable(String amount) {
    return 'Monedero: hasta $amount';
  }

  @override
  String get posWallet => 'Monedero';

  @override
  String posFromWallet(String amount) {
    return '$amount de su monedero Taste Track';
  }

  @override
  String get posRefundToWallet => 'Al monedero';

  @override
  String get insOnline => 'Ventas online';

  @override
  String get insInStore => 'Ventas en tienda';

  @override
  String get posOffline => 'Sin conexión';

  @override
  String get posOfflineBanner =>
      'Sin conexión. Las ventas en efectivo y con datáfono se guardan aquí y se sincronizan cuando vuelva internet.';

  @override
  String posOfflineWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ventas pendientes de sincronizar',
      one: '1 venta pendiente de sincronizar',
    );
    return '$_temp0';
  }

  @override
  String get posOfflineSyncNow => 'Sincronizar ahora';

  @override
  String get posOfflinePinUnknown =>
      'Este cajero no ha desbloqueado esta caja con internet en el último día. Conéctate a internet para iniciar sesión.';

  @override
  String get posOfflineWrongPin => 'PIN incorrecto.';

  @override
  String get posOfflineTooManyTries =>
      'Demasiados PIN incorrectos. Inténtalo de nuevo en unos minutos.';

  @override
  String get posOfflineNotInPriceList =>
      'Este artículo se añadió después de la última conexión de la caja. Conéctate a internet para venderlo.';

  @override
  String get posOfflinePackExpired =>
      'Los precios de la caja tienen más de un día. Conéctate a internet para seguir vendiendo.';

  @override
  String get posOfflineNoWallet =>
      'Los pagos con monedero necesitan internet. Cobra en efectivo o con datáfono.';

  @override
  String get posOfflineNeedsManager =>
      'La aprobación de un encargado necesita internet. Quita el descuento o el cambio de precio, o reconecta.';

  @override
  String get posOfflineNoShift =>
      'Conéctate a internet para abrir o cerrar un turno.';

  @override
  String posOfflineCloseBlocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Faltan por sincronizar $count ventas sin conexión antes de cerrar el turno.',
      one: 'Falta sincronizar 1 venta sin conexión antes de cerrar el turno.',
    );
    return '$_temp0';
  }

  @override
  String get posOfflineReceipt => 'Venta sin conexión';

  @override
  String get posOfflineQueued =>
      'Guardada en esta caja. Se sincroniza cuando vuelva internet.';

  @override
  String get posOfflineNotSynced => 'No se pudo sincronizar';

  @override
  String get posOfflineCheck => 'Revisar';

  @override
  String get posOfflineAfterSync =>
      'Los reembolsos y el enlace del recibo estarán listos cuando se sincronice esta venta.';

  @override
  String posWeighTitle(String name) {
    return 'Pesar $name';
  }

  @override
  String get posWeightKg => 'Peso (kg)';

  @override
  String posPerKg(String price) {
    return '$price/kg';
  }

  @override
  String posWeightLine(String weight, String price) {
    return '$weight kg × $price/kg';
  }

  @override
  String get posWeigh => 'Pesar';

  @override
  String get posScaleLabels => 'Etiquetas de la balanza';

  @override
  String get posScaleLabelsBody =>
      'Los códigos de barras que imprime tu balanza empiezan por 2, seguido del código de balanza del artículo (5 dígitos) y 5 dígitos para el peso o el precio.';

  @override
  String get posScaleOff => 'Sin etiquetas de balanza';

  @override
  String get posScaleWeight => 'La etiqueta lleva el peso (gramos)';

  @override
  String get posScalePrice => 'La etiqueta lleva el precio';

  @override
  String get posSoldByWeight => 'Se vende por peso';

  @override
  String get posSoldByWeightBody =>
      'El precio es por kilo. Se pesa en tu caja; los clientes no pueden pedirlo en la app.';

  @override
  String get posScaleCode => 'Código de balanza';

  @override
  String get posScaleCodeHint =>
      '5 dígitos, como en las etiquetas de tu balanza';

  @override
  String get prodBarcode => 'Código de barras';

  @override
  String get prodScaleCodeError => 'Usa 5 dígitos.';

  @override
  String get posTables => 'Mesas';

  @override
  String get posNewTable => 'Mesa nueva';

  @override
  String get posTableNumber => 'Mesa';

  @override
  String get posTableHint => 'Número o nombre de la mesa';

  @override
  String get posGuests => 'Comensales';

  @override
  String posTableLabel(String table) {
    return 'Mesa $table';
  }

  @override
  String posTableGuests(String table, int count) {
    return 'Mesa $table · $count comensales';
  }

  @override
  String get posNoTables =>
      'No hay mesas abiertas. Abre una cuando se sienten los comensales.';

  @override
  String posTabItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count artículos',
      one: '1 artículo',
    );
    return '$_temp0';
  }

  @override
  String get posSendToKitchen => 'Enviar a cocina';

  @override
  String get posSentToKitchen => 'Enviado a cocina';

  @override
  String get posNothingNew => 'Nada nuevo para la cocina.';

  @override
  String get posSaveTab => 'Guardar mesa';

  @override
  String get posTabSaved => 'Mesa guardada';

  @override
  String get posCloseTab => 'Cerrar mesa';

  @override
  String get posCloseTabBody =>
      'El pedido de la mesa se borra sin registrar una venta.';

  @override
  String get posTabsNeedInternet => 'Las mesas necesitan internet.';

  @override
  String get posKitchenPrinters => 'Impresoras de cocina';

  @override
  String get posKitchenPrintersBody =>
      'Cada impresora recibe los artículos de sus categorías cuando un pedido va a cocina. No elijas ninguna para enviarle todo.';

  @override
  String get posAddKitchenPrinter => 'Añadir impresora de cocina';

  @override
  String get posKitchenName => 'Nombre, p. ej. Parrilla o Barra';

  @override
  String get posAllCategories => 'Todas las categorías';

  @override
  String get posKitchenTicket => 'COCINA';

  @override
  String get posKitchenAdded => 'AÑADIDO';

  @override
  String posKitchenUnreachable(String name) {
    return 'No se pudo imprimir en $name.';
  }

  @override
  String get loadErrorOfflineTitle => 'Sin conexión';

  @override
  String get loadErrorOfflineBody =>
      'Revisa tu conexión a internet e inténtalo de nuevo.';

  @override
  String get loadErrorFailedTitle => 'Algo salió mal';

  @override
  String get loadErrorFailedBody =>
      'No pudimos cargar esto. Inténtalo de nuevo en un momento.';

  @override
  String get loadErrorInlineTitle => 'No se pudo cargar';

  @override
  String get loadErrorInlineOfflineBody => 'Revisa tu conexión.';

  @override
  String get loadErrorInlineFailedBody => 'Inténtalo de nuevo.';

  @override
  String get loadErrorMore => 'No se pudo cargar más';

  @override
  String get loadErrorRetry => 'Reintentar';

  @override
  String get loadErrorTryAgain => 'Intentar de nuevo';
}
