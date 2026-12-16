// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Taste Track Vendeur';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonSaving => 'Enregistrement…';

  @override
  String get commonContinue => 'Continuer';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get commonDone => 'Terminé';

  @override
  String get commonEdit => 'Modifier';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonBack => 'Retour';

  @override
  String get commonNext => 'Suivant';

  @override
  String get commonSeeAll => 'Tout voir';

  @override
  String get commonSaved => 'Enregistré';

  @override
  String get commonError => 'Une erreur est survenue';

  @override
  String get commonLoading => 'Chargement…';

  @override
  String get commonOptional => 'Facultatif';

  @override
  String get commonToday => 'Aujourd\'hui';

  @override
  String get commonYesterday => 'Hier';

  @override
  String get languageTitle => 'Langue';

  @override
  String get languageSubtitle =>
      'Choisissez la langue de l\'application. Les noms de vos produits restent tels que vous les avez écrits.';

  @override
  String get languageApplied => 'Langue mise à jour';

  @override
  String get prodTitle => 'Produits';

  @override
  String get prodSnapToList => 'Photo vers fiche';

  @override
  String get prodAddProduct => 'Ajouter un produit';

  @override
  String get prodEditProduct => 'Modifier le produit';

  @override
  String get prodCoverImage => 'Cover image';

  @override
  String get prodOtherImageSubTitle => 'Add up to 5 images.';

  @override
  String get prodFilterAll => 'Tous';

  @override
  String get prodFilterActive => 'Actifs';

  @override
  String get prodFilterOut => 'Épuisés';

  @override
  String get prodFilterPaused => 'En pause';

  @override
  String get prodEmptyActiveTitle => 'Aucun produit actif';

  @override
  String get prodEmptyActiveBody =>
      'Publiez une fiche pour commencer à vendre.';

  @override
  String get prodEmptyOutTitle => 'Rien en rupture de stock';

  @override
  String get prodEmptyOutBody => 'Les produits épuisés apparaîtront ici.';

  @override
  String get prodEmptyPausedTitle => 'Aucun produit en pause';

  @override
  String get prodEmptyPausedBody =>
      'Les fiches en pause s\'afficheront dans cet onglet.';

  @override
  String get prodEmptyAllTitle => 'Aucun produit pour l\'instant';

  @override
  String get prodEmptyAllBody =>
      'Ajoutez un produit manuellement ou utilisez Photo vers fiche pour en créer un à partir d\'une photo.';

  @override
  String get prodLoadFailedTitle => 'Impossible de charger les produits';

  @override
  String get prodOutOfStock => 'Rupture de stock';

  @override
  String prodStockLeft(int count) {
    return '$count restants';
  }

  @override
  String prodInStock(int count) {
    return '$count en stock';
  }

  @override
  String get prodAiBadge => 'IA';

  @override
  String get prodStatusActive => 'Actif';

  @override
  String get prodStatusPaused => 'En pause';

  @override
  String get prodStatusOutOfStock => 'Rupture de stock';

  @override
  String get prodStatusDraft => 'Brouillon';

  @override
  String get prodAddPhoto => 'Ajouter une photo du produit';

  @override
  String get prodChangePhoto => 'Changer';

  @override
  String get prodSectionBasics => 'Informations de base';

  @override
  String get prodFieldTitle => 'Titre';

  @override
  String get prodFieldTitleHint => 'Nom du produit';

  @override
  String get prodFieldDescription => 'Description';

  @override
  String get prodFieldDescriptionHint => 'Ce que les acheteurs doivent savoir';

  @override
  String get prodSectionPricing => 'Tarification';

  @override
  String get prodFieldSalePrice => 'Prix de vente';

  @override
  String get prodFieldOriginalPrice => 'Prix d\'origine';

  @override
  String get prodPricingHelp =>
      'Fixez un prix d\'origine supérieur au prix de vente pour afficher une remise.';

  @override
  String get prodSectionInventory => 'Inventaire';

  @override
  String get prodFieldStock => 'Stock';

  @override
  String get prodFieldSku => 'SKU';

  @override
  String get prodFieldTags => 'Étiquettes';

  @override
  String get prodFieldTagsHint =>
      'Séparées par des virgules, ex. bio, best-seller';

  @override
  String get prodSectionListing => 'Fiche produit';

  @override
  String get prodFieldStatus => 'Statut';

  @override
  String get prodFieldCategory => 'Catégorie';

  @override
  String get prodSelectCategoryHint => 'Sélectionnez une catégorie';

  @override
  String get prodSelectCategoryTitle => 'Sélectionner une catégorie';

  @override
  String get prodNoCategories => 'Aucune catégorie disponible';

  @override
  String get prodSectionOptions => 'Variantes et suppléments';

  @override
  String get prodOptionsHelp =>
      'Utilisez les variantes pour un choix unique (taille, couleur). Utilisez les suppléments pour des extras que les acheteurs peuvent combiner.';

  @override
  String get prodAddVariation => 'Ajouter une variante';

  @override
  String get prodAddAddons => 'Ajouter des suppléments';

  @override
  String get prodGroupVariation => 'Variante';

  @override
  String get prodGroupAddons => 'Suppléments';

  @override
  String get prodGroupNameHintAddons => 'Nom du groupe, ex. Garnitures';

  @override
  String get prodGroupNameHintVariation => 'Nom du groupe, ex. Taille';

  @override
  String get prodDefaultVariationName => 'Taille';

  @override
  String get prodSingleChoice => 'Choix unique';

  @override
  String get prodMultiChoice => 'Choix multiple';

  @override
  String get prodRequiredForCheckout => 'Requis pour la commande';

  @override
  String get prodOptionNameHint => 'Nom de l\'option';

  @override
  String get prodOptionValueHint => 'Valeur, ex. Grand';

  @override
  String get prodOptionPriceHint => 'Prix +/-';

  @override
  String get prodAddOption => 'Ajouter une option';

  @override
  String get prodSaveProduct => 'Enregistrer le produit';

  @override
  String get prodErrorOriginalPriceInvalid =>
      'Saisissez un prix d\'origine valide, ou laissez-le vide.';

  @override
  String get prodErrorOriginalPriceLow =>
      'Le prix d\'origine doit être supérieur au prix de vente.';

  @override
  String get prodErrorSelectCategory => 'Sélectionnez une catégorie.';

  @override
  String get prodSnackCreated => 'Produit ajouté';

  @override
  String get prodSnackUpdated => 'Produit mis à jour';

  @override
  String get snapTitle => 'Photo vers fiche';

  @override
  String get snapAiBadge => 'IA';

  @override
  String get snapDiscard => 'Abandonner';

  @override
  String get snapPublish => 'Publier la fiche';

  @override
  String get snapCamera => 'Appareil photo';

  @override
  String get snapGallery => 'Galerie';

  @override
  String get snapAnalyzing => 'Analyse de votre photo…';

  @override
  String get snapAiUnavailable =>
      'Snap to List n\'est pas encore disponible. Ajoutez vous-même les détails de votre produit.';

  @override
  String get snapAnalyzingSub =>
      'Rédaction du titre, de la description et du prix';

  @override
  String get snapDraftReady =>
      'Brouillon généré — relisez et modifiez avant de publier.';

  @override
  String get snapFieldTitle => 'Titre';

  @override
  String get snapFieldCategory => 'Catégorie';

  @override
  String get snapFieldSuggestedPrice => 'Prix suggéré';

  @override
  String get snapFieldDescription => 'Description';

  @override
  String snapBenchmark(String price, int percent) {
    return 'Suggéré $price · $percent % de confiance';
  }

  @override
  String get snapErrorSelectCategory => 'Sélectionnez une catégorie.';

  @override
  String get snapPublished => 'Fiche publiée';

  @override
  String get earnTitle => 'Revenus';

  @override
  String get earnAvailableBalance => 'Solde disponible';

  @override
  String get earnMinimumPayout => 'Paiement minimum';

  @override
  String get earnWithdraw => 'Retirer';

  @override
  String get earnPayoutHistory => 'Historique des paiements';

  @override
  String get earnNoPayouts => 'Aucun paiement pour l\'instant';

  @override
  String get earnRequestPayout => 'Demander un paiement';

  @override
  String get earnSubmitting => 'Envoi en cours…';

  @override
  String get earnConfirmWithdraw => 'Confirmer le retrait';

  @override
  String get earnPayoutRequestedTitle => 'Paiement demandé';

  @override
  String get earnPayoutRequestedBody => 'Nous le traiterons sous peu';

  @override
  String get earnInvalidAmount => 'Saisissez un montant valide.';

  @override
  String get earnPayoutFallback => 'Paiement';

  @override
  String get earnStatusPending => 'En attente d\'examen';

  @override
  String get earnStatusApproved => 'Approuvé';

  @override
  String get earnStatusPaid => 'Payé';

  @override
  String get earnStatusRejected => 'Rejeté';

  @override
  String get earnStatusCancelled => 'Annulé';

  @override
  String get revTitle => 'Avis';

  @override
  String revCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avis',
      one: '1 avis',
    );
    return '$_temp0';
  }

  @override
  String get revFilterAll => 'Tous';

  @override
  String get revFilterFiveStar => '5 ★';

  @override
  String get revFilterWithPhotos => 'Avec photos';

  @override
  String get revEmptyTitle => 'Aucun avis pour l\'instant';

  @override
  String get revEmptyBody =>
      'Les avis clients apparaîtront ici dès que les acheteurs laisseront un commentaire.';

  @override
  String get revYouReplied => 'Vous avez répondu';

  @override
  String get revReply => 'Répondre';

  @override
  String get revReplyTitle => 'Répondre à l\'avis';

  @override
  String get revReplyHint => 'Rédigez une réponse réfléchie…';

  @override
  String get revSendReply => 'Envoyer la réponse';

  @override
  String get revReplySentTitle => 'Réponse envoyée';

  @override
  String get revReplySentBody => 'Votre réponse est en ligne';

  @override
  String get revReplyEmpty => 'Rédigez d\'abord une réponse.';

  @override
  String get revCustomerFallback => 'Client';

  @override
  String get revProductFallback => 'Produit';

  @override
  String get revAgoNow => 'À l\'instant';

  @override
  String get profStoreFallback => 'Boutique';

  @override
  String get profSellerFallback => 'Vendeur';

  @override
  String get profStatusActive => 'Vendeur actif';

  @override
  String get profStatusPending => 'Examen en attente';

  @override
  String get profStatusDraft => 'Configuration incomplète';

  @override
  String get profStatusSuspended => 'Suspendu';

  @override
  String get profRating => 'Note';

  @override
  String get profOrders => 'Commandes';

  @override
  String get profResponse => 'Réponse';

  @override
  String profResponseHours(int hours) {
    return '~$hours h';
  }

  @override
  String profResponseMinutes(int minutes) {
    return '~$minutes min';
  }

  @override
  String get profSectionStore => 'Boutique';

  @override
  String get profSectionAccount => 'Compte';

  @override
  String get profStoreDetails => 'Détails de la boutique';

  @override
  String get profReviews => 'Avis';

  @override
  String get profAddProduct => 'Ajouter un produit';

  @override
  String get profPayoutSettings => 'Paramètres de paiement';

  @override
  String get profDocuments => 'Documents';

  @override
  String get profSignOut => 'Se déconnecter';

  @override
  String get profStoreName => 'Nom de la boutique';

  @override
  String get profBusinessType => 'Type d\'entreprise';

  @override
  String get profDescription => 'Description';

  @override
  String get profStoreNameRequired => 'Le nom de la boutique est requis.';

  @override
  String get profStoreUpdated => 'Détails de la boutique mis à jour';

  @override
  String profCurrentAccount(String account) {
    return 'Compte actuel $account';
  }

  @override
  String get profAccountHolder => 'Titulaire du compte';

  @override
  String get profBankName => 'Nom de la banque';

  @override
  String get profBankRequired =>
      'Saisissez le titulaire du compte, le nom de la banque et le numéro de compte.';

  @override
  String get profSaveBank => 'Enregistrer le compte bancaire';

  @override
  String get profPayoutUpdated => 'Compte de paiement mis à jour';

  @override
  String get navHome => 'Accueil';

  @override
  String get navProducts => 'Produits';

  @override
  String get navOrders => 'Commandes';

  @override
  String get navEarnings => 'Revenus';

  @override
  String get navProfile => 'Profil';

  @override
  String get ordTitle => 'Commandes';

  @override
  String get ordStatusNew => 'Nouvelle';

  @override
  String get ordStatusPreparing => 'En préparation';

  @override
  String get ordStatusReady => 'Prête';

  @override
  String get ordStatusDone => 'Terminée';

  @override
  String get ordEmpty => 'Aucune commande ici';

  @override
  String get ordLoadFailed => 'Impossible de charger les commandes';

  @override
  String get ordActionFailed =>
      'Impossible de mettre à jour la commande. Veuillez réessayer.';

  @override
  String get ordReject => 'Refuser';

  @override
  String get ordAccept => 'Accepter la commande';

  @override
  String get ordMarkReady => 'Marquer comme prête pour le retrait';

  @override
  String ordFirstItemAndMore(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title + $count autres',
      one: '$title + 1 autre',
    );
    return '$_temp0';
  }

  @override
  String ordItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles',
      one: '1 article',
    );
    return '$_temp0';
  }

  @override
  String get ordNoItems => 'Aucun article';

  @override
  String ordNumber(String number) {
    return 'Commande n° $number';
  }

  @override
  String ordPlacedAgo(String ago) {
    return 'Passée $ago';
  }

  @override
  String ordItemsHeader(int count) {
    return 'Articles · $count';
  }

  @override
  String ordQtyTimesPrice(int qty, String price) {
    return 'Qté $qty × $price';
  }

  @override
  String get ordSummary => 'Résumé';

  @override
  String get ordSubtotal => 'Sous-total';

  @override
  String get ordDelivery => 'Livraison';

  @override
  String get ordFree => 'Gratuit';

  @override
  String get ordDiscount => 'Remise';

  @override
  String get ordTotal => 'Total';

  @override
  String get ordFulfilment => 'Traitement';

  @override
  String get ordRiderAfterAccept =>
      'Un livreur sera assigné après votre acceptation';

  @override
  String get ordRiderPending => 'En attente de l\'affectation d\'un livreur';

  @override
  String ordRiderAssigned(String name) {
    return 'Livreur : $name';
  }

  @override
  String get ordPaymentCash => 'Paiement à la livraison';

  @override
  String get ordPaymentCard => 'Carte';

  @override
  String get ordPaymentWallet => 'Portefeuille';

  @override
  String get ordPaymentPrepaid => 'Prépayé';

  @override
  String get ordCustomerFallback => 'Client';

  @override
  String get ordTimeJustNow => 'À l\'instant';

  @override
  String ordTimeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count min',
    );
    return '$_temp0';
  }

  @override
  String ordTimeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count h',
    );
    return '$_temp0';
  }

  @override
  String ordTimeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count j',
    );
    return '$_temp0';
  }

  @override
  String get dashGreetingMorning => 'Bonjour';

  @override
  String get dashGreetingAfternoon => 'Bon après-midi';

  @override
  String get dashGreetingEvening => 'Bonsoir';

  @override
  String get dashStoreFallback => 'Boutique';

  @override
  String get dashOrdersToday => 'Commandes aujourd\'hui';

  @override
  String get dashActiveListings => 'Fiches actives';

  @override
  String get dashPending => 'En attente';

  @override
  String get dashInsightsBadge => 'APERÇU BOUTIQUE';

  @override
  String get dashInsightPendingTitle => 'Commandes en attente';

  @override
  String dashInsightPendingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vous avez $count nouvelles commandes à accepter.',
      one: 'Vous avez 1 nouvelle commande à accepter.',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightLowStockTitle => 'Alerte stock faible';

  @override
  String dashInsightLowStockBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count fiches sont à 5 unités ou moins — réapprovisionnez bientôt.',
      one: '1 fiche est à 5 unités ou moins — réapprovisionnez bientôt.',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightGoodDayTitle => 'Bonne journée jusqu\'ici';

  @override
  String dashInsightGoodDayBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vous avez reçu $count commandes aujourd\'hui. Gardez vos fiches à jour.',
      one: 'Vous avez reçu 1 commande aujourd\'hui. Gardez vos fiches à jour.',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightReadyTitle => 'Prêt pour des commandes';

  @override
  String get dashInsightReadyBody =>
      'Aucune commande en attente. Vérifiez votre stock et utilisez Photo vers fiche pour développer votre catalogue.';

  @override
  String get dashReviewOrders => 'Examiner les commandes';

  @override
  String get dashRestock => 'Réapprovisionner';

  @override
  String dashLowStockCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits en stock faible',
      one: '1 produit en stock faible',
    );
    return '$_temp0';
  }

  @override
  String dashLowStockItem(String name, int count) {
    return '$name · $count restants';
  }

  @override
  String get dashRecentOrders => 'Commandes récentes';

  @override
  String get dashNoOrdersTitle => 'Aucune commande pour l\'instant';

  @override
  String get dashNoOrdersBody =>
      'Lorsqu\'un acheteur passera une commande, elle apparaîtra ici.';

  @override
  String get dashAddProducts => 'Ajouter des produits';

  @override
  String get dashLoadFailed => 'Impossible de charger votre tableau de bord';

  @override
  String get notifTitle => 'Notifications';

  @override
  String get notifMarkAllRead => 'Tout marquer comme lu';

  @override
  String get notifEmptyTitle => 'Aucune notification pour l\'instant';

  @override
  String get notifEmptyBody =>
      'Les nouvelles commandes et mises à jour importantes apparaîtront ici.';

  @override
  String get notifFallbackTitle => 'Notification';

  @override
  String get notifNewOrderTitle => 'Nouvelle commande reçue';

  @override
  String notifNewOrderBody(String number, String amount) {
    return 'Commande n° $number · $amount';
  }

  @override
  String get notifChannelName => 'Notifications de commandes';

  @override
  String get notifChannelDescription =>
      'Notifications pour les nouvelles commandes du vendeur';

  @override
  String get onbPhoneHeroBody =>
      'Publiez une fiche avec une photo, touchez des acheteurs près de chez vous et soyez payé rapidement.';

  @override
  String get onbOtpHeroTitle => 'Saisissez le code';

  @override
  String onbOtpHeroBody(String phone) {
    return 'Nous avons envoyé un code à 6 chiffres au $phone.';
  }

  @override
  String get onbPhoneFormTitle => 'Saisissez votre numéro de téléphone';

  @override
  String get onbPhoneFormSubtitle =>
      'Nous vous enverrons un code à 6 chiffres par SMS pour vérification.';

  @override
  String get onbPleaseWait => 'Veuillez patienter…';

  @override
  String get onbOrContinueWith => 'ou continuer avec';

  @override
  String get onbOtpFormTitle => 'Code de vérification';

  @override
  String get onbOtpFormSubtitle =>
      'Saisissez le code à 6 chiffres que nous vous avons envoyé.';

  @override
  String get onbVerifying => 'Vérification…';

  @override
  String get onbVerifyAndContinue => 'Vérifier et continuer';

  @override
  String get onbLegalJoiner => ' et ';

  @override
  String get onbSellerTerms => 'Conditions vendeur';

  @override
  String get onbPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get onbAgreeJoiner => ' et ';

  @override
  String get onbSearchCountry => 'Rechercher un pays';

  @override
  String onbInvalidPhoneForCountry(String country) {
    return 'Saisissez un numéro de téléphone valide pour $country.';
  }

  @override
  String get onbEnterOtp => 'Saisissez le code à 6 chiffres.';

  @override
  String get onbCreateTitle => 'Créez votre compte';

  @override
  String get onbCreateSubtitle =>
      'Quelques informations vous concernant — vous configurerez ensuite votre boutique.';

  @override
  String get onbFullName => 'Nom complet';

  @override
  String get onbEmail => 'E-mail';

  @override
  String get onbPhone => 'Téléphone';

  @override
  String get onbVerifiedPhone => 'Téléphone vérifié';

  @override
  String get onbVerified => 'Vérifié';

  @override
  String get onbCreateAccountContinue => 'Créer le compte et continuer';

  @override
  String get onbErrFullName => 'Saisissez votre nom complet.';

  @override
  String get onbErrAgreeTerms =>
      'Veuillez accepter les conditions vendeur et la politique de confidentialité.';

  @override
  String onbStepOf(int step, int total) {
    return 'ÉTAPE $step SUR $total';
  }

  @override
  String get onbStepDetails => 'Détails';

  @override
  String get onbStepDocuments => 'Documents';

  @override
  String get onbStepReview => 'Vérification';

  @override
  String get onbBizTitle => 'Parlez-nous de votre boutique';

  @override
  String get onbBizSubtitle =>
      'C\'est ce que les acheteurs verront sur votre vitrine.';

  @override
  String get onbStoreName => 'Nom de la boutique';

  @override
  String get onbCategory => 'Catégorie';

  @override
  String get onbBusinessType => 'Type d\'entreprise';

  @override
  String get onbTypeIndividual => 'Particulier';

  @override
  String get onbTypeRegistered => 'Entreprise enregistrée';

  @override
  String get onbPickupAddress => 'Adresse de retrait';

  @override
  String get onbAddressHint => 'Rue, ville';

  @override
  String get onbShortBio => 'Courte description';

  @override
  String get onbBioHint => 'Décrivez votre boutique';

  @override
  String get onbContinueToDocuments => 'Continuer vers les documents';

  @override
  String get onbErrStoreName => 'Saisissez le nom de votre boutique.';

  @override
  String get onbErrCategory => 'Sélectionnez une catégorie.';

  @override
  String get onbErrAddressMissing =>
      'Recherchez et sélectionnez une adresse de retrait.';

  @override
  String get onbErrAddressPick =>
      'Choisissez une adresse parmi les suggestions.';

  @override
  String get onbDocsTitle => 'Vérifiez votre identité';

  @override
  String get onbDocGovId => 'Pièce d\'identité officielle';

  @override
  String get onbDocGovIdDone => 'Pièce d\'identité · téléversée';

  @override
  String get onbBadgeUploaded => 'Téléversé';

  @override
  String get onbUpload => 'Téléverser';

  @override
  String get onbDocSelfie => 'Vérification selfie';

  @override
  String get onbDocSelfieDone => 'Selfie · téléversé';

  @override
  String get onbDocSelfieHint => 'Prenez un selfie avec votre appareil photo';

  @override
  String get onbStart => 'Commencer';

  @override
  String get onbDocRegistration => 'Immatriculation de l\'entreprise';

  @override
  String get onbDocRegistrationDone => 'Licence commerciale · téléversée';

  @override
  String get onbDocRegistrationHint => 'Photo de votre licence · requise';

  @override
  String get onbDocBank => 'Compte bancaire';

  @override
  String get onbDocBankHint => 'Pour les paiements · requis';

  @override
  String get onbAdd => 'Ajouter';

  @override
  String get onbAccountHolder => 'Titulaire du compte';

  @override
  String get onbBankName => 'Nom de la banque';

  @override
  String get onbSaveBank => 'Enregistrer le compte bancaire';

  @override
  String get onbDocsEncrypted =>
      'Vos documents sont chiffrés et utilisés uniquement pour la vérification — jamais affichés sur votre vitrine.';

  @override
  String get onbSubmitting => 'Envoi en cours…';

  @override
  String get onbSubmitForReview => 'Soumettre pour examen';

  @override
  String get onbErrBankFields =>
      'Saisissez le titulaire du compte, le nom de la banque et le numéro de compte.';

  @override
  String get onbErrDocsIncomplete =>
      'Téléversez une pièce d\'identité, prenez un selfie, téléversez l\'immatriculation de l\'entreprise et ajoutez un compte bancaire pour continuer.';

  @override
  String get onbReviewTitle => 'Nous vérifions votre compte';

  @override
  String get onbReviewBody =>
      'Vos documents sont entre les mains de notre équipe. Nous vous informerons dès que vous serez approuvé.';

  @override
  String get onbReviewEta => 'Généralement sous 1 à 2 jours ouvrés';

  @override
  String get onbProgress => 'PROGRESSION';

  @override
  String get onbStepDetailsSubmitted => 'Détails soumis';

  @override
  String get onbStepDetailsSubmittedSub => 'Profil de la boutique complet';

  @override
  String get onbStepDocsReceived => 'Documents reçus';

  @override
  String get onbStepDocsReceivedSub =>
      'Pièce d\'identité et coordonnées bancaires téléversées';

  @override
  String get onbStepUnderReview => 'En cours d\'examen';

  @override
  String get onbStepUnderReviewSub => 'Notre équipe vérifie vos documents';

  @override
  String get onbStepActivated => 'Compte activé';

  @override
  String get onbStepActivatedSub =>
      'Passez en ligne et commencez à recevoir des commandes';

  @override
  String get onbStepNow => 'En cours';

  @override
  String get onbStepReady => 'Prêt';

  @override
  String get onbStepReviewPassed => 'Vérification réussie';

  @override
  String get onbStepReviewPassedSub => 'Vos documents sont vérifiés';

  @override
  String get onbApprovedTitle => 'Vous êtes approuvé !';

  @override
  String get onbApprovedBody =>
      'Votre boutique est prête à être mise en ligne. On vous y emmène.';

  @override
  String get onbChecking => 'Vérification…';

  @override
  String get onbRefreshStatus => 'Actualiser le statut';

  @override
  String get authInvalidPhone => 'Saisissez un numéro de téléphone valide.';

  @override
  String get authInvalidCode => 'Ce code est incorrect. Réessayez.';

  @override
  String get authCodeExpired => 'Ce code a expiré. Demandez-en un nouveau.';

  @override
  String get authTooManyRequests => 'Trop de tentatives. Réessayez plus tard.';

  @override
  String get authSignInCancelled => 'La connexion a été annulée.';

  @override
  String get authAccountExistsDifferentCredential =>
      'Ce compte existe déjà avec une méthode de connexion différente.';

  @override
  String get authVerificationUnavailable =>
      'La vérification par téléphone n\'est pas disponible pour le moment. Veuillez réessayer plus tard.';

  @override
  String get authSignInUnavailable =>
      'La connexion n\'est pas disponible pour le moment. Veuillez réessayer plus tard.';

  @override
  String get authFailed => 'L\'authentification a échoué.';

  @override
  String get authSessionInvalid =>
      'Nous n\'avons pas pu vérifier votre connexion. Veuillez réessayer.';

  @override
  String get authPhoneUsedByCustomer =>
      'Ce numéro de téléphone est utilisé pour un compte client. Utilisez un autre numéro pour vous inscrire en tant que vendeur.';

  @override
  String get authPhoneUsedByDelivery =>
      'Ce numéro de téléphone est utilisé pour un compte livreur. Utilisez un autre numéro pour vous inscrire en tant que vendeur.';

  @override
  String get authPhoneDifferentAccountType =>
      'Ce numéro de téléphone est déjà enregistré avec un autre type de compte.';

  @override
  String get authPhoneVerificationFailed =>
      'La vérification du téléphone a échoué.';

  @override
  String get authGoogleCancelled => 'La connexion Google a été annulée.';

  @override
  String get snapFieldStock => 'Stock';

  @override
  String get snapStockHint => 'Combien en avez-vous ?';

  @override
  String get snapChooseCategory => 'Choisissez une catégorie';

  @override
  String get snapErrorStock => 'Indiquez votre quantité en stock.';

  @override
  String get snapNoCategories =>
      'Impossible de charger les catégories. Vérifiez votre connexion et réessayez.';

  @override
  String get earnLoadFailedTitle => 'Impossible de charger vos revenus';

  @override
  String get earnNet30Days => 'Net · 30 derniers jours';

  @override
  String get earnPendingPayouts => 'Paiements en cours';

  @override
  String get earnClearing => 'En cours de traitement';

  @override
  String earnClearingHint(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
    );
    return 'Les revenus deviennent disponibles pour retrait $_temp0 après la livraison.';
  }

  @override
  String earnPayoutSchedule(String cycle) {
    return 'Calendrier de paiement : $cycle';
  }

  @override
  String get earnCycleManual => 'sur demande';

  @override
  String get earnCycleWeekly => 'hebdomadaire';

  @override
  String get earnCycleBiweekly => 'toutes les 2 semaines';

  @override
  String get earnCycleMonthly => 'mensuel';

  @override
  String earnBelowMinimumNotice(String minimum) {
    return 'Vous devez disposer d\'au moins $minimum pour effectuer un retrait.';
  }

  @override
  String get earnNothingToWithdraw => 'Rien à retirer pour le moment.';

  @override
  String earnWithdrawAvailable(String available) {
    return 'Disponible pour retrait : $available';
  }

  @override
  String earnWithdrawMinimum(String minimum) {
    return 'Paiement minimum : $minimum';
  }

  @override
  String earnAmountBelowMinimum(String minimum) {
    return 'Le paiement minimum est de $minimum.';
  }

  @override
  String earnAmountAboveAvailable(String available) {
    return 'Vous pouvez retirer jusqu\'à $available.';
  }

  @override
  String earnRequestedOn(String date) {
    return 'Demandé le $date';
  }

  @override
  String earnPaidOn(String date) {
    return 'Payé le $date';
  }

  @override
  String earnRejectionReason(String reason) {
    return 'Motif : $reason';
  }

  @override
  String get earnLoadMoreFailed =>
      'Impossible de charger plus. Appuyez pour réessayer.';

  @override
  String get ledgerTitle => 'Transactions';

  @override
  String get ledgerSubtitle => 'Chaque gain, annulation et paiement';

  @override
  String get ledgerEmptyTitle => 'Aucune transaction pour l\'instant';

  @override
  String get ledgerEmptyBody =>
      'Les revenus des commandes livrées apparaîtront ici.';

  @override
  String get ledgerLoadFailed => 'Impossible de charger vos transactions';

  @override
  String get ledgerTypeSale => 'Revenu de commande';

  @override
  String get ledgerTypeSaleReversal => 'Commande annulée';

  @override
  String get ledgerTypeAdjustment => 'Ajustement';

  @override
  String get ledgerTypePayout => 'Paiement';

  @override
  String get ledgerTypePayoutReversal => 'Paiement retourné';

  @override
  String ledgerOrderRef(String number) {
    return 'Commande n° $number';
  }

  @override
  String ledgerBalanceAfter(String amount) {
    return 'Solde $amount';
  }

  @override
  String get revLoadFailedTitle => 'Impossible de charger les avis';

  @override
  String get revSending => 'Envoi…';

  @override
  String get revNoRatingYet => 'Pas encore de note';

  @override
  String revAgoMinutesV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count min',
      one: 'il y a 1 min',
    );
    return '$_temp0';
  }

  @override
  String revAgoHoursV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count h',
      one: 'il y a 1 h',
    );
    return '$_temp0';
  }

  @override
  String revAgoDaysV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count j',
      one: 'il y a 1 j',
    );
    return '$_temp0';
  }

  @override
  String revAgoWeeksV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count sem.',
      one: 'il y a 1 sem.',
    );
    return '$_temp0';
  }

  @override
  String get prodFilterDrafts => 'Brouillons';

  @override
  String get prodEmptyDraftsTitle => 'Aucun brouillon';

  @override
  String get prodEmptyDraftsBody =>
      'Les produits que vous enregistrez comme brouillons apparaîtront ici.';

  @override
  String get prodDeleteTitle => 'Supprimer ce produit ?';

  @override
  String prodDeleteBody(String title) {
    return '« $title » sera retiré de votre boutique. Cette action est irréversible.';
  }

  @override
  String get prodDeleted => 'Produit supprimé';

  @override
  String get prodDeleteFailed =>
      'Impossible de supprimer le produit. Réessayez.';

  @override
  String get prodDeleteProduct => 'Supprimer le produit';

  @override
  String get prodMoreActions => 'Plus d\'actions';

  @override
  String get prodRemovePhoto => 'Retirer';

  @override
  String get prodUploadingPhoto => 'Téléversement de la photo…';

  @override
  String get prodPhotoPickFailed =>
      'Impossible d\'ouvrir vos photos. Vérifiez l\'accès aux photos dans les Réglages et réessayez.';

  @override
  String get prodPhotoUploadFailed =>
      'Échec du téléversement de la photo. Réessayez.';

  @override
  String get prodWaitForUpload =>
      'Attendez la fin du téléversement de la photo.';

  @override
  String get prodErrorTitleRequired => 'Saisissez un titre.';

  @override
  String get prodErrorPriceInvalid => 'Saisissez un prix valide.';

  @override
  String get prodErrorStockInvalid => 'Saisissez un nombre entier, 0 ou plus.';

  @override
  String get prodErrorAmountInvalid => 'Saisissez un montant valide.';

  @override
  String get prodErrorFixFields => 'Vérifiez les champs surlignés.';

  @override
  String get prodOptionAvailable => 'Disponible';

  @override
  String get prodOptionUnavailable => 'Indisponible';

  @override
  String get prodLoadMoreFailed => 'Impossible de charger plus de produits.';

  @override
  String get snapPickFailed =>
      'Impossible d\'ouvrir l\'appareil photo ou vos photos. Vérifiez les autorisations dans les Réglages.';

  @override
  String get snapPublishing => 'Publication…';

  @override
  String get snapAnalyzeFailed =>
      'Impossible d\'analyser la photo. Réessayez ou choisissez-en une autre.';

  @override
  String get ordStatusCancelled => 'Annulée';

  @override
  String get ordStatusRejected => 'Refusée';

  @override
  String get ordStatusAccepted => 'Acceptée';

  @override
  String get ordStatusPickedUp => 'Récupérée';

  @override
  String get ordStatusOnTheWay => 'En chemin';

  @override
  String get ordStatusDelivered => 'Livrée';

  @override
  String get ordMarkPreparing => 'Commencer la préparation';

  @override
  String get ordMarkReadyShort => 'Prête';

  @override
  String get ordRejectTitle => 'Refuser cette commande ?';

  @override
  String get ordRejectBody =>
      'Le client sera notifié. Choisissez un motif pour qu\'il sache ce qui s\'est passé.';

  @override
  String get ordRejectReasonOutOfStock => 'Articles en rupture de stock';

  @override
  String get ordRejectReasonTooBusy =>
      'La boutique est trop occupée en ce moment';

  @override
  String get ordRejectReasonClosing => 'La boutique ferme bientôt';

  @override
  String get ordRejectReasonItemIssue => 'Problème avec un article ou un prix';

  @override
  String get ordRejectReasonOther => 'Autre motif';

  @override
  String get ordRejectNoteHint =>
      'Ajouter une note pour le client (facultatif)';

  @override
  String get ordRejectConfirm => 'Refuser la commande';

  @override
  String get ordAcceptTitle => 'Combien de temps pour préparer ?';

  @override
  String get ordAcceptBody =>
      'Le client voit cela comme le temps avant que la commande soit prête.';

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
  String get ordPrepStoreDefault => 'Votre délai habituel';

  @override
  String ordAcceptWithTime(String time) {
    return 'Accepter · $time';
  }

  @override
  String get ordCallCustomer => 'Appeler le client';

  @override
  String get ordCallRider => 'Appeler le livreur';

  @override
  String get ordCallFailed => 'Impossible de lancer l\'appel';

  @override
  String ordItemNote(String note) {
    return 'Note : $note';
  }

  @override
  String get ordDeliveryNotes => 'Notes de livraison';

  @override
  String get ordYourEarning => 'Votre revenu';

  @override
  String get ordCommission => 'Commission de la plateforme';

  @override
  String ordReasonLabel(String reason) {
    return 'Motif : $reason';
  }

  @override
  String get ordNotFoundTitle => 'Commande introuvable';

  @override
  String get ordNotFoundBody =>
      'Cette commande a peut-être été supprimée ou appartient à une autre boutique.';

  @override
  String get ordLoadOneFailed => 'Impossible de charger cette commande';

  @override
  String get ordLoadMoreFailed => 'Impossible de charger plus de commandes';

  @override
  String ordBrandDelivery(String brand) {
    return 'Livraison $brand';
  }

  @override
  String get ordRiderStatusAssigned => 'Livreur assigné';

  @override
  String get ordRiderStatusHeadingToPickup => 'En route vers votre boutique';

  @override
  String get ordRiderStatusAtPickup => 'À votre boutique';

  @override
  String get ordRiderStatusHeadingToDropoff => 'En route vers le client';

  @override
  String get ordEmptyNew => 'Aucune nouvelle commande pour le moment';

  @override
  String get ordEmptyCancelled => 'Aucune commande annulée ou refusée';

  @override
  String get dashEarningsToday => 'Revenus du jour';

  @override
  String get dashVerifiedStore => 'Boutique vérifiée';

  @override
  String notifNewOrderBodyNumber(String number) {
    return 'Commande n° $number';
  }

  @override
  String get notifUpdatesChannelName => 'Mises à jour de la boutique';

  @override
  String get notifUpdatesChannelDescription =>
      'Changements de commande, paiements, avis et autres mises à jour de la boutique';

  @override
  String get notifOrderUpdateTitle => 'Mise à jour de commande';

  @override
  String get notifOrderCancelledTitle => 'Commande annulée';

  @override
  String get notifPayoutTitle => 'Mise à jour de paiement';

  @override
  String get notifReviewTitle => 'Nouvel avis';

  @override
  String get common2ServerError =>
      'Notre serveur rencontre un problème. Veuillez réessayer dans un instant.';

  @override
  String get common2Offline =>
      'Impossible de joindre le serveur. Vérifiez votre connexion et réessayez.';

  @override
  String common2CannotOpen(String url) {
    return 'Impossible d\'ouvrir $url';
  }

  @override
  String get common2Change => 'Changer';

  @override
  String get common2Remove => 'Retirer';

  @override
  String get authSessionExpired =>
      'Votre session a expiré. Veuillez vous reconnecter.';

  @override
  String get authAccountBanned =>
      'Ce compte a été suspendu. Contactez le support pour obtenir de l\'aide.';

  @override
  String uiAppTitle(String app) {
    return '$app Vendeur';
  }

  @override
  String uiLanguageAppliedBody(String language) {
    return 'L\'application est maintenant en $language.';
  }

  @override
  String get uiOfflineTitle => 'Impossible de se connecter pour le moment';

  @override
  String onbPhoneHeroTitleBrand(String app) {
    return 'Commencez à vendre sur $app';
  }

  @override
  String onbLegalContinuePrefixBrand(String app) {
    return 'En continuant, vous acceptez, pour $app, les ';
  }

  @override
  String onbAgreePrefixBrand(String app) {
    return 'J\'accepte, pour $app, les ';
  }

  @override
  String onbLegalSuffixBrand(String app) {
    return '.';
  }

  @override
  String onbCreateKickerBrand(String app) {
    return 'Bienvenue sur $app';
  }

  @override
  String onbDocsSubtitleBrand(String app) {
    return 'Nous vérifions chaque vendeur pour assurer la sécurité de $app. Généralement examiné sous 1 à 2 jours ouvrés.';
  }

  @override
  String get onbDocGovIdHintFull =>
      'Carte d\'identité nationale, passeport ou permis de conduire';

  @override
  String get onbOtpResend => 'Renvoyer le code';

  @override
  String onbOtpResendIn(int seconds) {
    return 'Renvoyer le code dans $seconds s';
  }

  @override
  String get onbOtpResent => 'Nous vous avons envoyé un nouveau code.';

  @override
  String get onbRejectedTitle => 'Votre demande nécessite des modifications';

  @override
  String onbRejectedReason(String reason) {
    return 'Motif : $reason';
  }

  @override
  String get onbRejectedBody =>
      'Corrigez les éléments marqués ci-dessous, puis soumettez à nouveau.';

  @override
  String get onbDocRejected => 'Refusé';

  @override
  String onbDocRejectedReason(String reason) {
    return 'Refusé : $reason. Téléversez-en un nouveau.';
  }

  @override
  String get onbDocRejectedNoReason => 'Refusé. Téléversez-en un nouveau.';

  @override
  String get onbReupload => 'Retéléverser';

  @override
  String get onbDocInReview => 'En cours d\'examen';

  @override
  String get onbDocApproved => 'Approuvé';

  @override
  String get onbUploading => 'Téléversement…';

  @override
  String get onbDocsViewTitle => 'Vos documents';

  @override
  String get onbDocsViewSubtitle =>
      'Ce que vous avez soumis pour vérification et où en est chaque élément.';

  @override
  String get onbDocsLockedNote =>
      'Les documents ne peuvent pas être modifiés après approbation. Contactez le support si quelque chose doit être mis à jour.';

  @override
  String get onbDocsPendingNote =>
      'Vos documents sont en cours d\'examen. Si notre équipe a besoin de modifications, vous pourrez les mettre à jour ici.';

  @override
  String get onbEditBusinessDetails =>
      'Modifier les informations de l\'entreprise';

  @override
  String get onbReviewAutoRefresh =>
      'Cette page se met à jour automatiquement, et nous vous informerons dès que vous serez approuvé.';

  @override
  String get onbViewDocuments => 'Voir les documents soumis';

  @override
  String get onbSuspendedTitle => 'Votre boutique est suspendue';

  @override
  String get onbSuspendedBody =>
      'Pendant la suspension, vous ne pouvez pas recevoir de commandes ni gérer votre boutique. Contactez le support pour savoir pourquoi et comment la réactiver.';

  @override
  String get onbEmailSupport => 'Support par e-mail';

  @override
  String get onbCallSupport => 'Appeler le support';

  @override
  String get onbNoSupportContact =>
      'Les coordonnées du support ne sont pas disponibles pour le moment. Veuillez réessayer plus tard.';

  @override
  String get profBankCode => 'Code bancaire (SWIFT / routage)';

  @override
  String get profAccountNumberIban => 'Numéro de compte ou IBAN';

  @override
  String get profAppearance => 'Apparence';

  @override
  String get profAppearanceSubtitle =>
      'Choisissez l\'apparence de l\'application. Le réglage système suit celui de votre appareil.';

  @override
  String get profAppearanceSystem => 'Réglage système';

  @override
  String get profAppearanceLight => 'Clair';

  @override
  String get profAppearanceDark => 'Sombre';

  @override
  String get profLogo => 'Logo et photo de couverture';

  @override
  String get profUploadLogo => 'Téléverser le logo';

  @override
  String get profAddCover => 'Ajouter une photo de couverture (facultatif)';

  @override
  String get profAcceptingOrders => 'Accepter les commandes';

  @override
  String get profAcceptingOrdersOn =>
      'Les acheteurs peuvent commander dans votre boutique.';

  @override
  String get profAcceptingOrdersOff =>
      'En pause — les acheteurs ne peuvent pas passer de nouvelles commandes.';

  @override
  String get profPrepTime => 'Temps de préparation';

  @override
  String get profPrepTimeHint =>
      'Le temps dont vous avez généralement besoin avant qu\'une commande soit prête pour le retrait.';

  @override
  String profMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get prodOptStock => 'Stock';

  @override
  String get prodOptStockHint => 'Laissez vide pour ne pas suivre';

  @override
  String get prodOptStockInvalid =>
      'Saisissez un nombre entier de 0 à 100 000, ou laissez vide';

  @override
  String get prodOptOutOfStock => 'Rupture de stock';

  @override
  String prodOptStockLeft(int count) {
    return '$count restants';
  }

  @override
  String get hoursTitle => 'Horaires d\'ouverture';

  @override
  String get hoursSetSwitch => 'Définir les horaires d\'ouverture';

  @override
  String get hoursSetSwitchOn =>
      'Les acheteurs ne peuvent commander que pendant vos heures d\'ouverture.';

  @override
  String get hoursSetSwitchOff =>
      'Non défini — votre boutique est considérée comme toujours ouverte.';

  @override
  String get hoursOpen => 'Ouvert';

  @override
  String get hoursClosed => 'Fermé';

  @override
  String get hoursClosedAllDay => 'Fermé toute la journée';

  @override
  String get hoursOpen24 => 'Ouvert 24h/24';

  @override
  String get hoursAddRange => 'Ajouter des horaires';

  @override
  String get hoursRemoveRange => 'Supprimer ces horaires';

  @override
  String get hoursCopyToAll => 'Copier pour tous les jours';

  @override
  String hoursCopiedToAll(String day) {
    return 'Les horaires de $day s\'appliquent désormais à tous les jours.';
  }

  @override
  String get hoursOpens => 'Ouvre';

  @override
  String get hoursCloses => 'Ferme';

  @override
  String hoursRangeNextDay(String range) {
    return '$range (jour suivant)';
  }

  @override
  String get hoursNextDayShort => 'Jour suivant';

  @override
  String hoursMaxRanges(int count) {
    return 'Jusqu\'à $count plages horaires par jour.';
  }

  @override
  String get hoursErrOverlap =>
      'Ces horaires chevauchent une autre plage ce jour-là.';

  @override
  String hoursErrTooMany(int count) {
    return 'Un jour peut avoir au maximum $count plages horaires.';
  }

  @override
  String get hoursFixErrors =>
      'Corrigez les horaires surlignés avant d\'enregistrer.';

  @override
  String get hoursSaved => 'Horaires d\'ouverture mis à jour.';

  @override
  String get hoursDiscardTitle => 'Abandonner les modifications ?';

  @override
  String get hoursDiscardBody =>
      'Vos modifications des horaires d\'ouverture n\'ont pas été enregistrées.';

  @override
  String get hoursDiscard => 'Abandonner';

  @override
  String get hoursKeepEditing => 'Continuer la modification';

  @override
  String hoursTimezone(String zone) {
    return 'Les horaires sont à l\'heure de $zone.';
  }

  @override
  String get hoursPauseHint =>
      'La pause arrête les nouvelles commandes même pendant les horaires d\'ouverture.';

  @override
  String get hoursSummaryNotSet => 'Non défini · toujours ouvert';

  @override
  String hoursSummaryToday(String hours) {
    return 'Aujourd\'hui $hours';
  }

  @override
  String get hoursSummaryClosedToday => 'Fermé aujourd\'hui';

  @override
  String hoursSummaryClosedDays(String days) {
    return 'Fermé $days';
  }

  @override
  String get hoursSummaryAlwaysOpen => 'Ouvert 24h/24, tous les jours';

  @override
  String get hoursStatusPaused => 'En pause';

  @override
  String get hoursStatusPausedBody => 'ne prend pas de nouvelles commandes';

  @override
  String hoursUntil(String time) {
    return 'jusqu\'à $time';
  }

  @override
  String hoursOpensAt(String time) {
    return 'ouvre à $time';
  }

  @override
  String get hoursNoSetHours => 'aucun horaire défini';

  @override
  String get hoursManage => 'Gérer';

  @override
  String get ledgerTypeRefundClawback => 'Remboursement au client';

  @override
  String ledgerRefundOf(String amount) {
    return 'Votre part d\'un remboursement de $amount';
  }

  @override
  String get ledgerSubtitleWithRefunds =>
      'Chaque gain, remboursement, annulation et paiement';

  @override
  String get ordMoneyCustomerPaid => 'Payé par le client';

  @override
  String get ordMoneyYourPayout => 'Votre paiement';

  @override
  String get ordMoneyPayment => 'Paiement';

  @override
  String get ordMoneyRefundedFull => 'Remboursé au client';

  @override
  String get ordMoneyRefundedPartly => 'Partiellement remboursé au client';

  @override
  String get ordMoneyStatusPaid => 'Payé';

  @override
  String get ordMoneyStatusRefunded => 'Remboursé';

  @override
  String get ordMoneyStatusFailed => 'Échec du paiement';

  @override
  String get ordMoneyStatusCollect => 'Encaissement à la livraison';

  @override
  String get ordMoneyStatusPending => 'Paiement en attente';

  @override
  String get ordMoneyFundedByYou => 'Financé par vous';

  @override
  String get ordMoneyFundedByPlatform => 'Financé par la plateforme';

  @override
  String get ordMoneyCofunded => 'Cofinancé';

  @override
  String get ordMoneyNotEarned => 'Non gagné';

  @override
  String get ordMoneyNotEarnedRejected =>
      'Vous avez refusé cette commande, donc rien ne vous est crédité.';

  @override
  String get ordMoneyNotEarnedCancelled =>
      'Cette commande a été annulée, donc rien ne vous est crédité.';

  @override
  String get ordMoneyItems => 'Articles';

  @override
  String get ordMoneyShopDiscount => 'Remise financée par vous';

  @override
  String ordMoneyCommissionRate(String rate) {
    return 'Commission ($rate %)';
  }

  @override
  String get ordMoneyRefundShare => 'Remboursement prélevé sur vos revenus';

  @override
  String get ordMoneyAfterRefunds => 'Paiement après remboursements';

  @override
  String ordMoneyPlatformNote(String amount) {
    return 'La plateforme a payé $amount de la remise, et les frais de livraison vont à la livraison — rien de tout cela n\'est prélevé sur votre paiement.';
  }

  @override
  String get ordMoneyDeliveryNote =>
      'Les frais de livraison vont à la livraison et ne font pas partie de votre paiement.';

  @override
  String get ordTlTitle => 'Chronologie';

  @override
  String get ordTlPlaced => 'Commande passée';

  @override
  String get ordTlAccepted => 'Acceptée';

  @override
  String get ordTlReady => 'Prête pour le retrait';

  @override
  String get ordTlPickedUp => 'Récupérée par le livreur';

  @override
  String get ordTlDelivered => 'Livrée';

  @override
  String get ordTlCancelled => 'Annulée';

  @override
  String get ordTlRejected => 'Refusée';

  @override
  String ordTlPrepTook(int minutes) {
    return 'Préparée en $minutes min';
  }

  @override
  String get ordPrepCustom => 'Autre';

  @override
  String get ordPrepCustomHint => 'Minutes';

  @override
  String get ordPrepCustomSuffix => 'min';

  @override
  String ordPrepCustomInvalid(int max) {
    return 'Entrez une valeur entre 1 et $max minutes';
  }

  @override
  String get alarmChannelName => 'Alarme de nouvelle commande';

  @override
  String get alarmChannelDescription =>
      'Alerte forte et répétée pour les nouvelles commandes';

  @override
  String get alarmNewOrderTitle => 'Nouvelle commande !';

  @override
  String alarmNewOrdersTitle(int count) {
    return '$count nouvelles commandes !';
  }

  @override
  String get alarmBody =>
      'Un client attend. Acceptez ou refusez la commande pour arrêter l\'alarme.';

  @override
  String get alarmOpenOrder => 'Ouvrir la commande';

  @override
  String get alarmSilence => 'Couper le son';

  @override
  String get alarmSettingsTitle => 'Alarme de commande';

  @override
  String get alarmSettingsIntro =>
      'Comment l\'application vous alerte des nouvelles commandes quand elle est ouverte.';

  @override
  String get alarmSettingsEnabled => 'Sonner pour les nouvelles commandes';

  @override
  String get alarmSettingsEnabledBody =>
      'Joue un son fort et répété avec une alerte plein écran jusqu\'à ce que vous acceptiez, refusiez ou ouvriez la commande.';

  @override
  String get alarmSettingsSound => 'Son';

  @override
  String get alarmSoundBell => 'Cloche forte';

  @override
  String get alarmSoundChime => 'Carillon';

  @override
  String get alarmSettingsVolume => 'Volume';

  @override
  String get alarmSettingsTest => 'Tester';

  @override
  String get alarmSettingsVibrate => 'Vibrer';

  @override
  String get alarmSettingsKeepAwake =>
      'Garder l\'écran allumé pendant l\'ouverture';

  @override
  String get alarmSettingsKeepAwakeBody =>
      'L\'écran reste allumé tant que votre boutique accepte des commandes et que l\'application est ouverte.';

  @override
  String get alarmSettingsBackgroundNote =>
      'Quand l\'application est fermée, les nouvelles commandes arrivent sous forme de notifications. Gardez les notifications activées pour cette application afin de n\'en manquer aucune.';

  @override
  String get busyButton => 'Occupé ?';

  @override
  String busyBadge(int minutes) {
    return '+$minutes min';
  }

  @override
  String get busyTitle => 'Trop occupé en ce moment ?';

  @override
  String get busyBody =>
      'Faites une courte pause sur les nouvelles commandes ou donnez-vous plus de temps de préparation. Les deux se terminent d\'eux-mêmes.';

  @override
  String get busySwitchOff =>
      'Votre boutique est en pause dans les paramètres de la boutique. Réactivez les commandes là-bas.';

  @override
  String busyPausedUntil(String time) {
    return 'En pause · reprise à $time';
  }

  @override
  String get busyResumeNow => 'Reprendre maintenant';

  @override
  String get busyPauseHeader =>
      'Mettre en pause les nouvelles commandes pendant';

  @override
  String busyPauseMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get busyPauseTomorrow => 'Jusqu\'à l\'ouverture de demain';

  @override
  String get busyPrepTitle => 'Mode occupé';

  @override
  String get busyPrepBody =>
      'Ajoutez 15 minutes à votre temps de préparation pour l\'heure qui vient.';

  @override
  String busyPrepActive(int minutes, String time) {
    return '+$minutes min de préparation jusqu\'à $time';
  }

  @override
  String get busyPrepStart => '+15 min';

  @override
  String get busyPrepEnd => 'Terminer';

  @override
  String get insTitle => 'Statistiques';

  @override
  String get insEntryBody => 'Ventes, meilleures ventes et heures d\'affluence';

  @override
  String get insRangeToday => 'Aujourd\'hui';

  @override
  String get insRange7d => '7 jours';

  @override
  String get insRange30d => '30 jours';

  @override
  String get insRangeCustom => 'Personnalisé';

  @override
  String get insRangeTooLong => 'Choisissez une période de 92 jours maximum';

  @override
  String get insSales => 'Ventes';

  @override
  String get insOrders => 'Commandes';

  @override
  String get insAvgOrder => 'Commande moyenne';

  @override
  String get insEarnings => 'Vos revenus';

  @override
  String get insSalesByDay => 'Ventes par jour';

  @override
  String get insOrdersByHour => 'Commandes par heure';

  @override
  String insBestDay(String day, String amount) {
    return 'Meilleur jour : $day · $amount';
  }

  @override
  String insOrdersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commandes',
      one: '1 commande',
    );
    return '$_temp0';
  }

  @override
  String get insOperations => 'Opérations';

  @override
  String get insAcceptance => 'Taux d\'acceptation';

  @override
  String get insPrepTime => 'Temps de préparation moyen';

  @override
  String insMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get insCancellation => 'Annulées ou refusées';

  @override
  String get insOrdersPlaced => 'Commandes reçues';

  @override
  String get insBusyTimes => 'Heures d\'affluence';

  @override
  String get insTopItems => 'Meilleures ventes';

  @override
  String insSoldQty(int qty) {
    return '$qty vendus';
  }

  @override
  String get insRatings => 'Évaluations';

  @override
  String insReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avis',
      one: '1 avis',
    );
    return '$_temp0';
  }

  @override
  String get insNoSales => 'Aucune vente sur cette période.';

  @override
  String get insNoReviews => 'Aucun avis sur cette période.';

  @override
  String get insEmptyTitle => 'Rien à afficher pour l\'instant';

  @override
  String get insEmptyBody =>
      'Les chiffres apparaissent ici dès que des commandes arrivent pour cette période.';

  @override
  String get insLoadFailed => 'Impossible de charger les statistiques';

  @override
  String get accountDeleteTitle => 'Supprimer le compte';

  @override
  String accountDeleteIntro(int days) {
    return 'Votre compte est supprimé $days jours après votre confirmation. D\'ici là, vous pouvez vous connecter et annuler.';
  }

  @override
  String get accountDeleteIntroNow =>
      'Votre compte est supprimé peu après votre confirmation.';

  @override
  String get accountDeleteWhatGoes => 'Ce que nous supprimons';

  @override
  String get accountDeleteWhatStays => 'Ce que nous conservons';

  @override
  String get accountDeleteBlockedTitle => 'Terminez d\'abord ceci';

  @override
  String accountDeleteWalletWarning(String amount) {
    return 'Votre portefeuille contient encore $amount. Supprimer votre compte vous en fait perdre le bénéfice, et il ne pourra plus être remboursé par la suite.';
  }

  @override
  String get accountDeleteWalletConsent =>
      'Je comprends que je perds le solde de mon portefeuille';

  @override
  String get accountDeleteReasonLabel =>
      'Pourquoi nous quittez-vous ? (facultatif)';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'Tapez $word pour confirmer';
  }

  @override
  String get accountDeleteConfirmWord => 'SUPPRIMER';

  @override
  String get accountDeleteButton => 'Supprimer mon compte';

  @override
  String get accountDeleteCodeTitle => 'Confirmez que c\'est bien vous';

  @override
  String accountDeleteCodeBody(String phone) {
    return 'Saisissez le code à 6 chiffres que nous avons envoyé au $phone.';
  }

  @override
  String get accountDeleteCodeButton => 'Confirmer et supprimer';

  @override
  String get accountDeletePendingTitle => 'Suppression programmée';

  @override
  String accountDeletePendingBody(String date) {
    return 'Votre compte sera supprimé le $date. Vous pouvez encore changer d\'avis d\'ici là.';
  }

  @override
  String get accountDeleteCancelButton => 'Annuler la suppression';

  @override
  String get accountDeleteCancelled =>
      'Suppression annulée. Votre compte reste actif.';

  @override
  String accountDeleteScheduledToast(String date) {
    return 'Votre compte sera supprimé le $date. Connectez-vous avant cette date pour annuler.';
  }

  @override
  String get accountDeleteReauthNeeded =>
      'Confirmez que c\'est bien vous en vous reconnectant.';

  @override
  String get accountDeletePromptTitle =>
      'Votre compte est programmé pour suppression';

  @override
  String accountDeletePromptBody(String date) {
    return 'Il sera supprimé le $date. Voulez-vous le conserver ?';
  }

  @override
  String get accountDeleteKeepButton => 'Conserver mon compte';

  @override
  String get accountDeleteContinueButton => 'Poursuivre la suppression';

  @override
  String get accountDeleteLoadFailed =>
      'Impossible de charger les détails de votre compte. Vérifiez votre connexion et réessayez.';

  @override
  String get accountDeleteWalletTitle => 'Portefeuille';

  @override
  String get profDeleteAccount => 'Supprimer le compte';

  @override
  String get authPhoneInUseOtherAccount =>
      'Ce numéro de téléphone appartient à un autre compte qui se connecte autrement. Connectez-vous de cette façon, ou utilisez un autre numéro.';

  @override
  String get authEmailInUseOtherAccount =>
      'Cet e-mail appartient à un autre compte qui se connecte autrement. Connectez-vous plutôt avec cette méthode (par exemple votre numéro de téléphone).';

  @override
  String get pushPrimerTitle => 'Ne manquez aucune nouvelle commande';

  @override
  String get pushPrimerBody =>
      'Activez les notifications pour recevoir les nouvelles commandes même quand l\'application est fermée. Les clients attendent que vous les acceptiez.';

  @override
  String get pushPrimerAllow => 'Activer les notifications';

  @override
  String get pushPrimerLater => 'Plus tard';

  @override
  String get bankStatusVerified => 'Vérifié';

  @override
  String get bankStatusPending => 'Vérification en cours';

  @override
  String get bankStatusRejected => 'Rejeté';

  @override
  String get bankFirstNotice =>
      'Ajoutez le compte sur lequel vos paiements doivent être versés. Nous le vérifions avant le premier paiement.';

  @override
  String get bankPendingNotice =>
      'Nous vérifions ce compte. Vous pourrez demander des paiements une fois qu\'il sera vérifié.';

  @override
  String get bankRejectedNotice =>
      'Ce compte n\'a pas pu être vérifié. Vérifiez les détails et enregistrez-les à nouveau.';

  @override
  String get bankReverifyNotice =>
      'Modifier ces détails renvoie le compte en vérification. Les paiements sont suspendus jusqu\'à ce qu\'il soit à nouveau vérifié.';

  @override
  String get bankSavedReverify =>
      'Enregistré. Votre nouveau compte sera vérifié avant le prochain paiement.';

  @override
  String get earnNoBankNotice =>
      'Ajoutez un compte bancaire pour retirer des fonds';

  @override
  String get earnBankPendingNotice =>
      'Votre compte bancaire est en cours de vérification — les retraits s\'ouvrent une fois qu\'il est vérifié';

  @override
  String get earnBankRejectedNotice =>
      'Votre compte bancaire n\'a pas pu être vérifié — mettez-le à jour pour retirer des fonds';

  @override
  String get earnRefunds30Days => 'Remboursements repris · 30 derniers jours';

  @override
  String get helpSection => 'Aide';

  @override
  String get helpSupport => 'Aide et support';

  @override
  String get helpBody =>
      'Des questions sur les commandes, les paiements ou votre boutique ? Contactez-nous.';

  @override
  String get helpTerms => 'Conditions d\'utilisation';

  @override
  String get helpPrivacy => 'Politique de confidentialité';

  @override
  String get quickAvailableLabel => 'Disponible à la commande';

  @override
  String quickBackAt(String time) {
    return 'Épuisé · de retour $time';
  }

  @override
  String get quickSoldOutBadge => 'Épuisé';

  @override
  String get quickLockedBadge => 'Retiré de la vente';

  @override
  String get quickLockedTitle => 'Retiré de la vente par la plateforme';

  @override
  String get quickLockedBody =>
      'La plateforme a retiré ce produit de la vente. Vous pouvez toujours le modifier, mais seul le support peut le remettre en vente.';

  @override
  String quickLockedReason(String reason) {
    return 'Motif : $reason. Contactez le support pour le remettre en vente.';
  }

  @override
  String get quickMarkSoldOut => 'Marquer comme épuisé';

  @override
  String get quickMarkSoldOutBody => 'Jusqu\'à ce que vous le réactiviez';

  @override
  String get quickSoldOutToday => 'Épuisé jusqu\'à demain';

  @override
  String get quickSoldOutTodayBody =>
      'Revient automatiquement à l\'ouverture de demain';

  @override
  String get quickMarkAvailable => 'Marquer comme disponible';

  @override
  String get quickOptionOn => 'Option disponible';

  @override
  String get quickOptionOff => 'Option épuisée';

  @override
  String get quickRestockTitle => 'Remettre en vente ?';

  @override
  String get quickRestockBody =>
      'Vous avez ajouté du stock à un produit marqué en rupture de stock. Passez-le en Actif pour que les clients puissent le commander à nouveau.';

  @override
  String get quickRestockKeep => 'Garder en rupture de stock';

  @override
  String get quickRestockActivate => 'Passer en actif';

  @override
  String get quickSearchHint => 'Rechercher des produits ou un SKU';

  @override
  String get quickSearchEmptyTitle => 'Aucun produit correspondant';

  @override
  String get quickSearchEmptyBody => 'Essayez un autre nom ou SKU.';

  @override
  String get quickStockUntracked => 'Stock non suivi';

  @override
  String get quickTrackStock => 'Suivre le stock';

  @override
  String get quickTrackStockOn =>
      'S\'épuise automatiquement quand le compte atteint zéro.';

  @override
  String get quickTrackStockOff =>
      'Aucun compte n\'est tenu — il reste disponible jusqu\'à ce que vous le marquiez épuisé.';

  @override
  String zoneInside(String zone) {
    return 'Zone de livraison : $zone';
  }

  @override
  String get zoneOutside =>
      'Cette adresse est en dehors de nos zones de livraison, donc les clients ne voient peut-être pas encore votre boutique.';

  @override
  String get engRevMore => 'Plus';

  @override
  String get engRevReport => 'Signaler l\'avis';

  @override
  String get engRevReported => 'Signalé';

  @override
  String get engRevHiddenByTeam =>
      'Masqué par notre équipe — les clients ne le voient pas et il ne compte pas dans votre note.';

  @override
  String get engRevReportTitle => 'Signaler cet avis';

  @override
  String get engRevReportBody =>
      'Notre équipe vérifie chaque signalement. Les avis qui enfreignent les règles sont masqués.';

  @override
  String get engRevReportNoteHint =>
      'Ajouter des détails pour notre équipe (facultatif)';

  @override
  String get engRevReportSend => 'Envoyer le signalement';

  @override
  String get engRevReportedTitle => 'Signalement envoyé';

  @override
  String get engRevReportedBody => 'Merci — notre équipe va l\'examiner.';

  @override
  String get engRevReasonSpam => 'Spam ou publicité';

  @override
  String get engRevReasonOffensive => 'Offensant ou abusif';

  @override
  String get engRevReasonFake => 'Faux ou trompeur';

  @override
  String get engRevReasonIrrelevant =>
      'Ne concerne pas ma boutique ou mes produits';

  @override
  String get engRevReasonPersonalInfo =>
      'Partage des informations personnelles';

  @override
  String get engRevReasonOther => 'Autre chose';

  @override
  String get rxAdd => 'Ajouter';

  @override
  String get rxAddUnavailable =>
      'Ajouter un médicament que vous ne pouvez pas fournir';

  @override
  String get rxAlreadyVerified =>
      'Cette ordonnance est déjà vérifiée. Acceptez la commande depuis Commandes.';

  @override
  String get rxApprove => 'Ordonnance OK';

  @override
  String get rxApprovedBefore => 'Déjà approuvée';

  @override
  String get rxBuildQuote => 'Préparer un devis';

  @override
  String get rxCurrentQuote => 'Devis actuel';

  @override
  String get rxDeskTitle => 'Ordonnances';

  @override
  String get rxEmptyQuoted => 'Les devis que vous envoyez apparaissent ici.';

  @override
  String get rxEmptyRequests => 'Aucune demande de devis pour le moment.';

  @override
  String get rxEmptyVerify =>
      'Aucune commande en attente de vérification d\'ordonnance.';

  @override
  String rxInsteadOf(String name) {
    return 'Au lieu de $name';
  }

  @override
  String get rxLess => 'Un de moins';

  @override
  String get rxLineUnavailable => 'Non disponible';

  @override
  String get rxMarkSubstitute => 'Substitut pour…';

  @override
  String get rxMore => 'Un de plus';

  @override
  String get rxNearbyBadge => 'À proximité';

  @override
  String get rxNewBadge => 'Nouveau';

  @override
  String get rxNewQuote => 'Envoyer un nouveau devis';

  @override
  String get rxNoFiles => 'Aucune page téléversée.';

  @override
  String get rxNoLongerPending =>
      'Cette ordonnance ne nécessite plus d\'action.';

  @override
  String get rxNotSubstitute => 'Pas un substitut';

  @override
  String rxOpenPage(int number) {
    return 'Ouvrir la page $number';
  }

  @override
  String get rxOrderItems => 'Articles de la commande';

  @override
  String get rxOrderPrescriptions => 'Ordonnance';

  @override
  String get rxOrderRejected => 'Commande refusée. Le client est remboursé.';

  @override
  String rxPatientAge(int years) {
    return '$years ans';
  }

  @override
  String get rxPatientCustomer => 'Client';

  @override
  String get rxProductRequires => 'Ordonnance requise';

  @override
  String get rxProductRequiresHelp =>
      'Les clients doivent joindre une ordonnance, et vous la vérifiez avant d\'accepter la commande.';

  @override
  String get rxQuoteAcceptedBadge => 'Commandé';

  @override
  String get rxQuoteDeclinedBadge => 'Refusé';

  @override
  String get rxQuoteExpiredBadge => 'Expiré';

  @override
  String get rxQuoteNotesHint => 'Note pour le client (facultatif)';

  @override
  String get rxQuoteSent => 'Devis envoyé au client.';

  @override
  String get rxQuoteSentBadge => 'Devis envoyé';

  @override
  String get rxReject => 'Refuser';

  @override
  String get rxRejectAlsoPrescription =>
      'L\'ordonnance est également refusée et le client doit la téléverser à nouveau.';

  @override
  String get rxRejectConfirm => 'Refuser';

  @override
  String get rxRejectNote => 'Note pour le client (facultatif)';

  @override
  String get rxRejectNoteRequired => 'Indiquez pourquoi (obligatoire)';

  @override
  String get rxRejectTitle => 'Pourquoi la refusez-vous ?';

  @override
  String get rxRejectedBadge => 'Refusée';

  @override
  String get rxRemoveLine => 'Retirer';

  @override
  String get rxRequestRejected =>
      'Ordonnance refusée. Le client doit la téléverser à nouveau.';

  @override
  String rxRequestTitle(int id) {
    return 'Ordonnance n° $id';
  }

  @override
  String get rxSearchProducts => 'Rechercher dans vos produits';

  @override
  String get rxSendQuote => 'Envoyer le devis';

  @override
  String rxSendQuoteTotal(String total) {
    return 'Envoyer le devis · $total';
  }

  @override
  String get rxSubstituteFor => 'Remplace quel médicament prescrit ?';

  @override
  String get rxSubstituteHint => 'ex. Augmentin 625';

  @override
  String get rxTabQuoted => 'Devis envoyés';

  @override
  String get rxTabRequests => 'Demandes de devis';

  @override
  String get rxTabVerify => 'À vérifier';

  @override
  String get rxUnavailableHint => 'Nom du médicament';

  @override
  String get rxVerified =>
      'Ordonnance vérifiée. Vous pouvez accepter la commande maintenant.';

  @override
  String get rxVerifiedBadge => 'Vérifiée';

  @override
  String get rxVerifyBadge => 'Vérifier l\'ordonnance';

  @override
  String get rxVerifyCta => 'Vérifier l\'ordonnance';

  @override
  String get rxVerifyTitle => 'Vérifier l\'ordonnance';

  @override
  String get ordMoneyTaxYouRemit => 'Taxe collectée (vous la reversez au fisc)';

  @override
  String get ordMoneyTaxPlatformRemits =>
      'Taxe incluse dans le prix (la plateforme la reverse)';

  @override
  String get supportTicketsTitle => 'Mes demandes de support';

  @override
  String get supportNewTicket => 'Nouvelle demande';

  @override
  String get supportTicketsEmptyBody =>
      'Aucune demande de support pour l\'instant. Posez-nous une question sur les commandes, les paiements, vos produits ou votre compte — nous répondons ici.';

  @override
  String get supportLoadFailed =>
      'Nous n\'avons pas pu charger cette page. Vérifiez votre connexion et réessayez.';

  @override
  String get supportRetry => 'Réessayer';

  @override
  String get supportShowMore => 'Afficher plus';

  @override
  String get supportNewTitle => 'Contacter le support';

  @override
  String get supportWhatAbout => 'De quoi s\'agit-il ?';

  @override
  String supportAboutOrder(String number) {
    return 'À propos de la commande $number';
  }

  @override
  String get supportMessageLabel => 'Décrivez le problème';

  @override
  String get supportMessageHint =>
      'Dites-nous ce qui s\'est passé. Les photos aident.';

  @override
  String get supportAddPhoto => 'Ajouter une photo';

  @override
  String get supportRemovePhoto => 'Retirer la photo';

  @override
  String get supportSend => 'Envoyer';

  @override
  String get supportSendRequest => 'Envoyer la demande';

  @override
  String get supportMessageTooShort =>
      'Veuillez écrire un peu plus pour que nous puissions vous aider.';

  @override
  String get supportChooseCategory => 'Choisissez le sujet de votre demande.';

  @override
  String get supportSendFailed =>
      'Nous n\'avons pas pu envoyer cela. Réessayez.';

  @override
  String get supportReplyHint => 'Écrire une réponse…';

  @override
  String get supportClose => 'Fermer';

  @override
  String get supportReopen => 'Rouvrir';

  @override
  String get supportClosedNote =>
      'Cette demande est fermée. Rouvrez-la si vous avez encore besoin d\'aide.';

  @override
  String get supportYou => 'Vous';

  @override
  String get supportAgent => 'Support';

  @override
  String get supportStatusOpen => 'En attente du support';

  @override
  String get supportStatusPending => 'Le support a répondu';

  @override
  String get supportStatusResolved => 'Résolu';

  @override
  String get supportStatusClosed => 'Fermé';

  @override
  String get alarmBackgroundNoteAndroid =>
      'Lorsque l\'application est en arrière-plan, une nouvelle commande sonne comme une alarme pendant jusqu\'à 3 minutes, même sur l\'écran verrouillé (sans les détails de la commande). Gardez les notifications activées et l\'optimisation de la batterie désactivée pour cette application.';

  @override
  String get alarmBackgroundNoteIos =>
      'Lorsque l\'application est en arrière-plan ou le téléphone verrouillé, l\'iPhone joue le son de nouvelle commande une seule fois comme notification urgente ; elle ne peut pas continuer à sonner. Gardez les notifications et les alertes urgentes activées, et gardez l\'application ouverte sur le comptoir pendant que la boutique est ouverte.';

  @override
  String get alarmBatteryPromptTitle => 'Ne manquez pas de nouvelles commandes';

  @override
  String get alarmBatteryPromptBody =>
      'Android peut retarder les alertes de commande pour économiser la batterie lorsque le téléphone est inactif. Autorisez l\'application à fonctionner sans restriction de batterie afin que les nouvelles commandes sonnent immédiatement.';

  @override
  String get alarmBatteryPromptAllow => 'Autoriser';

  @override
  String get alarmBatteryPromptLater => 'Plus tard';

  @override
  String get alarmBgTitle => 'Nouvelle commande';

  @override
  String get alarmBgBody =>
      'Un client attend. Ouvrez l\'application pour accepter ou refuser la commande.';

  @override
  String get alarmOpen => 'Ouvrir';

  @override
  String get alarmReadyTitle => 'Il se peut que l\'alarme ne soit pas entendue';

  @override
  String get alarmReadyNotifications =>
      'Les notifications sont désactivées pour cette application, donc les nouvelles commandes arrivent silencieusement.';

  @override
  String get alarmReadyChannel =>
      'Les notifications « Alarme de nouvelle commande » sont en sourdine ou désactivées.';

  @override
  String get alarmReadyBattery =>
      'L\'optimisation de la batterie peut retarder les alertes de nouvelles commandes lorsque le téléphone est inactif.';

  @override
  String get alarmReadyFullScreen =>
      'Les alertes plein écran sont désactivées, donc l\'alarme ne peut pas allumer l\'écran d\'un téléphone verrouillé.';

  @override
  String get alarmReadyFix => 'Corriger';

  @override
  String get alarmShow => 'Afficher';

  @override
  String alarmMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres nouvelles commandes sont en attente',
      one: '1 autre nouvelle commande est en attente',
    );
    return '$_temp0';
  }

  @override
  String get onbAccountMenu => 'Compte';

  @override
  String get ordCancelOrder => 'Annuler la commande';

  @override
  String get ordCancelTitle => 'Annuler cette commande ?';

  @override
  String get ordCancelBody =>
      'Vous l\'avez déjà acceptée. Le client est remboursé et informé de la raison. Des annulations fréquentes peuvent affecter votre boutique.';

  @override
  String get ordCancelKeep => 'Conserver la commande';

  @override
  String get ordCancelConfirm => 'Annuler la commande';

  @override
  String get ordCancelReasonItemUnavailable =>
      'Un article n\'est pas disponible';

  @override
  String get ordCancelReasonClosing => 'La boutique doit fermer';

  @override
  String get ordGetHelp => 'Obtenir de l\'aide pour cette commande';

  @override
  String get ordRiderStatusAtDropoff => 'À la porte du client';

  @override
  String get ordRiderStatusReturning =>
      'Échec de la livraison · retour des articles';

  @override
  String get ordRiderStatusReturned => 'Articles retournés à la boutique';

  @override
  String get profZoneReviewTitle => 'Changement de zone envoyé pour examen';

  @override
  String get profZoneReviewBody =>
      'Votre boutique reste dans sa zone actuelle jusqu\'à ce que notre équipe approuve le changement.';

  @override
  String profZoneReviewBodyZone(String zone) {
    return 'Demandé : $zone. Votre boutique reste dans sa zone actuelle jusqu\'à ce que notre équipe approuve le changement.';
  }

  @override
  String get profZoneReviewWithdraw => 'Retirer la demande';

  @override
  String get rxClaimTitle => 'Prendre cette demande';

  @override
  String get rxClaimBody =>
      'Les pharmacies à proximité peuvent voir cette demande. Prenez-la pour établir vous-même un devis et voir les coordonnées complètes du patient.';

  @override
  String get rxClaimAction => 'Prendre la demande';

  @override
  String get rxPrivacyNote =>
      'Seules les initiales et une tranche d\'âge sont affichées jusqu\'à ce que votre pharmacie prenne la demande.';

  @override
  String rxPatientAgeBand(String band) {
    return 'Âge $band';
  }

  @override
  String rxHiddenFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers sont en attente.',
      one: '1 fichier est en attente.',
    );
    return '$_temp0';
  }

  @override
  String get rxClaimedNote =>
      'Votre pharmacie a cette demande. Envoyez un devis dans les 30 minutes, sinon elle retourne aux pharmacies à proximité.';

  @override
  String get rxReleaseAction => 'Rendre';

  @override
  String get prodSectionSpecs => 'Caractéristiques';

  @override
  String get prodSpecsHelp =>
      'Affichées sur la page du produit. Laissez vide ce que vous ne savez pas.';

  @override
  String get prodSpecNotSet => 'Non renseigné';

  @override
  String get commonYes => 'Oui';

  @override
  String get commonNo => 'Non';

  @override
  String ordScheduledFor(String slot) {
    return 'Programmé · $slot';
  }

  @override
  String get posTitle => 'Point de vente';

  @override
  String get posEntryBody =>
      'Vendez au comptoir : scannez, encaissez en espèces ou par carte, imprimez les reçus';

  @override
  String get posLock => 'Verrouiller';

  @override
  String get posSetupTitle => 'Configurez votre caisse';

  @override
  String get posSetupBody =>
      'Vous serez le responsable de la caisse. Ajoutez des caissiers plus tard, chacun avec son propre code PIN.';

  @override
  String get posSetupNameHint => 'Votre nom';

  @override
  String get posSetupPinHint => 'Code PIN (4 à 6 chiffres)';

  @override
  String get posSetupPinAgainHint => 'Confirmez le PIN';

  @override
  String get posSetupPinRule =>
      'Saisissez votre nom et un code PIN de 4 à 6 chiffres.';

  @override
  String get posSetupPinMismatch => 'Les deux codes PIN ne correspondent pas.';

  @override
  String get posSetupStart => 'Commencer à vendre';

  @override
  String get posDefaultTillName => 'Comptoir principal';

  @override
  String get posTillNameHint => 'Nom de la caisse';

  @override
  String get posPickTillTitle => 'Quelle caisse est-ce ?';

  @override
  String get posPickTillBody =>
      'Choisissez la caisse qu\'est cet appareil, ou ajoutez-en une nouvelle.';

  @override
  String get posAddTill => 'Ajouter une caisse';

  @override
  String get posAdd => 'Ajouter';

  @override
  String get posShiftOpen => 'Service ouvert';

  @override
  String get posWhoIsSelling => 'Qui est à la caisse ?';

  @override
  String get posManager => 'Responsable';

  @override
  String get posCashier => 'Caissier';

  @override
  String posHelloName(String name) {
    return 'Bonjour $name';
  }

  @override
  String get posEnterPin => 'Saisissez votre PIN';

  @override
  String get posNotYou => 'Ce n\'est pas vous ?';

  @override
  String get posPinDelete => 'Effacer';

  @override
  String get posPinEnter => 'Valider';

  @override
  String get posOpenShiftTitle => 'Ouvrir un service';

  @override
  String posOpenShiftBody(String name, String till) {
    return '$name sur $till. Comptez les espèces du tiroir pour commencer.';
  }

  @override
  String get posOpenShift => 'Ouvrir le service';

  @override
  String get posSales => 'Ventes';

  @override
  String get posShift => 'Service';

  @override
  String get posSettings => 'Réglages de la caisse';

  @override
  String get posSearchHint => 'Rechercher ou scanner un produit';

  @override
  String get posAll => 'Tout';

  @override
  String get posNoProducts =>
      'Aucun produit à vendre pour l\'instant. Ajoutez d\'abord des produits.';

  @override
  String get posNoMatch => 'Aucun résultat';

  @override
  String get posOutOfStock => 'Épuisé';

  @override
  String posCodeNotFound(String code) {
    return 'Rien dans votre boutique n\'a le code $code';
  }

  @override
  String get posScanTitle => 'Scanner un code-barres';

  @override
  String get posScanBody => 'Placez le code dans le cadre';

  @override
  String get posRequired => 'requis';

  @override
  String posAddForPrice(String price) {
    return 'Ajouter · $price';
  }

  @override
  String get posCart => 'Panier';

  @override
  String posViewCart(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles',
      one: '1 article',
    );
    return '$_temp0 · $total';
  }

  @override
  String get posCartEmpty =>
      'Scannez ou touchez des produits pour démarrer une vente';

  @override
  String get posWalkIn => 'Client de passage';

  @override
  String get posAddCustomer => 'Ajouter un client';

  @override
  String get posAddCustomerBody =>
      'Sa vente apparaît dans ses commandes Taste Track';

  @override
  String get posPhoneHint => 'Numéro de téléphone';

  @override
  String get posFindCustomer => 'Trouver le client';

  @override
  String get posCustomerNotFound => 'Aucun client n\'a ce numéro';

  @override
  String get posCustomer => 'Client';

  @override
  String get posMore => 'Plus';

  @override
  String get posParkedSales => 'Ventes en attente';

  @override
  String get posParkSale => 'Mettre cette vente en attente';

  @override
  String get posPark => 'Mettre en attente';

  @override
  String get posParkLabelHint =>
      'Donnez-lui un nom (facultatif), p. ex. veste bleue';

  @override
  String get posParked => 'Vente mise en attente';

  @override
  String get posNoParked => 'Aucune vente en attente';

  @override
  String posParkedItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lignes',
      one: '1 ligne',
    );
    return '$_temp0';
  }

  @override
  String get posResume => 'Reprendre';

  @override
  String get posFinishCurrentFirst =>
      'Terminez ou mettez d\'abord en attente la vente en cours';

  @override
  String get posClearCart => 'Vider le panier';

  @override
  String posPriceChanged(String price) {
    return 'Prix $price';
  }

  @override
  String posPercentOffShort(String percent) {
    return '$percent % de remise';
  }

  @override
  String posAmountOffShort(String amount) {
    return '$amount de remise';
  }

  @override
  String get posPriceNeedsManager =>
      'Un responsable devra approuver le nouveau prix';

  @override
  String get posSubtotal => 'Sous-total';

  @override
  String get posDiscount => 'Remise';

  @override
  String get posDiscountApplied => 'Remise appliquée';

  @override
  String get posSaleDiscount => 'Remise sur la vente';

  @override
  String get posTax => 'Taxe';

  @override
  String get posTaxIncluded => 'Taxe incluse';

  @override
  String get posRounding => 'Arrondi';

  @override
  String get posTotal => 'Total';

  @override
  String get posCharge => 'Encaisser';

  @override
  String get posPercentOff => '% de remise';

  @override
  String get posAmountOff => 'Montant de la remise';

  @override
  String get posNewPrice => 'Nouveau prix';

  @override
  String get posReasonHint => 'Motif (facultatif)';

  @override
  String get posRemove => 'Retirer';

  @override
  String get posApply => 'Appliquer';

  @override
  String get posApprovalTitle => 'Accord du responsable';

  @override
  String get posApprovalBody => 'Un responsable saisit son PIN pour autoriser';

  @override
  String get posTotalDue => 'Total à payer';

  @override
  String posRoundedBy(String amount) {
    return 'Arrondi de $amount pour le paiement en espèces';
  }

  @override
  String get posCash => 'Espèces';

  @override
  String get posCardMachine => 'Terminal de paiement';

  @override
  String get posSplit => 'Partager';

  @override
  String get posOnCard => 'Par carte';

  @override
  String get posSlipReference => 'Numéro du ticket (facultatif)';

  @override
  String get posCashReceived => 'Espèces reçues';

  @override
  String posCashPart(String amount) {
    return 'Part en espèces : $amount';
  }

  @override
  String get posExact => 'Exact';

  @override
  String get posChangeDue => 'Monnaie';

  @override
  String get posStillDue => 'Reste à payer';

  @override
  String get posTakePayment => 'Encaisser';

  @override
  String get posSaleComplete => 'Vente terminée';

  @override
  String get posPrint => 'Imprimer';

  @override
  String get posSendReceipt => 'Envoyer le reçu';

  @override
  String get posNewSale => 'Nouvelle vente';

  @override
  String posReceiptShareText(String store, String url) {
    return 'Votre reçu de $store : $url';
  }

  @override
  String get posLinkCopied => 'Lien du reçu copié';

  @override
  String get posReceiptNumber => 'Reçu';

  @override
  String posReceiptTaxNo(String number) {
    return 'N° de TVA $number';
  }

  @override
  String get posChange => 'Monnaie';

  @override
  String get posRefunded => 'Remboursé';

  @override
  String get posPartlyRefunded => 'Partiellement remboursé';

  @override
  String get posSearchReceipt => 'Numéro de reçu';

  @override
  String get posThisShift => 'Ce service';

  @override
  String get posAllSales => 'Toutes les ventes';

  @override
  String get posNoSales => 'Aucune vente pour l\'instant';

  @override
  String get posLoadMore => 'Charger plus';

  @override
  String get posRefund => 'Remboursement';

  @override
  String get posRefundDone => 'Remboursement effectué';

  @override
  String posReturnableOf(int left, int total) {
    return '$left sur $total peuvent être retournés';
  }

  @override
  String get posCashFromDrawer => 'Espèces du tiroir';

  @override
  String get posBackOnShelf => 'Remis en rayon';

  @override
  String get posBackOnShelfBody =>
      'Remet les articles en stock. Désactivez pour les produits abîmés.';

  @override
  String posRefundAmount(String amount) {
    return 'Rembourser $amount';
  }

  @override
  String get posPickItemsToReturn => 'Choisissez les articles retournés';

  @override
  String get posZReport => 'Rapport Z';

  @override
  String get posShiftSummary => 'Service';

  @override
  String get posOpenedAt => 'Ouvert';

  @override
  String get posClosedAt => 'Fermé';

  @override
  String get posSalesCount => 'Ventes';

  @override
  String get posGrossSales => 'Total des ventes';

  @override
  String get posDiscounts => 'Remises';

  @override
  String posRefundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count remboursements',
      one: '1 remboursement',
    );
    return '$_temp0';
  }

  @override
  String get posByPayment => 'Par moyen de paiement';

  @override
  String get posByCashier => 'Par caissier';

  @override
  String get posDrawer => 'Tiroir-caisse';

  @override
  String get posOpeningFloat => 'Fond de caisse';

  @override
  String get posCashSales => 'Ventes en espèces';

  @override
  String get posPayIn => 'Entrée d\'espèces';

  @override
  String get posPayOut => 'Sortie d\'espèces';

  @override
  String get posCashDrop => 'Retrait d\'espèces';

  @override
  String get posCashRefunds => 'Remboursements en espèces';

  @override
  String get posExpectedCash => 'Attendu dans le tiroir';

  @override
  String get posCountedCash => 'Compté';

  @override
  String get posDifference => 'Écart';

  @override
  String get posCloseShift => 'Fermer le service';

  @override
  String get posCountDrawer => 'Comptez les espèces du tiroir';

  @override
  String get posCountMatches => 'Le comptage correspond';

  @override
  String posCountOffBy(String amount) {
    return 'Écart de $amount';
  }

  @override
  String get posCloseNotesHint => 'Notes (obligatoires en cas d\'écart)';

  @override
  String get posShiftClosed => 'Service fermé';

  @override
  String get posDone => 'Terminé';

  @override
  String get posSave => 'Enregistrer';

  @override
  String get posPrinter => 'Imprimante de reçus';

  @override
  String get posNoPrinter => 'Pas encore d\'imprimante';

  @override
  String get posPrinterBluetooth => 'Bluetooth';

  @override
  String get posPrinterLan => 'Réseau';

  @override
  String get posChoosePrinter => 'Choisir l\'imprimante';

  @override
  String get posTestPrint => 'Impression de test';

  @override
  String get posTestPrintBody => 'Taste Track POS\nImprimante connectée';

  @override
  String get posPrinterHelp =>
      'Associez d\'abord l\'imprimante dans les réglages Bluetooth de votre téléphone. Les appareils Sunmi affichent leur imprimante intégrée sous le nom InnerPrinter.';

  @override
  String get posPrinterIpHint =>
      'Adresse de l\'imprimante, p. ex. 192.168.1.50';

  @override
  String get posNoPairedPrinters =>
      'Aucune imprimante associée. Associez-en une dans les réglages Bluetooth, puis revenez.';

  @override
  String get posPrinterNotSet =>
      'Configurez une imprimante de reçus dans les réglages de la caisse';

  @override
  String get posPrinterUnreachable =>
      'Impossible de joindre l\'imprimante. Vérifiez qu\'elle est allumée et associée.';

  @override
  String get posStaff => 'Caissiers';

  @override
  String posCashierCap(String percent) {
    return 'Caissier · remises jusqu\'à $percent %';
  }

  @override
  String get posResetPin => 'Changer le PIN';

  @override
  String posResetPinFor(String name) {
    return 'Nouveau PIN pour $name';
  }

  @override
  String get posAddCashier => 'Ajouter un caissier';

  @override
  String get posManagerBody =>
      'Peut approuver les remises, remboursements et mouvements d\'espèces, et gérer l\'équipe';

  @override
  String get posDiscountCap => 'Remise maximale qu\'il peut accorder';

  @override
  String get posPermRefund => 'Remboursements';

  @override
  String get posPermPrice => 'Modifier les prix';

  @override
  String get posPermCash => 'Entrées et sorties d\'espèces';

  @override
  String get posPermVariance => 'Fermer un service avec un écart';

  @override
  String get posStaffAdded => 'Caissier ajouté';

  @override
  String get ordPickup => 'Retrait';

  @override
  String get ordHandedOver => 'Remis';

  @override
  String get storePickupTitle => 'Les clients peuvent retirer';

  @override
  String get storePickupBody =>
      'Pas de frais de livraison ni de livreur. Vous remettez la commande au comptoir.';

  @override
  String get storePickupInstructionsHint => 'Où retirer, p. ex. comptoir 2';

  @override
  String get posScanPass => 'Scannez son code Taste Track';

  @override
  String get posPassExpired =>
      'Ce code a expiré. Demandez au client de le présenter à nouveau.';

  @override
  String posCustomerAdded(String name) {
    return '$name ajouté à la vente';
  }

  @override
  String posWalletAvailable(String amount) {
    return 'Portefeuille : jusqu\'à $amount';
  }

  @override
  String get posWallet => 'Portefeuille';

  @override
  String posFromWallet(String amount) {
    return '$amount depuis son portefeuille Taste Track';
  }

  @override
  String get posRefundToWallet => 'Vers le portefeuille';

  @override
  String get insOnline => 'Ventes en ligne';

  @override
  String get insInStore => 'Ventes en magasin';

  @override
  String get posOffline => 'Hors ligne';

  @override
  String get posOfflineBanner =>
      'Hors ligne. Les ventes en espèces et par TPE sont enregistrées ici et synchronisées au retour d\'internet.';

  @override
  String posOfflineWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ventes en attente de synchronisation',
      one: '1 vente en attente de synchronisation',
    );
    return '$_temp0';
  }

  @override
  String get posOfflineSyncNow => 'Synchroniser';

  @override
  String get posOfflinePinUnknown =>
      'Ce caissier n\'a pas déverrouillé cette caisse en ligne depuis un jour. Connectez-vous à internet pour vous identifier.';

  @override
  String get posOfflineWrongPin => 'Code PIN incorrect.';

  @override
  String get posOfflineTooManyTries =>
      'Trop de codes PIN incorrects. Réessayez dans quelques minutes.';

  @override
  String get posOfflineNotInPriceList =>
      'Cet article a été ajouté après la dernière connexion de la caisse. Connectez-vous à internet pour le vendre.';

  @override
  String get posOfflinePackExpired =>
      'Les prix de la caisse datent de plus d\'un jour. Connectez-vous à internet pour continuer à vendre.';

  @override
  String get posOfflineNoWallet =>
      'Le paiement par portefeuille nécessite internet. Encaissez en espèces ou par TPE.';

  @override
  String get posOfflineNeedsManager =>
      'L\'accord d\'un responsable nécessite internet. Retirez la remise ou le changement de prix, ou reconnectez-vous.';

  @override
  String get posOfflineNoShift =>
      'Connectez-vous à internet pour ouvrir ou clôturer un service.';

  @override
  String posOfflineCloseBlocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ventes hors ligne doivent encore être synchronisées avant la clôture du service.',
      one:
          '1 vente hors ligne doit encore être synchronisée avant la clôture du service.',
    );
    return '$_temp0';
  }

  @override
  String get posOfflineReceipt => 'Vente hors ligne';

  @override
  String get posOfflineQueued =>
      'Enregistrée sur cette caisse. Elle se synchronise au retour d\'internet.';

  @override
  String get posOfflineNotSynced => 'Synchronisation impossible';

  @override
  String get posOfflineCheck => 'Vérifier';

  @override
  String get posOfflineAfterSync =>
      'Les remboursements et le lien du reçu seront disponibles une fois cette vente synchronisée.';

  @override
  String posWeighTitle(String name) {
    return 'Peser $name';
  }

  @override
  String get posWeightKg => 'Poids (kg)';

  @override
  String posPerKg(String price) {
    return '$price/kg';
  }

  @override
  String posWeightLine(String weight, String price) {
    return '$weight kg × $price/kg';
  }

  @override
  String get posWeigh => 'Peser';

  @override
  String get posScaleLabels => 'Étiquettes de la balance';

  @override
  String get posScaleLabelsBody =>
      'Les codes-barres imprimés par votre balance commencent par 2, suivi du code balance de l\'article (5 chiffres), puis 5 chiffres pour le poids ou le prix.';

  @override
  String get posScaleOff => 'Pas d\'étiquettes de balance';

  @override
  String get posScaleWeight => 'L\'étiquette contient le poids (grammes)';

  @override
  String get posScalePrice => 'L\'étiquette contient le prix';

  @override
  String get posSoldByWeight => 'Vendu au poids';

  @override
  String get posSoldByWeightBody =>
      'Le prix est au kilo. Il est pesé à votre caisse ; les clients ne peuvent pas le commander dans l\'appli.';

  @override
  String get posScaleCode => 'Code balance';

  @override
  String get posScaleCodeHint =>
      '5 chiffres, comme sur les étiquettes de votre balance';

  @override
  String get prodBarcode => 'Code-barres';

  @override
  String get prodScaleCodeError => 'Utilisez 5 chiffres.';

  @override
  String get posTables => 'Tables';

  @override
  String get posNewTable => 'Nouvelle table';

  @override
  String get posTableNumber => 'Table';

  @override
  String get posTableHint => 'Numéro ou nom de la table';

  @override
  String get posGuests => 'Couverts';

  @override
  String posTableLabel(String table) {
    return 'Table $table';
  }

  @override
  String posTableGuests(String table, int count) {
    return 'Table $table · $count couverts';
  }

  @override
  String get posNoTables =>
      'Aucune table ouverte. Ouvrez-en une quand les clients s\'installent.';

  @override
  String posTabItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles',
      one: '1 article',
    );
    return '$_temp0';
  }

  @override
  String get posSendToKitchen => 'Envoyer en cuisine';

  @override
  String get posSentToKitchen => 'Envoyé en cuisine';

  @override
  String get posNothingNew => 'Rien de nouveau pour la cuisine.';

  @override
  String get posSaveTab => 'Enregistrer la table';

  @override
  String get posTabSaved => 'Table enregistrée';

  @override
  String get posCloseTab => 'Fermer la table';

  @override
  String get posCloseTabBody =>
      'La commande de la table est effacée sans vente.';

  @override
  String get posTabsNeedInternet => 'Les tables nécessitent internet.';

  @override
  String get posKitchenPrinters => 'Imprimantes cuisine';

  @override
  String get posKitchenPrintersBody =>
      'Chaque imprimante reçoit les articles de ses catégories quand une commande part en cuisine. N\'en choisissez aucune pour lui envoyer tout.';

  @override
  String get posAddKitchenPrinter => 'Ajouter une imprimante cuisine';

  @override
  String get posKitchenName => 'Nom, p. ex. Grill ou Bar';

  @override
  String get posAllCategories => 'Toutes les catégories';

  @override
  String get posKitchenTicket => 'CUISINE';

  @override
  String get posKitchenAdded => 'AJOUT';

  @override
  String posKitchenUnreachable(String name) {
    return 'Impossible d\'imprimer sur $name.';
  }

  @override
  String get loadErrorOfflineTitle => 'Vous êtes hors ligne';

  @override
  String get loadErrorOfflineBody =>
      'Vérifiez votre connexion internet et réessayez.';

  @override
  String get loadErrorFailedTitle => 'Un problème est survenu';

  @override
  String get loadErrorFailedBody =>
      'Impossible de charger ce contenu. Réessayez dans un instant.';

  @override
  String get loadErrorInlineTitle => 'Chargement impossible';

  @override
  String get loadErrorInlineOfflineBody => 'Vérifiez votre connexion.';

  @override
  String get loadErrorInlineFailedBody => 'Veuillez réessayer.';

  @override
  String get loadErrorMore => 'Impossible d\'en charger plus';

  @override
  String get loadErrorRetry => 'Réessayer';

  @override
  String get loadErrorTryAgain => 'Réessayer';
}
