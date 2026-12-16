// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'रैपिडमार्ट सेलर';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonSave => 'सहेजें';

  @override
  String get commonSaving => 'सहेजा जा रहा है…';

  @override
  String get commonContinue => 'जारी रखें';

  @override
  String get commonRetry => 'पुनः प्रयास करें';

  @override
  String get commonDone => 'हो गया';

  @override
  String get commonEdit => 'संपादित करें';

  @override
  String get commonDelete => 'हटाएं';

  @override
  String get commonClose => 'बंद करें';

  @override
  String get commonBack => 'वापस';

  @override
  String get commonNext => 'अगला';

  @override
  String get commonSeeAll => 'सभी देखें';

  @override
  String get commonSaved => 'सहेजा गया';

  @override
  String get commonError => 'कुछ गलत हो गया';

  @override
  String get commonLoading => 'लोड हो रहा है…';

  @override
  String get commonOptional => 'वैकल्पिक';

  @override
  String get commonToday => 'आज';

  @override
  String get commonYesterday => 'कल';

  @override
  String get languageTitle => 'भाषा';

  @override
  String get languageSubtitle =>
      'ऐप के लिए भाषा चुनें। आपके स्टोर के प्रोडक्ट के नाम वैसे ही रहेंगे जैसे आपने लिखे थे।';

  @override
  String get languageApplied => 'भाषा अपडेट हो गई';

  @override
  String get prodTitle => 'प्रोडक्ट्स';

  @override
  String get prodSnapToList => 'स्नैप टू लिस्ट';

  @override
  String get prodAddProduct => 'प्रोडक्ट जोड़ें';

  @override
  String get prodEditProduct => 'प्रोडक्ट संपादित करें';

  @override
  String get prodCoverImage => 'मुख्य फ़ोटो';

  @override
  String get prodOtherImageSubTitle => 'अधिकतम 5 फ़ोटो जोड़ें।';

  @override
  String get prodFilterAll => 'सभी';

  @override
  String get prodFilterActive => 'सक्रिय';

  @override
  String get prodFilterOut => 'ख़त्म';

  @override
  String get prodFilterPaused => 'रोका गया';

  @override
  String get prodEmptyActiveTitle => 'कोई सक्रिय प्रोडक्ट नहीं';

  @override
  String get prodEmptyActiveBody =>
      'बिक्री शुरू करने के लिए एक लिस्टिंग प्रकाशित करें।';

  @override
  String get prodEmptyOutTitle => 'कुछ भी स्टॉक से बाहर नहीं';

  @override
  String get prodEmptyOutBody => 'ख़त्म होने वाले प्रोडक्ट यहां दिखाई देंगे।';

  @override
  String get prodEmptyPausedTitle => 'कोई रोका गया प्रोडक्ट नहीं';

  @override
  String get prodEmptyPausedBody => 'रोकी गई लिस्टिंग इस टैब में दिखेंगी।';

  @override
  String get prodEmptyAllTitle => 'अभी तक कोई प्रोडक्ट नहीं';

  @override
  String get prodEmptyAllBody =>
      'मैन्युअल रूप से प्रोडक्ट जोड़ें या फ़ोटो से बनाने के लिए स्नैप टू लिस्ट का उपयोग करें।';

  @override
  String get prodLoadFailedTitle => 'प्रोडक्ट लोड नहीं हो सके';

  @override
  String get prodOutOfStock => 'स्टॉक ख़त्म';

  @override
  String prodStockLeft(int count) {
    return '$count बचे';
  }

  @override
  String prodInStock(int count) {
    return '$count स्टॉक में';
  }

  @override
  String get prodAiBadge => 'AI';

  @override
  String get prodStatusActive => 'Active';

  @override
  String get prodStatusPaused => 'रोका गया';

  @override
  String get prodStatusOutOfStock => 'स्टॉक ख़त्म';

  @override
  String get prodStatusDraft => 'ड्राफ़्ट';

  @override
  String get prodAddPhoto => 'प्रोडक्ट फ़ोटो जोड़ें';

  @override
  String get prodChangePhoto => 'बदलें';

  @override
  String get prodSectionBasics => 'मूल जानकारी';

  @override
  String get prodFieldTitle => 'शीर्षक';

  @override
  String get prodFieldTitleHint => 'प्रोडक्ट का नाम';

  @override
  String get prodFieldDescription => 'विवरण';

  @override
  String get prodFieldDescriptionHint => 'ख़रीदारों को क्या पता होना चाहिए';

  @override
  String get prodSectionPricing => 'मूल्य निर्धारण';

  @override
  String get prodFieldSalePrice => 'बिक्री मूल्य';

  @override
  String get prodFieldOriginalPrice => 'मूल मूल्य';

  @override
  String get prodPricingHelp =>
      'छूट दिखाने के लिए मूल मूल्य बिक्री मूल्य से अधिक रखें।';

  @override
  String get prodSectionInventory => 'इन्वेंटरी';

  @override
  String get prodFieldStock => 'स्टॉक';

  @override
  String get prodFieldSku => 'SKU';

  @override
  String get prodFieldTags => 'टैग';

  @override
  String get prodFieldTagsHint => 'कॉमा से अलग करें, जैसे ऑर्गेनिक, बेस्टसेलर';

  @override
  String get prodSectionListing => 'लिस्टिंग';

  @override
  String get prodFieldStatus => 'स्थिति';

  @override
  String get prodFieldCategory => 'श्रेणी';

  @override
  String get prodSelectCategoryHint => 'एक श्रेणी चुनें';

  @override
  String get prodSelectCategoryTitle => 'श्रेणी चुनें';

  @override
  String get prodNoCategories => 'कोई श्रेणी उपलब्ध नहीं';

  @override
  String get prodSectionOptions => 'विविधताएं और ऐड-ऑन';

  @override
  String get prodOptionsHelp =>
      'एक विकल्प के लिए विविधताएं उपयोग करें (साइज़, रंग)। ख़रीदार एक साथ चुन सकें ऐसी अतिरिक्त चीज़ों के लिए ऐड-ऑन उपयोग करें।';

  @override
  String get prodAddVariation => 'विविधता जोड़ें';

  @override
  String get prodAddAddons => 'ऐड-ऑन जोड़ें';

  @override
  String get prodGroupVariation => 'विविधता';

  @override
  String get prodGroupAddons => 'ऐड-ऑन';

  @override
  String get prodGroupNameHintAddons => 'ग्रुप का नाम, जैसे टॉपिंग्स';

  @override
  String get prodGroupNameHintVariation => 'ग्रुप का नाम, जैसे साइज़';

  @override
  String get prodDefaultVariationName => 'साइज़';

  @override
  String get prodSingleChoice => 'एकल चयन';

  @override
  String get prodMultiChoice => 'बहु चयन';

  @override
  String get prodRequiredForCheckout => 'चेकआउट के लिए आवश्यक';

  @override
  String get prodOptionNameHint => 'विकल्प का नाम';

  @override
  String get prodOptionValueHint => 'मान, जैसे बड़ा';

  @override
  String get prodOptionPriceHint => 'मूल्य +/-';

  @override
  String get prodAddOption => 'विकल्प जोड़ें';

  @override
  String get prodSaveProduct => 'प्रोडक्ट सहेजें';

  @override
  String get prodErrorOriginalPriceInvalid =>
      'एक मान्य मूल मूल्य दर्ज करें, या इसे खाली छोड़ दें।';

  @override
  String get prodErrorOriginalPriceLow =>
      'मूल मूल्य बिक्री मूल्य से अधिक होना चाहिए।';

  @override
  String get prodErrorSelectCategory => 'एक श्रेणी चुनें।';

  @override
  String get prodSnackCreated => 'प्रोडक्ट जोड़ा गया';

  @override
  String get prodSnackUpdated => 'प्रोडक्ट अपडेट हो गया';

  @override
  String get snapTitle => 'स्नैप टू लिस्ट';

  @override
  String get snapAiBadge => 'AI';

  @override
  String get snapDiscard => 'रद्द करें';

  @override
  String get snapPublish => 'लिस्टिंग प्रकाशित करें';

  @override
  String get snapCamera => 'कैमरा';

  @override
  String get snapGallery => 'गैलरी';

  @override
  String get snapAnalyzing => 'आपकी फ़ोटो का विश्लेषण हो रहा है…';

  @override
  String get snapAiUnavailable =>
      'स्नैप टू लिस्ट अभी उपलब्ध नहीं है। अपने प्रोडक्ट की जानकारी खुद जोड़ें।';

  @override
  String get snapAnalyzingSub => 'शीर्षक, विवरण और मूल्य लिखा जा रहा है';

  @override
  String get snapDraftReady =>
      'ड्राफ़्ट तैयार है — प्रकाशित करने से पहले समीक्षा करें और संपादित करें।';

  @override
  String get snapFieldTitle => 'शीर्षक';

  @override
  String get snapFieldCategory => 'श्रेणी';

  @override
  String get snapFieldSuggestedPrice => 'सुझाया गया मूल्य';

  @override
  String get snapFieldDescription => 'विवरण';

  @override
  String snapBenchmark(String price, int percent) {
    return 'सुझाया गया $price · $percent% भरोसा';
  }

  @override
  String get snapErrorSelectCategory => 'एक श्रेणी चुनें।';

  @override
  String get snapPublished => 'लिस्टिंग प्रकाशित हुई';

  @override
  String get earnTitle => 'कमाई';

  @override
  String get earnAvailableBalance => 'उपलब्ध बैलेंस';

  @override
  String get earnMinimumPayout => 'न्यूनतम भुगतान';

  @override
  String get earnWithdraw => 'निकालें';

  @override
  String get earnPayoutHistory => 'भुगतान इतिहास';

  @override
  String get earnNoPayouts => 'अभी तक कोई भुगतान नहीं';

  @override
  String get earnRequestPayout => 'भुगतान का अनुरोध करें';

  @override
  String get earnSubmitting => 'सबमिट हो रहा है…';

  @override
  String get earnConfirmWithdraw => 'निकासी की पुष्टि करें';

  @override
  String get earnPayoutRequestedTitle => 'भुगतान का अनुरोध किया गया';

  @override
  String get earnPayoutRequestedBody => 'हम इसे जल्द ही प्रोसेस करेंगे';

  @override
  String get earnInvalidAmount => 'एक मान्य राशि दर्ज करें।';

  @override
  String get earnPayoutFallback => 'भुगतान';

  @override
  String get earnStatusPending => 'समीक्षा लंबित';

  @override
  String get earnStatusApproved => 'स्वीकृत';

  @override
  String get earnStatusPaid => 'भुगतान हो गया';

  @override
  String get earnStatusRejected => 'अस्वीकृत';

  @override
  String get earnStatusCancelled => 'रद्द';

  @override
  String get revTitle => 'समीक्षाएं';

  @override
  String revCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समीक्षाएं',
      one: '1 समीक्षा',
    );
    return '$_temp0';
  }

  @override
  String get revFilterAll => 'सभी';

  @override
  String get revFilterFiveStar => '5 ★';

  @override
  String get revFilterWithPhotos => 'फ़ोटो के साथ';

  @override
  String get revEmptyTitle => 'अभी तक कोई समीक्षा नहीं';

  @override
  String get revEmptyBody =>
      'ग्राहकों की समीक्षाएं यहां दिखेंगी जब ख़रीदार प्रतिक्रिया देंगे।';

  @override
  String get revYouReplied => 'आपने जवाब दिया';

  @override
  String get revReply => 'जवाब दें';

  @override
  String get revReplyTitle => 'समीक्षा का जवाब दें';

  @override
  String get revReplyHint => 'एक सोच-समझकर जवाब लिखें…';

  @override
  String get revSendReply => 'जवाब भेजें';

  @override
  String get revReplySentTitle => 'जवाब भेजा गया';

  @override
  String get revReplySentBody => 'आपका जवाब लाइव है';

  @override
  String get revReplyEmpty => 'पहले एक जवाब लिखें।';

  @override
  String get revCustomerFallback => 'ग्राहक';

  @override
  String get revProductFallback => 'प्रोडक्ट';

  @override
  String get revAgoNow => 'अभी-अभी';

  @override
  String get profStoreFallback => 'स्टोर';

  @override
  String get profSellerFallback => 'सेलर';

  @override
  String get profStatusActive => 'सक्रिय सेलर';

  @override
  String get profStatusPending => 'समीक्षा लंबित';

  @override
  String get profStatusDraft => 'सेटअप अधूरा';

  @override
  String get profStatusSuspended => 'निलंबित';

  @override
  String get profRating => 'रेटिंग';

  @override
  String get profOrders => 'ऑर्डर';

  @override
  String get profResponse => 'प्रतिक्रिया';

  @override
  String profResponseHours(int hours) {
    return '~$hours घं';
  }

  @override
  String profResponseMinutes(int minutes) {
    return '~$minutes मिनट';
  }

  @override
  String get profSectionStore => 'स्टोर';

  @override
  String get profSectionAccount => 'खाता';

  @override
  String get profStoreDetails => 'स्टोर विवरण';

  @override
  String get profReviews => 'समीक्षाएं';

  @override
  String get profAddProduct => 'प्रोडक्ट जोड़ें';

  @override
  String get profPayoutSettings => 'भुगतान सेटिंग्स';

  @override
  String get profDocuments => 'दस्तावेज़';

  @override
  String get profSignOut => 'साइन आउट करें';

  @override
  String get profStoreName => 'स्टोर का नाम';

  @override
  String get profBusinessType => 'व्यवसाय का प्रकार';

  @override
  String get profDescription => 'विवरण';

  @override
  String get profStoreNameRequired => 'स्टोर का नाम आवश्यक है।';

  @override
  String get profStoreUpdated => 'स्टोर विवरण अपडेट हो गया';

  @override
  String profCurrentAccount(String account) {
    return 'वर्तमान खाता $account';
  }

  @override
  String get profAccountHolder => 'खाताधारक';

  @override
  String get profBankName => 'बैंक का नाम';

  @override
  String get profBankRequired =>
      'खाताधारक, बैंक का नाम और खाता नंबर दर्ज करें।';

  @override
  String get profSaveBank => 'बैंक खाता सहेजें';

  @override
  String get profPayoutUpdated => 'भुगतान खाता अपडेट हो गया';

  @override
  String get navHome => 'होम';

  @override
  String get navProducts => 'प्रोडक्ट्स';

  @override
  String get navOrders => 'ऑर्डर';

  @override
  String get navEarnings => 'कमाई';

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String get ordTitle => 'ऑर्डर';

  @override
  String get ordStatusNew => 'नया';

  @override
  String get ordStatusPreparing => 'तैयार हो रहा है';

  @override
  String get ordStatusReady => 'तैयार';

  @override
  String get ordStatusDone => 'पूर्ण';

  @override
  String get ordEmpty => 'यहां कोई ऑर्डर नहीं';

  @override
  String get ordLoadFailed => 'ऑर्डर लोड नहीं हो सके';

  @override
  String get ordActionFailed =>
      'ऑर्डर अपडेट नहीं हो सका। कृपया पुनः प्रयास करें।';

  @override
  String get ordReject => 'अस्वीकार करें';

  @override
  String get ordAccept => 'ऑर्डर स्वीकार करें';

  @override
  String get ordMarkReady => 'पिकअप के लिए तैयार चिह्नित करें';

  @override
  String ordFirstItemAndMore(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title + $count और',
      one: '$title + 1 और',
    );
    return '$_temp0';
  }

  @override
  String ordItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '1 आइटम',
    );
    return '$_temp0';
  }

  @override
  String get ordNoItems => 'कोई आइटम नहीं';

  @override
  String ordNumber(String number) {
    return 'ऑर्डर #$number';
  }

  @override
  String ordPlacedAgo(String ago) {
    return '$ago पहले दिया गया';
  }

  @override
  String ordItemsHeader(int count) {
    return 'आइटम · $count';
  }

  @override
  String ordQtyTimesPrice(int qty, String price) {
    return 'मात्रा $qty × $price';
  }

  @override
  String get ordSummary => 'सारांश';

  @override
  String get ordSubtotal => 'उप-योग';

  @override
  String get ordDelivery => 'डिलीवरी';

  @override
  String get ordFree => 'मुफ़्त';

  @override
  String get ordDiscount => 'छूट';

  @override
  String get ordTotal => 'कुल';

  @override
  String get ordFulfilment => 'पूर्ति';

  @override
  String get ordRiderAfterAccept => 'स्वीकार करने के बाद राइडर नियुक्त होगा';

  @override
  String get ordRiderPending => 'राइडर नियुक्त होने की प्रतीक्षा';

  @override
  String ordRiderAssigned(String name) {
    return 'राइडर: $name';
  }

  @override
  String get ordPaymentCash => 'डिलीवरी पर नकद';

  @override
  String get ordPaymentCard => 'कार्ड';

  @override
  String get ordPaymentWallet => 'वॉलेट';

  @override
  String get ordPaymentPrepaid => 'प्रीपेड';

  @override
  String get ordCustomerFallback => 'ग्राहक';

  @override
  String get ordTimeJustNow => 'अभी-अभी';

  @override
  String ordTimeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट पहले',
    );
    return '$_temp0';
  }

  @override
  String ordTimeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घंटे पहले',
    );
    return '$_temp0';
  }

  @override
  String ordTimeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन पहले',
    );
    return '$_temp0';
  }

  @override
  String get dashGreetingMorning => 'सुप्रभात';

  @override
  String get dashGreetingAfternoon => 'शुभ दोपहर';

  @override
  String get dashGreetingEvening => 'शुभ संध्या';

  @override
  String get dashStoreFallback => 'स्टोर';

  @override
  String get dashOrdersToday => 'आज के ऑर्डर';

  @override
  String get dashActiveListings => 'सक्रिय लिस्टिंग';

  @override
  String get dashPending => 'लंबित';

  @override
  String get dashInsightsBadge => 'स्टोर इनसाइट';

  @override
  String get dashInsightPendingTitle => 'ऑर्डर प्रतीक्षारत';

  @override
  String dashInsightPendingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपके पास स्वीकार करने के लिए $count नए ऑर्डर हैं।',
      one: 'आपके पास स्वीकार करने के लिए 1 नया ऑर्डर है।',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightLowStockTitle => 'कम स्टॉक चेतावनी';

  @override
  String dashInsightLowStockBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लिस्टिंग 5 यूनिट या उससे कम पर हैं — जल्द रीस्टॉक करें।',
      one: '1 लिस्टिंग 5 यूनिट या उससे कम पर है — जल्द रीस्टॉक करें।',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightGoodDayTitle => 'अब तक अच्छा दिन';

  @override
  String dashInsightGoodDayBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपको आज $count ऑर्डर मिले हैं। अपनी लिस्टिंग ताज़ा रखें।',
      one: 'आपको आज 1 ऑर्डर मिला है। अपनी लिस्टिंग ताज़ा रखें।',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightReadyTitle => 'ऑर्डर के लिए तैयार';

  @override
  String get dashInsightReadyBody =>
      'कोई लंबित ऑर्डर नहीं। अपना कैटलॉग बढ़ाने के लिए स्टॉक जांचें और स्नैप टू लिस्ट का उपयोग करें।';

  @override
  String get dashReviewOrders => 'ऑर्डर देखें';

  @override
  String get dashRestock => 'रीस्टॉक करें';

  @override
  String dashLowStockCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रोडक्ट का स्टॉक कम है',
      one: '1 प्रोडक्ट का स्टॉक कम है',
    );
    return '$_temp0';
  }

  @override
  String dashLowStockItem(String name, int count) {
    return '$name · $count बचे';
  }

  @override
  String get dashRecentOrders => 'हाल के ऑर्डर';

  @override
  String get dashNoOrdersTitle => 'अभी तक कोई ऑर्डर नहीं';

  @override
  String get dashNoOrdersBody => 'जब ख़रीदार ऑर्डर देंगे, यह यहां दिखाई देगा।';

  @override
  String get dashAddProducts => 'प्रोडक्ट जोड़ें';

  @override
  String get dashLoadFailed => 'आपका डैशबोर्ड लोड नहीं हो सका';

  @override
  String get notifTitle => 'सूचनाएं';

  @override
  String get notifMarkAllRead => 'सभी को पढ़ा हुआ चिह्नित करें';

  @override
  String get notifEmptyTitle => 'अभी तक कोई सूचना नहीं';

  @override
  String get notifEmptyBody => 'नए ऑर्डर और महत्वपूर्ण अपडेट यहां दिखाई देंगे।';

  @override
  String get notifFallbackTitle => 'सूचना';

  @override
  String get notifNewOrderTitle => 'नया ऑर्डर मिला';

  @override
  String notifNewOrderBody(String number, String amount) {
    return 'ऑर्डर #$number · $amount';
  }

  @override
  String get notifChannelName => 'ऑर्डर सूचनाएं';

  @override
  String get notifChannelDescription => 'नए सेलर ऑर्डर के लिए सूचनाएं';

  @override
  String get onbPhoneHeroBody =>
      'फ़ोटो के साथ लिस्ट करें, आस-पास के ख़रीदारों तक पहुंचें, और तेज़ी से भुगतान पाएं।';

  @override
  String get onbOtpHeroTitle => 'कोड दर्ज करें';

  @override
  String onbOtpHeroBody(String phone) {
    return 'हमने $phone पर 6 अंकों का कोड भेजा है।';
  }

  @override
  String get onbPhoneFormTitle => 'अपना फ़ोन नंबर दर्ज करें';

  @override
  String get onbPhoneFormSubtitle =>
      'हम आपको सत्यापन के लिए 6 अंकों का कोड भेजेंगे।';

  @override
  String get onbPleaseWait => 'कृपया प्रतीक्षा करें…';

  @override
  String get onbOrContinueWith => 'या इसके साथ जारी रखें';

  @override
  String get onbOtpFormTitle => 'सत्यापन कोड';

  @override
  String get onbOtpFormSubtitle =>
      'हमने आपको भेजा गया 6 अंकों का कोड दर्ज करें।';

  @override
  String get onbVerifying => 'सत्यापित हो रहा है…';

  @override
  String get onbVerifyAndContinue => 'सत्यापित करें और जारी रखें';

  @override
  String get onbLegalJoiner => ' और ';

  @override
  String get onbSellerTerms => 'सेलर शर्तें';

  @override
  String get onbPrivacyPolicy => 'गोपनीयता नीति';

  @override
  String get onbAgreeJoiner => ' और ';

  @override
  String get onbSearchCountry => 'देश खोजें';

  @override
  String onbInvalidPhoneForCountry(String country) {
    return '$country के लिए मान्य फ़ोन नंबर दर्ज करें।';
  }

  @override
  String get onbEnterOtp => '6 अंकों का कोड दर्ज करें।';

  @override
  String get onbCreateTitle => 'अपना खाता बनाएं';

  @override
  String get onbCreateSubtitle =>
      'आपके बारे में कुछ विवरण — इसके बाद आप अपना स्टोर सेट अप करेंगे।';

  @override
  String get onbFullName => 'पूरा नाम';

  @override
  String get onbEmail => 'ईमेल';

  @override
  String get onbPhone => 'फ़ोन';

  @override
  String get onbVerifiedPhone => 'सत्यापित फ़ोन';

  @override
  String get onbVerified => 'सत्यापित';

  @override
  String get onbCreateAccountContinue => 'खाता बनाएं और जारी रखें';

  @override
  String get onbErrFullName => 'अपना पूरा नाम दर्ज करें।';

  @override
  String get onbErrAgreeTerms =>
      'कृपया सेलर शर्तें और गोपनीयता नीति से सहमत हों।';

  @override
  String onbStepOf(int step, int total) {
    return 'चरण $step / $total';
  }

  @override
  String get onbStepDetails => 'विवरण';

  @override
  String get onbStepDocuments => 'दस्तावेज़';

  @override
  String get onbStepReview => 'समीक्षा';

  @override
  String get onbBizTitle => 'अपने स्टोर के बारे में बताएं';

  @override
  String get onbBizSubtitle =>
      'यही वह है जो ख़रीदार आपके स्टोरफ्रंट पर देखेंगे।';

  @override
  String get onbStoreName => 'स्टोर का नाम';

  @override
  String get onbCategory => 'श्रेणी';

  @override
  String get onbBusinessType => 'व्यवसाय का प्रकार';

  @override
  String get onbTypeIndividual => 'व्यक्तिगत';

  @override
  String get onbTypeRegistered => 'पंजीकृत व्यवसाय';

  @override
  String get onbPickupAddress => 'पिकअप पता';

  @override
  String get onbAddressHint => 'सड़क, शहर';

  @override
  String get onbShortBio => 'संक्षिप्त परिचय';

  @override
  String get onbBioHint => 'अपने स्टोर का वर्णन करें';

  @override
  String get onbContinueToDocuments => 'दस्तावेज़ों की ओर जारी रखें';

  @override
  String get onbErrStoreName => 'अपने स्टोर का नाम दर्ज करें।';

  @override
  String get onbErrCategory => 'एक श्रेणी चुनें।';

  @override
  String get onbErrAddressMissing => 'पिकअप पता खोजें और चुनें।';

  @override
  String get onbErrAddressPick => 'सुझावों में से एक पता चुनें।';

  @override
  String get onbDocsTitle => 'अपनी पहचान सत्यापित करें';

  @override
  String get onbDocGovId => 'सरकारी पहचान पत्र';

  @override
  String get onbDocGovIdDone => 'पहचान दस्तावेज़ · अपलोड हो गया';

  @override
  String get onbBadgeUploaded => 'अपलोड हो गया';

  @override
  String get onbUpload => 'अपलोड करें';

  @override
  String get onbDocSelfie => 'सेल्फी जांच';

  @override
  String get onbDocSelfieDone => 'सेल्फी · अपलोड हो गई';

  @override
  String get onbDocSelfieHint => 'अपने कैमरे से एक सेल्फी लें';

  @override
  String get onbStart => 'शुरू करें';

  @override
  String get onbDocRegistration => 'व्यवसाय पंजीकरण';

  @override
  String get onbDocRegistrationDone => 'व्यवसाय लाइसेंस · अपलोड हो गया';

  @override
  String get onbDocRegistrationHint => 'अपने लाइसेंस की फ़ोटो · आवश्यक';

  @override
  String get onbDocBank => 'बैंक खाता';

  @override
  String get onbDocBankHint => 'भुगतान के लिए · आवश्यक';

  @override
  String get onbAdd => 'जोड़ें';

  @override
  String get onbAccountHolder => 'खाताधारक';

  @override
  String get onbBankName => 'बैंक का नाम';

  @override
  String get onbSaveBank => 'बैंक खाता सहेजें';

  @override
  String get onbDocsEncrypted =>
      'आपके दस्तावेज़ एन्क्रिप्टेड हैं और केवल सत्यापन के लिए उपयोग किए जाते हैं — आपके स्टोरफ्रंट पर कभी नहीं दिखाए जाते।';

  @override
  String get onbSubmitting => 'सबमिट हो रहा है…';

  @override
  String get onbSubmitForReview => 'समीक्षा के लिए सबमिट करें';

  @override
  String get onbErrBankFields =>
      'खाताधारक, बैंक का नाम और खाता नंबर दर्ज करें।';

  @override
  String get onbErrDocsIncomplete =>
      'जारी रखने के लिए पहचान पत्र अपलोड करें, सेल्फी लें, व्यवसाय पंजीकरण अपलोड करें और बैंक खाता जोड़ें।';

  @override
  String get onbReviewTitle => 'हम आपके खाते की पुष्टि कर रहे हैं';

  @override
  String get onbReviewBody =>
      'आपके दस्तावेज़ हमारी टीम के पास हैं। स्वीकृत होते ही हम आपको सूचित करेंगे।';

  @override
  String get onbReviewEta => 'आमतौर पर 1–2 कार्यदिवसों में';

  @override
  String get onbProgress => 'प्रगति';

  @override
  String get onbStepDetailsSubmitted => 'विवरण सबमिट किया गया';

  @override
  String get onbStepDetailsSubmittedSub => 'स्टोर प्रोफ़ाइल पूर्ण';

  @override
  String get onbStepDocsReceived => 'दस्तावेज़ प्राप्त हुए';

  @override
  String get onbStepDocsReceivedSub => 'पहचान पत्र और बैंक विवरण अपलोड किए गए';

  @override
  String get onbStepUnderReview => 'समीक्षाधीन';

  @override
  String get onbStepUnderReviewSub =>
      'हमारी टीम आपके दस्तावेज़ों की पुष्टि कर रही है';

  @override
  String get onbStepActivated => 'खाता सक्रिय हो गया';

  @override
  String get onbStepActivatedSub => 'लाइव हों और ऑर्डर प्राप्त करना शुरू करें';

  @override
  String get onbStepNow => 'अभी';

  @override
  String get onbStepReady => 'तैयार';

  @override
  String get onbStepReviewPassed => 'समीक्षा पूरी';

  @override
  String get onbStepReviewPassedSub => 'आपके दस्तावेज़ सत्यापित हो गए';

  @override
  String get onbApprovedTitle => 'आप मंज़ूर हो गए!';

  @override
  String get onbApprovedBody =>
      'आपका स्टोर लाइव होने के लिए तैयार है। आपको वहाँ ले जा रहे हैं।';

  @override
  String get onbChecking => 'जांच हो रही है…';

  @override
  String get onbRefreshStatus => 'स्थिति रीफ्रेश करें';

  @override
  String get authInvalidPhone => 'एक मान्य फ़ोन नंबर दर्ज करें।';

  @override
  String get authInvalidCode => 'वह कोड गलत है। पुनः प्रयास करें।';

  @override
  String get authCodeExpired =>
      'यह कोड समय सीमा समाप्त हो गया। नया अनुरोध करें।';

  @override
  String get authTooManyRequests =>
      'बहुत अधिक प्रयास। बाद में पुनः प्रयास करें।';

  @override
  String get authSignInCancelled => 'साइन-इन रद्द कर दिया गया।';

  @override
  String get authAccountExistsDifferentCredential =>
      'यह खाता पहले से ही एक अलग साइन-इन तरीके के साथ मौजूद है।';

  @override
  String get authVerificationUnavailable =>
      'फ़ोन सत्यापन अभी उपलब्ध नहीं है। कृपया बाद में पुनः प्रयास करें।';

  @override
  String get authSignInUnavailable =>
      'साइन-इन अभी उपलब्ध नहीं है। कृपया बाद में पुनः प्रयास करें।';

  @override
  String get authFailed => 'प्रमाणीकरण विफल रहा।';

  @override
  String get authSessionInvalid =>
      'हम आपका साइन-इन सत्यापित नहीं कर सके। कृपया पुनः प्रयास करें।';

  @override
  String get authPhoneUsedByCustomer =>
      'यह फ़ोन नंबर एक ग्राहक खाते के लिए उपयोग हो रहा है। सेलर के रूप में पंजीकरण के लिए अलग नंबर उपयोग करें।';

  @override
  String get authPhoneUsedByDelivery =>
      'यह फ़ोन नंबर एक डिलीवरी खाते के लिए उपयोग हो रहा है। सेलर के रूप में पंजीकरण के लिए अलग नंबर उपयोग करें।';

  @override
  String get authPhoneDifferentAccountType =>
      'यह फ़ोन नंबर पहले से एक अलग प्रकार के खाते से पंजीकृत है।';

  @override
  String get authPhoneVerificationFailed => 'फ़ोन सत्यापन विफल रहा।';

  @override
  String get authGoogleCancelled => 'Google साइन-इन रद्द कर दिया गया।';

  @override
  String get snapFieldStock => 'स्टॉक';

  @override
  String get snapStockHint => 'आपके पास कितने हैं?';

  @override
  String get snapChooseCategory => 'एक श्रेणी चुनें';

  @override
  String get snapErrorStock => 'दर्ज करें कि आपके पास स्टॉक में कितने हैं।';

  @override
  String get snapNoCategories =>
      'श्रेणियां लोड नहीं हो सकीं। अपना कनेक्शन जांचें और पुनः प्रयास करें।';

  @override
  String get earnLoadFailedTitle => 'आपकी कमाई लोड नहीं हो सकी';

  @override
  String get earnNet30Days => 'नेट · पिछले 30 दिन';

  @override
  String get earnPendingPayouts => 'भुगतान प्रगति पर';

  @override
  String get earnClearing => 'क्लियरिंग';

  @override
  String earnClearingHint(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन',
      one: '1 दिन',
    );
    return 'डिलीवरी के $_temp0 बाद कमाई निकालने के लिए उपलब्ध हो जाती है।';
  }

  @override
  String earnPayoutSchedule(String cycle) {
    return 'भुगतान शेड्यूल: $cycle';
  }

  @override
  String get earnCycleManual => 'अनुरोध पर';

  @override
  String get earnCycleWeekly => 'साप्ताहिक';

  @override
  String get earnCycleBiweekly => 'हर 2 सप्ताह में';

  @override
  String get earnCycleMonthly => 'मासिक';

  @override
  String earnBelowMinimumNotice(String minimum) {
    return 'निकालने के लिए आपके पास कम से कम $minimum उपलब्ध होना चाहिए।';
  }

  @override
  String get earnNothingToWithdraw =>
      'अभी निकालने के लिए कुछ भी उपलब्ध नहीं है।';

  @override
  String earnWithdrawAvailable(String available) {
    return 'निकालने के लिए उपलब्ध: $available';
  }

  @override
  String earnWithdrawMinimum(String minimum) {
    return 'न्यूनतम भुगतान: $minimum';
  }

  @override
  String earnAmountBelowMinimum(String minimum) {
    return 'न्यूनतम भुगतान $minimum है।';
  }

  @override
  String earnAmountAboveAvailable(String available) {
    return 'आप $available तक निकाल सकते हैं।';
  }

  @override
  String earnRequestedOn(String date) {
    return 'अनुरोध किया गया $date';
  }

  @override
  String earnPaidOn(String date) {
    return 'भुगतान किया गया $date';
  }

  @override
  String earnRejectionReason(String reason) {
    return 'कारण: $reason';
  }

  @override
  String get earnLoadMoreFailed =>
      'और लोड नहीं हो सका। पुनः प्रयास के लिए टैप करें।';

  @override
  String get ledgerTitle => 'लेन-देन';

  @override
  String get ledgerSubtitle => 'हर कमाई, रिवर्सल और भुगतान';

  @override
  String get ledgerEmptyTitle => 'अभी तक कोई लेन-देन नहीं';

  @override
  String get ledgerEmptyBody => 'डिलीवर किए गए ऑर्डर की कमाई यहां दिखाई देगी।';

  @override
  String get ledgerLoadFailed => 'आपके लेन-देन लोड नहीं हो सके';

  @override
  String get ledgerTypeSale => 'ऑर्डर कमाई';

  @override
  String get ledgerTypeSaleReversal => 'ऑर्डर उलटा गया';

  @override
  String get ledgerTypeAdjustment => 'समायोजन';

  @override
  String get ledgerTypePayout => 'भुगतान';

  @override
  String get ledgerTypePayoutReversal => 'भुगतान वापस हुआ';

  @override
  String ledgerOrderRef(String number) {
    return 'ऑर्डर #$number';
  }

  @override
  String ledgerBalanceAfter(String amount) {
    return 'बैलेंस $amount';
  }

  @override
  String get revLoadFailedTitle => 'समीक्षाएं लोड नहीं हो सकीं';

  @override
  String get revSending => 'भेजा जा रहा है…';

  @override
  String get revNoRatingYet => 'अभी तक कोई रेटिंग नहीं';

  @override
  String revAgoMinutesV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट पहले',
      one: '1 मिनट पहले',
    );
    return '$_temp0';
  }

  @override
  String revAgoHoursV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घंटे पहले',
      one: '1 घंटा पहले',
    );
    return '$_temp0';
  }

  @override
  String revAgoDaysV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन पहले',
      one: '1 दिन पहले',
    );
    return '$_temp0';
  }

  @override
  String revAgoWeeksV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सप्ताह पहले',
      one: '1 सप्ताह पहले',
    );
    return '$_temp0';
  }

  @override
  String get prodFilterDrafts => 'ड्राफ़्ट';

  @override
  String get prodEmptyDraftsTitle => 'कोई ड्राफ़्ट नहीं';

  @override
  String get prodEmptyDraftsBody =>
      'जिन प्रोडक्ट्स को आप ड्राफ़्ट के रूप में सहेजेंगे वे यहां दिखाई देंगे।';

  @override
  String get prodDeleteTitle => 'इस प्रोडक्ट को हटाएं?';

  @override
  String prodDeleteBody(String title) {
    return '“$title” आपके स्टोर से हटा दिया जाएगा। इसे वापस नहीं लाया जा सकता।';
  }

  @override
  String get prodDeleted => 'प्रोडक्ट हटाया गया';

  @override
  String get prodDeleteFailed =>
      'प्रोडक्ट हटाया नहीं जा सका। पुनः प्रयास करें।';

  @override
  String get prodDeleteProduct => 'प्रोडक्ट हटाएं';

  @override
  String get prodMoreActions => 'और कार्रवाइयां';

  @override
  String get prodRemovePhoto => 'हटाएं';

  @override
  String get prodUploadingPhoto => 'फ़ोटो अपलोड हो रही है…';

  @override
  String get prodPhotoPickFailed =>
      'आपकी फ़ोटो नहीं खुल सकीं। सेटिंग्स में फ़ोटो एक्सेस जांचें और पुनः प्रयास करें।';

  @override
  String get prodPhotoUploadFailed => 'फ़ोटो अपलोड विफल रहा। पुनः प्रयास करें।';

  @override
  String get prodWaitForUpload => 'फ़ोटो अपलोड पूरा होने की प्रतीक्षा करें।';

  @override
  String get prodErrorTitleRequired => 'एक शीर्षक दर्ज करें।';

  @override
  String get prodErrorPriceInvalid => 'एक मान्य मूल्य दर्ज करें।';

  @override
  String get prodErrorStockInvalid => 'एक पूर्ण संख्या दर्ज करें, 0 या अधिक।';

  @override
  String get prodErrorAmountInvalid => 'एक मान्य राशि दर्ज करें।';

  @override
  String get prodErrorFixFields => 'हाइलाइट किए गए फ़ील्ड जांचें।';

  @override
  String get prodOptionAvailable => 'उपलब्ध';

  @override
  String get prodOptionUnavailable => 'अनुपलब्ध';

  @override
  String get prodLoadMoreFailed => 'और प्रोडक्ट लोड नहीं हो सके।';

  @override
  String get snapPickFailed =>
      'कैमरा या आपकी फ़ोटो नहीं खुल सकीं। सेटिंग्स में अनुमतियां जांचें।';

  @override
  String get snapPublishing => 'प्रकाशित हो रहा है…';

  @override
  String get snapAnalyzeFailed =>
      'फ़ोटो का विश्लेषण नहीं हो सका। पुनः प्रयास करें या दूसरी चुनें।';

  @override
  String get ordStatusCancelled => 'रद्द';

  @override
  String get ordStatusRejected => 'अस्वीकृत';

  @override
  String get ordStatusAccepted => 'स्वीकृत';

  @override
  String get ordStatusPickedUp => 'उठाया गया';

  @override
  String get ordStatusOnTheWay => 'रास्ते में';

  @override
  String get ordStatusDelivered => 'डिलीवर हो गया';

  @override
  String get ordMarkPreparing => 'तैयारी शुरू करें';

  @override
  String get ordMarkReadyShort => 'तैयार';

  @override
  String get ordRejectTitle => 'इस ऑर्डर को अस्वीकार करें?';

  @override
  String get ordRejectBody =>
      'ग्राहक को सूचित किया जाएगा। एक कारण चुनें ताकि उन्हें पता चले कि क्या हुआ।';

  @override
  String get ordRejectReasonOutOfStock => 'आइटम स्टॉक में नहीं';

  @override
  String get ordRejectReasonTooBusy => 'स्टोर अभी बहुत व्यस्त है';

  @override
  String get ordRejectReasonClosing => 'स्टोर जल्द बंद हो रहा है';

  @override
  String get ordRejectReasonItemIssue => 'किसी आइटम या कीमत में समस्या';

  @override
  String get ordRejectReasonOther => 'अन्य कारण';

  @override
  String get ordRejectNoteHint => 'ग्राहक के लिए एक नोट जोड़ें (वैकल्पिक)';

  @override
  String get ordRejectConfirm => 'ऑर्डर अस्वीकार करें';

  @override
  String get ordAcceptTitle => 'तैयार होने में कितना समय लगेगा?';

  @override
  String get ordAcceptBody =>
      'ग्राहक इसे ऑर्डर तैयार होने तक के समय के रूप में देखता है।';

  @override
  String ordPrepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट',
      one: '1 मिनट',
    );
    return '$_temp0';
  }

  @override
  String get ordPrepStoreDefault => 'आपका सामान्य समय';

  @override
  String ordAcceptWithTime(String time) {
    return 'स्वीकार करें · $time';
  }

  @override
  String get ordCallCustomer => 'ग्राहक को कॉल करें';

  @override
  String get ordCallRider => 'राइडर को कॉल करें';

  @override
  String get ordCallFailed => 'कॉल शुरू नहीं हो सकी';

  @override
  String ordItemNote(String note) {
    return 'नोट: $note';
  }

  @override
  String get ordDeliveryNotes => 'डिलीवरी नोट्स';

  @override
  String get ordYourEarning => 'आपकी कमाई';

  @override
  String get ordCommission => 'प्लेटफ़ॉर्म कमीशन';

  @override
  String ordReasonLabel(String reason) {
    return 'कारण: $reason';
  }

  @override
  String get ordNotFoundTitle => 'ऑर्डर नहीं मिला';

  @override
  String get ordNotFoundBody =>
      'यह ऑर्डर हटाया जा चुका होगा या किसी अन्य स्टोर का हो सकता है।';

  @override
  String get ordLoadOneFailed => 'यह ऑर्डर लोड नहीं हो सका';

  @override
  String get ordLoadMoreFailed => 'और ऑर्डर लोड नहीं हो सके';

  @override
  String ordBrandDelivery(String brand) {
    return '$brand डिलीवरी';
  }

  @override
  String get ordRiderStatusAssigned => 'राइडर नियुक्त';

  @override
  String get ordRiderStatusHeadingToPickup => 'आपके स्टोर की ओर जा रहा है';

  @override
  String get ordRiderStatusAtPickup => 'आपके स्टोर पर';

  @override
  String get ordRiderStatusHeadingToDropoff => 'ग्राहक की ओर जा रहा है';

  @override
  String get ordEmptyNew => 'अभी कोई नया ऑर्डर नहीं';

  @override
  String get ordEmptyCancelled => 'कोई रद्द या अस्वीकृत ऑर्डर नहीं';

  @override
  String get dashEarningsToday => 'आज की कमाई';

  @override
  String get dashVerifiedStore => 'सत्यापित स्टोर';

  @override
  String notifNewOrderBodyNumber(String number) {
    return 'ऑर्डर #$number';
  }

  @override
  String get notifUpdatesChannelName => 'स्टोर अपडेट';

  @override
  String get notifUpdatesChannelDescription =>
      'ऑर्डर बदलाव, भुगतान, समीक्षाएं और अन्य स्टोर अपडेट';

  @override
  String get notifOrderUpdateTitle => 'ऑर्डर अपडेट';

  @override
  String get notifOrderCancelledTitle => 'ऑर्डर रद्द';

  @override
  String get notifPayoutTitle => 'भुगतान अपडेट';

  @override
  String get notifReviewTitle => 'नई समीक्षा';

  @override
  String get common2ServerError =>
      'हमारे सर्वर में समस्या हो रही है। कृपया कुछ देर बाद पुनः प्रयास करें।';

  @override
  String get common2Offline =>
      'सर्वर तक नहीं पहुंच सके। अपना कनेक्शन जांचें और पुनः प्रयास करें।';

  @override
  String common2CannotOpen(String url) {
    return '$url नहीं खुल सका';
  }

  @override
  String get common2Change => 'बदलें';

  @override
  String get common2Remove => 'हटाएं';

  @override
  String get authSessionExpired =>
      'आपका सत्र समाप्त हो गया है। कृपया फिर से साइन इन करें।';

  @override
  String get authAccountBanned =>
      'यह खाता निलंबित कर दिया गया है। मदद के लिए सहायता से संपर्क करें।';

  @override
  String uiAppTitle(String app) {
    return '$app सेलर';
  }

  @override
  String uiLanguageAppliedBody(String language) {
    return 'ऐप अब $language में है।';
  }

  @override
  String get uiOfflineTitle => 'अभी कनेक्ट नहीं हो सका';

  @override
  String onbPhoneHeroTitleBrand(String app) {
    return '$app पर बेचना शुरू करें';
  }

  @override
  String onbLegalContinuePrefixBrand(String app) {
    return 'जारी रखकर आप $app की ';
  }

  @override
  String onbAgreePrefixBrand(String app) {
    return 'मैं $app की ';
  }

  @override
  String onbLegalSuffixBrand(String app) {
    return '।';
  }

  @override
  String onbCreateKickerBrand(String app) {
    return '$app में आपका स्वागत है';
  }

  @override
  String onbDocsSubtitleBrand(String app) {
    return 'हम $app को सुरक्षित रखने के लिए हर सेलर को सत्यापित करते हैं। आमतौर पर 1–2 कार्यदिवसों में समीक्षा होती है।';
  }

  @override
  String get onbDocGovIdHintFull =>
      'राष्ट्रीय पहचान पत्र, पासपोर्ट या ड्राइविंग लाइसेंस';

  @override
  String get onbOtpResend => 'कोड पुनः भेजें';

  @override
  String onbOtpResendIn(int seconds) {
    return '$seconds सेकंड में कोड पुनः भेजें';
  }

  @override
  String get onbOtpResent => 'हमने आपको एक नया कोड भेजा है।';

  @override
  String get onbRejectedTitle => 'आपके आवेदन में बदलाव की आवश्यकता है';

  @override
  String onbRejectedReason(String reason) {
    return 'कारण: $reason';
  }

  @override
  String get onbRejectedBody =>
      'नीचे चिह्नित वस्तुओं को ठीक करें, फिर दोबारा सबमिट करें।';

  @override
  String get onbDocRejected => 'अस्वीकृत';

  @override
  String onbDocRejectedReason(String reason) {
    return 'अस्वीकृत: $reason। एक नया अपलोड करें।';
  }

  @override
  String get onbDocRejectedNoReason => 'अस्वीकृत। एक नया अपलोड करें।';

  @override
  String get onbReupload => 'फिर से अपलोड करें';

  @override
  String get onbDocInReview => 'समीक्षाधीन';

  @override
  String get onbDocApproved => 'स्वीकृत';

  @override
  String get onbUploading => 'अपलोड हो रहा है…';

  @override
  String get onbDocsViewTitle => 'आपके दस्तावेज़';

  @override
  String get onbDocsViewSubtitle =>
      'आपने सत्यापन के लिए क्या सबमिट किया और प्रत्येक आइटम की स्थिति क्या है।';

  @override
  String get onbDocsLockedNote =>
      'स्वीकृति के बाद दस्तावेज़ बदले नहीं जा सकते। कुछ अपडेट करना हो तो सहायता से संपर्क करें।';

  @override
  String get onbDocsPendingNote =>
      'आपके दस्तावेज़ों की समीक्षा हो रही है। यदि हमारी टीम को बदलाव चाहिए होंगे, तो आप उन्हें यहां अपडेट कर सकेंगे।';

  @override
  String get onbEditBusinessDetails => 'व्यवसाय विवरण संपादित करें';

  @override
  String get onbReviewAutoRefresh =>
      'यह पेज अपने आप अपडेट होता है, और स्वीकृत होते ही हम आपको सूचित करेंगे।';

  @override
  String get onbViewDocuments => 'सबमिट किए गए दस्तावेज़ देखें';

  @override
  String get onbSuspendedTitle => 'आपका स्टोर निलंबित है';

  @override
  String get onbSuspendedBody =>
      'निलंबन के दौरान आप ऑर्डर प्राप्त या अपना स्टोर प्रबंधित नहीं कर सकते। कारण और पुनः सक्रिय करने का तरीका जानने के लिए सहायता से संपर्क करें।';

  @override
  String get onbEmailSupport => 'ईमेल सहायता';

  @override
  String get onbCallSupport => 'सहायता को कॉल करें';

  @override
  String get onbNoSupportContact =>
      'सहायता संपर्क विवरण अभी उपलब्ध नहीं हैं। कृपया बाद में पुनः प्रयास करें।';

  @override
  String get profBankCode => 'बैंक कोड (SWIFT / रूटिंग)';

  @override
  String get profAccountNumberIban => 'खाता नंबर या IBAN';

  @override
  String get profAppearance => 'रूप-रंग';

  @override
  String get profAppearanceSubtitle =>
      'ऐप कैसा दिखे यह चुनें। सिस्टम डिफ़ॉल्ट आपकी डिवाइस सेटिंग का पालन करता है।';

  @override
  String get profAppearanceSystem => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get profAppearanceLight => 'लाइट';

  @override
  String get profAppearanceDark => 'डार्क';

  @override
  String get profLogo => 'लोगो और कवर फ़ोटो';

  @override
  String get profUploadLogo => 'लोगो अपलोड करें';

  @override
  String get profAddCover => 'कवर फ़ोटो जोड़ें (वैकल्पिक)';

  @override
  String get profAcceptingOrders => 'ऑर्डर स्वीकार करना';

  @override
  String get profAcceptingOrdersOn =>
      'ख़रीदार आपके स्टोर से ऑर्डर दे सकते हैं।';

  @override
  String get profAcceptingOrdersOff =>
      'रोका गया — ख़रीदार नए ऑर्डर नहीं दे सकते।';

  @override
  String get profPrepTime => 'तैयारी का समय';

  @override
  String get profPrepTimeHint =>
      'ऑर्डर पिकअप के लिए तैयार होने से पहले आपको आमतौर पर कितना समय चाहिए।';

  @override
  String profMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get prodOptStock => 'स्टॉक';

  @override
  String get prodOptStockHint => 'ट्रैक न करने के लिए खाली छोड़ें';

  @override
  String get prodOptStockInvalid =>
      '0 से 100000 तक एक पूर्ण संख्या दर्ज करें, या खाली छोड़ें';

  @override
  String get prodOptOutOfStock => 'स्टॉक ख़त्म';

  @override
  String prodOptStockLeft(int count) {
    return '$count बचे';
  }

  @override
  String get hoursTitle => 'कार्य समय';

  @override
  String get hoursSetSwitch => 'कार्य समय सेट करें';

  @override
  String get hoursSetSwitchOn =>
      'ख़रीदार केवल तभी ऑर्डर दे सकते हैं जब आप खुले हों।';

  @override
  String get hoursSetSwitchOff =>
      'सेट नहीं — आपका स्टोर हमेशा खुला माना जाता है।';

  @override
  String get hoursOpen => 'खुला';

  @override
  String get hoursClosed => 'बंद';

  @override
  String get hoursClosedAllDay => 'पूरे दिन बंद';

  @override
  String get hoursOpen24 => '24 घंटे खुला';

  @override
  String get hoursAddRange => 'समय जोड़ें';

  @override
  String get hoursRemoveRange => 'यह समय हटाएं';

  @override
  String get hoursCopyToAll => 'सभी दिनों में कॉपी करें';

  @override
  String hoursCopiedToAll(String day) {
    return '$day का समय अब हर दिन पर लागू होगा।';
  }

  @override
  String get hoursOpens => 'खुलता है';

  @override
  String get hoursCloses => 'बंद होता है';

  @override
  String hoursRangeNextDay(String range) {
    return '$range (अगले दिन)';
  }

  @override
  String get hoursNextDayShort => 'अगला दिन';

  @override
  String hoursMaxRanges(int count) {
    return 'एक दिन में अधिकतम $count समय सीमाएं।';
  }

  @override
  String get hoursErrOverlap =>
      'यह समय इस दिन की किसी अन्य सीमा से टकरा रहा है।';

  @override
  String hoursErrTooMany(int count) {
    return 'एक दिन में अधिकतम $count समय सीमाएं हो सकती हैं।';
  }

  @override
  String get hoursFixErrors => 'सहेजने से पहले हाइलाइट किए गए समय ठीक करें।';

  @override
  String get hoursSaved => 'कार्य समय अपडेट हो गया।';

  @override
  String get hoursDiscardTitle => 'बदलाव रद्द करें?';

  @override
  String get hoursDiscardBody => 'कार्य समय में आपके बदलाव सहेजे नहीं गए हैं।';

  @override
  String get hoursDiscard => 'रद्द करें';

  @override
  String get hoursKeepEditing => 'संपादन जारी रखें';

  @override
  String hoursTimezone(String zone) {
    return 'समय $zone समय में हैं।';
  }

  @override
  String get hoursPauseHint =>
      'रोकने से कार्य समय के दौरान भी नए ऑर्डर रुक जाते हैं।';

  @override
  String get hoursSummaryNotSet => 'सेट नहीं · हमेशा खुला';

  @override
  String hoursSummaryToday(String hours) {
    return 'आज $hours';
  }

  @override
  String get hoursSummaryClosedToday => 'आज बंद';

  @override
  String hoursSummaryClosedDays(String days) {
    return 'बंद $days';
  }

  @override
  String get hoursSummaryAlwaysOpen => '24 घंटे, हर दिन खुला';

  @override
  String get hoursStatusPaused => 'रोका गया';

  @override
  String get hoursStatusPausedBody => 'नए ऑर्डर नहीं ले रहा';

  @override
  String hoursUntil(String time) {
    return '$time तक';
  }

  @override
  String hoursOpensAt(String time) {
    return '$time पर खुलता है';
  }

  @override
  String get hoursNoSetHours => 'कोई समय सेट नहीं';

  @override
  String get hoursManage => 'प्रबंधित करें';

  @override
  String get ledgerTypeRefundClawback => 'ग्राहक को रिफंड';

  @override
  String ledgerRefundOf(String amount) {
    return '$amount रिफंड में आपका हिस्सा';
  }

  @override
  String get ledgerSubtitleWithRefunds => 'हर कमाई, रिफंड, रिवर्सल और भुगतान';

  @override
  String get ordMoneyCustomerPaid => 'ग्राहक ने भुगतान किया';

  @override
  String get ordMoneyYourPayout => 'आपका भुगतान';

  @override
  String get ordMoneyPayment => 'भुगतान';

  @override
  String get ordMoneyRefundedFull => 'ग्राहक को रिफंड किया गया';

  @override
  String get ordMoneyRefundedPartly => 'ग्राहक को आंशिक रूप से रिफंड किया गया';

  @override
  String get ordMoneyStatusPaid => 'भुगतान हो गया';

  @override
  String get ordMoneyStatusRefunded => 'रिफंड किया गया';

  @override
  String get ordMoneyStatusFailed => 'भुगतान विफल';

  @override
  String get ordMoneyStatusCollect => 'डिलीवरी पर वसूलें';

  @override
  String get ordMoneyStatusPending => 'भुगतान का इंतज़ार';

  @override
  String get ordMoneyFundedByYou => 'आपके द्वारा वहन किया गया';

  @override
  String get ordMoneyFundedByPlatform => 'प्लेटफ़ॉर्म द्वारा वहन किया गया';

  @override
  String get ordMoneyCofunded => 'साझा वहन';

  @override
  String get ordMoneyNotEarned => 'कमाई नहीं हुई';

  @override
  String get ordMoneyNotEarnedRejected =>
      'आपने इस ऑर्डर को अस्वीकार किया, इसलिए आपको कुछ भी क्रेडिट नहीं किया गया।';

  @override
  String get ordMoneyNotEarnedCancelled =>
      'यह ऑर्डर रद्द हो गया, इसलिए आपको कुछ भी क्रेडिट नहीं किया गया।';

  @override
  String get ordMoneyItems => 'आइटम';

  @override
  String get ordMoneyShopDiscount => 'आपके द्वारा दी गई छूट';

  @override
  String ordMoneyCommissionRate(String rate) {
    return 'कमीशन ($rate%)';
  }

  @override
  String get ordMoneyRefundShare => 'आपकी कमाई से लिया गया रिफंड';

  @override
  String get ordMoneyAfterRefunds => 'रिफंड के बाद भुगतान';

  @override
  String ordMoneyPlatformNote(String amount) {
    return 'छूट का $amount प्लेटफ़ॉर्म ने दिया, और डिलीवरी फीस डिलीवरी को जाती है — इनमें से कोई भी आपके भुगतान से नहीं कटता।';
  }

  @override
  String get ordMoneyDeliveryNote =>
      'डिलीवरी फीस डिलीवरी को जाती है और यह आपके भुगतान का हिस्सा नहीं है।';

  @override
  String get ordTlTitle => 'टाइमलाइन';

  @override
  String get ordTlPlaced => 'ऑर्डर दिया गया';

  @override
  String get ordTlAccepted => 'स्वीकृत';

  @override
  String get ordTlReady => 'पिकअप के लिए तैयार';

  @override
  String get ordTlPickedUp => 'राइडर द्वारा पिक अप किया गया';

  @override
  String get ordTlDelivered => 'डिलीवर हुआ';

  @override
  String get ordTlCancelled => 'रद्द';

  @override
  String get ordTlRejected => 'अस्वीकृत';

  @override
  String ordTlPrepTook(int minutes) {
    return '$minutes मिनट में तैयार हुआ';
  }

  @override
  String get ordPrepCustom => 'अन्य';

  @override
  String get ordPrepCustomHint => 'मिनट';

  @override
  String get ordPrepCustomSuffix => 'मिनट';

  @override
  String ordPrepCustomInvalid(int max) {
    return '1 से $max मिनट के बीच दर्ज करें';
  }

  @override
  String get alarmChannelName => 'नया ऑर्डर अलार्म';

  @override
  String get alarmChannelDescription =>
      'नए ऑर्डर के लिए तेज़, बार-बार बजने वाला अलर्ट';

  @override
  String get alarmNewOrderTitle => 'नया ऑर्डर!';

  @override
  String alarmNewOrdersTitle(int count) {
    return '$count नए ऑर्डर!';
  }

  @override
  String get alarmBody =>
      'एक ग्राहक इंतज़ार कर रहा है। अलार्म रोकने के लिए इसे स्वीकार या अस्वीकार करें।';

  @override
  String get alarmOpenOrder => 'ऑर्डर खोलें';

  @override
  String get alarmSilence => 'शांत करें';

  @override
  String get alarmSettingsTitle => 'ऑर्डर अलार्म';

  @override
  String get alarmSettingsIntro =>
      'ऐप खुला होने पर यह आपको नए ऑर्डर के बारे में कैसे सचेत करता है।';

  @override
  String get alarmSettingsEnabled => 'नए ऑर्डर पर बजाएं';

  @override
  String get alarmSettingsEnabledBody =>
      'जब तक आप ऑर्डर स्वीकार, अस्वीकार या नहीं खोलते, तब तक यह फुल-स्क्रीन अलर्ट के साथ तेज़, बार-बार बजने वाली आवाज़ चलाता है।';

  @override
  String get alarmSettingsSound => 'आवाज़';

  @override
  String get alarmSoundBell => 'तेज़ घंटी';

  @override
  String get alarmSoundChime => 'चाइम';

  @override
  String get alarmSettingsVolume => 'वॉल्यूम';

  @override
  String get alarmSettingsTest => 'टेस्ट';

  @override
  String get alarmSettingsVibrate => 'वाइब्रेट';

  @override
  String get alarmSettingsKeepAwake => 'ऐप खुला होने पर स्क्रीन चालू रखें';

  @override
  String get alarmSettingsKeepAwakeBody =>
      'जब तक आपका स्टोर ऑर्डर ले रहा है और ऐप खुला है, स्क्रीन चालू रहती है।';

  @override
  String get alarmSettingsBackgroundNote =>
      'जब ऐप बंद होता है, तो नए ऑर्डर सूचना के रूप में आते हैं। कोई भी ऑर्डर न छूटे, इसके लिए इस ऐप के लिए सूचनाओं की अनुमति चालू रखें।';

  @override
  String get busyButton => 'व्यस्त हैं?';

  @override
  String busyBadge(int minutes) {
    return '+$minutes मिनट';
  }

  @override
  String get busyTitle => 'अभी बहुत व्यस्त हैं?';

  @override
  String get busyBody =>
      'नए ऑर्डर से थोड़ा ब्रेक लें या खुद को ज़्यादा तैयारी का समय दें। दोनों अपने आप खत्म हो जाते हैं।';

  @override
  String get busySwitchOff =>
      'आपका स्टोर स्टोर सेटिंग्स में रोका गया है। वहां से ऑर्डर फिर से चालू करें।';

  @override
  String busyPausedUntil(String time) {
    return 'रोका गया · $time पर वापस';
  }

  @override
  String get busyResumeNow => 'अभी फिर से शुरू करें';

  @override
  String get busyPauseHeader => 'इतने समय के लिए नए ऑर्डर रोकें';

  @override
  String busyPauseMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get busyPauseTomorrow => 'कल खुलने तक';

  @override
  String get busyPrepTitle => 'व्यस्त मोड';

  @override
  String get busyPrepBody =>
      'अगले एक घंटे के लिए अपने तैयारी के समय में 15 मिनट जोड़ें।';

  @override
  String busyPrepActive(int minutes, String time) {
    return '$time तक +$minutes मिनट तैयारी का समय';
  }

  @override
  String get busyPrepStart => '+15 मिनट';

  @override
  String get busyPrepEnd => 'खत्म करें';

  @override
  String get insTitle => 'इनसाइट';

  @override
  String get insEntryBody => 'बिक्री, सबसे ज़्यादा बिकने वाले और व्यस्त समय';

  @override
  String get insRangeToday => 'आज';

  @override
  String get insRange7d => '7 दिन';

  @override
  String get insRange30d => '30 दिन';

  @override
  String get insRangeCustom => 'कस्टम';

  @override
  String get insRangeTooLong => 'अधिकतम 92 दिनों की अवधि चुनें';

  @override
  String get insSales => 'बिक्री';

  @override
  String get insOrders => 'ऑर्डर';

  @override
  String get insAvgOrder => 'औसत ऑर्डर';

  @override
  String get insEarnings => 'आपकी कमाई';

  @override
  String get insSalesByDay => 'दिन के अनुसार बिक्री';

  @override
  String get insOrdersByHour => 'घंटे के अनुसार ऑर्डर';

  @override
  String insBestDay(String day, String amount) {
    return 'सबसे अच्छा दिन: $day · $amount';
  }

  @override
  String insOrdersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ऑर्डर',
      one: '1 ऑर्डर',
    );
    return '$_temp0';
  }

  @override
  String get insOperations => 'संचालन';

  @override
  String get insAcceptance => 'स्वीकृति दर';

  @override
  String get insPrepTime => 'औसत तैयारी समय';

  @override
  String insMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get insCancellation => 'रद्द या अस्वीकृत';

  @override
  String get insOrdersPlaced => 'मिले ऑर्डर';

  @override
  String get insBusyTimes => 'व्यस्त समय';

  @override
  String get insTopItems => 'सबसे ज़्यादा बिकने वाले';

  @override
  String insSoldQty(int qty) {
    return '$qty बिके';
  }

  @override
  String get insRatings => 'रेटिंग';

  @override
  String insReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समीक्षाएं',
      one: '1 समीक्षा',
    );
    return '$_temp0';
  }

  @override
  String get insNoSales => 'इस अवधि में कोई बिक्री नहीं।';

  @override
  String get insNoReviews => 'इस अवधि में कोई समीक्षा नहीं।';

  @override
  String get insEmptyTitle => 'अभी दिखाने के लिए कुछ नहीं';

  @override
  String get insEmptyBody =>
      'जैसे ही इस अवधि के ऑर्डर आएंगे, आंकड़े यहां दिखेंगे।';

  @override
  String get insLoadFailed => 'इनसाइट लोड नहीं हो सके';

  @override
  String get accountDeleteTitle => 'खाता हटाएं';

  @override
  String accountDeleteIntro(int days) {
    return 'पुष्टि करने के $days दिन बाद आपका खाता हटा दिया जाता है। तब तक आप साइन इन करके इसे रद्द कर सकते हैं।';
  }

  @override
  String get accountDeleteIntroNow =>
      'पुष्टि करने के कुछ समय बाद आपका खाता हटा दिया जाता है।';

  @override
  String get accountDeleteWhatGoes => 'हम क्या हटाते हैं';

  @override
  String get accountDeleteWhatStays => 'हम क्या रखते हैं';

  @override
  String get accountDeleteBlockedTitle => 'पहले इन्हें पूरा करें';

  @override
  String accountDeleteWalletWarning(String amount) {
    return 'आपके वॉलेट में अभी भी $amount है। खाता हटाने पर यह राशि खत्म हो जाएगी और बाद में इसे वापस नहीं किया जा सकता।';
  }

  @override
  String get accountDeleteWalletConsent =>
      'मुझे पता है कि मेरा वॉलेट बैलेंस खत्म हो जाएगा';

  @override
  String get accountDeleteReasonLabel => 'आप क्यों जा रहे हैं? (वैकल्पिक)';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'पुष्टि के लिए $word टाइप करें';
  }

  @override
  String get accountDeleteConfirmWord => 'DELETE';

  @override
  String get accountDeleteButton => 'मेरा खाता हटाएं';

  @override
  String get accountDeleteCodeTitle => 'पुष्टि करें कि यह आप हैं';

  @override
  String accountDeleteCodeBody(String phone) {
    return '$phone पर भेजा गया 6 अंकों का कोड डालें।';
  }

  @override
  String get accountDeleteCodeButton => 'पुष्टि करें और हटाएं';

  @override
  String get accountDeletePendingTitle => 'हटाने की प्रक्रिया तय हो गई';

  @override
  String accountDeletePendingBody(String date) {
    return 'आपका खाता $date को हटा दिया जाएगा। तब तक आप अपना मन बदल सकते हैं।';
  }

  @override
  String get accountDeleteCancelButton => 'हटाना रद्द करें';

  @override
  String get accountDeleteCancelled =>
      'हटाना रद्द कर दिया गया। आपका खाता सक्रिय रहेगा।';

  @override
  String accountDeleteScheduledToast(String date) {
    return 'आपका खाता $date को हटा दिया जाएगा। रद्द करने के लिए उससे पहले साइन इन करें।';
  }

  @override
  String get accountDeleteReauthNeeded =>
      'दोबारा साइन इन करके पुष्टि करें कि यह आप हैं।';

  @override
  String get accountDeletePromptTitle => 'आपका खाता हटाने के लिए तय है';

  @override
  String accountDeletePromptBody(String date) {
    return 'इसे $date को हटा दिया जाएगा। क्या आप इसे रखना चाहते हैं?';
  }

  @override
  String get accountDeleteKeepButton => 'मेरा खाता रखें';

  @override
  String get accountDeleteContinueButton => 'हटाना जारी रखें';

  @override
  String get accountDeleteLoadFailed =>
      'आपके खाते का विवरण लोड नहीं हो सका। अपना कनेक्शन जांचें और फिर कोशिश करें।';

  @override
  String get accountDeleteWalletTitle => 'वॉलेट';

  @override
  String get profDeleteAccount => 'खाता हटाएं';

  @override
  String get authPhoneInUseOtherAccount =>
      'यह फ़ोन नंबर किसी और खाते का है जो अलग तरीके से साइन इन करता है। उसी तरीके से साइन इन करें, या कोई और नंबर इस्तेमाल करें।';

  @override
  String get authEmailInUseOtherAccount =>
      'यह ईमेल किसी और खाते का है जो अलग तरीके से साइन इन करता है। इसके बजाय उसी तरीके से साइन इन करें (जैसे अपने फ़ोन नंबर से)।';

  @override
  String get pushPrimerTitle => 'नए ऑर्डर न चूकें';

  @override
  String get pushPrimerBody =>
      'सूचनाएं चालू करें ताकि ऐप बंद होने पर भी नए ऑर्डर आप तक पहुंचें। ग्राहक आपके स्वीकार करने का इंतज़ार कर रहे हैं।';

  @override
  String get pushPrimerAllow => 'सूचनाएं चालू करें';

  @override
  String get pushPrimerLater => 'अभी नहीं';

  @override
  String get bankStatusVerified => 'सत्यापित';

  @override
  String get bankStatusPending => 'समीक्षा लंबित';

  @override
  String get bankStatusRejected => 'अस्वीकृत';

  @override
  String get bankFirstNotice =>
      'वह खाता जोड़ें जहां आपका भुगतान जाना चाहिए। हम पहले भुगतान से पहले इसे सत्यापित करते हैं।';

  @override
  String get bankPendingNotice =>
      'हम इस खाते को सत्यापित कर रहे हैं। सत्यापित होने के बाद आप भुगतान का अनुरोध कर सकते हैं।';

  @override
  String get bankRejectedNotice =>
      'यह खाता सत्यापित नहीं हो सका। विवरण जांचें और उन्हें फिर से सेव करें।';

  @override
  String get bankReverifyNotice =>
      'इन विवरणों को बदलने पर खाता फिर से सत्यापन के लिए भेजा जाता है। दोबारा सत्यापित होने तक भुगतान रुक जाते हैं।';

  @override
  String get bankSavedReverify =>
      'सेव हो गया। अगले भुगतान से पहले आपका नया खाता सत्यापित किया जाएगा।';

  @override
  String get earnNoBankNotice => 'निकालने के लिए बैंक खाता जोड़ें';

  @override
  String get earnBankPendingNotice =>
      'आपका बैंक खाता सत्यापित किया जा रहा है — सत्यापित होने के बाद निकासी खुलेगी';

  @override
  String get earnBankRejectedNotice =>
      'आपका बैंक खाता सत्यापित नहीं हो सका — निकालने के लिए इसे अपडेट करें';

  @override
  String get earnRefunds30Days => 'वापस लिए गए रिफंड · पिछले 30 दिन';

  @override
  String get helpSection => 'मदद';

  @override
  String get helpSupport => 'मदद और सपोर्ट';

  @override
  String get helpBody =>
      'ऑर्डर, भुगतान या आपके स्टोर के बारे में सवाल हैं? संपर्क करें।';

  @override
  String get helpTerms => 'सेवा की शर्तें';

  @override
  String get helpPrivacy => 'गोपनीयता नीति';

  @override
  String get quickAvailableLabel => 'ऑर्डर के लिए उपलब्ध';

  @override
  String quickBackAt(String time) {
    return 'बिक चुका · $time पर वापस';
  }

  @override
  String get quickSoldOutBadge => 'बिक चुका है';

  @override
  String get quickLockedBadge => 'बिक्री से हटाया गया';

  @override
  String get quickLockedTitle => 'प्लेटफ़ॉर्म द्वारा बिक्री से हटाया गया';

  @override
  String get quickLockedBody =>
      'प्लेटफ़ॉर्म ने इस प्रोडक्ट को बिक्री से हटा दिया है। आप इसे अब भी संपादित कर सकते हैं, लेकिन इसे वापस बिक्री पर केवल सपोर्ट ही ला सकता है।';

  @override
  String quickLockedReason(String reason) {
    return 'कारण: $reason. इसे वापस बिक्री पर लाने के लिए सपोर्ट से संपर्क करें।';
  }

  @override
  String get quickMarkSoldOut => 'बिक चुका चिह्नित करें';

  @override
  String get quickMarkSoldOutBody => 'जब तक आप इसे फिर से चालू न करें';

  @override
  String get quickSoldOutToday => 'कल तक बिक चुका';

  @override
  String get quickSoldOutTodayBody =>
      'जब आप कल खोलेंगे तो यह अपने आप वापस आ जाएगा';

  @override
  String get quickMarkAvailable => 'उपलब्ध चिह्नित करें';

  @override
  String get quickOptionOn => 'विकल्प उपलब्ध';

  @override
  String get quickOptionOff => 'विकल्प बिक चुका';

  @override
  String get quickRestockTitle => 'इसे वापस बिक्री पर लाएं?';

  @override
  String get quickRestockBody =>
      'आपने उस प्रोडक्ट में स्टॉक जोड़ा जो स्टॉक ख़त्म के रूप में चिह्नित है। ग्राहकों को फिर से ऑर्डर करने देने के लिए इसे सक्रिय करें।';

  @override
  String get quickRestockKeep => 'स्टॉक ख़त्म रहने दें';

  @override
  String get quickRestockActivate => 'सक्रिय करें';

  @override
  String get quickSearchHint => 'प्रोडक्ट या SKU खोजें';

  @override
  String get quickSearchEmptyTitle => 'कोई मेल खाता प्रोडक्ट नहीं';

  @override
  String get quickSearchEmptyBody => 'कोई और नाम या SKU आज़माएं।';

  @override
  String get quickStockUntracked => 'स्टॉक ट्रैक नहीं किया गया';

  @override
  String get quickTrackStock => 'स्टॉक ट्रैक करें';

  @override
  String get quickTrackStockOn =>
      'गिनती शून्य होने पर यह अपने आप बिक चुका हो जाता है।';

  @override
  String get quickTrackStockOff =>
      'कोई गिनती नहीं रखी जाती — जब तक आप इसे बिक चुका चिह्नित न करें, यह उपलब्ध रहता है।';

  @override
  String zoneInside(String zone) {
    return 'डिलीवरी ज़ोन: $zone';
  }

  @override
  String get zoneOutside =>
      'यह पता हमारे डिलीवरी ज़ोन के बाहर है, इसलिए हो सकता है ग्राहकों को अभी आपका स्टोर न दिखे।';

  @override
  String get engRevMore => 'और';

  @override
  String get engRevReport => 'समीक्षा रिपोर्ट करें';

  @override
  String get engRevReported => 'रिपोर्ट की गई';

  @override
  String get engRevHiddenByTeam =>
      'हमारी टीम ने इसे छिपा दिया है — ग्राहकों को यह नहीं दिखती और यह आपकी रेटिंग में नहीं गिनी जाती।';

  @override
  String get engRevReportTitle => 'इस समीक्षा की रिपोर्ट करें';

  @override
  String get engRevReportBody =>
      'हमारी टीम हर रिपोर्ट की जांच करती है। नियम तोड़ने वाली समीक्षाएं छिपा दी जाती हैं।';

  @override
  String get engRevReportNoteHint => 'हमारी टीम के लिए विवरण जोड़ें (वैकल्पिक)';

  @override
  String get engRevReportSend => 'रिपोर्ट भेजें';

  @override
  String get engRevReportedTitle => 'रिपोर्ट भेज दी गई';

  @override
  String get engRevReportedBody => 'शुक्रिया — हमारी टीम इसे देखेगी।';

  @override
  String get engRevReasonSpam => 'स्पैम या विज्ञापन';

  @override
  String get engRevReasonOffensive => 'आपत्तिजनक या अपमानजनक';

  @override
  String get engRevReasonFake => 'फ़र्ज़ी या भ्रामक';

  @override
  String get engRevReasonIrrelevant =>
      'यह मेरे स्टोर या प्रोडक्ट के बारे में नहीं है';

  @override
  String get engRevReasonPersonalInfo => 'व्यक्तिगत जानकारी शेयर करता है';

  @override
  String get engRevReasonOther => 'कुछ और';

  @override
  String get rxAdd => 'जोड़ें';

  @override
  String get rxAddUnavailable => 'ऐसी दवा जोड़ें जो आप सप्लाई नहीं कर सकते';

  @override
  String get rxAlreadyVerified =>
      'यह प्रिस्क्रिप्शन पहले से सत्यापित है। ऑर्डर में जाकर इसे स्वीकार करें।';

  @override
  String get rxApprove => 'प्रिस्क्रिप्शन ठीक है';

  @override
  String get rxApprovedBefore => 'पहले स्वीकृत';

  @override
  String get rxBuildQuote => 'कोटेशन बनाएं';

  @override
  String get rxCurrentQuote => 'मौजूदा कोटेशन';

  @override
  String get rxDeskTitle => 'प्रिस्क्रिप्शन';

  @override
  String get rxEmptyQuoted => 'आपके भेजे कोटेशन यहां दिखेंगे।';

  @override
  String get rxEmptyRequests => 'अभी कोई कोटेशन अनुरोध नहीं है।';

  @override
  String get rxEmptyVerify =>
      'कोई ऑर्डर प्रिस्क्रिप्शन जांच का इंतज़ार नहीं कर रहा।';

  @override
  String rxInsteadOf(String name) {
    return '$name की जगह';
  }

  @override
  String get rxLess => 'एक कम';

  @override
  String get rxLineUnavailable => 'उपलब्ध नहीं';

  @override
  String get rxMarkSubstitute => 'इसका विकल्प…';

  @override
  String get rxMore => 'एक और';

  @override
  String get rxNearbyBadge => 'आस-पास';

  @override
  String get rxNewBadge => 'नया';

  @override
  String get rxNewQuote => 'नया कोटेशन भेजें';

  @override
  String get rxNoFiles => 'कोई पेज अपलोड नहीं किया गया।';

  @override
  String get rxNoLongerPending =>
      'इस प्रिस्क्रिप्शन पर अब कोई कार्रवाई ज़रूरी नहीं है।';

  @override
  String get rxNotSubstitute => 'विकल्प नहीं';

  @override
  String rxOpenPage(int number) {
    return 'पेज $number खोलें';
  }

  @override
  String get rxOrderItems => 'ऑर्डर में आइटम';

  @override
  String get rxOrderPrescriptions => 'प्रिस्क्रिप्शन';

  @override
  String get rxOrderRejected =>
      'ऑर्डर अस्वीकार किया गया। ग्राहक को रिफंड कर दिया गया है।';

  @override
  String rxPatientAge(int years) {
    return '$years साल';
  }

  @override
  String get rxPatientCustomer => 'ग्राहक';

  @override
  String get rxProductRequires => 'प्रिस्क्रिप्शन आवश्यक';

  @override
  String get rxProductRequiresHelp =>
      'ग्राहकों को प्रिस्क्रिप्शन अटैच करना ज़रूरी है, और ऑर्डर स्वीकार करने से पहले आप इसे जांचते हैं।';

  @override
  String get rxQuoteAcceptedBadge => 'ऑर्डर किया गया';

  @override
  String get rxQuoteDeclinedBadge => 'अस्वीकार किया गया';

  @override
  String get rxQuoteExpiredBadge => 'एक्सपायर हो गया';

  @override
  String get rxQuoteNotesHint => 'ग्राहक के लिए नोट (वैकल्पिक)';

  @override
  String get rxQuoteSent => 'ग्राहक को कोटेशन भेज दिया गया।';

  @override
  String get rxQuoteSentBadge => 'कोटेशन भेजा गया';

  @override
  String get rxReject => 'अस्वीकार करें';

  @override
  String get rxRejectAlsoPrescription =>
      'प्रिस्क्रिप्शन भी अस्वीकार कर दी जाती है और ग्राहक को इसे फिर से अपलोड करने को कहा जाता है।';

  @override
  String get rxRejectConfirm => 'अस्वीकार करें';

  @override
  String get rxRejectNote => 'ग्राहक के लिए नोट (वैकल्पिक)';

  @override
  String get rxRejectNoteRequired => 'कारण बताएं (ज़रूरी)';

  @override
  String get rxRejectTitle => 'आप इसे क्यों अस्वीकार कर रहे हैं?';

  @override
  String get rxRejectedBadge => 'अस्वीकृत';

  @override
  String get rxRemoveLine => 'हटाएं';

  @override
  String get rxRequestRejected =>
      'प्रिस्क्रिप्शन अस्वीकार की गई। ग्राहक को इसे फिर से अपलोड करने को कहा जाता है।';

  @override
  String rxRequestTitle(int id) {
    return 'प्रिस्क्रिप्शन #$id';
  }

  @override
  String get rxSearchProducts => 'अपने प्रोडक्ट खोजें';

  @override
  String get rxSendQuote => 'कोटेशन भेजें';

  @override
  String rxSendQuoteTotal(String total) {
    return 'कोटेशन भेजें · $total';
  }

  @override
  String get rxSubstituteFor => 'किस निर्धारित दवा की जगह लेता है?';

  @override
  String get rxSubstituteHint => 'जैसे Augmentin 625';

  @override
  String get rxTabQuoted => 'कोटेशन भेजा गया';

  @override
  String get rxTabRequests => 'कोटेशन अनुरोध';

  @override
  String get rxTabVerify => 'जांचने के लिए';

  @override
  String get rxUnavailableHint => 'दवा का नाम';

  @override
  String get rxVerified =>
      'प्रिस्क्रिप्शन सत्यापित। अब आप ऑर्डर स्वीकार कर सकते हैं।';

  @override
  String get rxVerifiedBadge => 'सत्यापित';

  @override
  String get rxVerifyBadge => 'प्रिस्क्रिप्शन जांचें';

  @override
  String get rxVerifyCta => 'प्रिस्क्रिप्शन जांचें';

  @override
  String get rxVerifyTitle => 'प्रिस्क्रिप्शन जांचें';

  @override
  String get ordMoneyTaxYouRemit =>
      'वसूला गया टैक्स (आप इसे टैक्स विभाग को देते हैं)';

  @override
  String get ordMoneyTaxPlatformRemits =>
      'कीमत में शामिल टैक्स (प्लेटफ़ॉर्म इसे देता है)';

  @override
  String get supportTicketsTitle => 'मेरे सपोर्ट अनुरोध';

  @override
  String get supportNewTicket => 'नया अनुरोध';

  @override
  String get supportTicketsEmptyBody =>
      'अभी तक कोई सपोर्ट अनुरोध नहीं है। ऑर्डर, भुगतान, आपके प्रोडक्ट या आपके खाते के बारे में हमसे पूछें — हम यहीं जवाब देंगे।';

  @override
  String get supportLoadFailed =>
      'हम इसे लोड नहीं कर सके। अपना कनेक्शन जांचें और फिर कोशिश करें।';

  @override
  String get supportRetry => 'फिर कोशिश करें';

  @override
  String get supportShowMore => 'और दिखाएं';

  @override
  String get supportNewTitle => 'सपोर्ट से संपर्क करें';

  @override
  String get supportWhatAbout => 'यह किस बारे में है?';

  @override
  String supportAboutOrder(String number) {
    return 'ऑर्डर $number के बारे में';
  }

  @override
  String get supportMessageLabel => 'समस्या बताएं';

  @override
  String get supportMessageHint => 'हमें बताएं क्या हुआ। फोटो मदद करती हैं।';

  @override
  String get supportAddPhoto => 'फोटो जोड़ें';

  @override
  String get supportRemovePhoto => 'फोटो हटाएं';

  @override
  String get supportSend => 'भेजें';

  @override
  String get supportSendRequest => 'अनुरोध भेजें';

  @override
  String get supportMessageTooShort =>
      'कृपया थोड़ा और लिखें ताकि हम मदद कर सकें।';

  @override
  String get supportChooseCategory => 'चुनें कि आपका अनुरोध किस बारे में है।';

  @override
  String get supportSendFailed => 'हम वह नहीं भेज सके। फिर कोशिश करें।';

  @override
  String get supportReplyHint => 'जवाब लिखें…';

  @override
  String get supportClose => 'बंद करें';

  @override
  String get supportReopen => 'फिर से खोलें';

  @override
  String get supportClosedNote =>
      'यह अनुरोध बंद है। अगर अब भी मदद चाहिए तो इसे फिर से खोलें।';

  @override
  String get supportYou => 'आप';

  @override
  String get supportAgent => 'सपोर्ट';

  @override
  String get supportStatusOpen => 'सपोर्ट का इंतज़ार';

  @override
  String get supportStatusPending => 'सपोर्ट ने जवाब दिया';

  @override
  String get supportStatusResolved => 'हल हो गया';

  @override
  String get supportStatusClosed => 'बंद';

  @override
  String get alarmBackgroundNoteAndroid =>
      'ऐप के बैकग्राउंड में होने पर, नया ऑर्डर लॉक स्क्रीन पर भी (ऑर्डर के विवरण के बिना) 3 मिनट तक अलार्म सूचना के रूप में बजता है। इस ऐप के लिए सूचनाओं की अनुमति चालू रखें और बैटरी ऑप्टिमाइज़ेशन बंद रखें।';

  @override
  String get alarmBackgroundNoteIos =>
      'ऐप के बैकग्राउंड में होने या फ़ोन लॉक होने पर, आईफोन नए ऑर्डर की आवाज़ टाइम-सेंसिटिव सूचना के रूप में सिर्फ़ एक बार बजाता है; यह लगातार नहीं बज सकता। सूचनाओं और टाइम-सेंसिटिव अलर्ट को अनुमति दी रखें, और स्टोर खुला रहने के दौरान ऐप को काउंटर पर खुला रखें।';

  @override
  String get alarmBatteryPromptTitle => 'नए ऑर्डर न चूकें';

  @override
  String get alarmBatteryPromptBody =>
      'फ़ोन के निष्क्रिय रहने के दौरान बैटरी बचाने के लिए Android ऑर्डर अलर्ट में देरी कर सकता है। ऐप को बैटरी पाबंदियों के बिना चलने की अनुमति दें ताकि नए ऑर्डर तुरंत बजें।';

  @override
  String get alarmBatteryPromptAllow => 'अनुमति दें';

  @override
  String get alarmBatteryPromptLater => 'अभी नहीं';

  @override
  String get alarmBgTitle => 'नया ऑर्डर';

  @override
  String get alarmBgBody =>
      'एक ग्राहक इंतज़ार कर रहा है। इसे स्वीकार या अस्वीकार करने के लिए ऐप खोलें।';

  @override
  String get alarmOpen => 'खोलें';

  @override
  String get alarmReadyTitle => 'हो सकता है अलार्म सुनाई न दे';

  @override
  String get alarmReadyNotifications =>
      'इस ऐप के लिए सूचनाएं बंद हैं, इसलिए नए ऑर्डर चुपचाप आते हैं।';

  @override
  String get alarmReadyChannel =>
      '\"नया ऑर्डर अलार्म\" सूचनाएं म्यूट या बंद हैं।';

  @override
  String get alarmReadyBattery =>
      'फ़ोन के निष्क्रिय रहने के दौरान बैटरी ऑप्टिमाइज़ेशन नए ऑर्डर अलर्ट में देरी कर सकता है।';

  @override
  String get alarmReadyFullScreen =>
      'फुल-स्क्रीन अलर्ट बंद हैं, इसलिए अलार्म लॉक फ़ोन की स्क्रीन रोशन नहीं कर सकता।';

  @override
  String get alarmReadyFix => 'ठीक करें';

  @override
  String get alarmShow => 'दिखाएं';

  @override
  String alarmMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और नए ऑर्डर प्रतीक्षा में हैं',
      one: '1 और नया ऑर्डर प्रतीक्षा में है',
    );
    return '$_temp0';
  }

  @override
  String get onbAccountMenu => 'खाता';

  @override
  String get ordCancelOrder => 'ऑर्डर रद्द करें';

  @override
  String get ordCancelTitle => 'क्या इस ऑर्डर को रद्द करें؟';

  @override
  String get ordCancelBody =>
      'आपने इसे पहले ही स्वीकार कर लिया है। ग्राहक को रिफंड किया जाएगा और वजह बताई जाएगी। बार-बार रद्द करने से आपके स्टोर पर असर पड़ सकता है।';

  @override
  String get ordCancelKeep => 'ऑर्डर रखें';

  @override
  String get ordCancelConfirm => 'ऑर्डर रद्द करें';

  @override
  String get ordCancelReasonItemUnavailable => 'एक आइटम उपलब्ध नहीं है';

  @override
  String get ordCancelReasonClosing => 'स्टोर को बंद करना ज़रूरी है';

  @override
  String get ordGetHelp => 'इस ऑर्डर के बारे में मदद पाएं';

  @override
  String get ordRiderStatusAtDropoff => 'ग्राहक के दरवाज़े पर';

  @override
  String get ordRiderStatusReturning => 'डिलीवरी विफल · सामान वापस ला रहा है';

  @override
  String get ordRiderStatusReturned => 'सामान स्टोर को वापस कर दिया गया';

  @override
  String get profZoneReviewTitle => 'क्षेत्र परिवर्तन समीक्षा के लिए भेजा गया';

  @override
  String get profZoneReviewBody =>
      'जब तक हमारी टीम स्थानांतरण को स्वीकृत नहीं करती, आपका स्टोर अपने मौजूदा क्षेत्र में रहेगा।';

  @override
  String profZoneReviewBodyZone(String zone) {
    return 'अनुरोधित: $zone। जब तक हमारी टीम स्थानांतरण को स्वीकृत नहीं करती, आपका स्टोर अपने मौजूदा क्षेत्र में रहेगा।';
  }

  @override
  String get profZoneReviewWithdraw => 'अनुरोध वापस लें';

  @override
  String get rxClaimTitle => 'यह अनुरोध लें';

  @override
  String get rxClaimBody =>
      'आस-पास की फ़ार्मेसी यह अनुरोध देख सकती हैं। खुद कोटेशन देने और मरीज़ का पूरा विवरण देखने के लिए इसे लें।';

  @override
  String get rxClaimAction => 'अनुरोध लें';

  @override
  String get rxPrivacyNote =>
      'जब तक आपकी फ़ार्मेसी अनुरोध नहीं लेती, केवल आद्याक्षर और उम्र सीमा दिखाई जाती है।';

  @override
  String rxPatientAgeBand(String band) {
    return 'उम्र $band';
  }

  @override
  String rxHiddenFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ाइलें प्रतीक्षा में हैं।',
      one: '1 फ़ाइल प्रतीक्षा में है।',
    );
    return '$_temp0';
  }

  @override
  String get rxClaimedNote =>
      'यह अनुरोध अब आपकी फ़ार्मेसी के पास है। 30 मिनट के भीतर कोटेशन भेजें, वरना यह आस-पास की फ़ार्मेसी को वापस चला जाएगा।';

  @override
  String get rxReleaseAction => 'वापस करें';

  @override
  String get prodSectionSpecs => 'विशेषताएँ';

  @override
  String get prodSpecsHelp =>
      'उत्पाद पेज पर दिखती हैं। जो पता न हो उसे खाली छोड़ दें।';

  @override
  String get prodSpecNotSet => 'सेट नहीं';

  @override
  String get commonYes => 'हाँ';

  @override
  String get commonNo => 'नहीं';

  @override
  String ordScheduledFor(String slot) {
    return 'शेड्यूल · $slot';
  }

  @override
  String get posTitle => 'पॉइंट ऑफ़ सेल';

  @override
  String get posEntryBody =>
      'काउंटर पर बेचें: स्कैन करें, नकद या कार्ड लें, रसीद प्रिंट करें';

  @override
  String get posLock => 'लॉक करें';

  @override
  String get posSetupTitle => 'अपना टिल सेट करें';

  @override
  String get posSetupBody =>
      'आप इस टिल के मैनेजर होंगे। कैशियर बाद में जोड़ें, हर एक का अपना PIN होगा।';

  @override
  String get posSetupNameHint => 'आपका नाम';

  @override
  String get posSetupPinHint => 'PIN (4 से 6 अंक)';

  @override
  String get posSetupPinAgainHint => 'PIN दोबारा डालें';

  @override
  String get posSetupPinRule => 'अपना नाम और 4 से 6 अंकों का PIN दर्ज करें।';

  @override
  String get posSetupPinMismatch => 'दोनों PIN मेल नहीं खाते।';

  @override
  String get posSetupStart => 'बेचना शुरू करें';

  @override
  String get posDefaultTillName => 'फ़्रंट काउंटर';

  @override
  String get posTillNameHint => 'टिल का नाम';

  @override
  String get posPickTillTitle => 'यह कौन सा टिल है?';

  @override
  String get posPickTillBody => 'वह टिल चुनें जो यह डिवाइस है, या नया जोड़ें।';

  @override
  String get posAddTill => 'टिल जोड़ें';

  @override
  String get posAdd => 'जोड़ें';

  @override
  String get posShiftOpen => 'शिफ़्ट चालू है';

  @override
  String get posWhoIsSelling => 'टिल पर कौन है?';

  @override
  String get posManager => 'मैनेजर';

  @override
  String get posCashier => 'कैशियर';

  @override
  String posHelloName(String name) {
    return 'नमस्ते $name';
  }

  @override
  String get posEnterPin => 'अपना PIN दर्ज करें';

  @override
  String get posNotYou => 'आप नहीं हैं?';

  @override
  String get posPinDelete => 'मिटाएँ';

  @override
  String get posPinEnter => 'दर्ज करें';

  @override
  String get posOpenShiftTitle => 'शिफ़्ट शुरू करें';

  @override
  String posOpenShiftBody(String name, String till) {
    return '$till पर $name। शुरू करने के लिए दराज़ में नकद गिनें।';
  }

  @override
  String get posOpenShift => 'शिफ़्ट शुरू करें';

  @override
  String get posSales => 'बिक्री';

  @override
  String get posShift => 'शिफ़्ट';

  @override
  String get posSettings => 'टिल सेटिंग्स';

  @override
  String get posSearchHint => 'प्रोडक्ट खोजें या स्कैन करें';

  @override
  String get posAll => 'सभी';

  @override
  String get posNoProducts =>
      'अभी बेचने के लिए कोई प्रोडक्ट नहीं है। पहले प्रोडक्ट जोड़ें।';

  @override
  String get posNoMatch => 'कुछ नहीं मिला';

  @override
  String get posOutOfStock => 'स्टॉक ख़त्म';

  @override
  String posCodeNotFound(String code) {
    return 'आपके स्टोर में कोड $code वाला कुछ नहीं है';
  }

  @override
  String get posScanTitle => 'बारकोड स्कैन करें';

  @override
  String get posScanBody => 'कोड को फ़्रेम के अंदर रखें';

  @override
  String get posRequired => 'आवश्यक';

  @override
  String posAddForPrice(String price) {
    return 'जोड़ें · $price';
  }

  @override
  String get posCart => 'कार्ट';

  @override
  String posViewCart(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '1 आइटम',
    );
    return '$_temp0 · $total';
  }

  @override
  String get posCartEmpty =>
      'बिक्री शुरू करने के लिए प्रोडक्ट स्कैन करें या टैप करें';

  @override
  String get posWalkIn => 'वॉक-इन ग्राहक';

  @override
  String get posAddCustomer => 'ग्राहक जोड़ें';

  @override
  String get posAddCustomerBody =>
      'उनकी बिक्री उनके Taste Track ऑर्डर में दिखेगी';

  @override
  String get posPhoneHint => 'फ़ोन नंबर';

  @override
  String get posFindCustomer => 'ग्राहक खोजें';

  @override
  String get posCustomerNotFound => 'इस नंबर का कोई ग्राहक नहीं है';

  @override
  String get posCustomer => 'ग्राहक';

  @override
  String get posMore => 'और';

  @override
  String get posParkedSales => 'होल्ड की गई बिक्री';

  @override
  String get posParkSale => 'इस बिक्री को होल्ड करें';

  @override
  String get posPark => 'होल्ड करें';

  @override
  String get posParkLabelHint => 'नाम दें (वैकल्पिक), जैसे नीली जैकेट';

  @override
  String get posParked => 'बिक्री होल्ड पर है';

  @override
  String get posNoParked => 'कोई बिक्री होल्ड पर नहीं है';

  @override
  String posParkedItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लाइन',
      one: '1 लाइन',
    );
    return '$_temp0';
  }

  @override
  String get posResume => 'फिर शुरू करें';

  @override
  String get posFinishCurrentFirst =>
      'पहले मौजूदा बिक्री पूरी करें या होल्ड करें';

  @override
  String get posClearCart => 'कार्ट खाली करें';

  @override
  String posPriceChanged(String price) {
    return 'कीमत $price';
  }

  @override
  String posPercentOffShort(String percent) {
    return '$percent% छूट';
  }

  @override
  String posAmountOffShort(String amount) {
    return '$amount छूट';
  }

  @override
  String get posPriceNeedsManager =>
      'नई कीमत के लिए मैनेजर से मंज़ूरी ली जाएगी';

  @override
  String get posSubtotal => 'उप-योग';

  @override
  String get posDiscount => 'छूट';

  @override
  String get posDiscountApplied => 'छूट लगी है';

  @override
  String get posSaleDiscount => 'बिक्री पर छूट';

  @override
  String get posTax => 'टैक्स';

  @override
  String get posTaxIncluded => 'टैक्स शामिल';

  @override
  String get posRounding => 'राउंडिंग';

  @override
  String get posTotal => 'कुल';

  @override
  String get posCharge => 'चार्ज करें';

  @override
  String get posPercentOff => '% छूट';

  @override
  String get posAmountOff => 'राशि की छूट';

  @override
  String get posNewPrice => 'नई कीमत';

  @override
  String get posReasonHint => 'कारण (वैकल्पिक)';

  @override
  String get posRemove => 'हटाएँ';

  @override
  String get posApply => 'लागू करें';

  @override
  String get posApprovalTitle => 'मैनेजर की मंज़ूरी';

  @override
  String get posApprovalBody => 'इसकी अनुमति के लिए मैनेजर अपना PIN डालते हैं';

  @override
  String get posTotalDue => 'कुल देय';

  @override
  String posRoundedBy(String amount) {
    return 'नकद के लिए $amount राउंड किया गया';
  }

  @override
  String get posCash => 'नकद';

  @override
  String get posCardMachine => 'कार्ड मशीन';

  @override
  String get posSplit => 'बाँटें';

  @override
  String get posOnCard => 'कार्ड से';

  @override
  String get posSlipReference => 'स्लिप नंबर (वैकल्पिक)';

  @override
  String get posCashReceived => 'नकद मिला';

  @override
  String posCashPart(String amount) {
    return 'नकद हिस्सा: $amount';
  }

  @override
  String get posExact => 'सटीक';

  @override
  String get posChangeDue => 'बाकी पैसे';

  @override
  String get posStillDue => 'अभी बाकी';

  @override
  String get posTakePayment => 'भुगतान लें';

  @override
  String get posSaleComplete => 'बिक्री पूरी हुई';

  @override
  String get posPrint => 'प्रिंट करें';

  @override
  String get posSendReceipt => 'रसीद भेजें';

  @override
  String get posNewSale => 'नई बिक्री';

  @override
  String posReceiptShareText(String store, String url) {
    return '$store से आपकी रसीद: $url';
  }

  @override
  String get posLinkCopied => 'रसीद का लिंक कॉपी हुआ';

  @override
  String get posReceiptNumber => 'रसीद';

  @override
  String posReceiptTaxNo(String number) {
    return 'टैक्स नं. $number';
  }

  @override
  String get posChange => 'बाकी पैसे';

  @override
  String get posRefunded => 'रिफंड किया गया';

  @override
  String get posPartlyRefunded => 'आंशिक रिफंड';

  @override
  String get posSearchReceipt => 'रसीद नंबर';

  @override
  String get posThisShift => 'यह शिफ़्ट';

  @override
  String get posAllSales => 'सभी बिक्री';

  @override
  String get posNoSales => 'अभी कोई बिक्री नहीं';

  @override
  String get posLoadMore => 'और दिखाएँ';

  @override
  String get posRefund => 'रिफंड';

  @override
  String get posRefundDone => 'रिफंड हो गया';

  @override
  String posReturnableOf(int left, int total) {
    return '$total में से $left वापस हो सकते हैं';
  }

  @override
  String get posCashFromDrawer => 'दराज़ से नकद';

  @override
  String get posBackOnShelf => 'वापस शेल्फ़ पर';

  @override
  String get posBackOnShelfBody =>
      'आइटम वापस स्टॉक में जुड़ जाते हैं। ख़राब सामान के लिए बंद रखें।';

  @override
  String posRefundAmount(String amount) {
    return '$amount रिफंड करें';
  }

  @override
  String get posPickItemsToReturn => 'वापस हो रहे आइटम चुनें';

  @override
  String get posZReport => 'Z रिपोर्ट';

  @override
  String get posShiftSummary => 'शिफ़्ट';

  @override
  String get posOpenedAt => 'शुरू हुई';

  @override
  String get posClosedAt => 'बंद हुई';

  @override
  String get posSalesCount => 'बिक्री';

  @override
  String get posGrossSales => 'कुल बिक्री';

  @override
  String get posDiscounts => 'छूट';

  @override
  String posRefundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रिफंड',
      one: '1 रिफंड',
    );
    return '$_temp0';
  }

  @override
  String get posByPayment => 'भुगतान के अनुसार';

  @override
  String get posByCashier => 'कैशियर के अनुसार';

  @override
  String get posDrawer => 'कैश ड्रॉअर';

  @override
  String get posOpeningFloat => 'शुरुआती नकद';

  @override
  String get posCashSales => 'नकद बिक्री';

  @override
  String get posPayIn => 'नकद जमा';

  @override
  String get posPayOut => 'नकद निकासी';

  @override
  String get posCashDrop => 'कैश ड्रॉप';

  @override
  String get posCashRefunds => 'नकद रिफंड';

  @override
  String get posExpectedCash => 'दराज़ में अपेक्षित';

  @override
  String get posCountedCash => 'गिना गया';

  @override
  String get posDifference => 'अंतर';

  @override
  String get posCloseShift => 'शिफ़्ट बंद करें';

  @override
  String get posCountDrawer => 'दराज़ में नकद गिनें';

  @override
  String get posCountMatches => 'गिनती मेल खाती है';

  @override
  String posCountOffBy(String amount) {
    return '$amount का अंतर';
  }

  @override
  String get posCloseNotesHint => 'नोट्स (गिनती में अंतर हो तो ज़रूरी)';

  @override
  String get posShiftClosed => 'शिफ़्ट बंद हो गई';

  @override
  String get posDone => 'हो गया';

  @override
  String get posSave => 'सहेजें';

  @override
  String get posPrinter => 'रसीद प्रिंटर';

  @override
  String get posNoPrinter => 'अभी कोई प्रिंटर नहीं';

  @override
  String get posPrinterBluetooth => 'Bluetooth';

  @override
  String get posPrinterLan => 'नेटवर्क';

  @override
  String get posChoosePrinter => 'प्रिंटर चुनें';

  @override
  String get posTestPrint => 'टेस्ट प्रिंट';

  @override
  String get posTestPrintBody => 'Taste Track POS\nप्रिंटर जुड़ गया';

  @override
  String get posPrinterHelp =>
      'पहले अपने फ़ोन की Bluetooth सेटिंग्स में प्रिंटर पेयर करें। Sunmi डिवाइस में बिल्ट-इन प्रिंटर InnerPrinter नाम से दिखता है।';

  @override
  String get posPrinterIpHint => 'प्रिंटर का पता, जैसे 192.168.1.50';

  @override
  String get posNoPairedPrinters =>
      'कोई पेयर किया हुआ प्रिंटर नहीं है। Bluetooth सेटिंग्स में एक पेयर करें, फिर वापस आएँ।';

  @override
  String get posPrinterNotSet => 'टिल सेटिंग्स में रसीद प्रिंटर सेट करें';

  @override
  String get posPrinterUnreachable =>
      'प्रिंटर से कनेक्ट नहीं हो सका। देखें कि वह चालू और पेयर है।';

  @override
  String get posStaff => 'कैशियर';

  @override
  String posCashierCap(String percent) {
    return 'कैशियर · $percent% तक छूट';
  }

  @override
  String get posResetPin => 'PIN बदलें';

  @override
  String posResetPinFor(String name) {
    return '$name के लिए नया PIN';
  }

  @override
  String get posAddCashier => 'कैशियर जोड़ें';

  @override
  String get posManagerBody =>
      'छूट, रिफंड और नकद को मंज़ूरी दे सकते हैं, और स्टाफ़ संभाल सकते हैं';

  @override
  String get posDiscountCap => 'वे अधिकतम कितनी छूट दे सकते हैं';

  @override
  String get posPermRefund => 'रिफंड';

  @override
  String get posPermPrice => 'कीमतें बदलना';

  @override
  String get posPermCash => 'नकद जमा और निकासी';

  @override
  String get posPermVariance => 'अंतर के साथ शिफ़्ट बंद करना';

  @override
  String get posStaffAdded => 'कैशियर जोड़ा गया';

  @override
  String get ordPickup => 'पिकअप';

  @override
  String get ordHandedOver => 'सौंप दिया गया';

  @override
  String get storePickupTitle => 'ग्राहक खुद ले सकते हैं';

  @override
  String get storePickupBody =>
      'कोई डिलीवरी शुल्क या राइडर नहीं। आप ऑर्डर काउंटर पर सौंपते हैं।';

  @override
  String get storePickupInstructionsHint => 'कहाँ से लेना है, जैसे काउंटर 2';

  @override
  String get posScanPass => 'उनका Taste Track कोड स्कैन करें';

  @override
  String get posPassExpired =>
      'यह कोड एक्सपायर हो गया है। ग्राहक से इसे दोबारा दिखाने को कहें।';

  @override
  String posCustomerAdded(String name) {
    return '$name को सेल में जोड़ा गया';
  }

  @override
  String posWalletAvailable(String amount) {
    return 'वॉलेट: $amount तक';
  }

  @override
  String get posWallet => 'वॉलेट';

  @override
  String posFromWallet(String amount) {
    return 'उनके Taste Track वॉलेट से $amount';
  }

  @override
  String get posRefundToWallet => 'वॉलेट में';

  @override
  String get insOnline => 'ऑनलाइन बिक्री';

  @override
  String get insInStore => 'स्टोर में बिक्री';

  @override
  String get posOffline => 'ऑफ़लाइन';

  @override
  String get posOfflineBanner =>
      'ऑफ़लाइन। नकद और कार्ड मशीन की बिक्री यहीं सेव होती है और इंटरनेट आने पर सिंक हो जाएगी।';

  @override
  String posOfflineWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बिक्री सिंक होने की प्रतीक्षा में',
      one: '1 बिक्री सिंक होने की प्रतीक्षा में',
    );
    return '$_temp0';
  }

  @override
  String get posOfflineSyncNow => 'अभी सिंक करें';

  @override
  String get posOfflinePinUnknown =>
      'इस कैशियर ने पिछले एक दिन में इस काउंटर को ऑनलाइन अनलॉक नहीं किया है। साइन इन करने के लिए इंटरनेट से जुड़ें।';

  @override
  String get posOfflineWrongPin => 'गलत PIN।';

  @override
  String get posOfflineTooManyTries =>
      'गलत PIN बहुत बार डाले गए। कुछ मिनट बाद फिर कोशिश करें।';

  @override
  String get posOfflineNotInPriceList =>
      'यह आइटम काउंटर के आखिरी बार ऑनलाइन होने के बाद जोड़ा गया था। इसे बेचने के लिए इंटरनेट से जुड़ें।';

  @override
  String get posOfflinePackExpired =>
      'काउंटर की कीमतें एक दिन से ज़्यादा पुरानी हैं। बिक्री जारी रखने के लिए इंटरनेट से जुड़ें।';

  @override
  String get posOfflineNoWallet =>
      'वॉलेट भुगतान के लिए इंटरनेट चाहिए। नकद या कार्ड मशीन से लें।';

  @override
  String get posOfflineNeedsManager =>
      'मैनेजर की मंज़ूरी के लिए इंटरनेट चाहिए। छूट या कीमत बदलाव हटाएं, या दोबारा कनेक्ट करें।';

  @override
  String get posOfflineNoShift =>
      'शिफ़्ट खोलने या बंद करने के लिए इंटरनेट से जुड़ें।';

  @override
  String posOfflineCloseBlocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'शिफ़्ट बंद करने से पहले $count ऑफ़लाइन बिक्री का सिंक होना बाकी है।',
      one: 'शिफ़्ट बंद करने से पहले 1 ऑफ़लाइन बिक्री का सिंक होना बाकी है।',
    );
    return '$_temp0';
  }

  @override
  String get posOfflineReceipt => 'ऑफ़लाइन बिक्री';

  @override
  String get posOfflineQueued =>
      'इस काउंटर पर सेव हुई। इंटरनेट आने पर सिंक होगी।';

  @override
  String get posOfflineNotSynced => 'सिंक नहीं हो सका';

  @override
  String get posOfflineCheck => 'जांचें';

  @override
  String get posOfflineAfterSync =>
      'इस बिक्री के सिंक होने के बाद रिफ़ंड और रसीद लिंक उपलब्ध होंगे।';

  @override
  String posWeighTitle(String name) {
    return '$name तौलें';
  }

  @override
  String get posWeightKg => 'वज़न (kg)';

  @override
  String posPerKg(String price) {
    return '$price/kg';
  }

  @override
  String posWeightLine(String weight, String price) {
    return '$weight kg × $price/kg';
  }

  @override
  String get posWeigh => 'तौलें';

  @override
  String get posScaleLabels => 'तराज़ू के लेबल';

  @override
  String get posScaleLabelsBody =>
      'आपके तराज़ू से छपने वाले बारकोड 2 से शुरू होते हैं, फिर आइटम का 5 अंकों का स्केल कोड, फिर वज़न या कीमत के 5 अंक।';

  @override
  String get posScaleOff => 'तराज़ू के लेबल नहीं';

  @override
  String get posScaleWeight => 'लेबल में वज़न है (ग्राम)';

  @override
  String get posScalePrice => 'लेबल में कीमत है';

  @override
  String get posSoldByWeight => 'वज़न के हिसाब से बिकता है';

  @override
  String get posSoldByWeightBody =>
      'कीमत प्रति किलोग्राम है। इसे आपके काउंटर पर तौला जाता है; ग्राहक इसे ऐप में ऑर्डर नहीं कर सकते।';

  @override
  String get posScaleCode => 'स्केल कोड';

  @override
  String get posScaleCodeHint => '5 अंक, जैसे आपके तराज़ू के लेबल पर हैं';

  @override
  String get prodBarcode => 'बारकोड';

  @override
  String get prodScaleCodeError => '5 अंक डालें।';

  @override
  String get posTables => 'टेबल';

  @override
  String get posNewTable => 'नई टेबल';

  @override
  String get posTableNumber => 'टेबल';

  @override
  String get posTableHint => 'टेबल नंबर या नाम';

  @override
  String get posGuests => 'मेहमान';

  @override
  String posTableLabel(String table) {
    return 'टेबल $table';
  }

  @override
  String posTableGuests(String table, int count) {
    return 'टेबल $table · $count मेहमान';
  }

  @override
  String get posNoTables =>
      'कोई टेबल खुली नहीं है। मेहमान बैठें तो एक शुरू करें।';

  @override
  String posTabItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '1 आइटम',
    );
    return '$_temp0';
  }

  @override
  String get posSendToKitchen => 'किचन भेजें';

  @override
  String get posSentToKitchen => 'किचन भेज दिया गया';

  @override
  String get posNothingNew => 'किचन के लिए कुछ नया नहीं है।';

  @override
  String get posSaveTab => 'टेबल सेव करें';

  @override
  String get posTabSaved => 'टेबल सेव हो गई';

  @override
  String get posCloseTab => 'टेबल बंद करें';

  @override
  String get posCloseTabBody => 'टेबल का ऑर्डर बिना बिक्री के हटा दिया जाएगा।';

  @override
  String get posTabsNeedInternet => 'टेबल के लिए इंटरनेट चाहिए।';

  @override
  String get posKitchenPrinters => 'किचन प्रिंटर';

  @override
  String get posKitchenPrintersBody =>
      'ऑर्डर किचन जाने पर हर प्रिंटर को उसकी कैटेगरी के आइटम मिलते हैं। सब कुछ भेजने के लिए कोई न चुनें।';

  @override
  String get posAddKitchenPrinter => 'किचन प्रिंटर जोड़ें';

  @override
  String get posKitchenName => 'नाम, जैसे ग्रिल या बार';

  @override
  String get posAllCategories => 'सभी कैटेगरी';

  @override
  String get posKitchenTicket => 'किचन';

  @override
  String get posKitchenAdded => 'जोड़ा गया';

  @override
  String posKitchenUnreachable(String name) {
    return '$name पर प्रिंट नहीं हो सका।';
  }

  @override
  String get loadErrorOfflineTitle => 'आप ऑफ़लाइन हैं';

  @override
  String get loadErrorOfflineBody =>
      'अपना इंटरनेट कनेक्शन जाँचें और फिर से कोशिश करें।';

  @override
  String get loadErrorFailedTitle => 'कुछ गलत हो गया';

  @override
  String get loadErrorFailedBody =>
      'हम इसे लोड नहीं कर सके। थोड़ी देर में फिर से कोशिश करें।';

  @override
  String get loadErrorInlineTitle => 'लोड नहीं हो सका';

  @override
  String get loadErrorInlineOfflineBody => 'अपना कनेक्शन जाँचें।';

  @override
  String get loadErrorInlineFailedBody => 'फिर से कोशिश करें।';

  @override
  String get loadErrorMore => 'और लोड नहीं हो सका';

  @override
  String get loadErrorRetry => 'फिर से कोशिश करें';

  @override
  String get loadErrorTryAgain => 'फिर से कोशिश करें';
}
