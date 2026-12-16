// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Taste Track Satıcı';

  @override
  String get commonCancel => 'İptal';

  @override
  String get commonSave => 'Kaydet';

  @override
  String get commonSaving => 'Kaydediliyor…';

  @override
  String get commonContinue => 'Devam et';

  @override
  String get commonRetry => 'Tekrar dene';

  @override
  String get commonDone => 'Tamam';

  @override
  String get commonEdit => 'Düzenle';

  @override
  String get commonDelete => 'Sil';

  @override
  String get commonClose => 'Kapat';

  @override
  String get commonBack => 'Geri';

  @override
  String get commonNext => 'İleri';

  @override
  String get commonSeeAll => 'Tümünü gör';

  @override
  String get commonSaved => 'Kaydedildi';

  @override
  String get commonError => 'Bir şeyler ters gitti';

  @override
  String get commonLoading => 'Yükleniyor…';

  @override
  String get commonOptional => 'İsteğe bağlı';

  @override
  String get commonToday => 'Bugün';

  @override
  String get commonYesterday => 'Dün';

  @override
  String get languageTitle => 'Dil';

  @override
  String get languageSubtitle =>
      'Uygulama için dil seçin. Mağazanızın ürün adları yazdığınız gibi kalır.';

  @override
  String get languageApplied => 'Dil güncellendi';

  @override
  String get prodTitle => 'Ürünler';

  @override
  String get prodSnapToList => 'Fotoğraftan İlan';

  @override
  String get prodAddProduct => 'Ürün ekle';

  @override
  String get prodEditProduct => 'Ürünü düzenle';

  @override
  String get prodCoverImage => 'Cover image';

  @override
  String get prodOtherImageSubTitle => 'Add up to 5 images.';

  @override
  String get prodFilterAll => 'Tümü';

  @override
  String get prodFilterActive => 'Aktif';

  @override
  String get prodFilterOut => 'Tükendi';

  @override
  String get prodFilterPaused => 'Duraklatıldı';

  @override
  String get prodEmptyActiveTitle => 'Aktif ürün yok';

  @override
  String get prodEmptyActiveBody => 'Satışa başlamak için bir ilan yayınlayın.';

  @override
  String get prodEmptyOutTitle => 'Stokta biten ürün yok';

  @override
  String get prodEmptyOutBody => 'Tükenen ürünler burada görünecek.';

  @override
  String get prodEmptyPausedTitle => 'Duraklatılmış ürün yok';

  @override
  String get prodEmptyPausedBody =>
      'Duraklatılan ilanlar bu sekmede görünecek.';

  @override
  String get prodEmptyAllTitle => 'Henüz ürün yok';

  @override
  String get prodEmptyAllBody =>
      'Manuel olarak ürün ekleyin veya bir fotoğraftan oluşturmak için Fotoğraftan İlan\'ı kullanın.';

  @override
  String get prodLoadFailedTitle => 'Ürünler yüklenemedi';

  @override
  String get prodOutOfStock => 'Stokta yok';

  @override
  String prodStockLeft(int count) {
    return '$count kaldı';
  }

  @override
  String prodInStock(int count) {
    return '$count stokta';
  }

  @override
  String get prodAiBadge => 'YZ';

  @override
  String get prodStatusActive => 'Aktif';

  @override
  String get prodStatusPaused => 'Duraklatıldı';

  @override
  String get prodStatusOutOfStock => 'Stokta yok';

  @override
  String get prodStatusDraft => 'Taslak';

  @override
  String get prodAddPhoto => 'Ürün fotoğrafı ekle';

  @override
  String get prodChangePhoto => 'Değiştir';

  @override
  String get prodSectionBasics => 'Temel bilgiler';

  @override
  String get prodFieldTitle => 'Başlık';

  @override
  String get prodFieldTitleHint => 'Ürün adı';

  @override
  String get prodFieldDescription => 'Açıklama';

  @override
  String get prodFieldDescriptionHint => 'Alıcıların bilmesi gerekenler';

  @override
  String get prodSectionPricing => 'Fiyatlandırma';

  @override
  String get prodFieldSalePrice => 'Satış fiyatı';

  @override
  String get prodFieldOriginalPrice => 'Orijinal fiyat';

  @override
  String get prodPricingHelp =>
      'İndirim göstermek için orijinal fiyatı satış fiyatından yüksek ayarlayın.';

  @override
  String get prodSectionInventory => 'Envanter';

  @override
  String get prodFieldStock => 'Stok';

  @override
  String get prodFieldSku => 'SKU';

  @override
  String get prodFieldTags => 'Etiketler';

  @override
  String get prodFieldTagsHint => 'Virgülle ayırın, örn. organik, çok satan';

  @override
  String get prodSectionListing => 'İlan';

  @override
  String get prodFieldStatus => 'Durum';

  @override
  String get prodFieldCategory => 'Kategori';

  @override
  String get prodSelectCategoryHint => 'Bir kategori seçin';

  @override
  String get prodSelectCategoryTitle => 'Kategori seç';

  @override
  String get prodNoCategories => 'Kullanılabilir kategori yok';

  @override
  String get prodSectionOptions => 'Varyasyonlar ve ek seçenekler';

  @override
  String get prodOptionsHelp =>
      'Tek bir seçim için varyasyonları kullanın (Beden, Renk). Alıcıların birlikte seçebileceği ekstralar için ek seçenekleri kullanın.';

  @override
  String get prodAddVariation => 'Varyasyon ekle';

  @override
  String get prodAddAddons => 'Ek seçenek ekle';

  @override
  String get prodGroupVariation => 'Varyasyon';

  @override
  String get prodGroupAddons => 'Ek seçenekler';

  @override
  String get prodGroupNameHintAddons => 'Grup adı, örn. Soslar';

  @override
  String get prodGroupNameHintVariation => 'Grup adı, örn. Beden';

  @override
  String get prodDefaultVariationName => 'Beden';

  @override
  String get prodSingleChoice => 'Tek seçim';

  @override
  String get prodMultiChoice => 'Çoklu seçim';

  @override
  String get prodRequiredForCheckout => 'Ödeme için zorunlu';

  @override
  String get prodOptionNameHint => 'Seçenek adı';

  @override
  String get prodOptionValueHint => 'Değer, örn. Büyük';

  @override
  String get prodOptionPriceHint => 'Fiyat +/-';

  @override
  String get prodAddOption => 'Seçenek ekle';

  @override
  String get prodSaveProduct => 'Ürünü kaydet';

  @override
  String get prodErrorOriginalPriceInvalid =>
      'Geçerli bir orijinal fiyat girin veya boş bırakın.';

  @override
  String get prodErrorOriginalPriceLow =>
      'Orijinal fiyat satış fiyatından yüksek olmalıdır.';

  @override
  String get prodErrorSelectCategory => 'Bir kategori seçin.';

  @override
  String get prodSnackCreated => 'Ürün eklendi';

  @override
  String get prodSnackUpdated => 'Ürün güncellendi';

  @override
  String get snapTitle => 'Fotoğraftan İlan';

  @override
  String get snapAiBadge => 'YZ';

  @override
  String get snapDiscard => 'Vazgeç';

  @override
  String get snapPublish => 'İlanı yayınla';

  @override
  String get snapCamera => 'Kamera';

  @override
  String get snapGallery => 'Galeri';

  @override
  String get snapAnalyzing => 'Fotoğrafınız analiz ediliyor…';

  @override
  String get snapAiUnavailable =>
      'Snap to List henüz kullanılamıyor. Ürün bilgilerini kendin ekle.';

  @override
  String get snapAnalyzingSub => 'Başlık, açıklama ve fiyat yazılıyor';

  @override
  String get snapDraftReady =>
      'Taslak oluşturuldu — yayınlamadan önce gözden geçirin ve düzenleyin.';

  @override
  String get snapFieldTitle => 'Başlık';

  @override
  String get snapFieldCategory => 'Kategori';

  @override
  String get snapFieldSuggestedPrice => 'Önerilen fiyat';

  @override
  String get snapFieldDescription => 'Açıklama';

  @override
  String snapBenchmark(String price, int percent) {
    return 'Önerilen $price · %$percent güven';
  }

  @override
  String get snapErrorSelectCategory => 'Bir kategori seçin.';

  @override
  String get snapPublished => 'İlan yayınlandı';

  @override
  String get earnTitle => 'Kazançlar';

  @override
  String get earnAvailableBalance => 'Kullanılabilir bakiye';

  @override
  String get earnMinimumPayout => 'Minimum ödeme';

  @override
  String get earnWithdraw => 'Para çek';

  @override
  String get earnPayoutHistory => 'Ödeme geçmişi';

  @override
  String get earnNoPayouts => 'Henüz ödeme yok';

  @override
  String get earnRequestPayout => 'Ödeme talep et';

  @override
  String get earnSubmitting => 'Gönderiliyor…';

  @override
  String get earnConfirmWithdraw => 'Para çekmeyi onayla';

  @override
  String get earnPayoutRequestedTitle => 'Ödeme talep edildi';

  @override
  String get earnPayoutRequestedBody => 'Kısa süre içinde işleme alacağız';

  @override
  String get earnInvalidAmount => 'Geçerli bir tutar girin.';

  @override
  String get earnPayoutFallback => 'Ödeme';

  @override
  String get earnStatusPending => 'İnceleme bekliyor';

  @override
  String get earnStatusApproved => 'Onaylandı';

  @override
  String get earnStatusPaid => 'Ödendi';

  @override
  String get earnStatusRejected => 'Reddedildi';

  @override
  String get earnStatusCancelled => 'İptal edildi';

  @override
  String get revTitle => 'Değerlendirmeler';

  @override
  String revCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count değerlendirme',
      one: '1 değerlendirme',
    );
    return '$_temp0';
  }

  @override
  String get revFilterAll => 'Tümü';

  @override
  String get revFilterFiveStar => '5 ★';

  @override
  String get revFilterWithPhotos => 'Fotoğraflı';

  @override
  String get revEmptyTitle => 'Henüz değerlendirme yok';

  @override
  String get revEmptyBody =>
      'Alıcılar yorum bıraktığında müşteri değerlendirmeleri burada görünecek.';

  @override
  String get revYouReplied => 'Yanıtladınız';

  @override
  String get revReply => 'Yanıtla';

  @override
  String get revReplyTitle => 'Değerlendirmeyi yanıtla';

  @override
  String get revReplyHint => 'Düşünceli bir yanıt yazın…';

  @override
  String get revSendReply => 'Yanıtı gönder';

  @override
  String get revReplySentTitle => 'Yanıt gönderildi';

  @override
  String get revReplySentBody => 'Yanıtınız yayında';

  @override
  String get revReplyEmpty => 'Önce bir yanıt yazın.';

  @override
  String get revCustomerFallback => 'Müşteri';

  @override
  String get revProductFallback => 'Ürün';

  @override
  String get revAgoNow => 'Az önce';

  @override
  String get profStoreFallback => 'Mağaza';

  @override
  String get profSellerFallback => 'Satıcı';

  @override
  String get profStatusActive => 'Aktif satıcı';

  @override
  String get profStatusPending => 'İnceleme bekliyor';

  @override
  String get profStatusDraft => 'Kurulum eksik';

  @override
  String get profStatusSuspended => 'Askıya alındı';

  @override
  String get profRating => 'Puan';

  @override
  String get profOrders => 'Siparişler';

  @override
  String get profResponse => 'Yanıt';

  @override
  String profResponseHours(int hours) {
    return '~$hours sa';
  }

  @override
  String profResponseMinutes(int minutes) {
    return '~$minutes dk';
  }

  @override
  String get profSectionStore => 'Mağaza';

  @override
  String get profSectionAccount => 'Hesap';

  @override
  String get profStoreDetails => 'Mağaza bilgileri';

  @override
  String get profReviews => 'Değerlendirmeler';

  @override
  String get profAddProduct => 'Ürün ekle';

  @override
  String get profPayoutSettings => 'Ödeme ayarları';

  @override
  String get profDocuments => 'Belgeler';

  @override
  String get profSignOut => 'Çıkış yap';

  @override
  String get profStoreName => 'Mağaza adı';

  @override
  String get profBusinessType => 'İşletme türü';

  @override
  String get profDescription => 'Açıklama';

  @override
  String get profStoreNameRequired => 'Mağaza adı gereklidir.';

  @override
  String get profStoreUpdated => 'Mağaza bilgileri güncellendi';

  @override
  String profCurrentAccount(String account) {
    return 'Mevcut hesap $account';
  }

  @override
  String get profAccountHolder => 'Hesap sahibi';

  @override
  String get profBankName => 'Banka adı';

  @override
  String get profBankRequired =>
      'Hesap sahibi, banka adı ve hesap numarasını girin.';

  @override
  String get profSaveBank => 'Banka hesabını kaydet';

  @override
  String get profPayoutUpdated => 'Ödeme hesabı güncellendi';

  @override
  String get navHome => 'Ana sayfa';

  @override
  String get navProducts => 'Ürünler';

  @override
  String get navOrders => 'Siparişler';

  @override
  String get navEarnings => 'Kazançlar';

  @override
  String get navProfile => 'Profil';

  @override
  String get ordTitle => 'Siparişler';

  @override
  String get ordStatusNew => 'Yeni';

  @override
  String get ordStatusPreparing => 'Hazırlanıyor';

  @override
  String get ordStatusReady => 'Hazır';

  @override
  String get ordStatusDone => 'Tamamlandı';

  @override
  String get ordEmpty => 'Burada sipariş yok';

  @override
  String get ordLoadFailed => 'Siparişler yüklenemedi';

  @override
  String get ordActionFailed =>
      'Sipariş güncellenemedi. Lütfen tekrar deneyin.';

  @override
  String get ordReject => 'Reddet';

  @override
  String get ordAccept => 'Siparişi kabul et';

  @override
  String get ordMarkReady => 'Teslim almaya hazır olarak işaretle';

  @override
  String ordFirstItemAndMore(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title + $count tane daha',
      one: '$title + 1 tane daha',
    );
    return '$_temp0';
  }

  @override
  String ordItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ürün',
      one: '1 ürün',
    );
    return '$_temp0';
  }

  @override
  String get ordNoItems => 'Ürün yok';

  @override
  String ordNumber(String number) {
    return 'Sipariş #$number';
  }

  @override
  String ordPlacedAgo(String ago) {
    return '$ago verildi';
  }

  @override
  String ordItemsHeader(int count) {
    return 'Ürünler · $count';
  }

  @override
  String ordQtyTimesPrice(int qty, String price) {
    return 'Adet $qty × $price';
  }

  @override
  String get ordSummary => 'Özet';

  @override
  String get ordSubtotal => 'Ara toplam';

  @override
  String get ordDelivery => 'Teslimat';

  @override
  String get ordFree => 'Ücretsiz';

  @override
  String get ordDiscount => 'İndirim';

  @override
  String get ordTotal => 'Toplam';

  @override
  String get ordFulfilment => 'Sipariş karşılama';

  @override
  String get ordRiderAfterAccept => 'Kabul ettikten sonra kurye atanır';

  @override
  String get ordRiderPending => 'Kurye atanması bekleniyor';

  @override
  String ordRiderAssigned(String name) {
    return 'Kurye: $name';
  }

  @override
  String get ordPaymentCash => 'Kapıda nakit ödeme';

  @override
  String get ordPaymentCard => 'Kart';

  @override
  String get ordPaymentWallet => 'Cüzdan';

  @override
  String get ordPaymentPrepaid => 'Ön ödemeli';

  @override
  String get ordCustomerFallback => 'Müşteri';

  @override
  String get ordTimeJustNow => 'Az önce';

  @override
  String ordTimeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dk önce',
    );
    return '$_temp0';
  }

  @override
  String ordTimeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sa önce',
    );
    return '$_temp0';
  }

  @override
  String ordTimeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün önce',
    );
    return '$_temp0';
  }

  @override
  String get dashGreetingMorning => 'Günaydın';

  @override
  String get dashGreetingAfternoon => 'Tünaydın';

  @override
  String get dashGreetingEvening => 'İyi akşamlar';

  @override
  String get dashStoreFallback => 'Mağaza';

  @override
  String get dashOrdersToday => 'Bugünkü siparişler';

  @override
  String get dashActiveListings => 'Aktif ilanlar';

  @override
  String get dashPending => 'Bekliyor';

  @override
  String get dashInsightsBadge => 'MAĞAZA ÖZETİ';

  @override
  String get dashInsightPendingTitle => 'Bekleyen siparişler';

  @override
  String dashInsightPendingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kabul etmeniz gereken $count yeni siparişiniz var.',
      one: 'Kabul etmeniz gereken 1 yeni siparişiniz var.',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightLowStockTitle => 'Düşük stok uyarısı';

  @override
  String dashInsightLowStockBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ilan 5 birim veya daha azında — yakında stok ekleyin.',
      one: '1 ilan 5 birim veya daha azında — yakında stok ekleyin.',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightGoodDayTitle => 'Şimdiye kadar iyi bir gün';

  @override
  String dashInsightGoodDayBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bugün $count sipariş aldınız. İlanlarınızı güncel tutun.',
      one: 'Bugün 1 sipariş aldınız. İlanlarınızı güncel tutun.',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightReadyTitle => 'Sipariş almaya hazır';

  @override
  String get dashInsightReadyBody =>
      'Bekleyen sipariş yok. Kataloğunuzu büyütmek için stoğu kontrol edin ve Fotoğraftan İlan\'ı kullanın.';

  @override
  String get dashReviewOrders => 'Siparişleri incele';

  @override
  String get dashRestock => 'Stok ekle';

  @override
  String dashLowStockCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ürünün stoku az',
      one: '1 ürünün stoku az',
    );
    return '$_temp0';
  }

  @override
  String dashLowStockItem(String name, int count) {
    return '$name · $count kaldı';
  }

  @override
  String get dashRecentOrders => 'Son siparişler';

  @override
  String get dashNoOrdersTitle => 'Henüz sipariş yok';

  @override
  String get dashNoOrdersBody =>
      'Alıcılar sipariş verdiğinde burada görünecek.';

  @override
  String get dashAddProducts => 'Ürün ekle';

  @override
  String get dashLoadFailed => 'Panonuz yüklenemedi';

  @override
  String get notifTitle => 'Bildirimler';

  @override
  String get notifMarkAllRead => 'Tümünü okundu işaretle';

  @override
  String get notifEmptyTitle => 'Henüz bildirim yok';

  @override
  String get notifEmptyBody =>
      'Yeni siparişler ve önemli güncellemeler burada görünecek.';

  @override
  String get notifFallbackTitle => 'Bildirim';

  @override
  String get notifNewOrderTitle => 'Yeni sipariş alındı';

  @override
  String notifNewOrderBody(String number, String amount) {
    return 'Sipariş #$number · $amount';
  }

  @override
  String get notifChannelName => 'Sipariş Bildirimleri';

  @override
  String get notifChannelDescription =>
      'Yeni satıcı siparişleri için bildirimler';

  @override
  String get onbPhoneHeroBody =>
      'Bir fotoğrafla ilan verin, yakınınızdaki alıcılara ulaşın ve hızlıca ödeme alın.';

  @override
  String get onbOtpHeroTitle => 'Kodu girin';

  @override
  String onbOtpHeroBody(String phone) {
    return '$phone numarasına 6 haneli bir kod gönderdik.';
  }

  @override
  String get onbPhoneFormTitle => 'Telefon numaranızı girin';

  @override
  String get onbPhoneFormSubtitle =>
      'Doğrulamak için size 6 haneli bir kod göndereceğiz.';

  @override
  String get onbPleaseWait => 'Lütfen bekleyin…';

  @override
  String get onbOrContinueWith => 'veya şununla devam edin';

  @override
  String get onbOtpFormTitle => 'Doğrulama kodu';

  @override
  String get onbOtpFormSubtitle => 'Size gönderdiğimiz 6 haneli kodu girin.';

  @override
  String get onbVerifying => 'Doğrulanıyor…';

  @override
  String get onbVerifyAndContinue => 'Doğrula ve devam et';

  @override
  String get onbLegalJoiner => ' ve ';

  @override
  String get onbSellerTerms => 'Satıcı Koşulları';

  @override
  String get onbPrivacyPolicy => 'Gizlilik Politikası';

  @override
  String get onbAgreeJoiner => ' ve ';

  @override
  String get onbSearchCountry => 'Ülke ara';

  @override
  String onbInvalidPhoneForCountry(String country) {
    return '$country için geçerli bir telefon numarası girin.';
  }

  @override
  String get onbEnterOtp => '6 haneli kodu girin.';

  @override
  String get onbCreateTitle => 'Hesabınızı oluşturun';

  @override
  String get onbCreateSubtitle =>
      'Sizinle ilgili birkaç bilgi — ardından mağazanızı kuracaksınız.';

  @override
  String get onbFullName => 'Ad Soyad';

  @override
  String get onbEmail => 'E-posta';

  @override
  String get onbPhone => 'Telefon';

  @override
  String get onbVerifiedPhone => 'Doğrulanmış telefon';

  @override
  String get onbVerified => 'Doğrulandı';

  @override
  String get onbCreateAccountContinue => 'Hesap oluştur ve devam et';

  @override
  String get onbErrFullName => 'Adınızı ve soyadınızı girin.';

  @override
  String get onbErrAgreeTerms =>
      'Lütfen Satıcı Koşulları ve Gizlilik Politikası\'nı kabul edin.';

  @override
  String onbStepOf(int step, int total) {
    return 'ADIM $step / $total';
  }

  @override
  String get onbStepDetails => 'Detaylar';

  @override
  String get onbStepDocuments => 'Belgeler';

  @override
  String get onbStepReview => 'İnceleme';

  @override
  String get onbBizTitle => 'Mağazanız hakkında bilgi verin';

  @override
  String get onbBizSubtitle => 'Alıcılar mağaza vitrininizde bunu görecek.';

  @override
  String get onbStoreName => 'Mağaza adı';

  @override
  String get onbCategory => 'Kategori';

  @override
  String get onbBusinessType => 'İşletme türü';

  @override
  String get onbTypeIndividual => 'Bireysel';

  @override
  String get onbTypeRegistered => 'Kayıtlı işletme';

  @override
  String get onbPickupAddress => 'Teslim alma adresi';

  @override
  String get onbAddressHint => 'Sokak, şehir';

  @override
  String get onbShortBio => 'Kısa tanıtım';

  @override
  String get onbBioHint => 'Mağazanızı tanımlayın';

  @override
  String get onbContinueToDocuments => 'Belgelere devam et';

  @override
  String get onbErrStoreName => 'Mağaza adınızı girin.';

  @override
  String get onbErrCategory => 'Bir kategori seçin.';

  @override
  String get onbErrAddressMissing => 'Bir teslim alma adresi arayın ve seçin.';

  @override
  String get onbErrAddressPick => 'Önerilerden bir adres seçin.';

  @override
  String get onbDocsTitle => 'Kimliğinizi doğrulayın';

  @override
  String get onbDocGovId => 'Resmi kimlik belgesi';

  @override
  String get onbDocGovIdDone => 'Kimlik belgesi · yüklendi';

  @override
  String get onbBadgeUploaded => 'Yüklendi';

  @override
  String get onbUpload => 'Yükle';

  @override
  String get onbDocSelfie => 'Selfie kontrolü';

  @override
  String get onbDocSelfieDone => 'Selfie · yüklendi';

  @override
  String get onbDocSelfieHint => 'Kameranızla bir selfie çekin';

  @override
  String get onbStart => 'Başla';

  @override
  String get onbDocRegistration => 'İşletme kaydı';

  @override
  String get onbDocRegistrationDone => 'İşletme lisansı · yüklendi';

  @override
  String get onbDocRegistrationHint => 'Lisansınızın fotoğrafı · zorunlu';

  @override
  String get onbDocBank => 'Banka hesabı';

  @override
  String get onbDocBankHint => 'Ödemeler için · zorunlu';

  @override
  String get onbAdd => 'Ekle';

  @override
  String get onbAccountHolder => 'Hesap sahibi';

  @override
  String get onbBankName => 'Banka adı';

  @override
  String get onbSaveBank => 'Banka hesabını kaydet';

  @override
  String get onbDocsEncrypted =>
      'Belgeleriniz şifrelenir ve yalnızca doğrulama için kullanılır — mağaza vitrininizde asla gösterilmez.';

  @override
  String get onbSubmitting => 'Gönderiliyor…';

  @override
  String get onbSubmitForReview => 'İncelemeye gönder';

  @override
  String get onbErrBankFields =>
      'Hesap sahibini, banka adını ve hesap numarasını girin.';

  @override
  String get onbErrDocsIncomplete =>
      'Devam etmek için kimlik yükleyin, selfie çekin, işletme kaydını yükleyin ve bir banka hesabı ekleyin.';

  @override
  String get onbReviewTitle => 'Hesabınızı doğruluyoruz';

  @override
  String get onbReviewBody =>
      'Belgeleriniz ekibimizde. Onaylandığınız anda size bildireceğiz.';

  @override
  String get onbReviewEta => 'Genellikle 1-2 iş günü içinde';

  @override
  String get onbProgress => 'İLERLEME';

  @override
  String get onbStepDetailsSubmitted => 'Bilgiler gönderildi';

  @override
  String get onbStepDetailsSubmittedSub => 'Mağaza profili tamamlandı';

  @override
  String get onbStepDocsReceived => 'Belgeler alındı';

  @override
  String get onbStepDocsReceivedSub => 'Kimlik ve banka bilgileri yüklendi';

  @override
  String get onbStepUnderReview => 'İnceleniyor';

  @override
  String get onbStepUnderReviewSub => 'Ekibimiz belgelerinizi doğruluyor';

  @override
  String get onbStepActivated => 'Hesap etkinleştirildi';

  @override
  String get onbStepActivatedSub => 'Canlıya geçin ve sipariş almaya başlayın';

  @override
  String get onbStepNow => 'Şimdi';

  @override
  String get onbStepReady => 'Hazır';

  @override
  String get onbStepReviewPassed => 'İnceleme tamamlandı';

  @override
  String get onbStepReviewPassedSub => 'Belgelerin doğrulandı';

  @override
  String get onbApprovedTitle => 'Onaylandın!';

  @override
  String get onbApprovedBody => 'Mağazan yayına hazır. Seni oraya götürüyoruz.';

  @override
  String get onbChecking => 'Kontrol ediliyor…';

  @override
  String get onbRefreshStatus => 'Durumu yenile';

  @override
  String get authInvalidPhone => 'Geçerli bir telefon numarası girin.';

  @override
  String get authInvalidCode => 'Bu kod yanlış. Tekrar deneyin.';

  @override
  String get authCodeExpired => 'Bu kodun süresi doldu. Yeni bir kod isteyin.';

  @override
  String get authTooManyRequests =>
      'Çok fazla deneme. Daha sonra tekrar deneyin.';

  @override
  String get authSignInCancelled => 'Oturum açma iptal edildi.';

  @override
  String get authAccountExistsDifferentCredential =>
      'Bu hesap zaten farklı bir oturum açma yöntemiyle mevcut.';

  @override
  String get authVerificationUnavailable =>
      'Telefon doğrulama şu anda kullanılamıyor. Lütfen daha sonra tekrar deneyin.';

  @override
  String get authSignInUnavailable =>
      'Oturum açma şu anda kullanılamıyor. Lütfen daha sonra tekrar deneyin.';

  @override
  String get authFailed => 'Kimlik doğrulama başarısız oldu.';

  @override
  String get authSessionInvalid =>
      'Oturum açmanızı doğrulayamadık. Lütfen tekrar deneyin.';

  @override
  String get authPhoneUsedByCustomer =>
      'Bu telefon numarası bir müşteri hesabı için kullanılıyor. Satıcı olarak kaydolmak için farklı bir numara kullanın.';

  @override
  String get authPhoneUsedByDelivery =>
      'Bu telefon numarası bir kurye hesabı için kullanılıyor. Satıcı olarak kaydolmak için farklı bir numara kullanın.';

  @override
  String get authPhoneDifferentAccountType =>
      'Bu telefon numarası zaten farklı bir hesap türüyle kayıtlı.';

  @override
  String get authPhoneVerificationFailed =>
      'Telefon doğrulaması başarısız oldu.';

  @override
  String get authGoogleCancelled => 'Google ile oturum açma iptal edildi.';

  @override
  String get snapFieldStock => 'Stok';

  @override
  String get snapStockHint => 'Kaç adet var?';

  @override
  String get snapChooseCategory => 'Bir kategori seçin';

  @override
  String get snapErrorStock => 'Stokta kaç adet olduğunu girin.';

  @override
  String get snapNoCategories =>
      'Kategoriler yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get earnLoadFailedTitle => 'Kazançlarınız yüklenemedi';

  @override
  String get earnNet30Days => 'Net · son 30 gün';

  @override
  String get earnPendingPayouts => 'Devam eden ödemeler';

  @override
  String get earnClearing => 'Hesaplanıyor';

  @override
  String earnClearingHint(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün',
      one: '1 gün',
    );
    return 'Kazançlar, teslimattan $_temp0 sonra çekilebilir hale gelir.';
  }

  @override
  String earnPayoutSchedule(String cycle) {
    return 'Ödeme takvimi: $cycle';
  }

  @override
  String get earnCycleManual => 'talep üzerine';

  @override
  String get earnCycleWeekly => 'haftalık';

  @override
  String get earnCycleBiweekly => 'her 2 haftada bir';

  @override
  String get earnCycleMonthly => 'aylık';

  @override
  String earnBelowMinimumNotice(String minimum) {
    return 'Para çekmek için en az $minimum kullanılabilir bakiyeniz olmalı.';
  }

  @override
  String get earnNothingToWithdraw => 'Henüz çekilecek bir bakiye yok.';

  @override
  String earnWithdrawAvailable(String available) {
    return 'Çekilebilir tutar: $available';
  }

  @override
  String earnWithdrawMinimum(String minimum) {
    return 'Minimum ödeme: $minimum';
  }

  @override
  String earnAmountBelowMinimum(String minimum) {
    return 'Minimum ödeme $minimum.';
  }

  @override
  String earnAmountAboveAvailable(String available) {
    return '$available tutarına kadar çekebilirsiniz.';
  }

  @override
  String earnRequestedOn(String date) {
    return '$date tarihinde talep edildi';
  }

  @override
  String earnPaidOn(String date) {
    return '$date tarihinde ödendi';
  }

  @override
  String earnRejectionReason(String reason) {
    return 'Neden: $reason';
  }

  @override
  String get earnLoadMoreFailed =>
      'Daha fazlası yüklenemedi. Tekrar denemek için dokunun.';

  @override
  String get ledgerTitle => 'İşlemler';

  @override
  String get ledgerSubtitle => 'Her kazanç, iade ve ödeme';

  @override
  String get ledgerEmptyTitle => 'Henüz işlem yok';

  @override
  String get ledgerEmptyBody =>
      'Teslim edilen siparişlerden gelen kazançlar burada görünecek.';

  @override
  String get ledgerLoadFailed => 'İşlemleriniz yüklenemedi';

  @override
  String get ledgerTypeSale => 'Sipariş kazancı';

  @override
  String get ledgerTypeSaleReversal => 'Sipariş iptal edildi';

  @override
  String get ledgerTypeAdjustment => 'Düzeltme';

  @override
  String get ledgerTypePayout => 'Ödeme';

  @override
  String get ledgerTypePayoutReversal => 'Ödeme iade edildi';

  @override
  String ledgerOrderRef(String number) {
    return 'Sipariş #$number';
  }

  @override
  String ledgerBalanceAfter(String amount) {
    return 'Bakiye $amount';
  }

  @override
  String get revLoadFailedTitle => 'Değerlendirmeler yüklenemedi';

  @override
  String get revSending => 'Gönderiliyor…';

  @override
  String get revNoRatingYet => 'Henüz puan yok';

  @override
  String revAgoMinutesV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dk önce',
      one: '1 dk önce',
    );
    return '$_temp0';
  }

  @override
  String revAgoHoursV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sa önce',
      one: '1 sa önce',
    );
    return '$_temp0';
  }

  @override
  String revAgoDaysV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün önce',
      one: '1 gün önce',
    );
    return '$_temp0';
  }

  @override
  String revAgoWeeksV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hafta önce',
      one: '1 hafta önce',
    );
    return '$_temp0';
  }

  @override
  String get prodFilterDrafts => 'Taslaklar';

  @override
  String get prodEmptyDraftsTitle => 'Taslak yok';

  @override
  String get prodEmptyDraftsBody =>
      'Taslak olarak kaydettiğiniz ürünler burada görünecek.';

  @override
  String get prodDeleteTitle => 'Bu ürün silinsin mi?';

  @override
  String prodDeleteBody(String title) {
    return '“$title” mağazanızdan kaldırılacak. Bu işlem geri alınamaz.';
  }

  @override
  String get prodDeleted => 'Ürün silindi';

  @override
  String get prodDeleteFailed => 'Ürün silinemedi. Tekrar deneyin.';

  @override
  String get prodDeleteProduct => 'Ürünü sil';

  @override
  String get prodMoreActions => 'Diğer işlemler';

  @override
  String get prodRemovePhoto => 'Kaldır';

  @override
  String get prodUploadingPhoto => 'Fotoğraf yükleniyor…';

  @override
  String get prodPhotoPickFailed =>
      'Fotoğraflarınız açılamadı. Ayarlar\'da fotoğraf erişimini kontrol edip tekrar deneyin.';

  @override
  String get prodPhotoUploadFailed => 'Fotoğraf yüklenemedi. Tekrar deneyin.';

  @override
  String get prodWaitForUpload =>
      'Fotoğrafın yüklenmesinin bitmesini bekleyin.';

  @override
  String get prodErrorTitleRequired => 'Bir başlık girin.';

  @override
  String get prodErrorPriceInvalid => 'Geçerli bir fiyat girin.';

  @override
  String get prodErrorStockInvalid => '0 veya daha büyük bir tam sayı girin.';

  @override
  String get prodErrorAmountInvalid => 'Geçerli bir tutar girin.';

  @override
  String get prodErrorFixFields => 'Vurgulanan alanları kontrol edin.';

  @override
  String get prodOptionAvailable => 'Mevcut';

  @override
  String get prodOptionUnavailable => 'Mevcut değil';

  @override
  String get prodLoadMoreFailed => 'Daha fazla ürün yüklenemedi.';

  @override
  String get snapPickFailed =>
      'Kamera veya fotoğraflarınız açılamadı. Ayarlar\'daki izinleri kontrol edin.';

  @override
  String get snapPublishing => 'Yayınlanıyor…';

  @override
  String get snapAnalyzeFailed =>
      'Fotoğraf analiz edilemedi. Tekrar deneyin veya başka bir tane seçin.';

  @override
  String get ordStatusCancelled => 'İptal edildi';

  @override
  String get ordStatusRejected => 'Reddedildi';

  @override
  String get ordStatusAccepted => 'Kabul edildi';

  @override
  String get ordStatusPickedUp => 'Teslim alındı';

  @override
  String get ordStatusOnTheWay => 'Yolda';

  @override
  String get ordStatusDelivered => 'Teslim edildi';

  @override
  String get ordMarkPreparing => 'Hazırlamaya başla';

  @override
  String get ordMarkReadyShort => 'Hazır';

  @override
  String get ordRejectTitle => 'Bu sipariş reddedilsin mi?';

  @override
  String get ordRejectBody =>
      'Müşteriye bilgi verilecek. Ne olduğunu bilmesi için bir neden seçin.';

  @override
  String get ordRejectReasonOutOfStock => 'Ürünler stokta yok';

  @override
  String get ordRejectReasonTooBusy => 'Mağaza şu anda çok yoğun';

  @override
  String get ordRejectReasonClosing => 'Mağaza yakında kapanıyor';

  @override
  String get ordRejectReasonItemIssue => 'Bir ürün veya fiyatla ilgili sorun';

  @override
  String get ordRejectReasonOther => 'Diğer neden';

  @override
  String get ordRejectNoteHint => 'Müşteri için not ekleyin (isteğe bağlı)';

  @override
  String get ordRejectConfirm => 'Siparişi reddet';

  @override
  String get ordAcceptTitle => 'Hazırlamak ne kadar sürer?';

  @override
  String get ordAcceptBody =>
      'Müşteri bunu siparişin hazır olmasına kalan süre olarak görür.';

  @override
  String ordPrepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dk',
      one: '1 dk',
    );
    return '$_temp0';
  }

  @override
  String get ordPrepStoreDefault => 'Olağan süreniz';

  @override
  String ordAcceptWithTime(String time) {
    return 'Kabul et · $time';
  }

  @override
  String get ordCallCustomer => 'Müşteriyi ara';

  @override
  String get ordCallRider => 'Kuryeyi ara';

  @override
  String get ordCallFailed => 'Arama başlatılamadı';

  @override
  String ordItemNote(String note) {
    return 'Not: $note';
  }

  @override
  String get ordDeliveryNotes => 'Teslimat notları';

  @override
  String get ordYourEarning => 'Kazancınız';

  @override
  String get ordCommission => 'Platform komisyonu';

  @override
  String ordReasonLabel(String reason) {
    return 'Neden: $reason';
  }

  @override
  String get ordNotFoundTitle => 'Sipariş bulunamadı';

  @override
  String get ordNotFoundBody =>
      'Bu sipariş kaldırılmış veya başka bir mağazaya ait olabilir.';

  @override
  String get ordLoadOneFailed => 'Bu sipariş yüklenemedi';

  @override
  String get ordLoadMoreFailed => 'Daha fazla sipariş yüklenemedi';

  @override
  String ordBrandDelivery(String brand) {
    return '$brand teslimatı';
  }

  @override
  String get ordRiderStatusAssigned => 'Kurye atandı';

  @override
  String get ordRiderStatusHeadingToPickup => 'Mağazanıza doğru geliyor';

  @override
  String get ordRiderStatusAtPickup => 'Mağazanızda';

  @override
  String get ordRiderStatusHeadingToDropoff => 'Müşteriye doğru gidiyor';

  @override
  String get ordEmptyNew => 'Şu anda yeni sipariş yok';

  @override
  String get ordEmptyCancelled => 'İptal edilen veya reddedilen sipariş yok';

  @override
  String get dashEarningsToday => 'Bugünkü kazanç';

  @override
  String get dashVerifiedStore => 'Doğrulanmış mağaza';

  @override
  String notifNewOrderBodyNumber(String number) {
    return 'Sipariş #$number';
  }

  @override
  String get notifUpdatesChannelName => 'Mağaza güncellemeleri';

  @override
  String get notifUpdatesChannelDescription =>
      'Sipariş değişiklikleri, ödemeler, değerlendirmeler ve diğer mağaza güncellemeleri';

  @override
  String get notifOrderUpdateTitle => 'Sipariş güncellemesi';

  @override
  String get notifOrderCancelledTitle => 'Sipariş iptal edildi';

  @override
  String get notifPayoutTitle => 'Ödeme güncellemesi';

  @override
  String get notifReviewTitle => 'Yeni değerlendirme';

  @override
  String get common2ServerError =>
      'Sunucumuzda bir sorun var. Lütfen biraz sonra tekrar deneyin.';

  @override
  String get common2Offline =>
      'Sunucuya ulaşılamadı. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String common2CannotOpen(String url) {
    return '$url açılamadı';
  }

  @override
  String get common2Change => 'Değiştir';

  @override
  String get common2Remove => 'Kaldır';

  @override
  String get authSessionExpired =>
      'Oturumunuz sona erdi. Lütfen tekrar giriş yapın.';

  @override
  String get authAccountBanned =>
      'Bu hesap askıya alındı. Yardım için destek ekibiyle iletişime geçin.';

  @override
  String uiAppTitle(String app) {
    return '$app Satıcı';
  }

  @override
  String uiLanguageAppliedBody(String language) {
    return 'Uygulama artık $language dilinde.';
  }

  @override
  String get uiOfflineTitle => 'Şu anda bağlanılamıyor';

  @override
  String onbPhoneHeroTitleBrand(String app) {
    return '$app üzerinde satışa başlayın';
  }

  @override
  String onbLegalContinuePrefixBrand(String app) {
    return 'Devam ederek $app ';
  }

  @override
  String onbAgreePrefixBrand(String app) {
    return '$app ';
  }

  @override
  String onbLegalSuffixBrand(String app) {
    return '\'nı kabul ediyorum.';
  }

  @override
  String onbCreateKickerBrand(String app) {
    return '$app\'a hoş geldiniz';
  }

  @override
  String onbDocsSubtitleBrand(String app) {
    return '$app\'ı güvende tutmak için her satıcıyı doğrularız. Genellikle 1-2 iş günü içinde incelenir.';
  }

  @override
  String get onbDocGovIdHintFull => 'Kimlik kartı, pasaport veya ehliyet';

  @override
  String get onbOtpResend => 'Kodu yeniden gönder';

  @override
  String onbOtpResendIn(int seconds) {
    return '$seconds saniye içinde kodu yeniden gönder';
  }

  @override
  String get onbOtpResent => 'Size yeni bir kod gönderdik.';

  @override
  String get onbRejectedTitle => 'Başvurunuzda değişiklik gerekiyor';

  @override
  String onbRejectedReason(String reason) {
    return 'Neden: $reason';
  }

  @override
  String get onbRejectedBody =>
      'Aşağıda işaretlenen öğeleri düzeltin, ardından tekrar gönderin.';

  @override
  String get onbDocRejected => 'Reddedildi';

  @override
  String onbDocRejectedReason(String reason) {
    return 'Reddedildi: $reason. Yeni bir tane yükleyin.';
  }

  @override
  String get onbDocRejectedNoReason => 'Reddedildi. Yeni bir tane yükleyin.';

  @override
  String get onbReupload => 'Yeniden yükle';

  @override
  String get onbDocInReview => 'İnceleniyor';

  @override
  String get onbDocApproved => 'Onaylandı';

  @override
  String get onbUploading => 'Yükleniyor…';

  @override
  String get onbDocsViewTitle => 'Belgeleriniz';

  @override
  String get onbDocsViewSubtitle =>
      'Doğrulama için neler gönderdiğiniz ve her öğenin durumu.';

  @override
  String get onbDocsLockedNote =>
      'Belgeler onaylandıktan sonra değiştirilemez. Bir şeyin güncellenmesi gerekiyorsa destek ile iletişime geçin.';

  @override
  String get onbDocsPendingNote =>
      'Belgeleriniz inceleniyor. Ekibimizin değişiklik istemesi durumunda bunları burada güncelleyebileceksiniz.';

  @override
  String get onbEditBusinessDetails => 'İşletme bilgilerini düzenle';

  @override
  String get onbReviewAutoRefresh =>
      'Bu sayfa kendiliğinden güncellenir ve onaylandığınız anda size bildiririz.';

  @override
  String get onbViewDocuments => 'Gönderilen belgeleri görüntüle';

  @override
  String get onbSuspendedTitle => 'Mağazanız askıya alındı';

  @override
  String get onbSuspendedBody =>
      'Askıda olduğu sürece sipariş alamaz veya mağazanızı yönetemezsiniz. Nedenini ve nasıl yeniden etkinleştirileceğini öğrenmek için destekle iletişime geçin.';

  @override
  String get onbEmailSupport => 'E-posta desteği';

  @override
  String get onbCallSupport => 'Desteği ara';

  @override
  String get onbNoSupportContact =>
      'Destek iletişim bilgileri şu anda mevcut değil. Lütfen daha sonra tekrar deneyin.';

  @override
  String get profBankCode => 'Banka kodu (SWIFT / şube kodu)';

  @override
  String get profAccountNumberIban => 'Hesap numarası veya IBAN';

  @override
  String get profAppearance => 'Görünüm';

  @override
  String get profAppearanceSubtitle =>
      'Uygulamanın görünümünü seçin. Sistem varsayılanı cihaz ayarınızı izler.';

  @override
  String get profAppearanceSystem => 'Sistem varsayılanı';

  @override
  String get profAppearanceLight => 'Açık';

  @override
  String get profAppearanceDark => 'Koyu';

  @override
  String get profLogo => 'Logo ve kapak fotoğrafı';

  @override
  String get profUploadLogo => 'Logo yükle';

  @override
  String get profAddCover => 'Kapak fotoğrafı ekle (isteğe bağlı)';

  @override
  String get profAcceptingOrders => 'Sipariş kabul ediliyor';

  @override
  String get profAcceptingOrdersOn =>
      'Alıcılar mağazanızdan sipariş verebilir.';

  @override
  String get profAcceptingOrdersOff =>
      'Duraklatıldı — alıcılar yeni sipariş veremez.';

  @override
  String get profPrepTime => 'Hazırlık süresi';

  @override
  String get profPrepTimeHint =>
      'Bir siparişin teslim almaya hazır olmasından önce genellikle ihtiyacınız olan süre.';

  @override
  String profMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String get prodOptStock => 'Stok';

  @override
  String get prodOptStockHint => 'Takip etmemek için boş bırakın';

  @override
  String get prodOptStockInvalid =>
      '0 ile 100000 arasında bir tam sayı girin veya boş bırakın';

  @override
  String get prodOptOutOfStock => 'Stokta yok';

  @override
  String prodOptStockLeft(int count) {
    return '$count kaldı';
  }

  @override
  String get hoursTitle => 'Çalışma saatleri';

  @override
  String get hoursSetSwitch => 'Çalışma saatlerini ayarla';

  @override
  String get hoursSetSwitchOn =>
      'Alıcılar yalnızca siz açıkken sipariş verebilir.';

  @override
  String get hoursSetSwitchOff =>
      'Ayarlanmadı — mağazanız her zaman açık sayılır.';

  @override
  String get hoursOpen => 'Açık';

  @override
  String get hoursClosed => 'Kapalı';

  @override
  String get hoursClosedAllDay => 'Tüm gün kapalı';

  @override
  String get hoursOpen24 => '7/24 açık';

  @override
  String get hoursAddRange => 'Saat ekle';

  @override
  String get hoursRemoveRange => 'Bu saatleri kaldır';

  @override
  String get hoursCopyToAll => 'Tüm günlere kopyala';

  @override
  String hoursCopiedToAll(String day) {
    return '$day günündeki saatler artık her güne uygulanıyor.';
  }

  @override
  String get hoursOpens => 'Açılış';

  @override
  String get hoursCloses => 'Kapanış';

  @override
  String hoursRangeNextDay(String range) {
    return '$range (ertesi gün)';
  }

  @override
  String get hoursNextDayShort => 'Ertesi gün';

  @override
  String hoursMaxRanges(int count) {
    return 'Günde en fazla $count zaman aralığı.';
  }

  @override
  String get hoursErrOverlap =>
      'Bu saatler bu gündeki başka bir aralıkla çakışıyor.';

  @override
  String hoursErrTooMany(int count) {
    return 'Bir günde en fazla $count zaman aralığı olabilir.';
  }

  @override
  String get hoursFixErrors => 'Kaydetmeden önce vurgulanan saatleri düzeltin.';

  @override
  String get hoursSaved => 'Çalışma saatleri güncellendi.';

  @override
  String get hoursDiscardTitle => 'Değişiklikler silinsin mi?';

  @override
  String get hoursDiscardBody =>
      'Çalışma saatlerindeki değişiklikleriniz kaydedilmedi.';

  @override
  String get hoursDiscard => 'Vazgeç';

  @override
  String get hoursKeepEditing => 'Düzenlemeye devam et';

  @override
  String hoursTimezone(String zone) {
    return 'Saatler $zone saatine göredir.';
  }

  @override
  String get hoursPauseHint =>
      'Duraklatma, çalışma saatleri içinde bile yeni siparişleri durdurur.';

  @override
  String get hoursSummaryNotSet => 'Ayarlanmadı · her zaman açık';

  @override
  String hoursSummaryToday(String hours) {
    return 'Bugün $hours';
  }

  @override
  String get hoursSummaryClosedToday => 'Bugün kapalı';

  @override
  String hoursSummaryClosedDays(String days) {
    return 'Kapalı $days';
  }

  @override
  String get hoursSummaryAlwaysOpen => '7/24 her gün açık';

  @override
  String get hoursStatusPaused => 'Duraklatıldı';

  @override
  String get hoursStatusPausedBody => 'yeni sipariş alınmıyor';

  @override
  String hoursUntil(String time) {
    return '$time saatine kadar';
  }

  @override
  String hoursOpensAt(String time) {
    return '$time saatinde açılır';
  }

  @override
  String get hoursNoSetHours => 'saat ayarlanmadı';

  @override
  String get hoursManage => 'Yönet';

  @override
  String get ledgerTypeRefundClawback => 'Müşteriye iade';

  @override
  String ledgerRefundOf(String amount) {
    return '$amount tutarındaki iadeden payınız';
  }

  @override
  String get ledgerSubtitleWithRefunds =>
      'Her kazanç, iade, ters kayıt ve ödeme';

  @override
  String get ordMoneyCustomerPaid => 'Müşterinin ödediği';

  @override
  String get ordMoneyYourPayout => 'Ödemeniz';

  @override
  String get ordMoneyPayment => 'Ödeme';

  @override
  String get ordMoneyRefundedFull => 'Müşteriye tamamen iade edildi';

  @override
  String get ordMoneyRefundedPartly => 'Müşteriye kısmen iade edildi';

  @override
  String get ordMoneyStatusPaid => 'Ödendi';

  @override
  String get ordMoneyStatusRefunded => 'İade edildi';

  @override
  String get ordMoneyStatusFailed => 'Ödeme başarısız';

  @override
  String get ordMoneyStatusCollect => 'Teslimatta tahsil edilecek';

  @override
  String get ordMoneyStatusPending => 'Ödeme bekleniyor';

  @override
  String get ordMoneyFundedByYou => 'Sizin tarafınızdan karşılandı';

  @override
  String get ordMoneyFundedByPlatform => 'Platform tarafından karşılandı';

  @override
  String get ordMoneyCofunded => 'Ortak karşılandı';

  @override
  String get ordMoneyNotEarned => 'Kazanılmadı';

  @override
  String get ordMoneyNotEarnedRejected =>
      'Bu siparişi reddettiniz, bu yüzden hesabınıza hiçbir tutar yansıtılmadı.';

  @override
  String get ordMoneyNotEarnedCancelled =>
      'Bu sipariş iptal edildi, bu yüzden hesabınıza hiçbir tutar yansıtılmadı.';

  @override
  String get ordMoneyItems => 'Ürünler';

  @override
  String get ordMoneyShopDiscount => 'Sizin tarafınızdan karşılanan indirim';

  @override
  String ordMoneyCommissionRate(String rate) {
    return 'Komisyon (%$rate)';
  }

  @override
  String get ordMoneyRefundShare => 'Kazancınızdan düşülen iade';

  @override
  String get ordMoneyAfterRefunds => 'İadelerden sonra ödeme';

  @override
  String ordMoneyPlatformNote(String amount) {
    return 'Platform, indirimin $amount kısmını karşıladı ve teslimat ücreti teslimata gider — ikisi de ödemenizden düşülmez.';
  }

  @override
  String get ordMoneyDeliveryNote =>
      'Teslimat ücreti teslimata gider ve ödemenizin bir parçası değildir.';

  @override
  String get ordTlTitle => 'Zaman çizelgesi';

  @override
  String get ordTlPlaced => 'Sipariş verildi';

  @override
  String get ordTlAccepted => 'Kabul edildi';

  @override
  String get ordTlReady => 'Teslim almaya hazır';

  @override
  String get ordTlPickedUp => 'Kurye tarafından alındı';

  @override
  String get ordTlDelivered => 'Teslim edildi';

  @override
  String get ordTlCancelled => 'İptal edildi';

  @override
  String get ordTlRejected => 'Reddedildi';

  @override
  String ordTlPrepTook(int minutes) {
    return '$minutes dakikada hazırlandı';
  }

  @override
  String get ordPrepCustom => 'Diğer';

  @override
  String get ordPrepCustomHint => 'Dakika';

  @override
  String get ordPrepCustomSuffix => 'dk';

  @override
  String ordPrepCustomInvalid(int max) {
    return '1 ile $max dakika arasında girin';
  }

  @override
  String get alarmChannelName => 'Yeni sipariş alarmı';

  @override
  String get alarmChannelDescription =>
      'Yeni siparişler için yüksek sesli, tekrarlayan uyarı';

  @override
  String get alarmNewOrderTitle => 'Yeni sipariş!';

  @override
  String alarmNewOrdersTitle(int count) {
    return '$count yeni sipariş!';
  }

  @override
  String get alarmBody =>
      'Bir müşteri bekliyor. Alarmı durdurmak için kabul edin veya reddedin.';

  @override
  String get alarmOpenOrder => 'Siparişi aç';

  @override
  String get alarmSilence => 'Sustur';

  @override
  String get alarmSettingsTitle => 'Sipariş alarmı';

  @override
  String get alarmSettingsIntro =>
      'Uygulama açıkken yeni siparişler için sizi nasıl uyaracağı.';

  @override
  String get alarmSettingsEnabled => 'Yeni siparişlerde çal';

  @override
  String get alarmSettingsEnabledBody =>
      'Siparişi kabul edene, reddedene veya açana kadar yüksek sesli, tekrarlayan bir ses ve tam ekran uyarı çalar.';

  @override
  String get alarmSettingsSound => 'Ses';

  @override
  String get alarmSoundBell => 'Yüksek zil';

  @override
  String get alarmSoundChime => 'Çan sesi';

  @override
  String get alarmSettingsVolume => 'Ses düzeyi';

  @override
  String get alarmSettingsTest => 'Test et';

  @override
  String get alarmSettingsVibrate => 'Titreşim';

  @override
  String get alarmSettingsKeepAwake => 'Açıkken ekranı açık tut';

  @override
  String get alarmSettingsKeepAwakeBody =>
      'Mağazanız sipariş alırken ve uygulama açıkken ekran açık kalır.';

  @override
  String get alarmSettingsBackgroundNote =>
      'Uygulama kapalıyken yeni siparişler bildirim olarak gelir. Hiçbirini kaçırmamak için bu uygulamanın bildirimlerine izin verin.';

  @override
  String get busyButton => 'Yoğun musunuz?';

  @override
  String busyBadge(int minutes) {
    return '+$minutes dk';
  }

  @override
  String get busyTitle => 'Şu anda çok mu yoğunsunuz?';

  @override
  String get busyBody =>
      'Yeni siparişlere kısa bir ara verin veya kendinize daha fazla hazırlık süresi tanıyın. İkisi de kendiliğinden sona erer.';

  @override
  String get busySwitchOff =>
      'Mağazanız mağaza ayarlarında duraklatıldı. Siparişleri oradan tekrar açın.';

  @override
  String busyPausedUntil(String time) {
    return 'Duraklatıldı · $time itibarıyla devam';
  }

  @override
  String get busyResumeNow => 'Şimdi devam et';

  @override
  String get busyPauseHeader => 'Yeni siparişleri şu süre duraklat';

  @override
  String busyPauseMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String get busyPauseTomorrow => 'Yarınki açılışa kadar';

  @override
  String get busyPrepTitle => 'Yoğun mod';

  @override
  String get busyPrepBody =>
      'Önümüzdeki bir saat için hazırlık sürenize 15 dakika ekleyin.';

  @override
  String busyPrepActive(int minutes, String time) {
    return '$time saatine kadar +$minutes dk hazırlık süresi';
  }

  @override
  String get busyPrepStart => '+15 dk';

  @override
  String get busyPrepEnd => 'Bitir';

  @override
  String get insTitle => 'İçgörüler';

  @override
  String get insEntryBody => 'Satışlar, en çok satanlar ve yoğun saatler';

  @override
  String get insRangeToday => 'Bugün';

  @override
  String get insRange7d => '7 gün';

  @override
  String get insRange30d => '30 gün';

  @override
  String get insRangeCustom => 'Özel';

  @override
  String get insRangeTooLong => 'En fazla 92 günlük bir aralık seçin';

  @override
  String get insSales => 'Satışlar';

  @override
  String get insOrders => 'Siparişler';

  @override
  String get insAvgOrder => 'Ortalama sipariş';

  @override
  String get insEarnings => 'Kazancınız';

  @override
  String get insSalesByDay => 'Güne göre satışlar';

  @override
  String get insOrdersByHour => 'Saate göre siparişler';

  @override
  String insBestDay(String day, String amount) {
    return 'En iyi gün: $day · $amount';
  }

  @override
  String insOrdersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sipariş',
      one: '1 sipariş',
    );
    return '$_temp0';
  }

  @override
  String get insOperations => 'İşlemler';

  @override
  String get insAcceptance => 'Kabul oranı';

  @override
  String get insPrepTime => 'Ortalama hazırlık süresi';

  @override
  String insMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String get insCancellation => 'İptal edilen veya reddedilen';

  @override
  String get insOrdersPlaced => 'Alınan siparişler';

  @override
  String get insBusyTimes => 'Yoğun saatler';

  @override
  String get insTopItems => 'En çok satanlar';

  @override
  String insSoldQty(int qty) {
    return '$qty satıldı';
  }

  @override
  String get insRatings => 'Puanlar';

  @override
  String insReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count değerlendirme',
      one: '1 değerlendirme',
    );
    return '$_temp0';
  }

  @override
  String get insNoSales => 'Bu dönemde satış yok.';

  @override
  String get insNoReviews => 'Bu dönemde değerlendirme yok.';

  @override
  String get insEmptyTitle => 'Henüz gösterilecek bir şey yok';

  @override
  String get insEmptyBody =>
      'Bu dönem için siparişler geldikçe rakamlar burada görünür.';

  @override
  String get insLoadFailed => 'İçgörüler yüklenemedi';

  @override
  String get accountDeleteTitle => 'Hesabı sil';

  @override
  String accountDeleteIntro(int days) {
    return 'Onayladıktan $days gün sonra hesabınız silinir. O zamana kadar giriş yapıp iptal edebilirsiniz.';
  }

  @override
  String get accountDeleteIntroNow =>
      'Onayladıktan kısa bir süre sonra hesabınız silinir.';

  @override
  String get accountDeleteWhatGoes => 'Neleri sileriz';

  @override
  String get accountDeleteWhatStays => 'Neleri saklarız';

  @override
  String get accountDeleteBlockedTitle => 'Önce bunları tamamlayın';

  @override
  String accountDeleteWalletWarning(String amount) {
    return 'Cüzdanınızda hâlâ $amount var. Hesabınızı silmek bu bakiyeden vazgeçmeniz anlamına gelir ve sonrasında iade edilemez.';
  }

  @override
  String get accountDeleteWalletConsent =>
      'Cüzdan bakiyemi kaybedeceğimi anlıyorum';

  @override
  String get accountDeleteReasonLabel => 'Neden ayrılıyorsunuz? (isteğe bağlı)';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'Onaylamak için $word yazın';
  }

  @override
  String get accountDeleteConfirmWord => 'SİL';

  @override
  String get accountDeleteButton => 'Hesabımı sil';

  @override
  String get accountDeleteCodeTitle => 'Sizin olduğunuzu onaylayın';

  @override
  String accountDeleteCodeBody(String phone) {
    return '$phone numarasına gönderdiğimiz 6 haneli kodu girin.';
  }

  @override
  String get accountDeleteCodeButton => 'Onayla ve sil';

  @override
  String get accountDeletePendingTitle => 'Silme işlemi planlandı';

  @override
  String accountDeletePendingBody(String date) {
    return 'Hesabınız $date tarihinde silinecek. O zamana kadar fikrinizi değiştirebilirsiniz.';
  }

  @override
  String get accountDeleteCancelButton => 'Silme işlemini iptal et';

  @override
  String get accountDeleteCancelled =>
      'Silme işlemi iptal edildi. Hesabınız aktif kalmaya devam ediyor.';

  @override
  String accountDeleteScheduledToast(String date) {
    return 'Hesabınız $date tarihinde silinecek. İptal etmek için o tarihten önce giriş yapın.';
  }

  @override
  String get accountDeleteReauthNeeded =>
      'Tekrar giriş yaparak sizin olduğunuzu onaylayın.';

  @override
  String get accountDeletePromptTitle => 'Hesabınızın silinmesi planlandı';

  @override
  String accountDeletePromptBody(String date) {
    return '$date tarihinde silinecek. Hesabınızı tutmak ister misiniz?';
  }

  @override
  String get accountDeleteKeepButton => 'Hesabımı tut';

  @override
  String get accountDeleteContinueButton => 'Silme işlemine devam et';

  @override
  String get accountDeleteLoadFailed =>
      'Hesap bilgileriniz yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get accountDeleteWalletTitle => 'Cüzdan';

  @override
  String get profDeleteAccount => 'Hesabı sil';

  @override
  String get authPhoneInUseOtherAccount =>
      'Bu telefon numarası, farklı bir yöntemle giriş yapan başka bir hesaba ait. O yöntemle giriş yapın veya başka bir numara kullanın.';

  @override
  String get authEmailInUseOtherAccount =>
      'Bu e-posta, farklı bir yöntemle giriş yapan başka bir hesaba ait. Bunun yerine o yöntemle (örneğin telefon numaranızla) giriş yapın.';

  @override
  String get pushPrimerTitle => 'Yeni siparişleri kaçırmayın';

  @override
  String get pushPrimerBody =>
      'Uygulama kapalıyken bile yeni siparişlerin size ulaşması için bildirimleri açın. Müşteriler kabul etmenizi bekliyor.';

  @override
  String get pushPrimerAllow => 'Bildirimleri aç';

  @override
  String get pushPrimerLater => 'Şimdi değil';

  @override
  String get bankStatusVerified => 'Doğrulandı';

  @override
  String get bankStatusPending => 'İnceleme bekleniyor';

  @override
  String get bankStatusRejected => 'Reddedildi';

  @override
  String get bankFirstNotice =>
      'Ödemelerinizin gideceği hesabı ekleyin. İlk ödemeden önce doğrularız.';

  @override
  String get bankPendingNotice =>
      'Bu hesabı doğruluyoruz. Doğrulandıktan sonra ödeme talep edebilirsiniz.';

  @override
  String get bankRejectedNotice =>
      'Bu hesap doğrulanamadı. Bilgileri kontrol edip tekrar kaydedin.';

  @override
  String get bankReverifyNotice =>
      'Bu bilgileri değiştirmek hesabı yeniden doğrulamaya gönderir. Tekrar doğrulanana kadar ödemeler durur.';

  @override
  String get bankSavedReverify =>
      'Kaydedildi. Yeni hesabınız bir sonraki ödemeden önce doğrulanacak.';

  @override
  String get earnNoBankNotice => 'Para çekmek için bir banka hesabı ekleyin';

  @override
  String get earnBankPendingNotice =>
      'Banka hesabınız doğrulanıyor — doğrulandığında para çekme işlemleri açılır';

  @override
  String get earnBankRejectedNotice =>
      'Banka hesabınız doğrulanamadı — para çekmek için güncelleyin';

  @override
  String get earnRefunds30Days => 'Geri alınan iadeler · son 30 gün';

  @override
  String get helpSection => 'Yardım';

  @override
  String get helpSupport => 'Yardım ve destek';

  @override
  String get helpBody =>
      'Siparişler, ödemeler veya mağazanız hakkında sorularınız mı var? Bize ulaşın.';

  @override
  String get helpTerms => 'Kullanım koşulları';

  @override
  String get helpPrivacy => 'Gizlilik politikası';

  @override
  String get quickAvailableLabel => 'Siparişe açık';

  @override
  String quickBackAt(String time) {
    return 'Tükendi · $time itibarıyla geri dönüyor';
  }

  @override
  String get quickSoldOutBadge => 'Tükendi';

  @override
  String get quickLockedBadge => 'Satıştan kaldırıldı';

  @override
  String get quickLockedTitle => 'Platform tarafından satıştan kaldırıldı';

  @override
  String get quickLockedBody =>
      'Platform bu ürünü satıştan kaldırdı. Yine de düzenleyebilirsiniz, ancak yalnızca destek ekibi onu tekrar satışa açabilir.';

  @override
  String quickLockedReason(String reason) {
    return 'Neden: $reason. Tekrar satışa açmak için destek ekibiyle iletişime geçin.';
  }

  @override
  String get quickMarkSoldOut => 'Tükendi olarak işaretle';

  @override
  String get quickMarkSoldOutBody => 'Siz tekrar açana kadar';

  @override
  String get quickSoldOutToday => 'Yarına kadar tükendi';

  @override
  String get quickSoldOutTodayBody =>
      'Yarın açtığınızda kendiliğinden geri döner';

  @override
  String get quickMarkAvailable => 'Mevcut olarak işaretle';

  @override
  String get quickOptionOn => 'Seçenek mevcut';

  @override
  String get quickOptionOff => 'Seçenek tükendi';

  @override
  String get quickRestockTitle => 'Tekrar satışa açılsın mı?';

  @override
  String get quickRestockBody =>
      'Stokta yok olarak işaretlenmiş bir ürüne stok eklediniz. Müşterilerin tekrar sipariş verebilmesi için Aktif olarak ayarlayın.';

  @override
  String get quickRestockKeep => 'Stokta yok kalsın';

  @override
  String get quickRestockActivate => 'Aktif olarak ayarla';

  @override
  String get quickSearchHint => 'Ürün veya SKU ara';

  @override
  String get quickSearchEmptyTitle => 'Eşleşen ürün yok';

  @override
  String get quickSearchEmptyBody => 'Başka bir ad veya SKU deneyin.';

  @override
  String get quickStockUntracked => 'Stok takip edilmiyor';

  @override
  String get quickTrackStock => 'Stoğu takip et';

  @override
  String get quickTrackStockOn =>
      'Sayı sıfıra ulaştığında otomatik olarak tükenir.';

  @override
  String get quickTrackStockOff =>
      'Sayı tutulmaz — siz tükendi olarak işaretleyene kadar mevcut kalır.';

  @override
  String zoneInside(String zone) {
    return 'Teslimat bölgesi: $zone';
  }

  @override
  String get zoneOutside =>
      'Bu adres teslimat bölgelerimizin dışında, bu yüzden müşteriler mağazanızı henüz göremeyebilir.';

  @override
  String get engRevMore => 'Daha fazla';

  @override
  String get engRevReport => 'Değerlendirmeyi bildir';

  @override
  String get engRevReported => 'Bildirildi';

  @override
  String get engRevHiddenByTeam =>
      'Ekibimiz tarafından gizlendi — müşteriler bunu görmez ve puanınıza dahil edilmez.';

  @override
  String get engRevReportTitle => 'Bu değerlendirmeyi bildir';

  @override
  String get engRevReportBody =>
      'Ekibimiz her bildirimi kontrol eder. Kuralları ihlal eden değerlendirmeler gizlenir.';

  @override
  String get engRevReportNoteHint =>
      'Ekibimiz için ayrıntı ekleyin (isteğe bağlı)';

  @override
  String get engRevReportSend => 'Bildirimi gönder';

  @override
  String get engRevReportedTitle => 'Bildirim gönderildi';

  @override
  String get engRevReportedBody => 'Teşekkürler — ekibimiz inceleyecek.';

  @override
  String get engRevReasonSpam => 'Spam veya reklam';

  @override
  String get engRevReasonOffensive => 'Saldırgan veya kaba';

  @override
  String get engRevReasonFake => 'Sahte veya yanıltıcı';

  @override
  String get engRevReasonIrrelevant => 'Mağazam veya ürünlerimle ilgili değil';

  @override
  String get engRevReasonPersonalInfo => 'Kişisel bilgi paylaşıyor';

  @override
  String get engRevReasonOther => 'Başka bir şey';

  @override
  String get rxAdd => 'Ekle';

  @override
  String get rxAddUnavailable => 'Tedarik edemediğiniz bir ilaç ekleyin';

  @override
  String get rxAlreadyVerified =>
      'Bu reçete zaten doğrulandı. Siparişi Siparişler\'den kabul edin.';

  @override
  String get rxApprove => 'Reçete uygun';

  @override
  String get rxApprovedBefore => 'Daha önce onaylandı';

  @override
  String get rxBuildQuote => 'Teklif oluştur';

  @override
  String get rxCurrentQuote => 'Güncel teklif';

  @override
  String get rxDeskTitle => 'Reçeteler';

  @override
  String get rxEmptyQuoted => 'Gönderdiğiniz teklifler burada görünür.';

  @override
  String get rxEmptyRequests => 'Şu anda teklif talebi yok.';

  @override
  String get rxEmptyVerify => 'Reçete kontrolü bekleyen sipariş yok.';

  @override
  String rxInsteadOf(String name) {
    return '$name yerine';
  }

  @override
  String get rxLess => 'Bir eksik';

  @override
  String get rxLineUnavailable => 'Mevcut değil';

  @override
  String get rxMarkSubstitute => 'Şunun yerine kullan…';

  @override
  String get rxMore => 'Bir fazla';

  @override
  String get rxNearbyBadge => 'Yakında';

  @override
  String get rxNewBadge => 'Yeni';

  @override
  String get rxNewQuote => 'Yeni teklif gönder';

  @override
  String get rxNoFiles => 'Yüklenmiş sayfa yok.';

  @override
  String get rxNoLongerPending => 'Bu reçete artık işlem gerektirmiyor.';

  @override
  String get rxNotSubstitute => 'Muadil değil';

  @override
  String rxOpenPage(int number) {
    return '$number. sayfayı aç';
  }

  @override
  String get rxOrderItems => 'Siparişteki ürünler';

  @override
  String get rxOrderPrescriptions => 'Reçete';

  @override
  String get rxOrderRejected => 'Sipariş reddedildi. Müşteriye iade yapılıyor.';

  @override
  String rxPatientAge(int years) {
    return '$years yaş';
  }

  @override
  String get rxPatientCustomer => 'Müşteri';

  @override
  String get rxProductRequires => 'Reçete gerekli';

  @override
  String get rxProductRequiresHelp =>
      'Müşteriler bir reçete eklemeli ve siz siparişi kabul etmeden önce kontrol etmelisiniz.';

  @override
  String get rxQuoteAcceptedBadge => 'Sipariş verildi';

  @override
  String get rxQuoteDeclinedBadge => 'Reddedildi';

  @override
  String get rxQuoteExpiredBadge => 'Süresi doldu';

  @override
  String get rxQuoteNotesHint => 'Müşteri için not (isteğe bağlı)';

  @override
  String get rxQuoteSent => 'Teklif müşteriye gönderildi.';

  @override
  String get rxQuoteSentBadge => 'Teklif gönderildi';

  @override
  String get rxReject => 'Reddet';

  @override
  String get rxRejectAlsoPrescription =>
      'Reçete de reddedilir ve müşteriden tekrar yüklemesi istenir.';

  @override
  String get rxRejectConfirm => 'Reddet';

  @override
  String get rxRejectNote => 'Müşteri için not (isteğe bağlı)';

  @override
  String get rxRejectNoteRequired => 'Nedenini belirtin (zorunlu)';

  @override
  String get rxRejectTitle => 'Neden reddediyorsunuz?';

  @override
  String get rxRejectedBadge => 'Reddedildi';

  @override
  String get rxRemoveLine => 'Kaldır';

  @override
  String get rxRequestRejected =>
      'Reçete reddedildi. Müşteriden tekrar yüklemesi isteniyor.';

  @override
  String rxRequestTitle(int id) {
    return 'Reçete #$id';
  }

  @override
  String get rxSearchProducts => 'Ürünlerinizde arayın';

  @override
  String get rxSendQuote => 'Teklifi gönder';

  @override
  String rxSendQuoteTotal(String total) {
    return 'Teklifi gönder · $total';
  }

  @override
  String get rxSubstituteFor => 'Hangi reçeteli ilacın yerine geçiyor?';

  @override
  String get rxSubstituteHint => 'örn. Augmentin 625';

  @override
  String get rxTabQuoted => 'Teklif verildi';

  @override
  String get rxTabRequests => 'Teklif talepleri';

  @override
  String get rxTabVerify => 'Doğrulanacak';

  @override
  String get rxUnavailableHint => 'İlaç adı';

  @override
  String get rxVerified =>
      'Reçete doğrulandı. Siparişi şimdi kabul edebilirsiniz.';

  @override
  String get rxVerifiedBadge => 'Doğrulandı';

  @override
  String get rxVerifyBadge => 'Reçeteyi kontrol et';

  @override
  String get rxVerifyCta => 'Reçeteyi kontrol et';

  @override
  String get rxVerifyTitle => 'Reçeteyi kontrol et';

  @override
  String get ordMoneyTaxYouRemit =>
      'Tahsil edilen vergi (vergi dairesine siz ödersiniz)';

  @override
  String get ordMoneyTaxPlatformRemits => 'Fiyata dahil vergi (platform öder)';

  @override
  String get supportTicketsTitle => 'Destek taleplerim';

  @override
  String get supportNewTicket => 'Yeni talep';

  @override
  String get supportTicketsEmptyBody =>
      'Henüz destek talebi yok. Siparişler, ödemeler, ürünleriniz veya hesabınız hakkında bize sorun — buradan yanıtlarız.';

  @override
  String get supportLoadFailed =>
      'Bu yüklenemedi. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get supportRetry => 'Tekrar dene';

  @override
  String get supportShowMore => 'Daha fazla göster';

  @override
  String get supportNewTitle => 'Destekle iletişime geç';

  @override
  String get supportWhatAbout => 'Ne hakkında?';

  @override
  String supportAboutOrder(String number) {
    return '$number numaralı sipariş hakkında';
  }

  @override
  String get supportMessageLabel => 'Sorunu açıklayın';

  @override
  String get supportMessageHint =>
      'Ne olduğunu anlatın. Fotoğraflar yardımcı olur.';

  @override
  String get supportAddPhoto => 'Fotoğraf ekle';

  @override
  String get supportRemovePhoto => 'Fotoğrafı kaldır';

  @override
  String get supportSend => 'Gönder';

  @override
  String get supportSendRequest => 'Talebi gönder';

  @override
  String get supportMessageTooShort =>
      'Yardımcı olabilmemiz için lütfen biraz daha yazın.';

  @override
  String get supportChooseCategory => 'Talebinizin ne hakkında olduğunu seçin.';

  @override
  String get supportSendFailed => 'Bu gönderilemedi. Tekrar deneyin.';

  @override
  String get supportReplyHint => 'Bir yanıt yazın…';

  @override
  String get supportClose => 'Kapat';

  @override
  String get supportReopen => 'Yeniden aç';

  @override
  String get supportClosedNote =>
      'Bu talep kapatıldı. Hâlâ yardıma ihtiyacınız varsa yeniden açın.';

  @override
  String get supportYou => 'Siz';

  @override
  String get supportAgent => 'Destek';

  @override
  String get supportStatusOpen => 'Destek bekleniyor';

  @override
  String get supportStatusPending => 'Destek yanıtladı';

  @override
  String get supportStatusResolved => 'Çözüldü';

  @override
  String get supportStatusClosed => 'Kapatıldı';

  @override
  String get alarmBackgroundNoteAndroid =>
      'Uygulama arka plandayken, yeni bir sipariş kilit ekranında bile (sipariş detayları olmadan) en fazla 3 dakika boyunca alarm bildirimi olarak çalar. Bu uygulama için bildirimlere izin verin ve pil optimizasyonunu kapalı tutun.';

  @override
  String get alarmBackgroundNoteIos =>
      'Uygulama arka plandayken veya telefon kilitliyken, iPhone yeni sipariş sesini zamana duyarlı bildirim olarak yalnızca bir kez çalar; sürekli çalamaz. Bildirimlere ve Zamana Duyarlı uyarılara izin verin ve mağaza açıkken uygulamayı tezgahta açık tutun.';

  @override
  String get alarmBatteryPromptTitle => 'Yeni siparişleri kaçırmayın';

  @override
  String get alarmBatteryPromptBody =>
      'Telefon boşta kaldığında Android, pil tasarrufu için sipariş uyarılarını geciktirebilir. Yeni siparişlerin hemen çalması için uygulamanın pil kısıtlaması olmadan çalışmasına izin verin.';

  @override
  String get alarmBatteryPromptAllow => 'İzin ver';

  @override
  String get alarmBatteryPromptLater => 'Şimdi değil';

  @override
  String get alarmBgTitle => 'Yeni sipariş';

  @override
  String get alarmBgBody =>
      'Bir müşteri bekliyor. Kabul etmek veya reddetmek için uygulamayı açın.';

  @override
  String get alarmOpen => 'Aç';

  @override
  String get alarmReadyTitle => 'Alarm duyulmayabilir';

  @override
  String get alarmReadyNotifications =>
      'Bu uygulama için bildirimler kapalı, bu yüzden yeni siparişler sessizce geliyor.';

  @override
  String get alarmReadyChannel =>
      '\"Yeni sipariş alarmı\" bildirimleri sessize alınmış veya kapatılmış.';

  @override
  String get alarmReadyBattery =>
      'Telefon boşta kaldığında pil optimizasyonu yeni sipariş uyarılarını geciktirebilir.';

  @override
  String get alarmReadyFullScreen =>
      'Tam ekran uyarılar kapalı, bu yüzden alarm kilitli bir telefonun ekranını aydınlatamaz.';

  @override
  String get alarmReadyFix => 'Düzelt';

  @override
  String get alarmShow => 'Göster';

  @override
  String alarmMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yeni sipariş daha bekliyor',
      one: '1 yeni sipariş daha bekliyor',
    );
    return '$_temp0';
  }

  @override
  String get onbAccountMenu => 'Hesap';

  @override
  String get ordCancelOrder => 'Siparişi iptal et';

  @override
  String get ordCancelTitle => 'Bu sipariş iptal edilsin mi?';

  @override
  String get ordCancelBody =>
      'Bunu zaten kabul ettiniz. Müşteriye iade yapılır ve nedeni bildirilir. Sık iptaller mağazanızı etkileyebilir.';

  @override
  String get ordCancelKeep => 'Siparişi koru';

  @override
  String get ordCancelConfirm => 'Siparişi iptal et';

  @override
  String get ordCancelReasonItemUnavailable => 'Bir ürün mevcut değil';

  @override
  String get ordCancelReasonClosing => 'Mağazanın kapanması gerekiyor';

  @override
  String get ordGetHelp => 'Bu sipariş hakkında yardım alın';

  @override
  String get ordRiderStatusAtDropoff => 'Müşterinin kapısında';

  @override
  String get ordRiderStatusReturning =>
      'Teslimat başarısız · ürünler geri getiriliyor';

  @override
  String get ordRiderStatusReturned => 'Ürünler mağazaya geri getirildi';

  @override
  String get profZoneReviewTitle => 'Bölge değişikliği incelemeye gönderildi';

  @override
  String get profZoneReviewBody =>
      'Ekibimiz taşınmayı onaylayana kadar mağazanız mevcut bölgesinde kalır.';

  @override
  String profZoneReviewBodyZone(String zone) {
    return 'Talep edilen: $zone. Ekibimiz taşınmayı onaylayana kadar mağazanız mevcut bölgesinde kalır.';
  }

  @override
  String get profZoneReviewWithdraw => 'Talebi geri çek';

  @override
  String get rxClaimTitle => 'Bu talebi al';

  @override
  String get rxClaimBody =>
      'Yakındaki eczaneler bu talebi görebilir. Kendiniz teklif vermek ve hastanın tüm bilgilerini görmek için alın.';

  @override
  String get rxClaimAction => 'Talebi al';

  @override
  String get rxPrivacyNote =>
      'Eczaneniz talebi alana kadar yalnızca baş harfler ve bir yaş aralığı gösterilir.';

  @override
  String rxPatientAgeBand(String band) {
    return 'Yaş $band';
  }

  @override
  String rxHiddenFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dosya bekliyor.',
      one: '1 dosya bekliyor.',
    );
    return '$_temp0';
  }

  @override
  String get rxClaimedNote =>
      'Bu talep artık eczanenizde. 30 dakika içinde teklif gönderin, yoksa yakındaki eczanelere geri döner.';

  @override
  String get rxReleaseAction => 'Geri ver';

  @override
  String get prodSectionSpecs => 'Özellikler';

  @override
  String get prodSpecsHelp =>
      'Ürün sayfasında gösterilir. Bilmediklerinizi boş bırakın.';

  @override
  String get prodSpecNotSet => 'Belirtilmedi';

  @override
  String get commonYes => 'Evet';

  @override
  String get commonNo => 'Hayır';

  @override
  String ordScheduledFor(String slot) {
    return 'Planlandı · $slot';
  }

  @override
  String get posTitle => 'Satış noktası';

  @override
  String get posEntryBody =>
      'Tezgâhta satış yapın: tarayın, nakit veya kart alın, fiş yazdırın';

  @override
  String get posLock => 'Kilitle';

  @override
  String get posSetupTitle => 'Kasanızı kurun';

  @override
  String get posSetupBody =>
      'Kasanın yöneticisi siz olacaksınız. Kasiyerleri sonra ekleyin, her birinin kendi PIN\'i olur.';

  @override
  String get posSetupNameHint => 'Adınız';

  @override
  String get posSetupPinHint => 'PIN (4 ila 6 hane)';

  @override
  String get posSetupPinAgainHint => 'PIN\'i tekrar girin';

  @override
  String get posSetupPinRule => 'Adınızı ve 4 ila 6 haneli bir PIN girin.';

  @override
  String get posSetupPinMismatch => 'İki PIN eşleşmiyor.';

  @override
  String get posSetupStart => 'Satışa başla';

  @override
  String get posDefaultTillName => 'Ön kasa';

  @override
  String get posTillNameHint => 'Kasa adı';

  @override
  String get posPickTillTitle => 'Bu hangi kasa?';

  @override
  String get posPickTillBody =>
      'Bu cihazın hangi kasa olduğunu seçin veya yeni bir kasa ekleyin.';

  @override
  String get posAddTill => 'Kasa ekle';

  @override
  String get posAdd => 'Ekle';

  @override
  String get posShiftOpen => 'Vardiya açık';

  @override
  String get posWhoIsSelling => 'Kasada kim var?';

  @override
  String get posManager => 'Yönetici';

  @override
  String get posCashier => 'Kasiyer';

  @override
  String posHelloName(String name) {
    return 'Merhaba $name';
  }

  @override
  String get posEnterPin => 'PIN\'inizi girin';

  @override
  String get posNotYou => 'Siz değil misiniz?';

  @override
  String get posPinDelete => 'Sil';

  @override
  String get posPinEnter => 'Gir';

  @override
  String get posOpenShiftTitle => 'Vardiya aç';

  @override
  String posOpenShiftBody(String name, String till) {
    return '$till kasasında $name. Başlamak için çekmecedeki nakdi sayın.';
  }

  @override
  String get posOpenShift => 'Vardiyayı aç';

  @override
  String get posSales => 'Satışlar';

  @override
  String get posShift => 'Vardiya';

  @override
  String get posSettings => 'Kasa ayarları';

  @override
  String get posSearchHint => 'Ürün arayın veya tarayın';

  @override
  String get posAll => 'Tümü';

  @override
  String get posNoProducts => 'Henüz satılacak ürün yok. Önce ürün ekleyin.';

  @override
  String get posNoMatch => 'Eşleşen yok';

  @override
  String get posOutOfStock => 'Tükendi';

  @override
  String posCodeNotFound(String code) {
    return 'Mağazanızda $code kodlu bir şey yok';
  }

  @override
  String get posScanTitle => 'Barkod tara';

  @override
  String get posScanBody => 'Kodu çerçevenin içine getirin';

  @override
  String get posRequired => 'zorunlu';

  @override
  String posAddForPrice(String price) {
    return 'Ekle · $price';
  }

  @override
  String get posCart => 'Sepet';

  @override
  String posViewCart(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ürün',
      one: '1 ürün',
    );
    return '$_temp0 · $total';
  }

  @override
  String get posCartEmpty =>
      'Satışa başlamak için ürünleri tarayın veya dokunun';

  @override
  String get posWalkIn => 'Mağazaya gelen müşteri';

  @override
  String get posAddCustomer => 'Müşteri ekle';

  @override
  String get posAddCustomerBody => 'Satışı, Taste Track siparişlerinde görünür';

  @override
  String get posPhoneHint => 'Telefon numarası';

  @override
  String get posFindCustomer => 'Müşteriyi bul';

  @override
  String get posCustomerNotFound => 'Bu numaralı müşteri yok';

  @override
  String get posCustomer => 'Müşteri';

  @override
  String get posMore => 'Daha fazla';

  @override
  String get posParkedSales => 'Bekletilen satışlar';

  @override
  String get posParkSale => 'Bu satışı beklet';

  @override
  String get posPark => 'Beklet';

  @override
  String get posParkLabelHint => 'Ad verin (isteğe bağlı), örn. mavi ceket';

  @override
  String get posParked => 'Satış bekletildi';

  @override
  String get posNoParked => 'Bekletilen satış yok';

  @override
  String posParkedItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count satır',
      one: '1 satır',
    );
    return '$_temp0';
  }

  @override
  String get posResume => 'Devam et';

  @override
  String get posFinishCurrentFirst =>
      'Önce mevcut satışı bitirin veya bekletin';

  @override
  String get posClearCart => 'Sepeti boşalt';

  @override
  String posPriceChanged(String price) {
    return 'Fiyat $price';
  }

  @override
  String posPercentOffShort(String percent) {
    return '%$percent indirim';
  }

  @override
  String posAmountOffShort(String amount) {
    return '$amount indirim';
  }

  @override
  String get posPriceNeedsManager =>
      'Yeni fiyat için bir yöneticiden onay istenecek';

  @override
  String get posSubtotal => 'Ara toplam';

  @override
  String get posDiscount => 'İndirim';

  @override
  String get posDiscountApplied => 'İndirim uygulandı';

  @override
  String get posSaleDiscount => 'Satışa indirim';

  @override
  String get posTax => 'Vergi';

  @override
  String get posTaxIncluded => 'Vergi dahil';

  @override
  String get posRounding => 'Yuvarlama';

  @override
  String get posTotal => 'Toplam';

  @override
  String get posCharge => 'Tahsil et';

  @override
  String get posPercentOff => '% indirim';

  @override
  String get posAmountOff => 'İndirim tutarı';

  @override
  String get posNewPrice => 'Yeni fiyat';

  @override
  String get posReasonHint => 'Neden (isteğe bağlı)';

  @override
  String get posRemove => 'Kaldır';

  @override
  String get posApply => 'Uygula';

  @override
  String get posApprovalTitle => 'Yönetici onayı';

  @override
  String get posApprovalBody => 'Buna izin vermek için yönetici PIN\'ini girer';

  @override
  String get posTotalDue => 'Ödenecek toplam';

  @override
  String posRoundedBy(String amount) {
    return 'Nakit için $amount yuvarlandı';
  }

  @override
  String get posCash => 'Nakit';

  @override
  String get posCardMachine => 'POS cihazı';

  @override
  String get posSplit => 'Böl';

  @override
  String get posOnCard => 'Kartla';

  @override
  String get posSlipReference => 'Slip numarası (isteğe bağlı)';

  @override
  String get posCashReceived => 'Alınan nakit';

  @override
  String posCashPart(String amount) {
    return 'Nakit kısmı: $amount';
  }

  @override
  String get posExact => 'Tam tutar';

  @override
  String get posChangeDue => 'Para üstü';

  @override
  String get posStillDue => 'Kalan';

  @override
  String get posTakePayment => 'Ödeme al';

  @override
  String get posSaleComplete => 'Satış tamamlandı';

  @override
  String get posPrint => 'Yazdır';

  @override
  String get posSendReceipt => 'Fişi gönder';

  @override
  String get posNewSale => 'Yeni satış';

  @override
  String posReceiptShareText(String store, String url) {
    return '$store fişiniz: $url';
  }

  @override
  String get posLinkCopied => 'Fiş bağlantısı kopyalandı';

  @override
  String get posReceiptNumber => 'Fiş';

  @override
  String posReceiptTaxNo(String number) {
    return 'Vergi no. $number';
  }

  @override
  String get posChange => 'Para üstü';

  @override
  String get posRefunded => 'İade edildi';

  @override
  String get posPartlyRefunded => 'Kısmen iade edildi';

  @override
  String get posSearchReceipt => 'Fiş numarası';

  @override
  String get posThisShift => 'Bu vardiya';

  @override
  String get posAllSales => 'Tüm satışlar';

  @override
  String get posNoSales => 'Henüz satış yok';

  @override
  String get posLoadMore => 'Daha fazla yükle';

  @override
  String get posRefund => 'İade';

  @override
  String get posRefundDone => 'İade yapıldı';

  @override
  String posReturnableOf(int left, int total) {
    return '$total üründen $left tanesi iade edilebilir';
  }

  @override
  String get posCashFromDrawer => 'Çekmeceden nakit';

  @override
  String get posBackOnShelf => 'Rafa geri';

  @override
  String get posBackOnShelfBody =>
      'Ürünleri stoka geri ekler. Hasarlı ürünler için kapatın.';

  @override
  String posRefundAmount(String amount) {
    return '$amount iade et';
  }

  @override
  String get posPickItemsToReturn => 'İade edilen ürünleri seçin';

  @override
  String get posZReport => 'Z raporu';

  @override
  String get posShiftSummary => 'Vardiya';

  @override
  String get posOpenedAt => 'Açılış';

  @override
  String get posClosedAt => 'Kapanış';

  @override
  String get posSalesCount => 'Satışlar';

  @override
  String get posGrossSales => 'Toplam satışlar';

  @override
  String get posDiscounts => 'İndirimler';

  @override
  String posRefundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count iade',
      one: '1 iade',
    );
    return '$_temp0';
  }

  @override
  String get posByPayment => 'Ödeme türüne göre';

  @override
  String get posByCashier => 'Kasiyere göre';

  @override
  String get posDrawer => 'Kasa çekmecesi';

  @override
  String get posOpeningFloat => 'Açılış nakdi';

  @override
  String get posCashSales => 'Nakit satışlar';

  @override
  String get posPayIn => 'Nakit girişi';

  @override
  String get posPayOut => 'Nakit çıkışı';

  @override
  String get posCashDrop => 'Nakit teslimi';

  @override
  String get posCashRefunds => 'Nakit iadeler';

  @override
  String get posExpectedCash => 'Çekmecede beklenen';

  @override
  String get posCountedCash => 'Sayılan';

  @override
  String get posDifference => 'Fark';

  @override
  String get posCloseShift => 'Vardiyayı kapat';

  @override
  String get posCountDrawer => 'Çekmecedeki nakdi sayın';

  @override
  String get posCountMatches => 'Sayım tutuyor';

  @override
  String posCountOffBy(String amount) {
    return '$amount fark var';
  }

  @override
  String get posCloseNotesHint => 'Notlar (sayım tutmuyorsa gerekli)';

  @override
  String get posShiftClosed => 'Vardiya kapandı';

  @override
  String get posDone => 'Bitti';

  @override
  String get posSave => 'Kaydet';

  @override
  String get posPrinter => 'Fiş yazıcısı';

  @override
  String get posNoPrinter => 'Henüz yazıcı yok';

  @override
  String get posPrinterBluetooth => 'Bluetooth';

  @override
  String get posPrinterLan => 'Ağ';

  @override
  String get posChoosePrinter => 'Yazıcı seç';

  @override
  String get posTestPrint => 'Deneme çıktısı';

  @override
  String get posTestPrintBody => 'Taste Track POS\nYazıcı bağlandı';

  @override
  String get posPrinterHelp =>
      'Önce yazıcıyı telefonunuzun Bluetooth ayarlarından eşleştirin. Sunmi cihazlarda yerleşik yazıcı InnerPrinter olarak görünür.';

  @override
  String get posPrinterIpHint => 'Yazıcı adresi, örn. 192.168.1.50';

  @override
  String get posNoPairedPrinters =>
      'Eşleşmiş yazıcı yok. Bluetooth ayarlarından bir yazıcı eşleştirip geri gelin.';

  @override
  String get posPrinterNotSet => 'Kasa ayarlarından bir fiş yazıcısı kurun';

  @override
  String get posPrinterUnreachable =>
      'Yazıcıya ulaşılamadı. Açık ve eşleşmiş olduğundan emin olun.';

  @override
  String get posStaff => 'Kasiyerler';

  @override
  String posCashierCap(String percent) {
    return 'Kasiyer · en fazla %$percent indirim';
  }

  @override
  String get posResetPin => 'PIN\'i değiştir';

  @override
  String posResetPinFor(String name) {
    return '$name için yeni PIN';
  }

  @override
  String get posAddCashier => 'Kasiyer ekle';

  @override
  String get posManagerBody =>
      'İndirimleri, iadeleri ve nakit işlemlerini onaylayabilir, personeli yönetebilir';

  @override
  String get posDiscountCap => 'Verebileceği en yüksek indirim';

  @override
  String get posPermRefund => 'İadeler';

  @override
  String get posPermPrice => 'Fiyat değiştirme';

  @override
  String get posPermCash => 'Nakit giriş ve çıkışı';

  @override
  String get posPermVariance => 'Farklı vardiyayı kapatma';

  @override
  String get posStaffAdded => 'Kasiyer eklendi';

  @override
  String get ordPickup => 'Gel-al';

  @override
  String get ordHandedOver => 'Teslim edildi';

  @override
  String get storePickupTitle => 'Müşteriler teslim alabilir';

  @override
  String get storePickupBody =>
      'Teslimat ücreti ve kurye yok. Siparişi kasada teslim edersiniz.';

  @override
  String get storePickupInstructionsHint => 'Nereden alınacak, ör. kasa 2';

  @override
  String get posScanPass => 'Taste Track kodunu tarayın';

  @override
  String get posPassExpired =>
      'Bu kodun süresi doldu. Müşteriden tekrar göstermesini isteyin.';

  @override
  String posCustomerAdded(String name) {
    return '$name satışa eklendi';
  }

  @override
  String posWalletAvailable(String amount) {
    return 'Cüzdan: $amount tutarına kadar';
  }

  @override
  String get posWallet => 'Cüzdan';

  @override
  String posFromWallet(String amount) {
    return 'Taste Track cüzdanından $amount';
  }

  @override
  String get posRefundToWallet => 'Cüzdana';

  @override
  String get insOnline => 'Online satışlar';

  @override
  String get insInStore => 'Mağaza içi satışlar';

  @override
  String get posOffline => 'Çevrimdışı';

  @override
  String get posOfflineBanner =>
      'Çevrimdışı. Nakit ve kart cihazı satışları burada saklanır, internet gelince senkronize edilir.';

  @override
  String posOfflineWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count satış senkronizasyon bekliyor',
      one: '1 satış senkronizasyon bekliyor',
    );
    return '$_temp0';
  }

  @override
  String get posOfflineSyncNow => 'Şimdi senkronize et';

  @override
  String get posOfflinePinUnknown =>
      'Bu kasiyer son bir günde bu kasayı çevrimiçi açmadı. Giriş yapmak için internete bağlanın.';

  @override
  String get posOfflineWrongPin => 'Yanlış PIN.';

  @override
  String get posOfflineTooManyTries =>
      'Çok fazla yanlış PIN. Birkaç dakika sonra tekrar deneyin.';

  @override
  String get posOfflineNotInPriceList =>
      'Bu ürün kasa son kez çevrimiçi olduktan sonra eklendi. Satmak için internete bağlanın.';

  @override
  String get posOfflinePackExpired =>
      'Kasadaki fiyatlar bir günden eski. Satışa devam etmek için internete bağlanın.';

  @override
  String get posOfflineNoWallet =>
      'Cüzdan ödemesi için internet gerekir. Nakit veya kart cihazı kullanın.';

  @override
  String get posOfflineNeedsManager =>
      'Yönetici onayı için internet gerekir. İndirimi veya fiyat değişikliğini kaldırın ya da yeniden bağlanın.';

  @override
  String get posOfflineNoShift =>
      'Vardiyayı açmak veya kapatmak için internete bağlanın.';

  @override
  String posOfflineCloseBlocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vardiya kapanmadan önce $count çevrimdışı satışın senkronize edilmesi gerekiyor.',
      one:
          'Vardiya kapanmadan önce 1 çevrimdışı satışın senkronize edilmesi gerekiyor.',
    );
    return '$_temp0';
  }

  @override
  String get posOfflineReceipt => 'Çevrimdışı satış';

  @override
  String get posOfflineQueued =>
      'Bu kasada kaydedildi. İnternet gelince senkronize edilir.';

  @override
  String get posOfflineNotSynced => 'Senkronize edilemedi';

  @override
  String get posOfflineCheck => 'Kontrol et';

  @override
  String get posOfflineAfterSync =>
      'Bu satış senkronize olunca iade ve fiş bağlantısı hazır olur.';

  @override
  String posWeighTitle(String name) {
    return '$name tart';
  }

  @override
  String get posWeightKg => 'Ağırlık (kg)';

  @override
  String posPerKg(String price) {
    return '$price/kg';
  }

  @override
  String posWeightLine(String weight, String price) {
    return '$weight kg × $price/kg';
  }

  @override
  String get posWeigh => 'Tart';

  @override
  String get posScaleLabels => 'Terazi etiketleri';

  @override
  String get posScaleLabelsBody =>
      'Teraziniz tarafından basılan barkodlar 2 ile başlar, ardından ürünün 5 haneli terazi kodu, sonra ağırlık veya fiyat için 5 hane gelir.';

  @override
  String get posScaleOff => 'Terazi etiketi yok';

  @override
  String get posScaleWeight => 'Etiket ağırlığı taşır (gram)';

  @override
  String get posScalePrice => 'Etiket fiyatı taşır';

  @override
  String get posSoldByWeight => 'Ağırlığa göre satılır';

  @override
  String get posSoldByWeightBody =>
      'Fiyat kilogram başınadır. Kasanızda tartılır; müşteriler uygulamadan sipariş veremez.';

  @override
  String get posScaleCode => 'Terazi kodu';

  @override
  String get posScaleCodeHint => '5 haneli, terazi etiketlerinizdeki gibi';

  @override
  String get prodBarcode => 'Barkod';

  @override
  String get prodScaleCodeError => '5 hane girin.';

  @override
  String get posTables => 'Masalar';

  @override
  String get posNewTable => 'Yeni masa';

  @override
  String get posTableNumber => 'Masa';

  @override
  String get posTableHint => 'Masa numarası veya adı';

  @override
  String get posGuests => 'Misafir';

  @override
  String posTableLabel(String table) {
    return 'Masa $table';
  }

  @override
  String posTableGuests(String table, int count) {
    return 'Masa $table · $count misafir';
  }

  @override
  String get posNoTables => 'Açık masa yok. Misafirler oturunca bir tane açın.';

  @override
  String posTabItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ürün',
      one: '1 ürün',
    );
    return '$_temp0';
  }

  @override
  String get posSendToKitchen => 'Mutfağa gönder';

  @override
  String get posSentToKitchen => 'Mutfağa gönderildi';

  @override
  String get posNothingNew => 'Mutfak için yeni bir şey yok.';

  @override
  String get posSaveTab => 'Masayı kaydet';

  @override
  String get posTabSaved => 'Masa kaydedildi';

  @override
  String get posCloseTab => 'Masayı kapat';

  @override
  String get posCloseTabBody => 'Masanın siparişi satış yapılmadan silinir.';

  @override
  String get posTabsNeedInternet => 'Masalar için internet gerekir.';

  @override
  String get posKitchenPrinters => 'Mutfak yazıcıları';

  @override
  String get posKitchenPrintersBody =>
      'Sipariş mutfağa gittiğinde her yazıcı kendi kategorilerindeki ürünleri alır. Hepsini göndermek için hiçbirini seçmeyin.';

  @override
  String get posAddKitchenPrinter => 'Mutfak yazıcısı ekle';

  @override
  String get posKitchenName => 'Ad, örn. Izgara veya Bar';

  @override
  String get posAllCategories => 'Tüm kategoriler';

  @override
  String get posKitchenTicket => 'MUTFAK';

  @override
  String get posKitchenAdded => 'EKLENDİ';

  @override
  String posKitchenUnreachable(String name) {
    return '$name yazıcısına yazdırılamadı.';
  }

  @override
  String get loadErrorOfflineTitle => 'Çevrimdışısınız';

  @override
  String get loadErrorOfflineBody =>
      'İnternet bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get loadErrorFailedTitle => 'Bir şeyler ters gitti';

  @override
  String get loadErrorFailedBody =>
      'Bu yüklenemedi. Lütfen birazdan tekrar deneyin.';

  @override
  String get loadErrorInlineTitle => 'Yüklenemedi';

  @override
  String get loadErrorInlineOfflineBody => 'Bağlantınızı kontrol edin.';

  @override
  String get loadErrorInlineFailedBody => 'Lütfen tekrar deneyin.';

  @override
  String get loadErrorMore => 'Daha fazlası yüklenemedi';

  @override
  String get loadErrorRetry => 'Tekrar dene';

  @override
  String get loadErrorTryAgain => 'Tekrar dene';
}
