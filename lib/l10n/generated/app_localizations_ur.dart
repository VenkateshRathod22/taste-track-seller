// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'ریپڈ مارٹ سیلر';

  @override
  String get commonCancel => 'منسوخ کریں';

  @override
  String get commonSave => 'محفوظ کریں';

  @override
  String get commonSaving => 'محفوظ ہو رہا ہے…';

  @override
  String get commonContinue => 'جاری رکھیں';

  @override
  String get commonRetry => 'دوبارہ کوشش کریں';

  @override
  String get commonDone => 'ہو گیا';

  @override
  String get commonEdit => 'ترمیم کریں';

  @override
  String get commonDelete => 'حذف کریں';

  @override
  String get commonClose => 'بند کریں';

  @override
  String get commonBack => 'واپس';

  @override
  String get commonNext => 'اگلا';

  @override
  String get commonSeeAll => 'سب دیکھیں';

  @override
  String get commonSaved => 'محفوظ ہو گیا';

  @override
  String get commonError => 'کچھ غلط ہو گیا';

  @override
  String get commonLoading => 'لوڈ ہو رہا ہے…';

  @override
  String get commonOptional => 'اختیاری';

  @override
  String get commonToday => 'آج';

  @override
  String get commonYesterday => 'گزشتہ کل';

  @override
  String get languageTitle => 'زبان';

  @override
  String get languageSubtitle =>
      'ایپ کے لیے زبان منتخب کریں۔ آپ کے اسٹور کی پروڈکٹ کے نام ویسے ہی رہیں گے جیسے آپ نے لکھے تھے۔';

  @override
  String get languageApplied => 'زبان تبدیل ہو گئی';

  @override
  String get prodTitle => 'پروڈکٹس';

  @override
  String get prodSnapToList => 'سنیپ ٹو لسٹ';

  @override
  String get prodAddProduct => 'پروڈکٹ شامل کریں';

  @override
  String get prodEditProduct => 'پروڈکٹ میں ترمیم کریں';

  @override
  String get prodCoverImage => 'Cover image';

  @override
  String get prodOtherImageSubTitle => 'Add up to 5 images.';

  @override
  String get prodFilterAll => 'سب';

  @override
  String get prodFilterActive => 'فعال';

  @override
  String get prodFilterOut => 'ختم';

  @override
  String get prodFilterPaused => 'روکا گیا';

  @override
  String get prodEmptyActiveTitle => 'کوئی فعال پروڈکٹ نہیں';

  @override
  String get prodEmptyActiveBody =>
      'فروخت شروع کرنے کے لیے ایک لسٹنگ شائع کریں۔';

  @override
  String get prodEmptyOutTitle => 'کوئی چیز ختم نہیں ہوئی';

  @override
  String get prodEmptyOutBody => 'ختم ہونے والی پروڈکٹس یہاں دکھائی دیں گی۔';

  @override
  String get prodEmptyPausedTitle => 'کوئی روکی گئی پروڈکٹ نہیں';

  @override
  String get prodEmptyPausedBody => 'روکی گئی لسٹنگز اس ٹیب میں دکھائی دیں گی۔';

  @override
  String get prodEmptyAllTitle => 'ابھی تک کوئی پروڈکٹ نہیں';

  @override
  String get prodEmptyAllBody =>
      'دستی طور پر پروڈکٹ شامل کریں یا تصویر سے بنانے کے لیے سنیپ ٹو لسٹ استعمال کریں۔';

  @override
  String get prodLoadFailedTitle => 'پروڈکٹس لوڈ نہیں ہو سکیں';

  @override
  String get prodOutOfStock => 'اسٹاک ختم';

  @override
  String prodStockLeft(int count) {
    return '$count باقی';
  }

  @override
  String prodInStock(int count) {
    return '$count اسٹاک میں';
  }

  @override
  String get prodAiBadge => 'AI';

  @override
  String get prodStatusActive => 'فعال';

  @override
  String get prodStatusPaused => 'روکا گیا';

  @override
  String get prodStatusOutOfStock => 'اسٹاک ختم';

  @override
  String get prodStatusDraft => 'ڈرافٹ';

  @override
  String get prodAddPhoto => 'پروڈکٹ کی تصویر شامل کریں';

  @override
  String get prodChangePhoto => 'تبدیل کریں';

  @override
  String get prodSectionBasics => 'بنیادی معلومات';

  @override
  String get prodFieldTitle => 'عنوان';

  @override
  String get prodFieldTitleHint => 'پروڈکٹ کا نام';

  @override
  String get prodFieldDescription => 'تفصیل';

  @override
  String get prodFieldDescriptionHint => 'خریدار کو کیا جاننا چاہیے';

  @override
  String get prodSectionPricing => 'قیمت';

  @override
  String get prodFieldSalePrice => 'فروخت قیمت';

  @override
  String get prodFieldOriginalPrice => 'اصل قیمت';

  @override
  String get prodPricingHelp =>
      'رعایت دکھانے کے لیے اصل قیمت فروخت قیمت سے زیادہ رکھیں۔';

  @override
  String get prodSectionInventory => 'انوینٹری';

  @override
  String get prodFieldStock => 'اسٹاک';

  @override
  String get prodFieldSku => 'SKU';

  @override
  String get prodFieldTags => 'ٹیگز';

  @override
  String get prodFieldTagsHint => 'کوما سے الگ کریں، مثلاً آرگینک، بیسٹ سیلر';

  @override
  String get prodSectionListing => 'لسٹنگ';

  @override
  String get prodFieldStatus => 'حیثیت';

  @override
  String get prodFieldCategory => 'زمرہ';

  @override
  String get prodSelectCategoryHint => 'ایک زمرہ منتخب کریں';

  @override
  String get prodSelectCategoryTitle => 'زمرہ منتخب کریں';

  @override
  String get prodNoCategories => 'کوئی زمرہ دستیاب نہیں';

  @override
  String get prodSectionOptions => 'ویریئشنز اور ایڈ آنز';

  @override
  String get prodOptionsHelp =>
      'ایک انتخاب کے لیے ویریئشنز استعمال کریں (سائز، رنگ)۔ اضافی چیزوں کے لیے جو خریدار ایک ساتھ چن سکیں ایڈ آنز استعمال کریں۔';

  @override
  String get prodAddVariation => 'ویریئشن شامل کریں';

  @override
  String get prodAddAddons => 'ایڈ آنز شامل کریں';

  @override
  String get prodGroupVariation => 'ویریئشن';

  @override
  String get prodGroupAddons => 'ایڈ آنز';

  @override
  String get prodGroupNameHintAddons => 'گروپ کا نام، مثلاً ٹاپنگز';

  @override
  String get prodGroupNameHintVariation => 'گروپ کا نام، مثلاً سائز';

  @override
  String get prodDefaultVariationName => 'سائز';

  @override
  String get prodSingleChoice => 'واحد انتخاب';

  @override
  String get prodMultiChoice => 'متعدد انتخاب';

  @override
  String get prodRequiredForCheckout => 'چیک آؤٹ کے لیے لازمی';

  @override
  String get prodOptionNameHint => 'آپشن کا نام';

  @override
  String get prodOptionValueHint => 'قدر، مثلاً بڑا';

  @override
  String get prodOptionPriceHint => 'قیمت +/-';

  @override
  String get prodAddOption => 'آپشن شامل کریں';

  @override
  String get prodSaveProduct => 'پروڈکٹ محفوظ کریں';

  @override
  String get prodErrorOriginalPriceInvalid =>
      'درست اصل قیمت درج کریں، یا خالی چھوڑ دیں۔';

  @override
  String get prodErrorOriginalPriceLow =>
      'اصل قیمت فروخت قیمت سے زیادہ ہونی چاہیے۔';

  @override
  String get prodErrorSelectCategory => 'ایک زمرہ منتخب کریں۔';

  @override
  String get prodSnackCreated => 'پروڈکٹ شامل کر دی گئی';

  @override
  String get prodSnackUpdated => 'پروڈکٹ اپ ڈیٹ ہو گئی';

  @override
  String get snapTitle => 'سنیپ ٹو لسٹ';

  @override
  String get snapAiBadge => 'AI';

  @override
  String get snapDiscard => 'مسترد کریں';

  @override
  String get snapPublish => 'لسٹنگ شائع کریں';

  @override
  String get snapCamera => 'کیمرہ';

  @override
  String get snapGallery => 'گیلری';

  @override
  String get snapAnalyzing => 'آپ کی تصویر کا تجزیہ ہو رہا ہے…';

  @override
  String get snapAiUnavailable =>
      'اسنیپ ٹو لسٹ ابھی دستیاب نہیں ہے۔ اپنی پروڈکٹ کی تفصیلات خود شامل کریں۔';

  @override
  String get snapAnalyzingSub => 'عنوان، تفصیل اور قیمت لکھی جا رہی ہے';

  @override
  String get snapDraftReady =>
      'ڈرافٹ تیار ہے — شائع کرنے سے پہلے جائزہ لیں اور ترمیم کریں۔';

  @override
  String get snapFieldTitle => 'عنوان';

  @override
  String get snapFieldCategory => 'زمرہ';

  @override
  String get snapFieldSuggestedPrice => 'تجویز کردہ قیمت';

  @override
  String get snapFieldDescription => 'تفصیل';

  @override
  String snapBenchmark(String price, int percent) {
    return 'تجویز کردہ $price · $percent% اعتماد';
  }

  @override
  String get snapErrorSelectCategory => 'ایک زمرہ منتخب کریں۔';

  @override
  String get snapPublished => 'لسٹنگ شائع ہو گئی';

  @override
  String get earnTitle => 'آمدنی';

  @override
  String get earnAvailableBalance => 'دستیاب بیلنس';

  @override
  String get earnMinimumPayout => 'کم از کم ادائیگی';

  @override
  String get earnWithdraw => 'نکالیں';

  @override
  String get earnPayoutHistory => 'ادائیگی کی تاریخ';

  @override
  String get earnNoPayouts => 'ابھی تک کوئی ادائیگی نہیں';

  @override
  String get earnRequestPayout => 'ادائیگی کی درخواست دیں';

  @override
  String get earnSubmitting => 'جمع ہو رہا ہے…';

  @override
  String get earnConfirmWithdraw => 'نکالنے کی تصدیق کریں';

  @override
  String get earnPayoutRequestedTitle => 'ادائیگی کی درخواست دی گئی';

  @override
  String get earnPayoutRequestedBody => 'ہم جلد اسے پراسیس کریں گے';

  @override
  String get earnInvalidAmount => 'درست رقم درج کریں۔';

  @override
  String get earnPayoutFallback => 'ادائیگی';

  @override
  String get earnStatusPending => 'جائزے کا منتظر';

  @override
  String get earnStatusApproved => 'منظور شدہ';

  @override
  String get earnStatusPaid => 'ادا شدہ';

  @override
  String get earnStatusRejected => 'مسترد شدہ';

  @override
  String get earnStatusCancelled => 'منسوخ شدہ';

  @override
  String get revTitle => 'تبصرے';

  @override
  String revCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تبصرے',
      one: '1 تبصرہ',
    );
    return '$_temp0';
  }

  @override
  String get revFilterAll => 'سب';

  @override
  String get revFilterFiveStar => '5 ★';

  @override
  String get revFilterWithPhotos => 'تصاویر کے ساتھ';

  @override
  String get revEmptyTitle => 'ابھی تک کوئی تبصرہ نہیں';

  @override
  String get revEmptyBody =>
      'خریداروں کے تبصرے یہاں دکھائی دیں گے جب وہ رائے دیں گے۔';

  @override
  String get revYouReplied => 'آپ نے جواب دیا';

  @override
  String get revReply => 'جواب دیں';

  @override
  String get revReplyTitle => 'تبصرے کا جواب دیں';

  @override
  String get revReplyHint => 'ایک سوچا سمجھا جواب لکھیں…';

  @override
  String get revSendReply => 'جواب بھیجیں';

  @override
  String get revReplySentTitle => 'جواب بھیج دیا گیا';

  @override
  String get revReplySentBody => 'آپ کا جواب لائیو ہے';

  @override
  String get revReplyEmpty => 'پہلے ایک جواب لکھیں۔';

  @override
  String get revCustomerFallback => 'خریدار';

  @override
  String get revProductFallback => 'پروڈکٹ';

  @override
  String get revAgoNow => 'ابھی ابھی';

  @override
  String get profStoreFallback => 'اسٹور';

  @override
  String get profSellerFallback => 'سیلر';

  @override
  String get profStatusActive => 'فعال سیلر';

  @override
  String get profStatusPending => 'جائزے کا منتظر';

  @override
  String get profStatusDraft => 'سیٹ اپ نامکمل';

  @override
  String get profStatusSuspended => 'معطل';

  @override
  String get profRating => 'ریٹنگ';

  @override
  String get profOrders => 'آرڈرز';

  @override
  String get profResponse => 'جواب';

  @override
  String profResponseHours(int hours) {
    return '~$hours گھنٹے';
  }

  @override
  String profResponseMinutes(int minutes) {
    return '~$minutes منٹ';
  }

  @override
  String get profSectionStore => 'اسٹور';

  @override
  String get profSectionAccount => 'اکاؤنٹ';

  @override
  String get profStoreDetails => 'اسٹور کی تفصیلات';

  @override
  String get profReviews => 'تبصرے';

  @override
  String get profAddProduct => 'پروڈکٹ شامل کریں';

  @override
  String get profPayoutSettings => 'ادائیگی کی ترتیبات';

  @override
  String get profDocuments => 'دستاویزات';

  @override
  String get profSignOut => 'سائن آؤٹ';

  @override
  String get profStoreName => 'اسٹور کا نام';

  @override
  String get profBusinessType => 'کاروبار کی قسم';

  @override
  String get profDescription => 'تفصیل';

  @override
  String get profStoreNameRequired => 'اسٹور کا نام ضروری ہے۔';

  @override
  String get profStoreUpdated => 'اسٹور کی تفصیلات اپ ڈیٹ ہو گئیں';

  @override
  String profCurrentAccount(String account) {
    return 'موجودہ اکاؤنٹ $account';
  }

  @override
  String get profAccountHolder => 'اکاؤنٹ ہولڈر';

  @override
  String get profBankName => 'بینک کا نام';

  @override
  String get profBankRequired =>
      'اکاؤنٹ ہولڈر، بینک کا نام، اور اکاؤنٹ نمبر درج کریں۔';

  @override
  String get profSaveBank => 'بینک اکاؤنٹ محفوظ کریں';

  @override
  String get profPayoutUpdated => 'ادائیگی اکاؤنٹ اپ ڈیٹ ہو گیا';

  @override
  String get navHome => 'ہوم';

  @override
  String get navProducts => 'پروڈکٹس';

  @override
  String get navOrders => 'آرڈرز';

  @override
  String get navEarnings => 'آمدنی';

  @override
  String get navProfile => 'پروفائل';

  @override
  String get ordTitle => 'آرڈرز';

  @override
  String get ordStatusNew => 'نیا';

  @override
  String get ordStatusPreparing => 'تیار ہو رہا ہے';

  @override
  String get ordStatusReady => 'تیار';

  @override
  String get ordStatusDone => 'مکمل';

  @override
  String get ordEmpty => 'یہاں کوئی آرڈر نہیں';

  @override
  String get ordLoadFailed => 'آرڈرز لوڈ نہیں ہو سکے';

  @override
  String get ordActionFailed => 'آرڈر اپ ڈیٹ نہیں ہو سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get ordReject => 'مسترد کریں';

  @override
  String get ordAccept => 'آرڈر قبول کریں';

  @override
  String get ordMarkReady => 'پک اپ کے لیے تیار نشان زد کریں';

  @override
  String ordFirstItemAndMore(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title + مزید $count',
      one: '$title + مزید 1',
    );
    return '$_temp0';
  }

  @override
  String ordItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اشیاء',
      one: '1 چیز',
    );
    return '$_temp0';
  }

  @override
  String get ordNoItems => 'کوئی چیز نہیں';

  @override
  String ordNumber(String number) {
    return 'آرڈر #$number';
  }

  @override
  String ordPlacedAgo(String ago) {
    return '$ago دیا گیا';
  }

  @override
  String ordItemsHeader(int count) {
    return 'اشیاء · $count';
  }

  @override
  String ordQtyTimesPrice(int qty, String price) {
    return 'مقدار $qty × $price';
  }

  @override
  String get ordSummary => 'خلاصہ';

  @override
  String get ordSubtotal => 'ذیلی کل';

  @override
  String get ordDelivery => 'ڈیلیوری';

  @override
  String get ordFree => 'مفت';

  @override
  String get ordDiscount => 'رعایت';

  @override
  String get ordTotal => 'کل';

  @override
  String get ordFulfilment => 'تکمیل';

  @override
  String get ordRiderAfterAccept => 'قبول کرنے کے بعد رائیڈر مقرر کیا جائے گا';

  @override
  String get ordRiderPending => 'رائیڈر کے مقرر ہونے کا انتظار';

  @override
  String ordRiderAssigned(String name) {
    return 'رائیڈر: $name';
  }

  @override
  String get ordPaymentCash => 'ڈیلیوری پر نقد ادائیگی';

  @override
  String get ordPaymentCard => 'کارڈ';

  @override
  String get ordPaymentWallet => 'والٹ';

  @override
  String get ordPaymentPrepaid => 'پیشگی ادا شدہ';

  @override
  String get ordCustomerFallback => 'خریدار';

  @override
  String get ordTimeJustNow => 'ابھی ابھی';

  @override
  String ordTimeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منٹ پہلے',
    );
    return '$_temp0';
  }

  @override
  String ordTimeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count گھنٹے پہلے',
    );
    return '$_temp0';
  }

  @override
  String ordTimeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن پہلے',
    );
    return '$_temp0';
  }

  @override
  String get dashGreetingMorning => 'صبح بخیر';

  @override
  String get dashGreetingAfternoon => 'دوپہر بخیر';

  @override
  String get dashGreetingEvening => 'شام بخیر';

  @override
  String get dashStoreFallback => 'اسٹور';

  @override
  String get dashOrdersToday => 'آج کے آرڈرز';

  @override
  String get dashActiveListings => 'فعال لسٹنگز';

  @override
  String get dashPending => 'زیر التواء';

  @override
  String get dashInsightsBadge => 'اسٹور بصیرت';

  @override
  String get dashInsightPendingTitle => 'آرڈرز کا انتظار';

  @override
  String dashInsightPendingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آپ کے پاس قبول کرنے کے لیے $count نئے آرڈرز ہیں۔',
      one: 'آپ کے پاس قبول کرنے کے لیے 1 نیا آرڈر ہے۔',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightLowStockTitle => 'کم اسٹاک الرٹ';

  @override
  String dashInsightLowStockBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count لسٹنگز 5 یونٹس یا اس سے کم پر ہیں — جلد دوبارہ اسٹاک کریں۔',
      one: '1 لسٹنگ 5 یونٹس یا اس سے کم پر ہے — جلد دوبارہ اسٹاک کریں۔',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightGoodDayTitle => 'اب تک اچھا دن';

  @override
  String dashInsightGoodDayBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آپ کو آج $count آرڈرز موصول ہوئے ہیں۔ اپنی لسٹنگز کو تازہ رکھیں۔',
      one: 'آپ کو آج 1 آرڈر موصول ہوا ہے۔ اپنی لسٹنگز کو تازہ رکھیں۔',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightReadyTitle => 'آرڈرز کے لیے تیار';

  @override
  String get dashInsightReadyBody =>
      'کوئی زیر التواء آرڈر نہیں۔ اپنا کیٹلاگ بڑھانے کے لیے اسٹاک اور سنیپ ٹو لسٹ چیک کریں۔';

  @override
  String get dashReviewOrders => 'آرڈرز کا جائزہ لیں';

  @override
  String get dashRestock => 'دوبارہ اسٹاک کریں';

  @override
  String dashLowStockCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پروڈکٹس کا اسٹاک کم ہے',
      one: '1 پروڈکٹ کا اسٹاک کم ہے',
    );
    return '$_temp0';
  }

  @override
  String dashLowStockItem(String name, int count) {
    return '$name · $count باقی';
  }

  @override
  String get dashRecentOrders => 'حالیہ آرڈرز';

  @override
  String get dashNoOrdersTitle => 'ابھی تک کوئی آرڈر نہیں';

  @override
  String get dashNoOrdersBody => 'جب خریدار آرڈر دیں گے، یہ یہاں دکھائی دے گا۔';

  @override
  String get dashAddProducts => 'پروڈکٹس شامل کریں';

  @override
  String get dashLoadFailed => 'آپ کا ڈیش بورڈ لوڈ نہیں ہو سکا';

  @override
  String get notifTitle => 'اطلاعات';

  @override
  String get notifMarkAllRead => 'سب پڑھا ہوا نشان زد کریں';

  @override
  String get notifEmptyTitle => 'ابھی تک کوئی اطلاع نہیں';

  @override
  String get notifEmptyBody => 'نئے آرڈرز اور اہم اپ ڈیٹس یہاں دکھائی دیں گی۔';

  @override
  String get notifFallbackTitle => 'اطلاع';

  @override
  String get notifNewOrderTitle => 'نیا آرڈر موصول ہوا';

  @override
  String notifNewOrderBody(String number, String amount) {
    return 'آرڈر #$number · $amount';
  }

  @override
  String get notifChannelName => 'آرڈر اطلاعات';

  @override
  String get notifChannelDescription => 'نئے سیلر آرڈرز کے لیے اطلاعات';

  @override
  String get onbPhoneHeroBody =>
      'تصویر کے ساتھ لسٹ کریں، قریبی خریداروں تک پہنچیں، اور تیزی سے ادائیگی حاصل کریں۔';

  @override
  String get onbOtpHeroTitle => 'کوڈ درج کریں';

  @override
  String onbOtpHeroBody(String phone) {
    return 'ہم نے $phone پر 6 ہندسوں کا کوڈ بھیجا ہے۔';
  }

  @override
  String get onbPhoneFormTitle => 'اپنا فون نمبر درج کریں';

  @override
  String get onbPhoneFormSubtitle =>
      'ہم تصدیق کے لیے آپ کو 6 ہندسوں کا کوڈ بھیجیں گے۔';

  @override
  String get onbPleaseWait => 'براہ کرم انتظار کریں…';

  @override
  String get onbOrContinueWith => 'یا اس کے ساتھ جاری رکھیں';

  @override
  String get onbOtpFormTitle => 'تصدیقی کوڈ';

  @override
  String get onbOtpFormSubtitle =>
      'ہم نے آپ کو بھیجا گیا 6 ہندسوں کا کوڈ درج کریں۔';

  @override
  String get onbVerifying => 'تصدیق ہو رہی ہے…';

  @override
  String get onbVerifyAndContinue => 'تصدیق کریں اور جاری رکھیں';

  @override
  String get onbLegalJoiner => ' اور ';

  @override
  String get onbSellerTerms => 'سیلر شرائط';

  @override
  String get onbPrivacyPolicy => 'رازداری کی پالیسی';

  @override
  String get onbAgreeJoiner => ' اور ';

  @override
  String get onbSearchCountry => 'ملک تلاش کریں';

  @override
  String onbInvalidPhoneForCountry(String country) {
    return '$country کے لیے درست فون نمبر درج کریں۔';
  }

  @override
  String get onbEnterOtp => '6 ہندسوں کا کوڈ درج کریں۔';

  @override
  String get onbCreateTitle => 'اپنا اکاؤنٹ بنائیں';

  @override
  String get onbCreateSubtitle =>
      'آپ کے بارے میں کچھ تفصیلات — اس کے بعد آپ اپنا اسٹور سیٹ اپ کریں گے۔';

  @override
  String get onbFullName => 'پورا نام';

  @override
  String get onbEmail => 'ای میل';

  @override
  String get onbPhone => 'فون';

  @override
  String get onbVerifiedPhone => 'تصدیق شدہ فون';

  @override
  String get onbVerified => 'تصدیق شدہ';

  @override
  String get onbCreateAccountContinue => 'اکاؤنٹ بنائیں اور جاری رکھیں';

  @override
  String get onbErrFullName => 'اپنا پورا نام درج کریں۔';

  @override
  String get onbErrAgreeTerms =>
      'براہ کرم سیلر شرائط اور رازداری کی پالیسی سے اتفاق کریں۔';

  @override
  String onbStepOf(int step, int total) {
    return 'مرحلہ $step از $total';
  }

  @override
  String get onbStepDetails => 'تفصیلات';

  @override
  String get onbStepDocuments => 'دستاویزات';

  @override
  String get onbStepReview => 'جائزہ';

  @override
  String get onbBizTitle => 'اپنے اسٹور کے بارے میں بتائیں';

  @override
  String get onbBizSubtitle =>
      'یہ وہ ہے جو خریدار آپ کے اسٹور فرنٹ پر دیکھیں گے۔';

  @override
  String get onbStoreName => 'اسٹور کا نام';

  @override
  String get onbCategory => 'زمرہ';

  @override
  String get onbBusinessType => 'کاروبار کی قسم';

  @override
  String get onbTypeIndividual => 'انفرادی';

  @override
  String get onbTypeRegistered => 'رجسٹرڈ کاروبار';

  @override
  String get onbPickupAddress => 'پک اپ پتہ';

  @override
  String get onbAddressHint => 'گلی، شہر';

  @override
  String get onbShortBio => 'مختصر تعارف';

  @override
  String get onbBioHint => 'اپنے اسٹور کی وضاحت کریں';

  @override
  String get onbContinueToDocuments => 'دستاویزات کی طرف جاری رکھیں';

  @override
  String get onbErrStoreName => 'اپنے اسٹور کا نام درج کریں۔';

  @override
  String get onbErrCategory => 'ایک زمرہ منتخب کریں۔';

  @override
  String get onbErrAddressMissing => 'پک اپ پتہ تلاش کریں اور منتخب کریں۔';

  @override
  String get onbErrAddressPick => 'تجاویز میں سے ایک پتہ منتخب کریں۔';

  @override
  String get onbDocsTitle => 'اپنی شناخت کی تصدیق کریں';

  @override
  String get onbDocGovId => 'سرکاری شناختی کارڈ';

  @override
  String get onbDocGovIdDone => 'شناختی دستاویز · اپ لوڈ ہو گئی';

  @override
  String get onbBadgeUploaded => 'اپ لوڈ ہو گیا';

  @override
  String get onbUpload => 'اپ لوڈ کریں';

  @override
  String get onbDocSelfie => 'سیلفی تصدیق';

  @override
  String get onbDocSelfieDone => 'سیلفی · اپ لوڈ ہو گئی';

  @override
  String get onbDocSelfieHint => 'اپنے کیمرے سے سیلفی لیں';

  @override
  String get onbStart => 'شروع کریں';

  @override
  String get onbDocRegistration => 'کاروباری رجسٹریشن';

  @override
  String get onbDocRegistrationDone => 'بزنس لائسنس · اپ لوڈ ہو گیا';

  @override
  String get onbDocRegistrationHint => 'اپنے لائسنس کی تصویر · لازمی';

  @override
  String get onbDocBank => 'بینک اکاؤنٹ';

  @override
  String get onbDocBankHint => 'ادائیگیوں کے لیے · لازمی';

  @override
  String get onbAdd => 'شامل کریں';

  @override
  String get onbAccountHolder => 'اکاؤنٹ ہولڈر';

  @override
  String get onbBankName => 'بینک کا نام';

  @override
  String get onbSaveBank => 'بینک اکاؤنٹ محفوظ کریں';

  @override
  String get onbDocsEncrypted =>
      'آپ کی دستاویزات خفیہ ہیں اور صرف تصدیق کے لیے استعمال ہوتی ہیں — آپ کے اسٹور فرنٹ پر کبھی نہیں دکھائی جاتیں۔';

  @override
  String get onbSubmitting => 'جمع ہو رہا ہے…';

  @override
  String get onbSubmitForReview => 'جائزے کے لیے جمع کریں';

  @override
  String get onbErrBankFields =>
      'اکاؤنٹ ہولڈر، بینک کا نام، اور اکاؤنٹ نمبر درج کریں۔';

  @override
  String get onbErrDocsIncomplete =>
      'جاری رکھنے کے لیے شناختی کارڈ اپ لوڈ کریں، سیلفی لیں، کاروباری رجسٹریشن اپ لوڈ کریں، اور بینک اکاؤنٹ شامل کریں۔';

  @override
  String get onbReviewTitle => 'ہم آپ کے اکاؤنٹ کی تصدیق کر رہے ہیں';

  @override
  String get onbReviewBody =>
      'آپ کی دستاویزات ہماری ٹیم کے پاس ہیں۔ منظوری ملتے ہی ہم آپ کو مطلع کریں گے۔';

  @override
  String get onbReviewEta => 'عام طور پر 1–2 کاروباری دنوں میں';

  @override
  String get onbProgress => 'پیش رفت';

  @override
  String get onbStepDetailsSubmitted => 'تفصیلات جمع کرائی گئیں';

  @override
  String get onbStepDetailsSubmittedSub => 'اسٹور پروفائل مکمل';

  @override
  String get onbStepDocsReceived => 'دستاویزات موصول ہوئیں';

  @override
  String get onbStepDocsReceivedSub =>
      'شناختی کارڈ اور بینک تفصیلات اپ لوڈ ہوئیں';

  @override
  String get onbStepUnderReview => 'زیر جائزہ';

  @override
  String get onbStepUnderReviewSub =>
      'ہماری ٹیم آپ کی دستاویزات کی تصدیق کر رہی ہے';

  @override
  String get onbStepActivated => 'اکاؤنٹ فعال ہو گیا';

  @override
  String get onbStepActivatedSub =>
      'لائیو ہو جائیں اور آرڈرز وصول کرنا شروع کریں';

  @override
  String get onbStepNow => 'ابھی';

  @override
  String get onbStepReady => 'تیار';

  @override
  String get onbStepReviewPassed => 'جائزہ مکمل';

  @override
  String get onbStepReviewPassedSub => 'آپ کی دستاویزات کی تصدیق ہو گئی';

  @override
  String get onbApprovedTitle => 'آپ منظور ہو گئے!';

  @override
  String get onbApprovedBody =>
      'آپ کا اسٹور لائیو ہونے کے لیے تیار ہے۔ ہم آپ کو وہاں لے جا رہے ہیں۔';

  @override
  String get onbChecking => 'چیک ہو رہا ہے…';

  @override
  String get onbRefreshStatus => 'حیثیت ریفریش کریں';

  @override
  String get authInvalidPhone => 'درست فون نمبر درج کریں۔';

  @override
  String get authInvalidCode => 'یہ کوڈ غلط ہے۔ دوبارہ کوشش کریں۔';

  @override
  String get authCodeExpired => 'یہ کوڈ میعاد ختم ہو چکا ہے۔ نیا طلب کریں۔';

  @override
  String get authTooManyRequests =>
      'بہت زیادہ کوششیں۔ بعد میں دوبارہ کوشش کریں۔';

  @override
  String get authSignInCancelled => 'سائن ان منسوخ کر دیا گیا۔';

  @override
  String get authAccountExistsDifferentCredential =>
      'یہ اکاؤنٹ پہلے سے ایک مختلف سائن ان طریقے سے موجود ہے۔';

  @override
  String get authVerificationUnavailable =>
      'فون کی تصدیق فی الحال دستیاب نہیں ہے۔ براہ کرم بعد میں دوبارہ کوشش کریں۔';

  @override
  String get authSignInUnavailable =>
      'سائن ان فی الحال دستیاب نہیں ہے۔ براہ کرم بعد میں دوبارہ کوشش کریں۔';

  @override
  String get authFailed => 'تصدیق ناکام ہو گئی۔';

  @override
  String get authSessionInvalid =>
      'ہم آپ کا سائن ان تصدیق نہیں کر سکے۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get authPhoneUsedByCustomer =>
      'یہ فون نمبر ایک خریدار اکاؤنٹ کے لیے استعمال ہو رہا ہے۔ سیلر کے طور پر رجسٹر ہونے کے لیے دوسرا نمبر استعمال کریں۔';

  @override
  String get authPhoneUsedByDelivery =>
      'یہ فون نمبر ایک ڈیلیوری اکاؤنٹ کے لیے استعمال ہو رہا ہے۔ سیلر کے طور پر رجسٹر ہونے کے لیے دوسرا نمبر استعمال کریں۔';

  @override
  String get authPhoneDifferentAccountType =>
      'یہ فون نمبر پہلے سے ایک مختلف قسم کے اکاؤنٹ کے ساتھ رجسٹرڈ ہے۔';

  @override
  String get authPhoneVerificationFailed => 'فون کی تصدیق ناکام ہو گئی۔';

  @override
  String get authGoogleCancelled => 'گوگل سائن ان منسوخ کر دیا گیا۔';

  @override
  String get snapFieldStock => 'اسٹاک';

  @override
  String get snapStockHint => 'آپ کے پاس کتنے ہیں؟';

  @override
  String get snapChooseCategory => 'ایک زمرہ منتخب کریں';

  @override
  String get snapErrorStock => 'درج کریں کہ آپ کے پاس اسٹاک میں کتنے ہیں۔';

  @override
  String get snapNoCategories =>
      'زمرے لوڈ نہیں ہو سکے۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get earnLoadFailedTitle => 'آپ کی آمدنی لوڈ نہیں ہو سکی';

  @override
  String get earnNet30Days => 'خالص · پچھلے 30 دن';

  @override
  String get earnPendingPayouts => 'جاری ادائیگیاں';

  @override
  String get earnClearing => 'کلیئرنگ';

  @override
  String earnClearingHint(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days دن',
      one: '1 دن',
    );
    return 'آمدنی ڈیلیوری کے $_temp0 بعد نکالنے کے لیے دستیاب ہو جاتی ہے۔';
  }

  @override
  String earnPayoutSchedule(String cycle) {
    return 'ادائیگی کا شیڈول: $cycle';
  }

  @override
  String get earnCycleManual => 'درخواست پر';

  @override
  String get earnCycleWeekly => 'ہفتہ وار';

  @override
  String get earnCycleBiweekly => 'ہر 2 ہفتے بعد';

  @override
  String get earnCycleMonthly => 'ماہانہ';

  @override
  String earnBelowMinimumNotice(String minimum) {
    return 'نکالنے کے لیے آپ کو کم از کم $minimum دستیاب ہونا چاہیے۔';
  }

  @override
  String get earnNothingToWithdraw => 'ابھی نکالنے کے لیے کچھ دستیاب نہیں۔';

  @override
  String earnWithdrawAvailable(String available) {
    return 'نکالنے کے لیے دستیاب: $available';
  }

  @override
  String earnWithdrawMinimum(String minimum) {
    return 'کم از کم ادائیگی: $minimum';
  }

  @override
  String earnAmountBelowMinimum(String minimum) {
    return 'کم از کم ادائیگی $minimum ہے۔';
  }

  @override
  String earnAmountAboveAvailable(String available) {
    return 'آپ $available تک نکال سکتے ہیں۔';
  }

  @override
  String earnRequestedOn(String date) {
    return 'درخواست دی گئی $date';
  }

  @override
  String earnPaidOn(String date) {
    return 'ادا کیا گیا $date';
  }

  @override
  String earnRejectionReason(String reason) {
    return 'وجہ: $reason';
  }

  @override
  String get earnLoadMoreFailed =>
      'مزید لوڈ نہیں ہو سکا۔ دوبارہ کوشش کرنے کے لیے ٹیپ کریں۔';

  @override
  String get ledgerTitle => 'لین دین';

  @override
  String get ledgerSubtitle => 'ہر آمدنی، واپسی اور ادائیگی';

  @override
  String get ledgerEmptyTitle => 'ابھی تک کوئی لین دین نہیں';

  @override
  String get ledgerEmptyBody =>
      'ڈیلیور ہونے والے آرڈرز کی آمدنی یہاں ظاہر ہوگی۔';

  @override
  String get ledgerLoadFailed => 'آپ کے لین دین لوڈ نہیں ہو سکے';

  @override
  String get ledgerTypeSale => 'آرڈر آمدنی';

  @override
  String get ledgerTypeSaleReversal => 'آرڈر واپس ہوا';

  @override
  String get ledgerTypeAdjustment => 'ایڈجسٹمنٹ';

  @override
  String get ledgerTypePayout => 'ادائیگی';

  @override
  String get ledgerTypePayoutReversal => 'ادائیگی واپس ہوئی';

  @override
  String ledgerOrderRef(String number) {
    return 'آرڈر #$number';
  }

  @override
  String ledgerBalanceAfter(String amount) {
    return 'بیلنس $amount';
  }

  @override
  String get revLoadFailedTitle => 'تبصرے لوڈ نہیں ہو سکے';

  @override
  String get revSending => 'بھیجا جا رہا ہے…';

  @override
  String get revNoRatingYet => 'ابھی تک کوئی ریٹنگ نہیں';

  @override
  String revAgoMinutesV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منٹ پہلے',
      one: '1 منٹ پہلے',
    );
    return '$_temp0';
  }

  @override
  String revAgoHoursV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count گھنٹے پہلے',
      one: '1 گھنٹہ پہلے',
    );
    return '$_temp0';
  }

  @override
  String revAgoDaysV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن پہلے',
      one: '1 دن پہلے',
    );
    return '$_temp0';
  }

  @override
  String revAgoWeeksV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ہفتے پہلے',
      one: '1 ہفتہ پہلے',
    );
    return '$_temp0';
  }

  @override
  String get prodFilterDrafts => 'ڈرافٹس';

  @override
  String get prodEmptyDraftsTitle => 'کوئی ڈرافٹ نہیں';

  @override
  String get prodEmptyDraftsBody =>
      'جن پروڈکٹس کو آپ ڈرافٹ کے طور پر محفوظ کریں گے وہ یہاں دکھائی دیں گی۔';

  @override
  String get prodDeleteTitle => 'اس پروڈکٹ کو حذف کریں؟';

  @override
  String prodDeleteBody(String title) {
    return '“$title” آپ کے اسٹور سے ہٹا دیا جائے گا۔ اسے واپس نہیں لایا جا سکتا۔';
  }

  @override
  String get prodDeleted => 'پروڈکٹ حذف کر دی گئی';

  @override
  String get prodDeleteFailed => 'پروڈکٹ حذف نہیں ہو سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get prodDeleteProduct => 'پروڈکٹ حذف کریں';

  @override
  String get prodMoreActions => 'مزید اقدامات';

  @override
  String get prodRemovePhoto => 'ہٹائیں';

  @override
  String get prodUploadingPhoto => 'تصویر اپ لوڈ ہو رہی ہے…';

  @override
  String get prodPhotoPickFailed =>
      'آپ کی تصاویر نہیں کھل سکیں۔ سیٹنگز میں فوٹو تک رسائی چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get prodPhotoUploadFailed =>
      'تصویر اپ لوڈ ناکام ہو گئی۔ دوبارہ کوشش کریں۔';

  @override
  String get prodWaitForUpload => 'تصویر اپ لوڈ مکمل ہونے کا انتظار کریں۔';

  @override
  String get prodErrorTitleRequired => 'ایک عنوان درج کریں۔';

  @override
  String get prodErrorPriceInvalid => 'ایک درست قیمت درج کریں۔';

  @override
  String get prodErrorStockInvalid => 'ایک مکمل عدد درج کریں، 0 یا زیادہ۔';

  @override
  String get prodErrorAmountInvalid => 'ایک درست رقم درج کریں۔';

  @override
  String get prodErrorFixFields => 'نمایاں کردہ فیلڈز چیک کریں۔';

  @override
  String get prodOptionAvailable => 'دستیاب';

  @override
  String get prodOptionUnavailable => 'ناموجود';

  @override
  String get prodLoadMoreFailed => 'مزید پروڈکٹس لوڈ نہیں ہو سکیں۔';

  @override
  String get snapPickFailed =>
      'کیمرہ یا آپ کی تصاویر نہیں کھل سکیں۔ سیٹنگز میں اجازتیں چیک کریں۔';

  @override
  String get snapPublishing => 'شائع ہو رہا ہے…';

  @override
  String get snapAnalyzeFailed =>
      'تصویر کا تجزیہ نہیں ہو سکا۔ دوبارہ کوشش کریں یا دوسری منتخب کریں۔';

  @override
  String get ordStatusCancelled => 'منسوخ';

  @override
  String get ordStatusRejected => 'مسترد';

  @override
  String get ordStatusAccepted => 'قبول شدہ';

  @override
  String get ordStatusPickedUp => 'اٹھا لیا گیا';

  @override
  String get ordStatusOnTheWay => 'راستے میں';

  @override
  String get ordStatusDelivered => 'ڈیلیور ہو گیا';

  @override
  String get ordMarkPreparing => 'تیاری شروع کریں';

  @override
  String get ordMarkReadyShort => 'تیار';

  @override
  String get ordRejectTitle => 'اس آرڈر کو مسترد کریں؟';

  @override
  String get ordRejectBody =>
      'خریدار کو مطلع کر دیا جائے گا۔ ایک وجہ منتخب کریں تاکہ انہیں پتا چل سکے کیا ہوا۔';

  @override
  String get ordRejectReasonOutOfStock => 'اشیاء اسٹاک میں نہیں';

  @override
  String get ordRejectReasonTooBusy => 'اسٹور ابھی بہت مصروف ہے';

  @override
  String get ordRejectReasonClosing => 'اسٹور جلد بند ہو رہا ہے';

  @override
  String get ordRejectReasonItemIssue => 'کسی چیز یا قیمت میں مسئلہ';

  @override
  String get ordRejectReasonOther => 'دوسری وجہ';

  @override
  String get ordRejectNoteHint => 'خریدار کے لیے نوٹ شامل کریں (اختیاری)';

  @override
  String get ordRejectConfirm => 'آرڈر مسترد کریں';

  @override
  String get ordAcceptTitle => 'تیاری میں کتنا وقت لگے گا؟';

  @override
  String get ordAcceptBody =>
      'خریدار اسے وہ وقت دیکھتا ہے جب تک آرڈر تیار نہیں ہو جاتا۔';

  @override
  String ordPrepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منٹ',
      one: '1 منٹ',
    );
    return '$_temp0';
  }

  @override
  String get ordPrepStoreDefault => 'آپ کا معمول';

  @override
  String ordAcceptWithTime(String time) {
    return 'قبول کریں · $time';
  }

  @override
  String get ordCallCustomer => 'خریدار کو کال کریں';

  @override
  String get ordCallRider => 'رائیڈر کو کال کریں';

  @override
  String get ordCallFailed => 'کال شروع نہیں ہو سکی';

  @override
  String ordItemNote(String note) {
    return 'نوٹ: $note';
  }

  @override
  String get ordDeliveryNotes => 'ڈیلیوری نوٹس';

  @override
  String get ordYourEarning => 'آپ کی آمدنی';

  @override
  String get ordCommission => 'پلیٹ فارم کمیشن';

  @override
  String ordReasonLabel(String reason) {
    return 'وجہ: $reason';
  }

  @override
  String get ordNotFoundTitle => 'آرڈر نہیں ملا';

  @override
  String get ordNotFoundBody =>
      'یہ آرڈر ہٹا دیا گیا ہو گا یا کسی دوسرے اسٹور کا ہے۔';

  @override
  String get ordLoadOneFailed => 'یہ آرڈر لوڈ نہیں ہو سکا';

  @override
  String get ordLoadMoreFailed => 'مزید آرڈرز لوڈ نہیں ہو سکے';

  @override
  String ordBrandDelivery(String brand) {
    return '$brand ڈیلیوری';
  }

  @override
  String get ordRiderStatusAssigned => 'رائیڈر مقرر کر دیا گیا';

  @override
  String get ordRiderStatusHeadingToPickup => 'آپ کے اسٹور کی طرف جا رہا ہے';

  @override
  String get ordRiderStatusAtPickup => 'آپ کے اسٹور پر';

  @override
  String get ordRiderStatusHeadingToDropoff => 'خریدار کی طرف جا رہا ہے';

  @override
  String get ordEmptyNew => 'ابھی کوئی نیا آرڈر نہیں';

  @override
  String get ordEmptyCancelled => 'کوئی منسوخ یا مسترد آرڈر نہیں';

  @override
  String get dashEarningsToday => 'آج کی آمدنی';

  @override
  String get dashVerifiedStore => 'تصدیق شدہ اسٹور';

  @override
  String notifNewOrderBodyNumber(String number) {
    return 'آرڈر #$number';
  }

  @override
  String get notifUpdatesChannelName => 'اسٹور اپ ڈیٹس';

  @override
  String get notifUpdatesChannelDescription =>
      'آرڈر کی تبدیلیاں، ادائیگیاں، تبصرے اور دیگر اسٹور اپ ڈیٹس';

  @override
  String get notifOrderUpdateTitle => 'آرڈر اپ ڈیٹ';

  @override
  String get notifOrderCancelledTitle => 'آرڈر منسوخ';

  @override
  String get notifPayoutTitle => 'ادائیگی اپ ڈیٹ';

  @override
  String get notifReviewTitle => 'نیا تبصرہ';

  @override
  String get common2ServerError =>
      'ہمارے سرور میں مسئلہ ہے۔ براہ کرم ایک لمحے بعد دوبارہ کوشش کریں۔';

  @override
  String get common2Offline =>
      'سرور تک رسائی نہیں ہو سکی۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String common2CannotOpen(String url) {
    return '$url نہیں کھل سکا';
  }

  @override
  String get common2Change => 'تبدیل کریں';

  @override
  String get common2Remove => 'ہٹائیں';

  @override
  String get authSessionExpired =>
      'آپ کا سیشن ختم ہو گیا ہے۔ براہ کرم دوبارہ سائن ان کریں۔';

  @override
  String get authAccountBanned =>
      'یہ اکاؤنٹ معطل کر دیا گیا ہے۔ مدد کے لیے سپورٹ سے رابطہ کریں۔';

  @override
  String uiAppTitle(String app) {
    return '$app سیلر';
  }

  @override
  String uiLanguageAppliedBody(String language) {
    return 'ایپ اب $language میں ہے۔';
  }

  @override
  String get uiOfflineTitle => 'ابھی کنکٹ نہیں ہو سکا';

  @override
  String onbPhoneHeroTitleBrand(String app) {
    return '$app پر فروخت شروع کریں';
  }

  @override
  String onbLegalContinuePrefixBrand(String app) {
    return 'جاری رکھ کر آپ $app کی ';
  }

  @override
  String onbAgreePrefixBrand(String app) {
    return 'میں $app کی ';
  }

  @override
  String onbLegalSuffixBrand(String app) {
    return '۔';
  }

  @override
  String onbCreateKickerBrand(String app) {
    return '$app میں خوش آمدید';
  }

  @override
  String onbDocsSubtitleBrand(String app) {
    return 'ہم $app کو محفوظ رکھنے کے لیے ہر سیلر کی تصدیق کرتے ہیں۔ عام طور پر 1–2 کاروباری دنوں میں جائزہ لیا جاتا ہے۔';
  }

  @override
  String get onbDocGovIdHintFull =>
      'قومی شناختی کارڈ، پاسپورٹ یا ڈرائیونگ لائسنس';

  @override
  String get onbOtpResend => 'کوڈ دوبارہ بھیجیں';

  @override
  String onbOtpResendIn(int seconds) {
    return '$seconds سیکنڈ میں کوڈ دوبارہ بھیجیں';
  }

  @override
  String get onbOtpResent => 'ہم نے آپ کو ایک نیا کوڈ بھیجا ہے۔';

  @override
  String get onbRejectedTitle => 'آپ کی درخواست میں تبدیلیوں کی ضرورت ہے';

  @override
  String onbRejectedReason(String reason) {
    return 'وجہ: $reason';
  }

  @override
  String get onbRejectedBody =>
      'نیچے نشان زد اشیاء کو درست کریں، پھر دوبارہ جمع کریں۔';

  @override
  String get onbDocRejected => 'مسترد';

  @override
  String onbDocRejectedReason(String reason) {
    return 'مسترد: $reason۔ ایک نئی اپ لوڈ کریں۔';
  }

  @override
  String get onbDocRejectedNoReason => 'مسترد۔ ایک نئی اپ لوڈ کریں۔';

  @override
  String get onbReupload => 'دوبارہ اپ لوڈ کریں';

  @override
  String get onbDocInReview => 'زیر جائزہ';

  @override
  String get onbDocApproved => 'منظور شدہ';

  @override
  String get onbUploading => 'اپ لوڈ ہو رہا ہے…';

  @override
  String get onbDocsViewTitle => 'آپ کی دستاویزات';

  @override
  String get onbDocsViewSubtitle =>
      'آپ نے تصدیق کے لیے کیا جمع کرایا اور ہر چیز کی حیثیت کیا ہے۔';

  @override
  String get onbDocsLockedNote =>
      'منظوری کے بعد دستاویزات تبدیل نہیں کی جا سکتیں۔ اگر کچھ اپ ڈیٹ کرنا ہو تو سپورٹ سے رابطہ کریں۔';

  @override
  String get onbDocsPendingNote =>
      'آپ کی دستاویزات کا جائزہ لیا جا رہا ہے۔ اگر ہماری ٹیم کو تبدیلیوں کی ضرورت ہو تو آپ انہیں یہاں اپ ڈیٹ کر سکیں گے۔';

  @override
  String get onbEditBusinessDetails => 'کاروباری تفصیلات میں ترمیم کریں';

  @override
  String get onbReviewAutoRefresh =>
      'یہ صفحہ خود بخود اپ ڈیٹ ہوتا ہے، اور منظوری ملتے ہی ہم آپ کو مطلع کریں گے۔';

  @override
  String get onbViewDocuments => 'جمع کرائی گئی دستاویزات دیکھیں';

  @override
  String get onbSuspendedTitle => 'آپ کا اسٹور معطل ہے';

  @override
  String get onbSuspendedBody =>
      'معطلی کے دوران آپ آرڈرز وصول یا اپنا اسٹور منظم نہیں کر سکتے۔ وجہ اور دوبارہ فعال کرنے کا طریقہ جاننے کے لیے سپورٹ سے رابطہ کریں۔';

  @override
  String get onbEmailSupport => 'ای میل سپورٹ';

  @override
  String get onbCallSupport => 'سپورٹ کو کال کریں';

  @override
  String get onbNoSupportContact =>
      'سپورٹ رابطے کی تفصیلات فی الحال دستیاب نہیں ہیں۔ براہ کرم بعد میں دوبارہ کوشش کریں۔';

  @override
  String get profBankCode => 'بینک کوڈ (SWIFT / روٹنگ)';

  @override
  String get profAccountNumberIban => 'اکاؤنٹ نمبر یا IBAN';

  @override
  String get profAppearance => 'ظاہری شکل';

  @override
  String get profAppearanceSubtitle =>
      'ایپ کی شکل منتخب کریں۔ سسٹم ڈیفالٹ آپ کے ڈیوائس کی ترتیب کی پیروی کرتا ہے۔';

  @override
  String get profAppearanceSystem => 'سسٹم ڈیفالٹ';

  @override
  String get profAppearanceLight => 'لائٹ';

  @override
  String get profAppearanceDark => 'ڈارک';

  @override
  String get profLogo => 'لوگو اور کور فوٹو';

  @override
  String get profUploadLogo => 'لوگو اپ لوڈ کریں';

  @override
  String get profAddCover => 'کور فوٹو شامل کریں (اختیاری)';

  @override
  String get profAcceptingOrders => 'آرڈرز قبول کرنا';

  @override
  String get profAcceptingOrdersOn => 'خریدار آپ کے اسٹور سے آرڈر دے سکتے ہیں۔';

  @override
  String get profAcceptingOrdersOff =>
      'روکا گیا — خریدار نئے آرڈرز نہیں دے سکتے۔';

  @override
  String get profPrepTime => 'تیاری کا وقت';

  @override
  String get profPrepTimeHint =>
      'آرڈر پک اپ کے لیے تیار ہونے سے پہلے آپ کو عام طور پر کتنا وقت درکار ہوتا ہے۔';

  @override
  String profMinutes(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String get prodOptStock => 'اسٹاک';

  @override
  String get prodOptStockHint => 'ٹریک نہ کرنے کے لیے خالی چھوڑیں';

  @override
  String get prodOptStockInvalid =>
      '0 سے 100000 تک ایک مکمل عدد درج کریں، یا خالی چھوڑیں';

  @override
  String get prodOptOutOfStock => 'اسٹاک ختم';

  @override
  String prodOptStockLeft(int count) {
    return '$count باقی';
  }

  @override
  String get hoursTitle => 'اوقاتِ کاروبار';

  @override
  String get hoursSetSwitch => 'اوقاتِ کاروبار مقرر کریں';

  @override
  String get hoursSetSwitchOn =>
      'خریدار صرف اس وقت آرڈر دے سکتے ہیں جب آپ کھلے ہوں۔';

  @override
  String get hoursSetSwitchOff =>
      'مقرر نہیں — آپ کا اسٹور ہمیشہ کھلا شمار ہوتا ہے۔';

  @override
  String get hoursOpen => 'کھلا';

  @override
  String get hoursClosed => 'بند';

  @override
  String get hoursClosedAllDay => 'پورا دن بند';

  @override
  String get hoursOpen24 => '24 گھنٹے کھلا';

  @override
  String get hoursAddRange => 'اوقات شامل کریں';

  @override
  String get hoursRemoveRange => 'یہ اوقات ہٹائیں';

  @override
  String get hoursCopyToAll => 'سب دنوں میں کاپی کریں';

  @override
  String hoursCopiedToAll(String day) {
    return '$day کے اوقات اب ہر دن پر لاگو ہوں گے۔';
  }

  @override
  String get hoursOpens => 'کھلتا ہے';

  @override
  String get hoursCloses => 'بند ہوتا ہے';

  @override
  String hoursRangeNextDay(String range) {
    return '$range (اگلے دن)';
  }

  @override
  String get hoursNextDayShort => 'اگلا دن';

  @override
  String hoursMaxRanges(int count) {
    return 'ایک دن میں زیادہ سے زیادہ $count وقتی حدود۔';
  }

  @override
  String get hoursErrOverlap => 'یہ اوقات اس دن کی کسی اور حد سے ٹکرا رہے ہیں۔';

  @override
  String hoursErrTooMany(int count) {
    return 'ایک دن میں زیادہ سے زیادہ $count وقتی حدود ہو سکتی ہیں۔';
  }

  @override
  String get hoursFixErrors =>
      'محفوظ کرنے سے پہلے نمایاں کردہ اوقات درست کریں۔';

  @override
  String get hoursSaved => 'اوقاتِ کاروبار اپ ڈیٹ ہو گئے۔';

  @override
  String get hoursDiscardTitle => 'تبدیلیاں مسترد کریں؟';

  @override
  String get hoursDiscardBody =>
      'اوقاتِ کاروبار میں آپ کی تبدیلیاں محفوظ نہیں ہوئیں۔';

  @override
  String get hoursDiscard => 'مسترد کریں';

  @override
  String get hoursKeepEditing => 'ترمیم جاری رکھیں';

  @override
  String hoursTimezone(String zone) {
    return 'اوقات $zone وقت میں ہیں۔';
  }

  @override
  String get hoursPauseHint =>
      'روکنے سے اوقاتِ کاروبار کے دوران بھی نئے آرڈرز رک جاتے ہیں۔';

  @override
  String get hoursSummaryNotSet => 'مقرر نہیں · ہمیشہ کھلا';

  @override
  String hoursSummaryToday(String hours) {
    return 'آج $hours';
  }

  @override
  String get hoursSummaryClosedToday => 'آج بند';

  @override
  String hoursSummaryClosedDays(String days) {
    return 'بند $days';
  }

  @override
  String get hoursSummaryAlwaysOpen => '24 گھنٹے، ہر روز کھلا';

  @override
  String get hoursStatusPaused => 'روکا گیا';

  @override
  String get hoursStatusPausedBody => 'نئے آرڈرز نہیں لے رہا';

  @override
  String hoursUntil(String time) {
    return '$time تک';
  }

  @override
  String hoursOpensAt(String time) {
    return '$time پر کھلتا ہے';
  }

  @override
  String get hoursNoSetHours => 'کوئی اوقات مقرر نہیں';

  @override
  String get hoursManage => 'منظم کریں';

  @override
  String get ledgerTypeRefundClawback => 'خریدار کو رقم کی واپسی';

  @override
  String ledgerRefundOf(String amount) {
    return '$amount ریفنڈ میں آپ کا حصہ';
  }

  @override
  String get ledgerSubtitleWithRefunds => 'ہر آمدنی، ریفنڈ، واپسی اور ادائیگی';

  @override
  String get ordMoneyCustomerPaid => 'کسٹمر نے ادا کیا';

  @override
  String get ordMoneyYourPayout => 'آپ کا پے آؤٹ';

  @override
  String get ordMoneyPayment => 'ادائیگی';

  @override
  String get ordMoneyRefundedFull => 'کسٹمر کو مکمل ریفنڈ کیا گیا';

  @override
  String get ordMoneyRefundedPartly => 'کسٹمر کو جزوی ریفنڈ کیا گیا';

  @override
  String get ordMoneyStatusPaid => 'ادا شدہ';

  @override
  String get ordMoneyStatusRefunded => 'ریفنڈ شدہ';

  @override
  String get ordMoneyStatusFailed => 'ادائیگی ناکام';

  @override
  String get ordMoneyStatusCollect => 'ڈیلیوری پر وصول کریں';

  @override
  String get ordMoneyStatusPending => 'ادائیگی کا انتظار';

  @override
  String get ordMoneyFundedByYou => 'آپ کی طرف سے فنڈڈ';

  @override
  String get ordMoneyFundedByPlatform => 'پلیٹ فارم کی طرف سے فنڈڈ';

  @override
  String get ordMoneyCofunded => 'مشترکہ فنڈنگ';

  @override
  String get ordMoneyNotEarned => 'کمایا نہیں گیا';

  @override
  String get ordMoneyNotEarnedRejected =>
      'آپ نے یہ آرڈر مسترد کیا، اس لیے آپ کو کچھ بھی کریڈٹ نہیں کیا گیا۔';

  @override
  String get ordMoneyNotEarnedCancelled =>
      'یہ آرڈر منسوخ ہو گیا، اس لیے آپ کو کچھ بھی کریڈٹ نہیں کیا گیا۔';

  @override
  String get ordMoneyItems => 'اشیاء';

  @override
  String get ordMoneyShopDiscount => 'آپ کی فنڈ کردہ رعایت';

  @override
  String ordMoneyCommissionRate(String rate) {
    return 'کمیشن ($rate%)';
  }

  @override
  String get ordMoneyRefundShare => 'آپ کی آمدنی سے لیا گیا ریفنڈ';

  @override
  String get ordMoneyAfterRefunds => 'ریفنڈز کے بعد پے آؤٹ';

  @override
  String ordMoneyPlatformNote(String amount) {
    return 'پلیٹ فارم نے رعایت کے $amount ادا کیے، اور ڈیلیوری فیس ڈیلیوری کو جاتی ہے — ان میں سے کوئی بھی آپ کے پے آؤٹ سے نہیں کٹتا۔';
  }

  @override
  String get ordMoneyDeliveryNote =>
      'ڈیلیوری فیس ڈیلیوری کو جاتی ہے اور آپ کے پے آؤٹ کا حصہ نہیں ہے۔';

  @override
  String get ordTlTitle => 'ٹائم لائن';

  @override
  String get ordTlPlaced => 'آرڈر دیا گیا';

  @override
  String get ordTlAccepted => 'قبول شدہ';

  @override
  String get ordTlReady => 'پک اپ کے لیے تیار';

  @override
  String get ordTlPickedUp => 'رائیڈر نے پک اپ کیا';

  @override
  String get ordTlDelivered => 'ڈیلیور ہو گیا';

  @override
  String get ordTlCancelled => 'منسوخ شدہ';

  @override
  String get ordTlRejected => 'مسترد شدہ';

  @override
  String ordTlPrepTook(int minutes) {
    return '$minutes منٹ میں تیار ہوا';
  }

  @override
  String get ordPrepCustom => 'دیگر';

  @override
  String get ordPrepCustomHint => 'منٹ';

  @override
  String get ordPrepCustomSuffix => 'منٹ';

  @override
  String ordPrepCustomInvalid(int max) {
    return '1 سے $max منٹ درج کریں';
  }

  @override
  String get alarmChannelName => 'نیا آرڈر الارم';

  @override
  String get alarmChannelDescription =>
      'نئے آرڈرز کے لیے بلند، بار بار بجنے والی الرٹ';

  @override
  String get alarmNewOrderTitle => 'نیا آرڈر!';

  @override
  String alarmNewOrdersTitle(int count) {
    return '$count نئے آرڈرز!';
  }

  @override
  String get alarmBody =>
      'ایک کسٹمر انتظار کر رہا ہے۔ الارم بند کرنے کے لیے اسے قبول یا مسترد کریں۔';

  @override
  String get alarmOpenOrder => 'آرڈر کھولیں';

  @override
  String get alarmSilence => 'خاموش کریں';

  @override
  String get alarmSettingsTitle => 'آرڈر الارم';

  @override
  String get alarmSettingsIntro =>
      'ایپ کھلی ہونے پر نئے آرڈرز کے لیے آپ کو کیسے الرٹ کیا جائے۔';

  @override
  String get alarmSettingsEnabled => 'نئے آرڈرز پر بجائیں';

  @override
  String get alarmSettingsEnabledBody =>
      'آپ کے قبول، مسترد یا آرڈر کھولنے تک ایک بلند، بار بار بجنے والی آواز کے ساتھ فل اسکرین الرٹ دکھاتا ہے۔';

  @override
  String get alarmSettingsSound => 'آواز';

  @override
  String get alarmSoundBell => 'اونچی گھنٹی';

  @override
  String get alarmSoundChime => 'چائم';

  @override
  String get alarmSettingsVolume => 'والیوم';

  @override
  String get alarmSettingsTest => 'ٹیسٹ';

  @override
  String get alarmSettingsVibrate => 'وائبریٹ';

  @override
  String get alarmSettingsKeepAwake => 'کھلا ہونے پر اسکرین آن رکھیں';

  @override
  String get alarmSettingsKeepAwakeBody =>
      'جب آپ کا اسٹور آرڈرز لے رہا ہو اور ایپ کھلی ہو تو اسکرین آن رہتی ہے۔';

  @override
  String get alarmSettingsBackgroundNote =>
      'ایپ بند ہونے پر نئے آرڈرز نوٹیفیکیشن کے طور پر آتے ہیں۔ کوئی بھی آرڈر مس نہ ہونے کے لیے اس ایپ کی نوٹیفیکیشنز کو اجازت دی رکھیں۔';

  @override
  String get busyButton => 'مصروف ہیں؟';

  @override
  String busyBadge(int minutes) {
    return '+$minutes منٹ';
  }

  @override
  String get busyTitle => 'ابھی بہت مصروف ہیں؟';

  @override
  String get busyBody =>
      'نئے آرڈرز سے تھوڑا وقفہ لیں یا خود کو تیاری کے لیے مزید وقت دیں۔ دونوں خود بخود ختم ہو جاتے ہیں۔';

  @override
  String get busySwitchOff =>
      'آپ کا اسٹور اسٹور سیٹنگز میں رکا ہوا ہے۔ آرڈرز دوبارہ وہاں سے آن کریں۔';

  @override
  String busyPausedUntil(String time) {
    return 'رکا ہوا · $time پر واپس آئے گا';
  }

  @override
  String get busyResumeNow => 'ابھی دوبارہ شروع کریں';

  @override
  String get busyPauseHeader => 'نئے آرڈرز اتنی دیر کے لیے روکیں';

  @override
  String busyPauseMinutes(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String get busyPauseTomorrow => 'کل کھلنے تک';

  @override
  String get busyPrepTitle => 'مصروف موڈ';

  @override
  String get busyPrepBody =>
      'اگلے ایک گھنٹے کے لیے اپنے تیاری کے وقت میں 15 منٹ شامل کریں۔';

  @override
  String busyPrepActive(int minutes, String time) {
    return '$time تک +$minutes منٹ تیاری کا وقت';
  }

  @override
  String get busyPrepStart => '+15 منٹ';

  @override
  String get busyPrepEnd => 'ختم کریں';

  @override
  String get insTitle => 'بصیرت';

  @override
  String get insEntryBody =>
      'سیلز، بہترین فروخت ہونے والی اشیاء اور مصروف اوقات';

  @override
  String get insRangeToday => 'آج';

  @override
  String get insRange7d => '7 دن';

  @override
  String get insRange30d => '30 دن';

  @override
  String get insRangeCustom => 'حسب ضرورت';

  @override
  String get insRangeTooLong => 'زیادہ سے زیادہ 92 دن کی رینج منتخب کریں';

  @override
  String get insSales => 'سیلز';

  @override
  String get insOrders => 'آرڈرز';

  @override
  String get insAvgOrder => 'اوسط آرڈر';

  @override
  String get insEarnings => 'آپ کی آمدنی';

  @override
  String get insSalesByDay => 'دن کے حساب سے سیلز';

  @override
  String get insOrdersByHour => 'گھنٹے کے حساب سے آرڈرز';

  @override
  String insBestDay(String day, String amount) {
    return 'بہترین دن: $day · $amount';
  }

  @override
  String insOrdersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آرڈرز',
      one: '1 آرڈر',
    );
    return '$_temp0';
  }

  @override
  String get insOperations => 'آپریشنز';

  @override
  String get insAcceptance => 'قبولیت کی شرح';

  @override
  String get insPrepTime => 'اوسط تیاری کا وقت';

  @override
  String insMinutes(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String get insCancellation => 'منسوخ یا مسترد';

  @override
  String get insOrdersPlaced => 'موصول ہونے والے آرڈرز';

  @override
  String get insBusyTimes => 'مصروف اوقات';

  @override
  String get insTopItems => 'بہترین فروخت ہونے والی اشیاء';

  @override
  String insSoldQty(int qty) {
    return '$qty فروخت ہوئے';
  }

  @override
  String get insRatings => 'درجہ بندیاں';

  @override
  String insReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جائزے',
      one: '1 جائزہ',
    );
    return '$_temp0';
  }

  @override
  String get insNoSales => 'اس مدت میں کوئی سیل نہیں۔';

  @override
  String get insNoReviews => 'اس مدت میں کوئی جائزہ نہیں۔';

  @override
  String get insEmptyTitle => 'ابھی دکھانے کے لیے کچھ نہیں';

  @override
  String get insEmptyBody =>
      'اس مدت میں آرڈرز آنے پر یہاں اعداد و شمار نظر آئیں گے۔';

  @override
  String get insLoadFailed => 'بصیرت لوڈ نہیں ہو سکی';

  @override
  String get accountDeleteTitle => 'اکاؤنٹ حذف کریں';

  @override
  String accountDeleteIntro(int days) {
    return 'تصدیق کرنے کے $days دن بعد آپ کا اکاؤنٹ حذف کر دیا جاتا ہے۔ اس دوران آپ سائن ان کر کے اسے منسوخ کر سکتے ہیں۔';
  }

  @override
  String get accountDeleteIntroNow =>
      'تصدیق کرنے کے فوراً بعد آپ کا اکاؤنٹ حذف کر دیا جاتا ہے۔';

  @override
  String get accountDeleteWhatGoes => 'ہم کیا حذف کرتے ہیں';

  @override
  String get accountDeleteWhatStays => 'ہم کیا رکھتے ہیں';

  @override
  String get accountDeleteBlockedTitle => 'پہلے یہ مکمل کریں';

  @override
  String accountDeleteWalletWarning(String amount) {
    return 'آپ کے والٹ میں ابھی بھی $amount موجود ہیں۔ اکاؤنٹ حذف کرنے سے یہ رقم ختم ہو جائے گی اور بعد میں اس کی واپسی ممکن نہیں ہوگی۔';
  }

  @override
  String get accountDeleteWalletConsent =>
      'میں متفق ہوں کہ میرا والٹ بیلنس ختم ہو جائے گا';

  @override
  String get accountDeleteReasonLabel => 'آپ کیوں جا رہے ہیں؟ (اختیاری)';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'تصدیق کے لیے $word ٹائپ کریں';
  }

  @override
  String get accountDeleteConfirmWord => 'DELETE';

  @override
  String get accountDeleteButton => 'میرا اکاؤنٹ حذف کریں';

  @override
  String get accountDeleteCodeTitle => 'تصدیق کریں کہ یہ آپ ہیں';

  @override
  String accountDeleteCodeBody(String phone) {
    return 'وہ 6 ہندسوں کا کوڈ درج کریں جو ہم نے $phone پر بھیجا ہے۔';
  }

  @override
  String get accountDeleteCodeButton => 'تصدیق کریں اور حذف کریں';

  @override
  String get accountDeletePendingTitle => 'حذف کرنے کا وقت طے ہو گیا';

  @override
  String accountDeletePendingBody(String date) {
    return 'آپ کا اکاؤنٹ $date کو حذف کر دیا جائے گا۔ تب تک آپ اپنا ارادہ بدل سکتے ہیں۔';
  }

  @override
  String get accountDeleteCancelButton => 'حذف کرنا منسوخ کریں';

  @override
  String get accountDeleteCancelled =>
      'حذف کرنا منسوخ کر دیا گیا۔ آپ کا اکاؤنٹ فعال رہے گا۔';

  @override
  String accountDeleteScheduledToast(String date) {
    return 'آپ کا اکاؤنٹ $date کو حذف کر دیا جائے گا۔ منسوخ کرنے کے لیے اس سے پہلے سائن ان کریں۔';
  }

  @override
  String get accountDeleteReauthNeeded =>
      'دوبارہ سائن ان کر کے تصدیق کریں کہ یہ آپ ہیں۔';

  @override
  String get accountDeletePromptTitle =>
      'آپ کا اکاؤنٹ حذف کرنے کے لیے شیڈول ہے';

  @override
  String accountDeletePromptBody(String date) {
    return 'یہ $date کو حذف کر دیا جائے گا۔ کیا آپ اسے رکھنا چاہتے ہیں؟';
  }

  @override
  String get accountDeleteKeepButton => 'میرا اکاؤنٹ رکھیں';

  @override
  String get accountDeleteContinueButton => 'حذف کرنے کے ساتھ جاری رکھیں';

  @override
  String get accountDeleteLoadFailed =>
      'آپ کی اکاؤنٹ تفصیلات لوڈ نہیں ہو سکیں۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get accountDeleteWalletTitle => 'والٹ';

  @override
  String get profDeleteAccount => 'اکاؤنٹ حذف کریں';

  @override
  String get authPhoneInUseOtherAccount =>
      'یہ فون نمبر ایک ایسے دوسرے اکاؤنٹ سے منسلک ہے جو کسی اور طریقے سے سائن ان ہوتا ہے۔ اسی طریقے سے سائن ان کریں، یا کوئی اور نمبر استعمال کریں۔';

  @override
  String get authEmailInUseOtherAccount =>
      'یہ ای میل ایک ایسے دوسرے اکاؤنٹ سے منسلک ہے جو کسی اور طریقے سے سائن ان ہوتا ہے۔ اس کی بجائے اسی طریقے سے سائن ان کریں (مثلاً اپنے فون نمبر سے)۔';

  @override
  String get pushPrimerTitle => 'نئے آرڈرز مس نہ کریں';

  @override
  String get pushPrimerBody =>
      'اطلاعات آن کریں تاکہ ایپ بند ہونے پر بھی نئے آرڈرز آپ تک پہنچیں۔ کسٹمرز آپ کے قبول کرنے کے منتظر ہیں۔';

  @override
  String get pushPrimerAllow => 'اطلاعات آن کریں';

  @override
  String get pushPrimerLater => 'ابھی نہیں';

  @override
  String get bankStatusVerified => 'تصدیق شدہ';

  @override
  String get bankStatusPending => 'جائزے کے تحت';

  @override
  String get bankStatusRejected => 'مسترد شدہ';

  @override
  String get bankFirstNotice =>
      'وہ اکاؤنٹ شامل کریں جس میں آپ کا پے آؤٹ جانا چاہیے۔ پہلے پے آؤٹ سے پہلے ہم اس کی تصدیق کرتے ہیں۔';

  @override
  String get bankPendingNotice =>
      'ہم اس اکاؤنٹ کی تصدیق کر رہے ہیں۔ تصدیق ہوتے ہی آپ پے آؤٹ کی درخواست دے سکتے ہیں۔';

  @override
  String get bankRejectedNotice =>
      'اس اکاؤنٹ کی تصدیق نہیں ہو سکی۔ تفصیلات چیک کریں اور انہیں دوبارہ محفوظ کریں۔';

  @override
  String get bankReverifyNotice =>
      'یہ تفصیلات تبدیل کرنے سے اکاؤنٹ دوبارہ تصدیق کے لیے بھیجا جاتا ہے۔ دوبارہ تصدیق ہونے تک پے آؤٹس رک جاتے ہیں۔';

  @override
  String get bankSavedReverify =>
      'محفوظ ہو گیا۔ اگلے پے آؤٹ سے پہلے آپ کے نئے اکاؤنٹ کی تصدیق کی جائے گی۔';

  @override
  String get earnNoBankNotice => 'نکالنے کے لیے بینک اکاؤنٹ شامل کریں';

  @override
  String get earnBankPendingNotice =>
      'آپ کے بینک اکاؤنٹ کی تصدیق ہو رہی ہے — تصدیق ہوتے ہی رقم نکالنا کھل جائے گا';

  @override
  String get earnBankRejectedNotice =>
      'آپ کے بینک اکاؤنٹ کی تصدیق نہیں ہو سکی — نکالنے کے لیے اسے اپ ڈیٹ کریں';

  @override
  String get earnRefunds30Days => 'واپس لی گئی رقم · پچھلے 30 دن';

  @override
  String get helpSection => 'مدد';

  @override
  String get helpSupport => 'مدد اور سپورٹ';

  @override
  String get helpBody =>
      'آرڈرز، پے آؤٹس یا اپنے اسٹور کے بارے میں سوالات ہیں؟ ہم سے رابطہ کریں۔';

  @override
  String get helpTerms => 'سروس کی شرائط';

  @override
  String get helpPrivacy => 'پرائیویسی پالیسی';

  @override
  String get quickAvailableLabel => 'آرڈر کے لیے دستیاب';

  @override
  String quickBackAt(String time) {
    return 'ختم ہو گیا · $time پر واپس آئے گا';
  }

  @override
  String get quickSoldOutBadge => 'ختم ہو گیا';

  @override
  String get quickLockedBadge => 'فروخت سے ہٹایا گیا';

  @override
  String get quickLockedTitle => 'پلیٹ فارم نے فروخت سے ہٹا دیا';

  @override
  String get quickLockedBody =>
      'پلیٹ فارم نے اس پروڈکٹ کو فروخت سے ہٹا دیا۔ آپ اب بھی اسے ترمیم کر سکتے ہیں، لیکن صرف سپورٹ ہی اسے دوبارہ فروخت پر لا سکتی ہے۔';

  @override
  String quickLockedReason(String reason) {
    return 'وجہ: $reason۔ دوبارہ فروخت پر لانے کے لیے سپورٹ سے رابطہ کریں۔';
  }

  @override
  String get quickMarkSoldOut => 'ختم شدہ کے طور پر نشان زد کریں';

  @override
  String get quickMarkSoldOutBody => 'جب تک آپ اسے دوبارہ آن نہ کریں';

  @override
  String get quickSoldOutToday => 'کل تک ختم شدہ';

  @override
  String get quickSoldOutTodayBody =>
      'جب آپ کل کھولیں گے تو یہ خود بخود واپس آ جائے گا';

  @override
  String get quickMarkAvailable => 'دستیاب کے طور پر نشان زد کریں';

  @override
  String get quickOptionOn => 'آپشن دستیاب';

  @override
  String get quickOptionOff => 'آپشن ختم';

  @override
  String get quickRestockTitle => 'دوبارہ فروخت پر لائیں؟';

  @override
  String get quickRestockBody =>
      'آپ نے ایک ایسی پروڈکٹ میں اسٹاک شامل کیا جو اسٹاک سے باہر نشان زد ہے۔ اسے فعال کریں تاکہ کسٹمرز دوبارہ آرڈر کر سکیں۔';

  @override
  String get quickRestockKeep => 'اسٹاک سے باہر رہنے دیں';

  @override
  String get quickRestockActivate => 'فعال کریں';

  @override
  String get quickSearchHint => 'پروڈکٹس یا SKU تلاش کریں';

  @override
  String get quickSearchEmptyTitle => 'کوئی میل کھاتی پروڈکٹ نہیں';

  @override
  String get quickSearchEmptyBody => 'کوئی اور نام یا SKU آزمائیں۔';

  @override
  String get quickStockUntracked => 'اسٹاک ٹریک نہیں کیا جاتا';

  @override
  String get quickTrackStock => 'اسٹاک ٹریک کریں';

  @override
  String get quickTrackStockOn =>
      'تعداد صفر ہونے پر خود بخود ختم شدہ ہو جاتا ہے۔';

  @override
  String get quickTrackStockOff =>
      'کوئی تعداد نہیں رکھی جاتی — جب تک آپ اسے ختم شدہ نشان زد نہ کریں یہ دستیاب رہتا ہے۔';

  @override
  String zoneInside(String zone) {
    return 'ڈیلیوری زون: $zone';
  }

  @override
  String get zoneOutside =>
      'یہ پتہ ہمارے ڈیلیوری زونز سے باہر ہے، اس لیے کسٹمرز کو ابھی آپ کا اسٹور نظر نہیں آ سکتا۔';

  @override
  String get engRevMore => 'مزید';

  @override
  String get engRevReport => 'جائزے کی رپورٹ کریں';

  @override
  String get engRevReported => 'رپورٹ ہو گئی';

  @override
  String get engRevHiddenByTeam =>
      'ہماری ٹیم نے چھپا دیا — کسٹمرز اسے نہیں دیکھتے اور یہ آپ کی ریٹنگ میں شمار نہیں ہوتا۔';

  @override
  String get engRevReportTitle => 'اس جائزے کی رپورٹ کریں';

  @override
  String get engRevReportBody =>
      'ہماری ٹیم ہر رپورٹ چیک کرتی ہے۔ قوانین کی خلاف ورزی کرنے والے جائزے چھپا دیے جاتے ہیں۔';

  @override
  String get engRevReportNoteHint =>
      'ہماری ٹیم کے لیے تفصیلات شامل کریں (اختیاری)';

  @override
  String get engRevReportSend => 'رپورٹ بھیجیں';

  @override
  String get engRevReportedTitle => 'رپورٹ بھیج دی گئی';

  @override
  String get engRevReportedBody => 'شکریہ — ہماری ٹیم اس کا جائزہ لے گی۔';

  @override
  String get engRevReasonSpam => 'اسپام یا اشتہار';

  @override
  String get engRevReasonOffensive => 'توہین آمیز یا بدتمیزی پر مبنی';

  @override
  String get engRevReasonFake => 'جعلی یا گمراہ کن';

  @override
  String get engRevReasonIrrelevant => 'میرے اسٹور یا پروڈکٹس سے متعلق نہیں';

  @override
  String get engRevReasonPersonalInfo => 'ذاتی معلومات شیئر کرتا ہے';

  @override
  String get engRevReasonOther => 'کچھ اور';

  @override
  String get rxAdd => 'شامل کریں';

  @override
  String get rxAddUnavailable => 'ایسی دوا شامل کریں جو آپ فراہم نہیں کر سکتے';

  @override
  String get rxAlreadyVerified =>
      'یہ نسخہ پہلے ہی تصدیق شدہ ہے۔ آرڈرز سے آرڈر قبول کریں۔';

  @override
  String get rxApprove => 'نسخہ ٹھیک ہے';

  @override
  String get rxApprovedBefore => 'پہلے منظور شدہ';

  @override
  String get rxBuildQuote => 'قیمت بنائیں';

  @override
  String get rxCurrentQuote => 'موجودہ قیمت';

  @override
  String get rxDeskTitle => 'نسخے';

  @override
  String get rxEmptyQuoted => 'آپ کی بھیجی گئی قیمتیں یہاں نظر آئیں گی۔';

  @override
  String get rxEmptyRequests => 'ابھی کوئی قیمت کی درخواست نہیں۔';

  @override
  String get rxEmptyVerify => 'نسخے کی جانچ کے منتظر کوئی آرڈر نہیں۔';

  @override
  String rxInsteadOf(String name) {
    return '$name کی بجائے';
  }

  @override
  String get rxLess => 'ایک کم';

  @override
  String get rxLineUnavailable => 'دستیاب نہیں';

  @override
  String get rxMarkSubstitute => 'متبادل برائے…';

  @override
  String get rxMore => 'ایک زیادہ';

  @override
  String get rxNearbyBadge => 'قریبی';

  @override
  String get rxNewBadge => 'نیا';

  @override
  String get rxNewQuote => 'نئی قیمت بھیجیں';

  @override
  String get rxNoFiles => 'کوئی صفحات اپ لوڈ نہیں ہوئے۔';

  @override
  String get rxNoLongerPending => 'اس نسخے پر اب کسی کارروائی کی ضرورت نہیں۔';

  @override
  String get rxNotSubstitute => 'متبادل نہیں';

  @override
  String rxOpenPage(int number) {
    return 'صفحہ $number کھولیں';
  }

  @override
  String get rxOrderItems => 'آرڈر میں موجود اشیاء';

  @override
  String get rxOrderPrescriptions => 'نسخہ';

  @override
  String get rxOrderRejected =>
      'آرڈر مسترد ہو گیا۔ کسٹمر کو رقم واپس کر دی جاتی ہے۔';

  @override
  String rxPatientAge(int years) {
    return '$years سال';
  }

  @override
  String get rxPatientCustomer => 'کسٹمر';

  @override
  String get rxProductRequires => 'نسخہ درکار ہے';

  @override
  String get rxProductRequiresHelp =>
      'کسٹمرز کو نسخہ منسلک کرنا ضروری ہے، اور آرڈر قبول کرنے سے پہلے آپ اس کی جانچ کرتے ہیں۔';

  @override
  String get rxQuoteAcceptedBadge => 'آرڈر ہو گیا';

  @override
  String get rxQuoteDeclinedBadge => 'مسترد شدہ';

  @override
  String get rxQuoteExpiredBadge => 'میعاد ختم';

  @override
  String get rxQuoteNotesHint => 'کسٹمر کے لیے نوٹ (اختیاری)';

  @override
  String get rxQuoteSent => 'کسٹمر کو قیمت بھیج دی گئی۔';

  @override
  String get rxQuoteSentBadge => 'قیمت بھیج دی گئی';

  @override
  String get rxReject => 'مسترد کریں';

  @override
  String get rxRejectAlsoPrescription =>
      'نسخہ بھی مسترد ہو جاتا ہے اور کسٹمر سے اسے دوبارہ اپ لوڈ کرنے کو کہا جاتا ہے۔';

  @override
  String get rxRejectConfirm => 'مسترد کریں';

  @override
  String get rxRejectNote => 'کسٹمر کے لیے نوٹ (اختیاری)';

  @override
  String get rxRejectNoteRequired => 'وجہ بتائیں (لازمی)';

  @override
  String get rxRejectTitle => 'آپ اسے کیوں مسترد کر رہے ہیں؟';

  @override
  String get rxRejectedBadge => 'مسترد شدہ';

  @override
  String get rxRemoveLine => 'ہٹائیں';

  @override
  String get rxRequestRejected =>
      'نسخہ مسترد ہو گیا۔ کسٹمر سے اسے دوبارہ اپ لوڈ کرنے کو کہا جاتا ہے۔';

  @override
  String rxRequestTitle(int id) {
    return 'نسخہ #$id';
  }

  @override
  String get rxSearchProducts => 'اپنی پروڈکٹس تلاش کریں';

  @override
  String get rxSendQuote => 'قیمت بھیجیں';

  @override
  String rxSendQuoteTotal(String total) {
    return 'قیمت بھیجیں · $total';
  }

  @override
  String get rxSubstituteFor => 'کس تجویز کردہ دوا کی جگہ لے رہی ہے؟';

  @override
  String get rxSubstituteHint => 'مثلاً Augmentin 625';

  @override
  String get rxTabQuoted => 'قیمت دی گئی';

  @override
  String get rxTabRequests => 'قیمت کی درخواستیں';

  @override
  String get rxTabVerify => 'جانچنا باقی';

  @override
  String get rxUnavailableHint => 'دوا کا نام';

  @override
  String get rxVerified => 'نسخہ تصدیق شدہ۔ اب آپ آرڈر قبول کر سکتے ہیں۔';

  @override
  String get rxVerifiedBadge => 'تصدیق شدہ';

  @override
  String get rxVerifyBadge => 'نسخہ چیک کریں';

  @override
  String get rxVerifyCta => 'نسخہ چیک کریں';

  @override
  String get rxVerifyTitle => 'نسخہ چیک کریں';

  @override
  String get ordMoneyTaxYouRemit =>
      'ٹیکس وصول کیا گیا (آپ اسے ٹیکس آفس کو ادا کرتے ہیں)';

  @override
  String get ordMoneyTaxPlatformRemits =>
      'قیمت میں شامل ٹیکس (پلیٹ فارم ادا کرتا ہے)';

  @override
  String get supportTicketsTitle => 'میری سپورٹ درخواستیں';

  @override
  String get supportNewTicket => 'نئی درخواست';

  @override
  String get supportTicketsEmptyBody =>
      'ابھی تک کوئی سپورٹ درخواست نہیں۔ ہم سے آرڈرز، پے آؤٹس، اپنی پروڈکٹس یا اپنے اکاؤنٹ کے بارے میں پوچھیں — ہم یہیں جواب دیتے ہیں۔';

  @override
  String get supportLoadFailed =>
      'ہم یہ لوڈ نہیں کر سکے۔ اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get supportRetry => 'دوبارہ کوشش کریں';

  @override
  String get supportShowMore => 'مزید دکھائیں';

  @override
  String get supportNewTitle => 'سپورٹ سے رابطہ کریں';

  @override
  String get supportWhatAbout => 'یہ کس بارے میں ہے؟';

  @override
  String supportAboutOrder(String number) {
    return 'آرڈر $number کے بارے میں';
  }

  @override
  String get supportMessageLabel => 'مسئلہ بیان کریں';

  @override
  String get supportMessageHint =>
      'ہمیں بتائیں کیا ہوا۔ تصاویر مددگار ثابت ہوتی ہیں۔';

  @override
  String get supportAddPhoto => 'تصویر شامل کریں';

  @override
  String get supportRemovePhoto => 'تصویر ہٹائیں';

  @override
  String get supportSend => 'بھیجیں';

  @override
  String get supportSendRequest => 'درخواست بھیجیں';

  @override
  String get supportMessageTooShort =>
      'براہ کرم تھوڑا مزید لکھیں تاکہ ہم مدد کر سکیں۔';

  @override
  String get supportChooseCategory =>
      'منتخب کریں کہ آپ کی درخواست کس بارے میں ہے۔';

  @override
  String get supportSendFailed => 'ہم وہ بھیج نہیں سکے۔ دوبارہ کوشش کریں۔';

  @override
  String get supportReplyHint => 'جواب لکھیں…';

  @override
  String get supportClose => 'بند کریں';

  @override
  String get supportReopen => 'دوبارہ کھولیں';

  @override
  String get supportClosedNote =>
      'یہ درخواست بند ہے۔ اگر آپ کو اب بھی مدد چاہیے تو اسے دوبارہ کھولیں۔';

  @override
  String get supportYou => 'آپ';

  @override
  String get supportAgent => 'سپورٹ';

  @override
  String get supportStatusOpen => 'سپورٹ کا انتظار';

  @override
  String get supportStatusPending => 'سپورٹ نے جواب دیا';

  @override
  String get supportStatusResolved => 'حل شدہ';

  @override
  String get supportStatusClosed => 'بند';

  @override
  String get alarmBackgroundNoteAndroid =>
      'ایپ کے بیک گراؤنڈ میں ہونے پر، نیا آرڈر 3 منٹ تک الارم نوٹیفیکیشن کے طور پر بجتا ہے، یہاں تک کہ لاک اسکرین پر بھی (آرڈر کی تفصیلات کے بغیر)۔ اس ایپ کے لیے نوٹیفیکیشنز کو اجازت دی رکھیں اور بیٹری کی اصلاح بند رکھیں۔';

  @override
  String get alarmBackgroundNoteIos =>
      'ایپ کے بیک گراؤنڈ میں ہونے یا فون لاک ہونے پر، آئی فون نئے آرڈر کی آواز صرف ایک بار ٹائم سینسیٹو نوٹیفیکیشن کے طور پر بجاتا ہے؛ یہ مسلسل نہیں بج سکتا۔ نوٹیفیکیشنز اور ٹائم سینسیٹو الرٹس کو اجازت دی رکھیں، اور اسٹور کھلا ہونے کے دوران ایپ کو کاؤنٹر پر کھلا رکھیں۔';

  @override
  String get alarmBatteryPromptTitle => 'نئے آرڈرز سے محروم نہ ہوں';

  @override
  String get alarmBatteryPromptBody =>
      'فون کے غیر فعال رہنے کے دوران بیٹری بچانے کے لیے Android آرڈر الرٹس میں تاخیر کر سکتا ہے۔ ایپ کو بیٹری کی پابندیوں کے بغیر چلنے کی اجازت دیں تاکہ نئے آرڈرز فوراً بجیں۔';

  @override
  String get alarmBatteryPromptAllow => 'اجازت دیں';

  @override
  String get alarmBatteryPromptLater => 'ابھی نہیں';

  @override
  String get alarmBgTitle => 'نیا آرڈر';

  @override
  String get alarmBgBody =>
      'ایک کسٹمر انتظار کر رہا ہے۔ اسے قبول یا مسترد کرنے کے لیے ایپ کھولیں۔';

  @override
  String get alarmOpen => 'کھولیں';

  @override
  String get alarmReadyTitle => 'ہو سکتا ہے الارم سنائی نہ دے';

  @override
  String get alarmReadyNotifications =>
      'اس ایپ کے لیے نوٹیفیکیشنز بند ہیں، اس لیے نئے آرڈرز خاموشی سے آتے ہیں۔';

  @override
  String get alarmReadyChannel =>
      '\"نیا آرڈر الارم\" نوٹیفیکیشنز خاموش یا بند ہیں۔';

  @override
  String get alarmReadyBattery =>
      'فون کے غیر فعال رہنے کے دوران بیٹری کی اصلاح نئے آرڈر الرٹس میں تاخیر کر سکتی ہے۔';

  @override
  String get alarmReadyFullScreen =>
      'فل اسکرین الرٹس بند ہیں، اس لیے الارم لاک فون کی اسکرین روشن نہیں کر سکتا۔';

  @override
  String get alarmReadyFix => 'ٹھیک کریں';

  @override
  String get alarmShow => 'دکھائیں';

  @override
  String alarmMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مزید نئے آرڈرز منتظر ہیں',
      one: '1 مزید نیا آرڈر منتظر ہے',
    );
    return '$_temp0';
  }

  @override
  String get onbAccountMenu => 'اکاؤنٹ';

  @override
  String get ordCancelOrder => 'آرڈر منسوخ کریں';

  @override
  String get ordCancelTitle => 'کیا یہ آرڈر منسوخ کریں؟';

  @override
  String get ordCancelBody =>
      'آپ اسے پہلے ہی قبول کر چکے ہیں۔ کسٹمر کو رقم واپس کی جائے گی اور وجہ بتائی جائے گی۔ بار بار منسوخی آپ کے اسٹور کو متاثر کر سکتی ہے۔';

  @override
  String get ordCancelKeep => 'آرڈر رکھیں';

  @override
  String get ordCancelConfirm => 'آرڈر منسوخ کریں';

  @override
  String get ordCancelReasonItemUnavailable => 'ایک آئٹم دستیاب نہیں ہے';

  @override
  String get ordCancelReasonClosing => 'اسٹور بند کرنا ضروری ہے';

  @override
  String get ordGetHelp => 'اس آرڈر کے بارے میں مدد حاصل کریں';

  @override
  String get ordRiderStatusAtDropoff => 'کسٹمر کے دروازے پر';

  @override
  String get ordRiderStatusReturning =>
      'ڈیلیوری ناکام ہوئی · اشیاء واپس لا رہا ہے';

  @override
  String get ordRiderStatusReturned => 'اشیاء اسٹور کو واپس کر دی گئیں';

  @override
  String get profZoneReviewTitle => 'زون تبدیلی جائزے کے لیے بھیج دی گئی';

  @override
  String get profZoneReviewBody =>
      'جب تک ہماری ٹیم منتقلی کی منظوری نہیں دیتی، آپ کا اسٹور اپنے موجودہ زون میں رہے گا۔';

  @override
  String profZoneReviewBodyZone(String zone) {
    return 'درخواست کردہ: $zone۔ جب تک ہماری ٹیم منتقلی کی منظوری نہیں دیتی، آپ کا اسٹور اپنے موجودہ زون میں رہے گا۔';
  }

  @override
  String get profZoneReviewWithdraw => 'درخواست واپس لیں';

  @override
  String get rxClaimTitle => 'یہ درخواست لیں';

  @override
  String get rxClaimBody =>
      'قریبی فارمیسیاں یہ درخواست دیکھ سکتی ہیں۔ خود قیمت دینے اور مریض کی مکمل تفصیلات دیکھنے کے لیے اسے لیں۔';

  @override
  String get rxClaimAction => 'درخواست لیں';

  @override
  String get rxPrivacyNote =>
      'جب تک آپ کی فارمیسی درخواست نہیں لیتی، صرف ابتدائیے اور عمر کا دائرہ دکھایا جاتا ہے۔';

  @override
  String rxPatientAgeBand(String band) {
    return 'عمر $band';
  }

  @override
  String rxHiddenFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فائلیں منتظر ہیں۔',
      one: '1 فائل منتظر ہے۔',
    );
    return '$_temp0';
  }

  @override
  String get rxClaimedNote =>
      'یہ درخواست اب آپ کی فارمیسی کے پاس ہے۔ 30 منٹ کے اندر قیمت بھیجیں ورنہ یہ قریبی فارمیسیوں کو واپس چلی جائے گی۔';

  @override
  String get rxReleaseAction => 'واپس کریں';

  @override
  String get prodSectionSpecs => 'خصوصیات';

  @override
  String get prodSpecsHelp =>
      'پروڈکٹ صفحے پر دکھائی دیتی ہیں۔ جو معلوم نہ ہو اسے خالی چھوڑ دیں۔';

  @override
  String get prodSpecNotSet => 'مقرر نہیں';

  @override
  String get commonYes => 'ہاں';

  @override
  String get commonNo => 'نہیں';

  @override
  String ordScheduledFor(String slot) {
    return 'شیڈول · $slot';
  }

  @override
  String get posTitle => 'پوائنٹ آف سیل';

  @override
  String get posEntryBody =>
      'کاؤنٹر پر بیچیں: اسکین کریں، نقد یا کارڈ لیں، رسید پرنٹ کریں';

  @override
  String get posLock => 'لاک کریں';

  @override
  String get posSetupTitle => 'اپنا ٹِل سیٹ اپ کریں';

  @override
  String get posSetupBody =>
      'آپ اس ٹِل کے مینیجر ہوں گے۔ کیشیئر بعد میں شامل کریں، ہر ایک کا اپنا PIN ہوگا۔';

  @override
  String get posSetupNameHint => 'آپ کا نام';

  @override
  String get posSetupPinHint => 'PIN (4 سے 6 ہندسے)';

  @override
  String get posSetupPinAgainHint => 'PIN دوبارہ درج کریں';

  @override
  String get posSetupPinRule => 'اپنا نام اور 4 سے 6 ہندسوں کا PIN درج کریں۔';

  @override
  String get posSetupPinMismatch => 'دونوں PIN مختلف ہیں۔';

  @override
  String get posSetupStart => 'بیچنا شروع کریں';

  @override
  String get posDefaultTillName => 'فرنٹ کاؤنٹر';

  @override
  String get posTillNameHint => 'ٹِل کا نام';

  @override
  String get posPickTillTitle => 'یہ کون سا ٹِل ہے؟';

  @override
  String get posPickTillBody =>
      'وہ ٹِل چنیں جو یہ ڈیوائس ہے، یا نیا شامل کریں۔';

  @override
  String get posAddTill => 'ٹِل شامل کریں';

  @override
  String get posAdd => 'شامل کریں';

  @override
  String get posShiftOpen => 'شفٹ کھلی ہے';

  @override
  String get posWhoIsSelling => 'ٹِل پر کون ہے؟';

  @override
  String get posManager => 'مینیجر';

  @override
  String get posCashier => 'کیشیئر';

  @override
  String posHelloName(String name) {
    return 'ہیلو $name';
  }

  @override
  String get posEnterPin => 'اپنا PIN درج کریں';

  @override
  String get posNotYou => 'آپ نہیں ہیں؟';

  @override
  String get posPinDelete => 'مٹائیں';

  @override
  String get posPinEnter => 'درج کریں';

  @override
  String get posOpenShiftTitle => 'شفٹ شروع کریں';

  @override
  String posOpenShiftBody(String name, String till) {
    return '$till پر $name۔ شروع کرنے کے لیے دراز میں نقد گنیں۔';
  }

  @override
  String get posOpenShift => 'شفٹ شروع کریں';

  @override
  String get posSales => 'فروخت';

  @override
  String get posShift => 'شفٹ';

  @override
  String get posSettings => 'ٹِل کی سیٹنگز';

  @override
  String get posSearchHint => 'پروڈکٹ تلاش کریں یا اسکین کریں';

  @override
  String get posAll => 'سب';

  @override
  String get posNoProducts =>
      'ابھی بیچنے کے لیے کوئی پروڈکٹ نہیں۔ پہلے پروڈکٹس شامل کریں۔';

  @override
  String get posNoMatch => 'کچھ نہیں ملا';

  @override
  String get posOutOfStock => 'اسٹاک ختم';

  @override
  String posCodeNotFound(String code) {
    return 'آپ کے اسٹور میں کوڈ $code والی کوئی چیز نہیں';
  }

  @override
  String get posScanTitle => 'بارکوڈ اسکین کریں';

  @override
  String get posScanBody => 'کوڈ کو فریم کے اندر رکھیں';

  @override
  String get posRequired => 'ضروری';

  @override
  String posAddForPrice(String price) {
    return 'شامل کریں · $price';
  }

  @override
  String get posCart => 'کارٹ';

  @override
  String posViewCart(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آئٹمز',
      one: '1 آئٹم',
    );
    return '$_temp0 · $total';
  }

  @override
  String get posCartEmpty =>
      'فروخت شروع کرنے کے لیے پروڈکٹس اسکین کریں یا ٹیپ کریں';

  @override
  String get posWalkIn => 'اسٹور پر آنے والا خریدار';

  @override
  String get posAddCustomer => 'خریدار شامل کریں';

  @override
  String get posAddCustomerBody =>
      'ان کی خریداری ان کے Taste Track آرڈرز میں نظر آئے گی';

  @override
  String get posPhoneHint => 'فون نمبر';

  @override
  String get posFindCustomer => 'خریدار تلاش کریں';

  @override
  String get posCustomerNotFound => 'اس نمبر کا کوئی خریدار نہیں';

  @override
  String get posCustomer => 'خریدار';

  @override
  String get posMore => 'مزید';

  @override
  String get posParkedSales => 'روکی ہوئی فروخت';

  @override
  String get posParkSale => 'یہ فروخت روک لیں';

  @override
  String get posPark => 'روک لیں';

  @override
  String get posParkLabelHint => 'نام دیں (اختیاری)، مثلاً نیلی جیکٹ';

  @override
  String get posParked => 'فروخت روک لی گئی';

  @override
  String get posNoParked => 'کوئی فروخت روکی ہوئی نہیں';

  @override
  String posParkedItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لائنیں',
      one: '1 لائن',
    );
    return '$_temp0';
  }

  @override
  String get posResume => 'دوبارہ شروع کریں';

  @override
  String get posFinishCurrentFirst => 'پہلے موجودہ فروخت مکمل کریں یا روک لیں';

  @override
  String get posClearCart => 'کارٹ خالی کریں';

  @override
  String posPriceChanged(String price) {
    return 'قیمت $price';
  }

  @override
  String posPercentOffShort(String percent) {
    return '$percent% رعایت';
  }

  @override
  String posAmountOffShort(String amount) {
    return '$amount رعایت';
  }

  @override
  String get posPriceNeedsManager =>
      'نئی قیمت کے لیے مینیجر سے منظوری لی جائے گی';

  @override
  String get posSubtotal => 'ذیلی کل';

  @override
  String get posDiscount => 'رعایت';

  @override
  String get posDiscountApplied => 'رعایت لگ گئی';

  @override
  String get posSaleDiscount => 'فروخت پر رعایت';

  @override
  String get posTax => 'ٹیکس';

  @override
  String get posTaxIncluded => 'ٹیکس شامل';

  @override
  String get posRounding => 'راؤنڈنگ';

  @override
  String get posTotal => 'کل';

  @override
  String get posCharge => 'وصول کریں';

  @override
  String get posPercentOff => '% رعایت';

  @override
  String get posAmountOff => 'رقم کی رعایت';

  @override
  String get posNewPrice => 'نئی قیمت';

  @override
  String get posReasonHint => 'وجہ (اختیاری)';

  @override
  String get posRemove => 'ہٹائیں';

  @override
  String get posApply => 'لاگو کریں';

  @override
  String get posApprovalTitle => 'مینیجر کی منظوری';

  @override
  String get posApprovalBody =>
      'اس کی اجازت کے لیے مینیجر اپنا PIN درج کرتا ہے';

  @override
  String get posTotalDue => 'کل واجب الادا';

  @override
  String posRoundedBy(String amount) {
    return 'نقد کے لیے $amount راؤنڈ کیا گیا';
  }

  @override
  String get posCash => 'نقد';

  @override
  String get posCardMachine => 'کارڈ مشین';

  @override
  String get posSplit => 'تقسیم کریں';

  @override
  String get posOnCard => 'کارڈ سے';

  @override
  String get posSlipReference => 'سلپ نمبر (اختیاری)';

  @override
  String get posCashReceived => 'نقد وصول ہوا';

  @override
  String posCashPart(String amount) {
    return 'نقد حصہ: $amount';
  }

  @override
  String get posExact => 'پوری رقم';

  @override
  String get posChangeDue => 'بقایا';

  @override
  String get posStillDue => 'ابھی باقی';

  @override
  String get posTakePayment => 'ادائیگی لیں';

  @override
  String get posSaleComplete => 'فروخت مکمل';

  @override
  String get posPrint => 'پرنٹ کریں';

  @override
  String get posSendReceipt => 'رسید بھیجیں';

  @override
  String get posNewSale => 'نئی فروخت';

  @override
  String posReceiptShareText(String store, String url) {
    return '$store سے آپ کی رسید: $url';
  }

  @override
  String get posLinkCopied => 'رسید کا لنک کاپی ہو گیا';

  @override
  String get posReceiptNumber => 'رسید';

  @override
  String posReceiptTaxNo(String number) {
    return 'ٹیکس نمبر $number';
  }

  @override
  String get posChange => 'بقایا';

  @override
  String get posRefunded => 'ریفنڈ کیا گیا';

  @override
  String get posPartlyRefunded => 'جزوی ریفنڈ';

  @override
  String get posSearchReceipt => 'رسید نمبر';

  @override
  String get posThisShift => 'یہ شفٹ';

  @override
  String get posAllSales => 'تمام فروخت';

  @override
  String get posNoSales => 'ابھی کوئی فروخت نہیں';

  @override
  String get posLoadMore => 'مزید دکھائیں';

  @override
  String get posRefund => 'ریفنڈ';

  @override
  String get posRefundDone => 'ریفنڈ ہو گیا';

  @override
  String posReturnableOf(int left, int total) {
    return '$total میں سے $left واپس ہو سکتے ہیں';
  }

  @override
  String get posCashFromDrawer => 'دراز سے نقد';

  @override
  String get posBackOnShelf => 'واپس شیلف پر';

  @override
  String get posBackOnShelfBody =>
      'آئٹمز واپس اسٹاک میں شامل ہو جاتے ہیں۔ خراب سامان کے لیے بند رکھیں۔';

  @override
  String posRefundAmount(String amount) {
    return '$amount ریفنڈ کریں';
  }

  @override
  String get posPickItemsToReturn => 'واپس ہونے والے آئٹمز چنیں';

  @override
  String get posZReport => 'Z رپورٹ';

  @override
  String get posShiftSummary => 'شفٹ';

  @override
  String get posOpenedAt => 'شروع ہوئی';

  @override
  String get posClosedAt => 'بند ہوئی';

  @override
  String get posSalesCount => 'فروخت';

  @override
  String get posGrossSales => 'کل فروخت';

  @override
  String get posDiscounts => 'رعایتیں';

  @override
  String posRefundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ریفنڈز',
      one: '1 ریفنڈ',
    );
    return '$_temp0';
  }

  @override
  String get posByPayment => 'ادائیگی کے لحاظ سے';

  @override
  String get posByCashier => 'کیشیئر کے لحاظ سے';

  @override
  String get posDrawer => 'کیش دراز';

  @override
  String get posOpeningFloat => 'ابتدائی نقد';

  @override
  String get posCashSales => 'نقد فروخت';

  @override
  String get posPayIn => 'نقد جمع';

  @override
  String get posPayOut => 'نقد نکاسی';

  @override
  String get posCashDrop => 'کیش ڈراپ';

  @override
  String get posCashRefunds => 'نقد ریفنڈز';

  @override
  String get posExpectedCash => 'دراز میں متوقع';

  @override
  String get posCountedCash => 'گنا گیا';

  @override
  String get posDifference => 'فرق';

  @override
  String get posCloseShift => 'شفٹ بند کریں';

  @override
  String get posCountDrawer => 'دراز میں نقد گنیں';

  @override
  String get posCountMatches => 'گنتی درست ہے';

  @override
  String posCountOffBy(String amount) {
    return '$amount کا فرق';
  }

  @override
  String get posCloseNotesHint => 'نوٹس (گنتی میں فرق ہو تو ضروری)';

  @override
  String get posShiftClosed => 'شفٹ بند ہو گئی';

  @override
  String get posDone => 'ہو گیا';

  @override
  String get posSave => 'محفوظ کریں';

  @override
  String get posPrinter => 'رسید پرنٹر';

  @override
  String get posNoPrinter => 'ابھی کوئی پرنٹر نہیں';

  @override
  String get posPrinterBluetooth => 'Bluetooth';

  @override
  String get posPrinterLan => 'نیٹ ورک';

  @override
  String get posChoosePrinter => 'پرنٹر چنیں';

  @override
  String get posTestPrint => 'ٹیسٹ پرنٹ';

  @override
  String get posTestPrintBody => 'Taste Track POS\nپرنٹر جڑ گیا';

  @override
  String get posPrinterHelp =>
      'پہلے اپنے فون کی Bluetooth سیٹنگز میں پرنٹر پیئر کریں۔ Sunmi ڈیوائسز میں بلٹ اِن پرنٹر InnerPrinter کے نام سے نظر آتا ہے۔';

  @override
  String get posPrinterIpHint => 'پرنٹر کا ایڈریس، مثلاً 192.168.1.50';

  @override
  String get posNoPairedPrinters =>
      'کوئی پیئر شدہ پرنٹر نہیں۔ Bluetooth سیٹنگز میں ایک پیئر کریں، پھر واپس آئیں۔';

  @override
  String get posPrinterNotSet => 'ٹِل سیٹنگز میں رسید پرنٹر سیٹ اپ کریں';

  @override
  String get posPrinterUnreachable =>
      'پرنٹر سے رابطہ نہیں ہو سکا۔ دیکھیں کہ وہ آن اور پیئر ہے۔';

  @override
  String get posStaff => 'کیشیئرز';

  @override
  String posCashierCap(String percent) {
    return 'کیشیئر · $percent% تک رعایت';
  }

  @override
  String get posResetPin => 'PIN تبدیل کریں';

  @override
  String posResetPinFor(String name) {
    return '$name کے لیے نیا PIN';
  }

  @override
  String get posAddCashier => 'کیشیئر شامل کریں';

  @override
  String get posManagerBody =>
      'رعایت، ریفنڈ اور نقد کی منظوری دے سکتا ہے، اور اسٹاف سنبھال سکتا ہے';

  @override
  String get posDiscountCap => 'وہ زیادہ سے زیادہ کتنی رعایت دے سکتے ہیں';

  @override
  String get posPermRefund => 'ریفنڈز';

  @override
  String get posPermPrice => 'قیمتیں بدلنا';

  @override
  String get posPermCash => 'نقد جمع اور نکاسی';

  @override
  String get posPermVariance => 'فرق کے ساتھ شفٹ بند کرنا';

  @override
  String get posStaffAdded => 'کیشیئر شامل کر دیا گیا';

  @override
  String get ordPickup => 'پک اپ';

  @override
  String get ordHandedOver => 'حوالے کر دیا گیا';

  @override
  String get storePickupTitle => 'گاہک خود وصول کر سکتے ہیں';

  @override
  String get storePickupBody =>
      'ڈیلیوری فیس یا رائیڈر نہیں۔ آپ آرڈر کاؤنٹر پر حوالے کرتے ہیں۔';

  @override
  String get storePickupInstructionsHint =>
      'کہاں سے وصول کرنا ہے، مثلاً کاؤنٹر 2';

  @override
  String get posScanPass => 'ان کا Taste Track کوڈ اسکین کریں';

  @override
  String get posPassExpired =>
      'اس کوڈ کی میعاد ختم ہو گئی ہے۔ گاہک سے دوبارہ دکھانے کو کہیں۔';

  @override
  String posCustomerAdded(String name) {
    return '$name کو سیل میں شامل کر دیا گیا';
  }

  @override
  String posWalletAvailable(String amount) {
    return 'والٹ: $amount تک';
  }

  @override
  String get posWallet => 'والٹ';

  @override
  String posFromWallet(String amount) {
    return 'ان کے Taste Track والٹ سے $amount';
  }

  @override
  String get posRefundToWallet => 'والٹ میں';

  @override
  String get insOnline => 'آن لائن فروخت';

  @override
  String get insInStore => 'اسٹور میں فروخت';

  @override
  String get posOffline => 'آف لائن';

  @override
  String get posOfflineBanner =>
      'آف لائن۔ نقد اور کارڈ مشین کی فروخت یہیں محفوظ ہوتی ہے اور انٹرنیٹ آنے پر سنک ہو جائے گی۔';

  @override
  String posOfflineWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فروخت سنک ہونے کی منتظر',
      one: '1 فروخت سنک ہونے کی منتظر',
    );
    return '$_temp0';
  }

  @override
  String get posOfflineSyncNow => 'ابھی سنک کریں';

  @override
  String get posOfflinePinUnknown =>
      'اس کیشیئر نے پچھلے ایک دن میں یہ کاؤنٹر آن لائن ان لاک نہیں کیا۔ سائن ان کرنے کے لیے انٹرنیٹ سے جڑیں۔';

  @override
  String get posOfflineWrongPin => 'غلط PIN۔';

  @override
  String get posOfflineTooManyTries =>
      'غلط PIN بہت بار درج کیے گئے۔ کچھ منٹ بعد دوبارہ کوشش کریں۔';

  @override
  String get posOfflineNotInPriceList =>
      'یہ آئٹم کاؤنٹر کے آخری بار آن لائن ہونے کے بعد شامل ہوا تھا۔ اسے بیچنے کے لیے انٹرنیٹ سے جڑیں۔';

  @override
  String get posOfflinePackExpired =>
      'کاؤنٹر کی قیمتیں ایک دن سے زیادہ پرانی ہیں۔ فروخت جاری رکھنے کے لیے انٹرنیٹ سے جڑیں۔';

  @override
  String get posOfflineNoWallet =>
      'والٹ ادائیگی کے لیے انٹرنیٹ چاہیے۔ نقد یا کارڈ مشین سے لیں۔';

  @override
  String get posOfflineNeedsManager =>
      'مینیجر کی منظوری کے لیے انٹرنیٹ چاہیے۔ رعایت یا قیمت کی تبدیلی ہٹائیں، یا دوبارہ کنیکٹ کریں۔';

  @override
  String get posOfflineNoShift =>
      'شفٹ کھولنے یا بند کرنے کے لیے انٹرنیٹ سے جڑیں۔';

  @override
  String posOfflineCloseBlocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'شفٹ بند ہونے سے پہلے $count آف لائن فروخت کا سنک ہونا باقی ہے۔',
      one: 'شفٹ بند ہونے سے پہلے 1 آف لائن فروخت کا سنک ہونا باقی ہے۔',
    );
    return '$_temp0';
  }

  @override
  String get posOfflineReceipt => 'آف لائن فروخت';

  @override
  String get posOfflineQueued =>
      'اس کاؤنٹر پر محفوظ ہو گئی۔ انٹرنیٹ آنے پر سنک ہو جائے گی۔';

  @override
  String get posOfflineNotSynced => 'سنک نہیں ہو سکا';

  @override
  String get posOfflineCheck => 'جانچیں';

  @override
  String get posOfflineAfterSync =>
      'اس فروخت کے سنک ہونے کے بعد ریفنڈ اور رسید کا لنک دستیاب ہوں گے۔';

  @override
  String posWeighTitle(String name) {
    return '$name تولیں';
  }

  @override
  String get posWeightKg => 'وزن (کلو)';

  @override
  String posPerKg(String price) {
    return '$price/کلو';
  }

  @override
  String posWeightLine(String weight, String price) {
    return '$weight کلو × $price/کلو';
  }

  @override
  String get posWeigh => 'تولیں';

  @override
  String get posScaleLabels => 'ترازو کے لیبل';

  @override
  String get posScaleLabelsBody =>
      'آپ کے ترازو سے چھپنے والے بارکوڈ 2 سے شروع ہوتے ہیں، پھر آئٹم کا 5 ہندسوں کا اسکیل کوڈ، پھر وزن یا قیمت کے 5 ہندسے۔';

  @override
  String get posScaleOff => 'ترازو کے لیبل نہیں';

  @override
  String get posScaleWeight => 'لیبل میں وزن ہے (گرام)';

  @override
  String get posScalePrice => 'لیبل میں قیمت ہے';

  @override
  String get posSoldByWeight => 'وزن کے حساب سے فروخت';

  @override
  String get posSoldByWeightBody =>
      'قیمت فی کلوگرام ہے۔ اسے آپ کے کاؤنٹر پر تولا جاتا ہے؛ گاہک ایپ میں اسے آرڈر نہیں کر سکتے۔';

  @override
  String get posScaleCode => 'اسکیل کوڈ';

  @override
  String get posScaleCodeHint => '5 ہندسے، جیسے آپ کے ترازو کے لیبل پر ہیں';

  @override
  String get prodBarcode => 'بارکوڈ';

  @override
  String get prodScaleCodeError => '5 ہندسے درج کریں۔';

  @override
  String get posTables => 'ٹیبلز';

  @override
  String get posNewTable => 'نئی ٹیبل';

  @override
  String get posTableNumber => 'ٹیبل';

  @override
  String get posTableHint => 'ٹیبل نمبر یا نام';

  @override
  String get posGuests => 'مہمان';

  @override
  String posTableLabel(String table) {
    return 'ٹیبل $table';
  }

  @override
  String posTableGuests(String table, int count) {
    return 'ٹیبل $table · $count مہمان';
  }

  @override
  String get posNoTables =>
      'کوئی ٹیبل کھلی نہیں ہے۔ مہمان بیٹھیں تو ایک شروع کریں۔';

  @override
  String posTabItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آئٹمز',
      one: '1 آئٹم',
    );
    return '$_temp0';
  }

  @override
  String get posSendToKitchen => 'کچن بھیجیں';

  @override
  String get posSentToKitchen => 'کچن بھیج دیا گیا';

  @override
  String get posNothingNew => 'کچن کے لیے کچھ نیا نہیں ہے۔';

  @override
  String get posSaveTab => 'ٹیبل محفوظ کریں';

  @override
  String get posTabSaved => 'ٹیبل محفوظ ہو گئی';

  @override
  String get posCloseTab => 'ٹیبل بند کریں';

  @override
  String get posCloseTabBody => 'ٹیبل کا آرڈر بغیر فروخت کے صاف ہو جائے گا۔';

  @override
  String get posTabsNeedInternet => 'ٹیبلز کے لیے انٹرنیٹ چاہیے۔';

  @override
  String get posKitchenPrinters => 'کچن پرنٹرز';

  @override
  String get posKitchenPrintersBody =>
      'آرڈر کچن جانے پر ہر پرنٹر کو اس کی کیٹیگریز کے آئٹم ملتے ہیں۔ سب کچھ بھیجنے کے لیے کوئی نہ چنیں۔';

  @override
  String get posAddKitchenPrinter => 'کچن پرنٹر شامل کریں';

  @override
  String get posKitchenName => 'نام، جیسے گرل یا بار';

  @override
  String get posAllCategories => 'تمام کیٹیگریز';

  @override
  String get posKitchenTicket => 'کچن';

  @override
  String get posKitchenAdded => 'شامل کیا گیا';

  @override
  String posKitchenUnreachable(String name) {
    return '$name پر پرنٹ نہیں ہو سکا۔';
  }

  @override
  String get loadErrorOfflineTitle => 'آپ آف لائن ہیں';

  @override
  String get loadErrorOfflineBody =>
      'اپنا انٹرنیٹ کنکشن چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get loadErrorFailedTitle => 'کچھ غلط ہو گیا';

  @override
  String get loadErrorFailedBody =>
      'ہم اسے لوڈ نہیں کر سکے۔ تھوڑی دیر بعد دوبارہ کوشش کریں۔';

  @override
  String get loadErrorInlineTitle => 'لوڈ نہیں ہو سکا';

  @override
  String get loadErrorInlineOfflineBody => 'اپنا کنکشن چیک کریں۔';

  @override
  String get loadErrorInlineFailedBody => 'دوبارہ کوشش کریں۔';

  @override
  String get loadErrorMore => 'مزید لوڈ نہیں ہو سکا';

  @override
  String get loadErrorRetry => 'دوبارہ کوشش';

  @override
  String get loadErrorTryAgain => 'دوبارہ کوشش کریں';
}
