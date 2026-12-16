// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'رابيد مارت للبائعين';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonSave => 'حفظ';

  @override
  String get commonSaving => 'جارٍ الحفظ…';

  @override
  String get commonContinue => 'متابعة';

  @override
  String get commonRetry => 'حاول مرة أخرى';

  @override
  String get commonDone => 'تم';

  @override
  String get commonEdit => 'تعديل';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonBack => 'رجوع';

  @override
  String get commonNext => 'التالي';

  @override
  String get commonSeeAll => 'عرض الكل';

  @override
  String get commonSaved => 'تم الحفظ';

  @override
  String get commonError => 'حدث خطأ ما';

  @override
  String get commonLoading => 'جارٍ التحميل…';

  @override
  String get commonOptional => 'اختياري';

  @override
  String get commonToday => 'اليوم';

  @override
  String get commonYesterday => 'أمس';

  @override
  String get languageTitle => 'اللغة';

  @override
  String get languageSubtitle =>
      'اختر لغة التطبيق. تبقى أسماء منتجات متجرك كما كتبتها.';

  @override
  String get languageApplied => 'تم تحديث اللغة';

  @override
  String get prodTitle => 'المنتجات';

  @override
  String get prodSnapToList => 'التقط واعرض';

  @override
  String get prodAddProduct => 'إضافة منتج';

  @override
  String get prodEditProduct => 'تعديل المنتج';

  @override
  String get prodCoverImage => 'Cover image';

  @override
  String get prodOtherImageSubTitle => 'Add up to 5 images.';

  @override
  String get prodFilterAll => 'الكل';

  @override
  String get prodFilterActive => 'نشط';

  @override
  String get prodFilterOut => 'نفد';

  @override
  String get prodFilterPaused => 'متوقف';

  @override
  String get prodEmptyActiveTitle => 'لا توجد منتجات نشطة';

  @override
  String get prodEmptyActiveBody => 'انشر منتجًا لتبدأ البيع.';

  @override
  String get prodEmptyOutTitle => 'لا توجد منتجات نافدة';

  @override
  String get prodEmptyOutBody => 'ستظهر هنا المنتجات التي نفد مخزونها.';

  @override
  String get prodEmptyPausedTitle => 'لا توجد منتجات متوقفة';

  @override
  String get prodEmptyPausedBody => 'ستظهر المنتجات المتوقفة في هذا التبويب.';

  @override
  String get prodEmptyAllTitle => 'لا توجد منتجات بعد';

  @override
  String get prodEmptyAllBody =>
      'أضف منتجًا يدويًا أو استخدم «التقط واعرض» لإنشائه من صورة.';

  @override
  String get prodLoadFailedTitle => 'تعذّر تحميل المنتجات';

  @override
  String get prodOutOfStock => 'نفد من المخزون';

  @override
  String prodStockLeft(int count) {
    return 'المتبقي: $count';
  }

  @override
  String prodInStock(int count) {
    return 'المتوفر: $count';
  }

  @override
  String get prodAiBadge => 'ذكاء اصطناعي';

  @override
  String get prodStatusActive => 'نشط';

  @override
  String get prodStatusPaused => 'متوقف';

  @override
  String get prodStatusOutOfStock => 'نفد من المخزون';

  @override
  String get prodStatusDraft => 'مسودة';

  @override
  String get prodAddPhoto => 'إضافة صورة المنتج';

  @override
  String get prodChangePhoto => 'تغيير';

  @override
  String get prodSectionBasics => 'الأساسيات';

  @override
  String get prodFieldTitle => 'العنوان';

  @override
  String get prodFieldTitleHint => 'اسم المنتج';

  @override
  String get prodFieldDescription => 'الوصف';

  @override
  String get prodFieldDescriptionHint => 'ما ينبغي أن يعرفه المتسوقون';

  @override
  String get prodSectionPricing => 'التسعير';

  @override
  String get prodFieldSalePrice => 'سعر البيع';

  @override
  String get prodFieldOriginalPrice => 'السعر الأصلي';

  @override
  String get prodPricingHelp =>
      'حدّد سعرًا أصليًا أعلى من سعر البيع لإظهار الخصم.';

  @override
  String get prodSectionInventory => 'المخزون';

  @override
  String get prodFieldStock => 'الكمية المتوفرة';

  @override
  String get prodFieldSku => 'رمز المنتج (SKU)';

  @override
  String get prodFieldTags => 'الوسوم';

  @override
  String get prodFieldTagsHint => 'افصل بينها بفواصل، مثل: عضوي، الأكثر مبيعًا';

  @override
  String get prodSectionListing => 'العرض';

  @override
  String get prodFieldStatus => 'الحالة';

  @override
  String get prodFieldCategory => 'الفئة';

  @override
  String get prodSelectCategoryHint => 'اختر فئة';

  @override
  String get prodSelectCategoryTitle => 'اختيار الفئة';

  @override
  String get prodNoCategories => 'لا توجد فئات متاحة';

  @override
  String get prodSectionOptions => 'الخيارات والإضافات';

  @override
  String get prodOptionsHelp =>
      'استخدم الخيارات لاختيار واحد (المقاس، اللون). واستخدم الإضافات للعناصر التي يمكن للمتسوق اختيار أكثر من واحد منها معًا.';

  @override
  String get prodAddVariation => 'إضافة خيار';

  @override
  String get prodAddAddons => 'إضافة إضافات';

  @override
  String get prodGroupVariation => 'خيار';

  @override
  String get prodGroupAddons => 'إضافات';

  @override
  String get prodGroupNameHintAddons => 'اسم المجموعة، مثل: الإضافات';

  @override
  String get prodGroupNameHintVariation => 'اسم المجموعة، مثل: المقاس';

  @override
  String get prodDefaultVariationName => 'المقاس';

  @override
  String get prodSingleChoice => 'اختيار واحد';

  @override
  String get prodMultiChoice => 'اختيار متعدد';

  @override
  String get prodRequiredForCheckout => 'إلزامي لإتمام الطلب';

  @override
  String get prodOptionNameHint => 'اسم الإضافة';

  @override
  String get prodOptionValueHint => 'القيمة، مثل: كبير';

  @override
  String get prodOptionPriceHint => 'فرق السعر +/-';

  @override
  String get prodAddOption => 'إضافة بند';

  @override
  String get prodSaveProduct => 'حفظ المنتج';

  @override
  String get prodErrorOriginalPriceInvalid =>
      'أدخل سعرًا أصليًا صحيحًا أو اتركه فارغًا.';

  @override
  String get prodErrorOriginalPriceLow =>
      'يجب أن يكون السعر الأصلي أعلى من سعر البيع.';

  @override
  String get prodErrorSelectCategory => 'اختر فئة.';

  @override
  String get prodSnackCreated => 'تمت إضافة المنتج';

  @override
  String get prodSnackUpdated => 'تم تحديث المنتج';

  @override
  String get snapTitle => 'التقط واعرض';

  @override
  String get snapAiBadge => 'ذكاء اصطناعي';

  @override
  String get snapDiscard => 'تجاهل';

  @override
  String get snapPublish => 'نشر المنتج';

  @override
  String get snapCamera => 'الكاميرا';

  @override
  String get snapGallery => 'المعرض';

  @override
  String get snapAnalyzing => 'جارٍ تحليل صورتك…';

  @override
  String get snapAiUnavailable =>
      'ميزة «صوّر واعرض» غير متاحة بعد. أضف تفاصيل منتجك بنفسك.';

  @override
  String get snapAnalyzingSub => 'نكتب العنوان والوصف والسعر';

  @override
  String get snapDraftReady => 'تم إنشاء المسودة — راجعها وعدّلها قبل النشر.';

  @override
  String get snapFieldTitle => 'العنوان';

  @override
  String get snapFieldCategory => 'الفئة';

  @override
  String get snapFieldSuggestedPrice => 'السعر المقترح';

  @override
  String get snapFieldDescription => 'الوصف';

  @override
  String snapBenchmark(String price, int percent) {
    return 'مقترح $price · بثقة $percent٪';
  }

  @override
  String get snapErrorSelectCategory => 'اختر فئة.';

  @override
  String get snapPublished => 'تم نشر المنتج';

  @override
  String get earnTitle => 'الأرباح';

  @override
  String get earnAvailableBalance => 'الرصيد المتاح';

  @override
  String get earnMinimumPayout => 'الحد الأدنى للسحب';

  @override
  String get earnWithdraw => 'سحب';

  @override
  String get earnPayoutHistory => 'سجل عمليات السحب';

  @override
  String get earnNoPayouts => 'لا توجد عمليات سحب بعد';

  @override
  String get earnRequestPayout => 'طلب سحب';

  @override
  String get earnSubmitting => 'جارٍ الإرسال…';

  @override
  String get earnConfirmWithdraw => 'تأكيد السحب';

  @override
  String get earnPayoutRequestedTitle => 'تم طلب السحب';

  @override
  String get earnPayoutRequestedBody => 'سنعالج طلبك قريبًا';

  @override
  String get earnInvalidAmount => 'أدخل مبلغًا صحيحًا.';

  @override
  String get earnPayoutFallback => 'عملية سحب';

  @override
  String get earnStatusPending => 'بانتظار المراجعة';

  @override
  String get earnStatusApproved => 'تمت الموافقة';

  @override
  String get earnStatusPaid => 'مدفوعة';

  @override
  String get earnStatusRejected => 'مرفوضة';

  @override
  String get earnStatusCancelled => 'ملغاة';

  @override
  String get revTitle => 'التقييمات';

  @override
  String revCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تقييم',
      many: '$count تقييمًا',
      few: '$count تقييمات',
      two: 'تقييمان',
      one: 'تقييم واحد',
      zero: 'لا توجد تقييمات',
    );
    return '$_temp0';
  }

  @override
  String get revFilterAll => 'الكل';

  @override
  String get revFilterFiveStar => '5 ★';

  @override
  String get revFilterWithPhotos => 'مع صور';

  @override
  String get revEmptyTitle => 'لا توجد تقييمات بعد';

  @override
  String get revEmptyBody =>
      'ستظهر تقييمات العملاء هنا بمجرد أن يترك المتسوقون آراءهم.';

  @override
  String get revYouReplied => 'ردّك';

  @override
  String get revReply => 'رد';

  @override
  String get revReplyTitle => 'الرد على التقييم';

  @override
  String get revReplyHint => 'اكتب ردًا مدروسًا…';

  @override
  String get revSendReply => 'إرسال الرد';

  @override
  String get revReplySentTitle => 'تم إرسال الرد';

  @override
  String get revReplySentBody => 'ردّك منشور الآن';

  @override
  String get revReplyEmpty => 'اكتب ردًا أولًا.';

  @override
  String get revCustomerFallback => 'عميل';

  @override
  String get revProductFallback => 'منتج';

  @override
  String get revAgoNow => 'الآن';

  @override
  String get profStoreFallback => 'المتجر';

  @override
  String get profSellerFallback => 'بائع';

  @override
  String get profStatusActive => 'بائع نشط';

  @override
  String get profStatusPending => 'قيد المراجعة';

  @override
  String get profStatusDraft => 'الإعداد غير مكتمل';

  @override
  String get profStatusSuspended => 'موقوف';

  @override
  String get profRating => 'التقييم';

  @override
  String get profOrders => 'الطلبات';

  @override
  String get profResponse => 'مدة الرد';

  @override
  String profResponseHours(int hours) {
    return '~$hours س';
  }

  @override
  String profResponseMinutes(int minutes) {
    return '~$minutes د';
  }

  @override
  String get profSectionStore => 'المتجر';

  @override
  String get profSectionAccount => 'الحساب';

  @override
  String get profStoreDetails => 'تفاصيل المتجر';

  @override
  String get profReviews => 'التقييمات';

  @override
  String get profAddProduct => 'إضافة منتج';

  @override
  String get profPayoutSettings => 'إعدادات السحب';

  @override
  String get profDocuments => 'المستندات';

  @override
  String get profSignOut => 'تسجيل الخروج';

  @override
  String get profStoreName => 'اسم المتجر';

  @override
  String get profBusinessType => 'نوع النشاط التجاري';

  @override
  String get profDescription => 'الوصف';

  @override
  String get profStoreNameRequired => 'اسم المتجر مطلوب.';

  @override
  String get profStoreUpdated => 'تم تحديث تفاصيل المتجر';

  @override
  String profCurrentAccount(String account) {
    return 'الحساب الحالي $account';
  }

  @override
  String get profAccountHolder => 'اسم صاحب الحساب';

  @override
  String get profBankName => 'اسم البنك';

  @override
  String get profBankRequired => 'أدخل اسم صاحب الحساب واسم البنك ورقم الحساب.';

  @override
  String get profSaveBank => 'حفظ الحساب البنكي';

  @override
  String get profPayoutUpdated => 'تم تحديث حساب السحب';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navProducts => 'المنتجات';

  @override
  String get navOrders => 'الطلبات';

  @override
  String get navEarnings => 'الأرباح';

  @override
  String get navProfile => 'حسابي';

  @override
  String get ordTitle => 'الطلبات';

  @override
  String get ordStatusNew => 'جديد';

  @override
  String get ordStatusPreparing => 'قيد التحضير';

  @override
  String get ordStatusReady => 'جاهز';

  @override
  String get ordStatusDone => 'مكتمل';

  @override
  String get ordEmpty => 'لا توجد طلبات هنا';

  @override
  String get ordLoadFailed => 'تعذّر تحميل الطلبات';

  @override
  String get ordActionFailed => 'تعذّر تحديث الطلب. يُرجى المحاولة مرة أخرى.';

  @override
  String get ordReject => 'رفض';

  @override
  String get ordAccept => 'قبول الطلب';

  @override
  String get ordMarkReady => 'تحديد كجاهز للاستلام';

  @override
  String ordFirstItemAndMore(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title و$count منتج آخر',
      many: '$title و$count منتجًا آخر',
      few: '$title و$count منتجات أخرى',
      two: '$title ومنتجان آخران',
      one: '$title ومنتج آخر',
    );
    return '$_temp0';
  }

  @override
  String ordItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منتج',
      many: '$count منتجًا',
      few: '$count منتجات',
      two: 'منتجان',
      one: 'منتج واحد',
      zero: 'لا منتجات',
    );
    return '$_temp0';
  }

  @override
  String get ordNoItems => 'لا توجد منتجات';

  @override
  String ordNumber(String number) {
    return 'الطلب #$number';
  }

  @override
  String ordPlacedAgo(String ago) {
    return 'تم الطلب $ago';
  }

  @override
  String ordItemsHeader(int count) {
    return 'المنتجات · $count';
  }

  @override
  String ordQtyTimesPrice(int qty, String price) {
    return 'الكمية $qty × $price';
  }

  @override
  String get ordSummary => 'الملخص';

  @override
  String get ordSubtotal => 'المجموع الفرعي';

  @override
  String get ordDelivery => 'التوصيل';

  @override
  String get ordFree => 'مجاني';

  @override
  String get ordDiscount => 'الخصم';

  @override
  String get ordTotal => 'الإجمالي';

  @override
  String get ordFulfilment => 'تسليم الطلب';

  @override
  String get ordRiderAfterAccept => 'يُعيَّن مندوب التوصيل بعد قبولك للطلب';

  @override
  String get ordRiderPending => 'بانتظار تعيين مندوب التوصيل';

  @override
  String ordRiderAssigned(String name) {
    return 'المندوب: $name';
  }

  @override
  String get ordPaymentCash => 'الدفع عند الاستلام';

  @override
  String get ordPaymentCard => 'بطاقة';

  @override
  String get ordPaymentWallet => 'المحفظة';

  @override
  String get ordPaymentPrepaid => 'مدفوع مسبقًا';

  @override
  String get ordCustomerFallback => 'العميل';

  @override
  String get ordTimeJustNow => 'الآن';

  @override
  String ordTimeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count دقيقة',
      many: 'منذ $count دقيقة',
      few: 'منذ $count دقائق',
      two: 'منذ دقيقتين',
      one: 'منذ دقيقة',
    );
    return '$_temp0';
  }

  @override
  String ordTimeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count ساعة',
      many: 'منذ $count ساعة',
      few: 'منذ $count ساعات',
      two: 'منذ ساعتين',
      one: 'منذ ساعة',
    );
    return '$_temp0';
  }

  @override
  String ordTimeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count يوم',
      many: 'منذ $count يومًا',
      few: 'منذ $count أيام',
      two: 'منذ يومين',
      one: 'منذ يوم',
    );
    return '$_temp0';
  }

  @override
  String get dashGreetingMorning => 'صباح الخير';

  @override
  String get dashGreetingAfternoon => 'طاب يومك';

  @override
  String get dashGreetingEvening => 'مساء الخير';

  @override
  String get dashStoreFallback => 'المتجر';

  @override
  String get dashOrdersToday => 'طلبات اليوم';

  @override
  String get dashActiveListings => 'المنتجات النشطة';

  @override
  String get dashPending => 'قيد الانتظار';

  @override
  String get dashInsightsBadge => 'نظرة على المتجر';

  @override
  String get dashInsightPendingTitle => 'طلبات بانتظارك';

  @override
  String dashInsightPendingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لديك $count طلب جديد بانتظار القبول.',
      many: 'لديك $count طلبًا جديدًا بانتظار القبول.',
      few: 'لديك $count طلبات جديدة بانتظار القبول.',
      two: 'لديك طلبان جديدان بانتظار القبول.',
      one: 'لديك طلب جديد واحد بانتظار القبول.',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightLowStockTitle => 'تنبيه انخفاض المخزون';

  @override
  String dashInsightLowStockBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count منتج وصل مخزونها إلى 5 وحدات أو أقل — أعد تعبئة المخزون قريبًا.',
      many:
          '$count منتجًا وصل مخزونها إلى 5 وحدات أو أقل — أعد تعبئة المخزون قريبًا.',
      few:
          '$count منتجات وصل مخزونها إلى 5 وحدات أو أقل — أعد تعبئة المخزون قريبًا.',
      two: 'منتجان وصل مخزونهما إلى 5 وحدات أو أقل — أعد تعبئة المخزون قريبًا.',
      one:
          'منتج واحد وصل مخزونه إلى 5 وحدات أو أقل — أعد تعبئة المخزون قريبًا.',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightGoodDayTitle => 'يوم جيد حتى الآن';

  @override
  String dashInsightGoodDayBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'استلمت $count طلب اليوم. حافظ على تحديث منتجاتك.',
      many: 'استلمت $count طلبًا اليوم. حافظ على تحديث منتجاتك.',
      few: 'استلمت $count طلبات اليوم. حافظ على تحديث منتجاتك.',
      two: 'استلمت طلبين اليوم. حافظ على تحديث منتجاتك.',
      one: 'استلمت طلبًا واحدًا اليوم. حافظ على تحديث منتجاتك.',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightReadyTitle => 'جاهز لاستقبال الطلبات';

  @override
  String get dashInsightReadyBody =>
      'لا توجد طلبات معلّقة. راجع المخزون واستخدم «التقط واعرض» لتوسيع كتالوجك.';

  @override
  String get dashReviewOrders => 'مراجعة الطلبات';

  @override
  String get dashRestock => 'إعادة التعبئة';

  @override
  String dashLowStockCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منتج مخزونها منخفض',
      many: '$count منتجًا مخزونها منخفض',
      few: '$count منتجات مخزونها منخفض',
      two: 'منتجان مخزونهما منخفض',
      one: 'منتج واحد مخزونه منخفض',
    );
    return '$_temp0';
  }

  @override
  String dashLowStockItem(String name, int count) {
    return '$name · متبقٍ $count';
  }

  @override
  String get dashRecentOrders => 'أحدث الطلبات';

  @override
  String get dashNoOrdersTitle => 'لا توجد طلبات بعد';

  @override
  String get dashNoOrdersBody =>
      'عندما يطلب المتسوقون من متجرك، ستظهر طلباتهم هنا.';

  @override
  String get dashAddProducts => 'إضافة منتجات';

  @override
  String get dashLoadFailed => 'تعذّر تحميل لوحة التحكم';

  @override
  String get notifTitle => 'الإشعارات';

  @override
  String get notifMarkAllRead => 'تحديد الكل كمقروء';

  @override
  String get notifEmptyTitle => 'لا توجد إشعارات بعد';

  @override
  String get notifEmptyBody => 'ستظهر هنا الطلبات الجديدة والتحديثات المهمة.';

  @override
  String get notifFallbackTitle => 'إشعار';

  @override
  String get notifNewOrderTitle => 'تم استلام طلب جديد';

  @override
  String notifNewOrderBody(String number, String amount) {
    return 'الطلب #$number · $amount';
  }

  @override
  String get notifChannelName => 'إشعارات الطلبات';

  @override
  String get notifChannelDescription => 'إشعارات الطلبات الجديدة للبائع';

  @override
  String get onbPhoneHeroBody =>
      'اعرض منتجاتك بصورة، وتواصل مع المتسوقين القريبين منك، واحصل على أرباحك بسرعة.';

  @override
  String get onbOtpHeroTitle => 'أدخل الرمز';

  @override
  String onbOtpHeroBody(String phone) {
    return 'أرسلنا رمزًا مكوّنًا من 6 أرقام إلى $phone.';
  }

  @override
  String get onbPhoneFormTitle => 'أدخل رقم هاتفك';

  @override
  String get onbPhoneFormSubtitle =>
      'سنرسل إليك رسالة نصية تتضمن رمز تحقق من 6 أرقام.';

  @override
  String get onbPleaseWait => 'يرجى الانتظار…';

  @override
  String get onbOrContinueWith => 'أو تابع باستخدام';

  @override
  String get onbOtpFormTitle => 'رمز التحقق';

  @override
  String get onbOtpFormSubtitle =>
      'أدخل الرمز المكوّن من 6 أرقام الذي أرسلناه إليك.';

  @override
  String get onbVerifying => 'جارٍ التحقق…';

  @override
  String get onbVerifyAndContinue => 'تحقّق وتابِع';

  @override
  String get onbLegalJoiner => ' و';

  @override
  String get onbSellerTerms => 'شروط البائع';

  @override
  String get onbPrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get onbAgreeJoiner => ' و';

  @override
  String get onbSearchCountry => 'ابحث عن دولة';

  @override
  String onbInvalidPhoneForCountry(String country) {
    return 'أدخل رقم هاتف صالحًا لـ $country.';
  }

  @override
  String get onbEnterOtp => 'أدخل الرمز المكوّن من 6 أرقام.';

  @override
  String get onbCreateTitle => 'أنشئ حسابك';

  @override
  String get onbCreateSubtitle =>
      'بعض التفاصيل عنك — ستُعِدّ متجرك في الخطوة التالية.';

  @override
  String get onbFullName => 'الاسم الكامل';

  @override
  String get onbEmail => 'البريد الإلكتروني';

  @override
  String get onbPhone => 'الهاتف';

  @override
  String get onbVerifiedPhone => 'هاتف موثّق';

  @override
  String get onbVerified => 'موثّق';

  @override
  String get onbCreateAccountContinue => 'إنشاء الحساب والمتابعة';

  @override
  String get onbErrFullName => 'أدخل اسمك الكامل.';

  @override
  String get onbErrAgreeTerms =>
      'يرجى الموافقة على شروط البائع وسياسة الخصوصية.';

  @override
  String onbStepOf(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get onbStepDetails => 'التفاصيل';

  @override
  String get onbStepDocuments => 'المستندات';

  @override
  String get onbStepReview => 'المراجعة';

  @override
  String get onbBizTitle => 'أخبرنا عن متجرك';

  @override
  String get onbBizSubtitle => 'هذا ما سيراه المتسوقون في واجهة متجرك.';

  @override
  String get onbStoreName => 'اسم المتجر';

  @override
  String get onbCategory => 'الفئة';

  @override
  String get onbBusinessType => 'نوع النشاط التجاري';

  @override
  String get onbTypeIndividual => 'فرد';

  @override
  String get onbTypeRegistered => 'نشاط تجاري مسجّل';

  @override
  String get onbPickupAddress => 'عنوان الاستلام';

  @override
  String get onbAddressHint => 'الشارع، المدينة';

  @override
  String get onbShortBio => 'نبذة قصيرة';

  @override
  String get onbBioHint => 'صِف متجرك';

  @override
  String get onbContinueToDocuments => 'المتابعة إلى المستندات';

  @override
  String get onbErrStoreName => 'أدخل اسم متجرك.';

  @override
  String get onbErrCategory => 'اختر فئة.';

  @override
  String get onbErrAddressMissing => 'ابحث عن عنوان الاستلام واختره.';

  @override
  String get onbErrAddressPick => 'اختر عنوانًا من الاقتراحات.';

  @override
  String get onbDocsTitle => 'تحقّق من هويتك';

  @override
  String get onbDocGovId => 'الهوية الحكومية';

  @override
  String get onbDocGovIdDone => 'وثيقة الهوية · تم الرفع';

  @override
  String get onbBadgeUploaded => 'تم الرفع';

  @override
  String get onbUpload => 'رفع';

  @override
  String get onbDocSelfie => 'التحقق بصورة شخصية';

  @override
  String get onbDocSelfieDone => 'الصورة الشخصية · تم الرفع';

  @override
  String get onbDocSelfieHint => 'التقط صورة شخصية بالكاميرا';

  @override
  String get onbStart => 'ابدأ';

  @override
  String get onbDocRegistration => 'السجل التجاري';

  @override
  String get onbDocRegistrationDone => 'الرخصة التجارية · تم الرفع';

  @override
  String get onbDocRegistrationHint => 'صورة الرخصة · مطلوب';

  @override
  String get onbDocBank => 'الحساب البنكي';

  @override
  String get onbDocBankHint => 'لتحويل الأرباح · مطلوب';

  @override
  String get onbAdd => 'إضافة';

  @override
  String get onbAccountHolder => 'اسم صاحب الحساب';

  @override
  String get onbBankName => 'اسم البنك';

  @override
  String get onbSaveBank => 'حفظ الحساب البنكي';

  @override
  String get onbDocsEncrypted =>
      'مستنداتك مشفّرة وتُستخدم للتحقق فقط — ولن تظهر أبدًا في واجهة متجرك.';

  @override
  String get onbSubmitting => 'جارٍ الإرسال…';

  @override
  String get onbSubmitForReview => 'إرسال للمراجعة';

  @override
  String get onbErrBankFields => 'أدخل اسم صاحب الحساب واسم البنك ورقم الحساب.';

  @override
  String get onbErrDocsIncomplete =>
      'للمتابعة، ارفع الهوية والتقط صورة شخصية وارفع السجل التجاري وأضف حسابًا بنكيًا.';

  @override
  String get onbReviewTitle => 'نحن نتحقق من حسابك';

  @override
  String get onbReviewBody =>
      'مستنداتك قيد المراجعة لدى فريقنا. سنُعلمك فور الموافقة على حسابك.';

  @override
  String get onbReviewEta => 'عادةً خلال يوم إلى يومي عمل';

  @override
  String get onbProgress => 'التقدّم';

  @override
  String get onbStepDetailsSubmitted => 'تم إرسال التفاصيل';

  @override
  String get onbStepDetailsSubmittedSub => 'اكتمل ملف المتجر';

  @override
  String get onbStepDocsReceived => 'تم استلام المستندات';

  @override
  String get onbStepDocsReceivedSub => 'تم رفع الهوية وبيانات الحساب البنكي';

  @override
  String get onbStepUnderReview => 'قيد المراجعة';

  @override
  String get onbStepUnderReviewSub => 'يتحقق فريقنا من مستنداتك';

  @override
  String get onbStepActivated => 'تفعيل الحساب';

  @override
  String get onbStepActivatedSub => 'انطلق وابدأ في استقبال الطلبات';

  @override
  String get onbStepNow => 'الآن';

  @override
  String get onbStepReady => 'جاهز';

  @override
  String get onbStepReviewPassed => 'اكتملت المراجعة';

  @override
  String get onbStepReviewPassedSub => 'تم التحقق من مستنداتك';

  @override
  String get onbApprovedTitle => 'تمت الموافقة!';

  @override
  String get onbApprovedBody => 'متجرك جاهز للانطلاق. ننقلك إليه الآن.';

  @override
  String get onbChecking => 'جارٍ التحقق…';

  @override
  String get onbRefreshStatus => 'تحديث الحالة';

  @override
  String get authInvalidPhone => 'أدخل رقم هاتف صالحًا.';

  @override
  String get authInvalidCode => 'الرمز غير صحيح. حاول مرة أخرى.';

  @override
  String get authCodeExpired => 'انتهت صلاحية هذا الرمز. اطلب رمزًا جديدًا.';

  @override
  String get authTooManyRequests => 'محاولات كثيرة جدًا. حاول مرة أخرى لاحقًا.';

  @override
  String get authSignInCancelled => 'تم إلغاء تسجيل الدخول.';

  @override
  String get authAccountExistsDifferentCredential =>
      'هذا الحساب موجود بالفعل بطريقة تسجيل دخول مختلفة.';

  @override
  String get authVerificationUnavailable =>
      'التحقق من الهاتف غير متاح حاليًا. يرجى المحاولة لاحقًا.';

  @override
  String get authSignInUnavailable =>
      'تسجيل الدخول غير متاح حاليًا. يرجى المحاولة لاحقًا.';

  @override
  String get authFailed => 'فشلت المصادقة.';

  @override
  String get authSessionInvalid =>
      'تعذّر التحقق من تسجيل دخولك. يرجى المحاولة مرة أخرى.';

  @override
  String get authPhoneUsedByCustomer =>
      'رقم الهاتف هذا مستخدم لحساب عميل. استخدم رقمًا آخر للتسجيل كبائع.';

  @override
  String get authPhoneUsedByDelivery =>
      'رقم الهاتف هذا مستخدم لحساب مندوب توصيل. استخدم رقمًا آخر للتسجيل كبائع.';

  @override
  String get authPhoneDifferentAccountType =>
      'رقم الهاتف هذا مسجّل بالفعل بنوع حساب مختلف.';

  @override
  String get authPhoneVerificationFailed => 'فشل التحقق من رقم الهاتف.';

  @override
  String get authGoogleCancelled => 'تم إلغاء تسجيل الدخول عبر Google.';

  @override
  String get snapFieldStock => 'المخزون';

  @override
  String get snapStockHint => 'كم قطعة لديك؟';

  @override
  String get snapChooseCategory => 'اختر فئة';

  @override
  String get snapErrorStock => 'أدخل الكمية المتوفرة في المخزون.';

  @override
  String get snapNoCategories =>
      'تعذر تحميل الفئات. تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get earnLoadFailedTitle => 'تعذّر تحميل أرباحك';

  @override
  String get earnNet30Days => 'الصافي · آخر 30 يومًا';

  @override
  String get earnPendingPayouts => 'سحوبات قيد المعالجة';

  @override
  String get earnClearing => 'قيد التسوية';

  @override
  String earnClearingHint(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم من التسليم',
      many: '$days يومًا من التسليم',
      few: '$days أيام من التسليم',
      two: 'يومين من التسليم',
      one: 'يوم واحد من التسليم',
      zero: 'التسليم مباشرةً',
    );
    return 'تصبح الأرباح متاحة للسحب بعد $_temp0.';
  }

  @override
  String earnPayoutSchedule(String cycle) {
    return 'جدول السحب: $cycle';
  }

  @override
  String get earnCycleManual => 'عند الطلب';

  @override
  String get earnCycleWeekly => 'أسبوعيًا';

  @override
  String get earnCycleBiweekly => 'كل أسبوعين';

  @override
  String get earnCycleMonthly => 'شهريًا';

  @override
  String earnBelowMinimumNotice(String minimum) {
    return 'تحتاج إلى رصيد متاح لا يقل عن $minimum لإجراء السحب.';
  }

  @override
  String get earnNothingToWithdraw => 'لا يوجد رصيد متاح للسحب بعد.';

  @override
  String earnWithdrawAvailable(String available) {
    return 'المتاح للسحب: $available';
  }

  @override
  String earnWithdrawMinimum(String minimum) {
    return 'الحد الأدنى للسحب: $minimum';
  }

  @override
  String earnAmountBelowMinimum(String minimum) {
    return 'الحد الأدنى للسحب هو $minimum.';
  }

  @override
  String earnAmountAboveAvailable(String available) {
    return 'يمكنك سحب $available كحد أقصى.';
  }

  @override
  String earnRequestedOn(String date) {
    return 'طُلب في $date';
  }

  @override
  String earnPaidOn(String date) {
    return 'دُفع في $date';
  }

  @override
  String earnRejectionReason(String reason) {
    return 'السبب: $reason';
  }

  @override
  String get earnLoadMoreFailed => 'تعذّر تحميل المزيد. اضغط للمحاولة مجددًا.';

  @override
  String get ledgerTitle => 'المعاملات';

  @override
  String get ledgerSubtitle => 'جميع الأرباح والاستردادات وعمليات السحب';

  @override
  String get ledgerEmptyTitle => 'لا توجد معاملات بعد';

  @override
  String get ledgerEmptyBody => 'ستظهر هنا أرباح الطلبات التي تم تسليمها.';

  @override
  String get ledgerLoadFailed => 'تعذّر تحميل معاملاتك';

  @override
  String get ledgerTypeSale => 'أرباح طلب';

  @override
  String get ledgerTypeSaleReversal => 'إلغاء أرباح طلب';

  @override
  String get ledgerTypeAdjustment => 'تعديل على الرصيد';

  @override
  String get ledgerTypePayout => 'سحب';

  @override
  String get ledgerTypePayoutReversal => 'سحب مُعاد إلى الرصيد';

  @override
  String ledgerOrderRef(String number) {
    return 'الطلب رقم $number';
  }

  @override
  String ledgerBalanceAfter(String amount) {
    return 'الرصيد $amount';
  }

  @override
  String get revLoadFailedTitle => 'تعذّر تحميل التقييمات';

  @override
  String get revSending => 'جارٍ الإرسال…';

  @override
  String get revNoRatingYet => 'لا يوجد تقييم بعد';

  @override
  String revAgoMinutesV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      many: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتين',
      one: 'دقيقة',
      zero: '$count دقيقة',
    );
    return 'منذ $_temp0';
  }

  @override
  String revAgoHoursV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ساعة',
      many: '$count ساعة',
      few: '$count ساعات',
      two: 'ساعتين',
      one: 'ساعة',
      zero: '$count ساعة',
    );
    return 'منذ $_temp0';
  }

  @override
  String revAgoDaysV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومين',
      one: 'يوم',
      zero: '$count يوم',
    );
    return 'منذ $_temp0';
  }

  @override
  String revAgoWeeksV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أسبوع',
      many: '$count أسبوعًا',
      few: '$count أسابيع',
      two: 'أسبوعين',
      one: 'أسبوع',
      zero: '$count أسبوع',
    );
    return 'منذ $_temp0';
  }

  @override
  String get prodFilterDrafts => 'المسودات';

  @override
  String get prodEmptyDraftsTitle => 'لا توجد مسودات';

  @override
  String get prodEmptyDraftsBody => 'ستظهر هنا المنتجات التي تحفظها كمسودات.';

  @override
  String get prodDeleteTitle => 'هل تريد حذف هذا المنتج؟';

  @override
  String prodDeleteBody(String title) {
    return 'سيُحذف «$title» من متجرك، ولا يمكن التراجع عن ذلك.';
  }

  @override
  String get prodDeleted => 'تم حذف المنتج';

  @override
  String get prodDeleteFailed => 'تعذّر حذف المنتج. حاول مرة أخرى.';

  @override
  String get prodDeleteProduct => 'حذف المنتج';

  @override
  String get prodMoreActions => 'إجراءات أخرى';

  @override
  String get prodRemovePhoto => 'إزالة';

  @override
  String get prodUploadingPhoto => 'جارٍ رفع الصورة…';

  @override
  String get prodPhotoPickFailed =>
      'تعذّر فتح الصور. تحقّق من إذن الوصول إلى الصور في الإعدادات وحاول مرة أخرى.';

  @override
  String get prodPhotoUploadFailed => 'فشل رفع الصورة. حاول مرة أخرى.';

  @override
  String get prodWaitForUpload => 'انتظر حتى يكتمل رفع الصورة.';

  @override
  String get prodErrorTitleRequired => 'أدخل عنوانًا.';

  @override
  String get prodErrorPriceInvalid => 'أدخل سعرًا صحيحًا.';

  @override
  String get prodErrorStockInvalid => 'أدخل عددًا صحيحًا، صفرًا أو أكثر.';

  @override
  String get prodErrorAmountInvalid => 'أدخل مبلغًا صحيحًا.';

  @override
  String get prodErrorFixFields => 'راجع الحقول المميّزة.';

  @override
  String get prodOptionAvailable => 'متاح';

  @override
  String get prodOptionUnavailable => 'غير متاح';

  @override
  String get prodLoadMoreFailed => 'تعذّر تحميل المزيد من المنتجات.';

  @override
  String get snapPickFailed =>
      'تعذّر فتح الكاميرا أو الصور. تحقّق من الأذونات في الإعدادات.';

  @override
  String get snapPublishing => 'جارٍ النشر…';

  @override
  String get snapAnalyzeFailed =>
      'تعذّر تحليل الصورة. حاول مرة أخرى أو اختر صورة أخرى.';

  @override
  String get ordStatusCancelled => 'ملغى';

  @override
  String get ordStatusRejected => 'مرفوض';

  @override
  String get ordStatusAccepted => 'مقبول';

  @override
  String get ordStatusPickedUp => 'تم الاستلام';

  @override
  String get ordStatusOnTheWay => 'في الطريق';

  @override
  String get ordStatusDelivered => 'تم التوصيل';

  @override
  String get ordMarkPreparing => 'بدء التحضير';

  @override
  String get ordMarkReadyShort => 'جاهز';

  @override
  String get ordRejectTitle => 'رفض هذا الطلب؟';

  @override
  String get ordRejectBody => 'سيتم إشعار العميل. اختر سببًا ليعرف ما حدث.';

  @override
  String get ordRejectReasonOutOfStock => 'بعض المنتجات غير متوفرة';

  @override
  String get ordRejectReasonTooBusy => 'المتجر مزدحم جدًا حاليًا';

  @override
  String get ordRejectReasonClosing => 'المتجر على وشك الإغلاق';

  @override
  String get ordRejectReasonItemIssue => 'مشكلة في أحد المنتجات أو السعر';

  @override
  String get ordRejectReasonOther => 'سبب آخر';

  @override
  String get ordRejectNoteHint => 'أضف ملاحظة للعميل (اختياري)';

  @override
  String get ordRejectConfirm => 'رفض الطلب';

  @override
  String get ordAcceptTitle => 'كم يستغرق التحضير؟';

  @override
  String get ordAcceptBody =>
      'سيرى العميل هذا الوقت كموعد تقريبي لتجهيز الطلب.';

  @override
  String ordPrepMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      many: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
      zero: '0 دقيقة',
    );
    return '$_temp0';
  }

  @override
  String get ordPrepStoreDefault => 'المعتاد لديك';

  @override
  String ordAcceptWithTime(String time) {
    return 'قبول · $time';
  }

  @override
  String get ordCallCustomer => 'الاتصال بالعميل';

  @override
  String get ordCallRider => 'الاتصال بالمندوب';

  @override
  String get ordCallFailed => 'تعذّر إجراء المكالمة';

  @override
  String ordItemNote(String note) {
    return 'ملاحظة: $note';
  }

  @override
  String get ordDeliveryNotes => 'ملاحظات التوصيل';

  @override
  String get ordYourEarning => 'أرباحك';

  @override
  String get ordCommission => 'عمولة المنصة';

  @override
  String ordReasonLabel(String reason) {
    return 'السبب: $reason';
  }

  @override
  String get ordNotFoundTitle => 'لم يتم العثور على الطلب';

  @override
  String get ordNotFoundBody => 'ربما أُزيل هذا الطلب أو أنه يخص متجرًا آخر.';

  @override
  String get ordLoadOneFailed => 'تعذّر تحميل هذا الطلب';

  @override
  String get ordLoadMoreFailed => 'تعذّر تحميل المزيد من الطلبات';

  @override
  String ordBrandDelivery(String brand) {
    return 'توصيل $brand';
  }

  @override
  String get ordRiderStatusAssigned => 'تم تعيين المندوب';

  @override
  String get ordRiderStatusHeadingToPickup => 'في الطريق إلى متجرك';

  @override
  String get ordRiderStatusAtPickup => 'وصل إلى متجرك';

  @override
  String get ordRiderStatusHeadingToDropoff => 'في الطريق إلى العميل';

  @override
  String get ordEmptyNew => 'لا توجد طلبات جديدة حاليًا';

  @override
  String get ordEmptyCancelled => 'لا توجد طلبات ملغاة أو مرفوضة';

  @override
  String get dashEarningsToday => 'أرباح اليوم';

  @override
  String get dashVerifiedStore => 'متجر موثّق';

  @override
  String notifNewOrderBodyNumber(String number) {
    return 'الطلب #$number';
  }

  @override
  String get notifUpdatesChannelName => 'تحديثات المتجر';

  @override
  String get notifUpdatesChannelDescription =>
      'تغييرات الطلبات والمدفوعات والتقييمات وتحديثات المتجر الأخرى';

  @override
  String get notifOrderUpdateTitle => 'تحديث على الطلب';

  @override
  String get notifOrderCancelledTitle => 'تم إلغاء الطلب';

  @override
  String get notifPayoutTitle => 'تحديث على الدفعة';

  @override
  String get notifReviewTitle => 'تقييم جديد';

  @override
  String get common2ServerError =>
      'يواجه الخادم مشكلة حاليًا. يُرجى المحاولة بعد قليل.';

  @override
  String get common2Offline =>
      'تعذّر الوصول إلى الخادم. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String common2CannotOpen(String url) {
    return 'تعذّر فتح $url';
  }

  @override
  String get common2Change => 'تغيير';

  @override
  String get common2Remove => 'إزالة';

  @override
  String get authSessionExpired => 'انتهت جلستك. يُرجى تسجيل الدخول مرة أخرى.';

  @override
  String get authAccountBanned =>
      'تم إيقاف هذا الحساب. تواصل مع الدعم للمساعدة.';

  @override
  String uiAppTitle(String app) {
    return '$app للبائعين';
  }

  @override
  String uiLanguageAppliedBody(String language) {
    return 'أصبحت لغة التطبيق: $language.';
  }

  @override
  String get uiOfflineTitle => 'تعذّر الاتصال حاليًا';

  @override
  String onbPhoneHeroTitleBrand(String app) {
    return 'ابدأ البيع على $app';
  }

  @override
  String onbLegalContinuePrefixBrand(String app) {
    return 'بالمتابعة، فإنك توافق على ';
  }

  @override
  String onbAgreePrefixBrand(String app) {
    return 'أوافق على ';
  }

  @override
  String onbLegalSuffixBrand(String app) {
    return ' الخاصة بـ $app.';
  }

  @override
  String onbCreateKickerBrand(String app) {
    return 'مرحبًا بك في $app';
  }

  @override
  String onbDocsSubtitleBrand(String app) {
    return 'نتحقق من كل بائع للحفاظ على أمان $app. تتم المراجعة عادةً خلال يوم إلى يومي عمل.';
  }

  @override
  String get onbDocGovIdHintFull =>
      'الهوية الوطنية أو جواز السفر أو رخصة القيادة';

  @override
  String get onbOtpResend => 'إعادة إرسال الرمز';

  @override
  String onbOtpResendIn(int seconds) {
    return 'إعادة إرسال الرمز بعد $seconds ث';
  }

  @override
  String get onbOtpResent => 'أرسلنا إليك رمزًا جديدًا.';

  @override
  String get onbRejectedTitle => 'طلبك يحتاج إلى تعديلات';

  @override
  String onbRejectedReason(String reason) {
    return 'السبب: $reason';
  }

  @override
  String get onbRejectedBody =>
      'عدّل العناصر المشار إليها أدناه، ثم أعد الإرسال.';

  @override
  String get onbDocRejected => 'مرفوض';

  @override
  String onbDocRejectedReason(String reason) {
    return 'مرفوض: $reason. ارفع مستندًا جديدًا.';
  }

  @override
  String get onbDocRejectedNoReason => 'مرفوض. ارفع مستندًا جديدًا.';

  @override
  String get onbReupload => 'إعادة الرفع';

  @override
  String get onbDocInReview => 'قيد المراجعة';

  @override
  String get onbDocApproved => 'مقبول';

  @override
  String get onbUploading => 'جارٍ الرفع…';

  @override
  String get onbDocsViewTitle => 'مستنداتك';

  @override
  String get onbDocsViewSubtitle =>
      'المستندات التي قدّمتها للتحقق وحالة كل منها.';

  @override
  String get onbDocsLockedNote =>
      'لا يمكن تعديل المستندات بعد الموافقة. تواصل مع الدعم إذا احتاج أي منها إلى تحديث.';

  @override
  String get onbDocsPendingNote =>
      'مستنداتك قيد المراجعة. إذا طلب فريقنا تعديلات، ستتمكن من تحديثها هنا.';

  @override
  String get onbEditBusinessDetails => 'تعديل بيانات النشاط التجاري';

  @override
  String get onbReviewAutoRefresh =>
      'تتحدّث هذه الصفحة تلقائيًا، وسنُعلمك فور الموافقة على حسابك.';

  @override
  String get onbViewDocuments => 'عرض المستندات المقدّمة';

  @override
  String get onbSuspendedTitle => 'تم إيقاف متجرك';

  @override
  String get onbSuspendedBody =>
      'لا يمكنك استقبال الطلبات أو إدارة متجرك خلال فترة الإيقاف. تواصل مع الدعم لمعرفة السبب وكيفية إعادة التفعيل.';

  @override
  String get onbEmailSupport => 'مراسلة الدعم بالبريد الإلكتروني';

  @override
  String get onbCallSupport => 'الاتصال بالدعم';

  @override
  String get onbNoSupportContact =>
      'بيانات التواصل مع الدعم غير متاحة حاليًا. يُرجى المحاولة لاحقًا.';

  @override
  String get profBankCode => 'رمز البنك (SWIFT / التوجيه)';

  @override
  String get profAccountNumberIban => 'رقم الحساب أو IBAN';

  @override
  String get profAppearance => 'المظهر';

  @override
  String get profAppearanceSubtitle =>
      'اختر مظهر التطبيق. خيار «حسب الجهاز» يتبع إعداد جهازك.';

  @override
  String get profAppearanceSystem => 'حسب الجهاز';

  @override
  String get profAppearanceLight => 'فاتح';

  @override
  String get profAppearanceDark => 'داكن';

  @override
  String get profLogo => 'الشعار وصورة الغلاف';

  @override
  String get profUploadLogo => 'رفع الشعار';

  @override
  String get profAddCover => 'إضافة صورة غلاف (اختياري)';

  @override
  String get profAcceptingOrders => 'استقبال الطلبات';

  @override
  String get profAcceptingOrdersOn => 'يمكن للمتسوقين الطلب من متجرك.';

  @override
  String get profAcceptingOrdersOff =>
      'متوقف مؤقتًا — لا يمكن للمتسوقين تقديم طلبات جديدة.';

  @override
  String get profPrepTime => 'وقت التحضير';

  @override
  String get profPrepTimeHint =>
      'المدة التي تحتاجها عادةً حتى يصبح الطلب جاهزًا للاستلام.';

  @override
  String profMinutes(int minutes) {
    return '$minutes د';
  }

  @override
  String get prodOptStock => 'المخزون';

  @override
  String get prodOptStockHint => 'اتركه فارغًا لعدم التتبّع';

  @override
  String get prodOptStockInvalid =>
      'أدخل رقمًا صحيحًا من 0 إلى 100000، أو اتركه فارغًا';

  @override
  String get prodOptOutOfStock => 'نفد من المخزون';

  @override
  String prodOptStockLeft(int count) {
    return 'متبقٍّ $count';
  }

  @override
  String get hoursTitle => 'ساعات العمل';

  @override
  String get hoursSetSwitch => 'تحديد ساعات العمل';

  @override
  String get hoursSetSwitchOn => 'يمكن للمتسوقين الطلب خلال ساعات العمل فقط.';

  @override
  String get hoursSetSwitchOff => 'غير محددة — يُعدّ متجرك مفتوحًا دائمًا.';

  @override
  String get hoursOpen => 'مفتوح';

  @override
  String get hoursClosed => 'مغلق';

  @override
  String get hoursClosedAllDay => 'مغلق طوال اليوم';

  @override
  String get hoursOpen24 => 'مفتوح على مدار الساعة';

  @override
  String get hoursAddRange => 'إضافة فترة';

  @override
  String get hoursRemoveRange => 'إزالة هذه الفترة';

  @override
  String get hoursCopyToAll => 'نسخ إلى جميع الأيام';

  @override
  String hoursCopiedToAll(String day) {
    return 'أصبحت ساعات يوم $day مطبّقة على جميع الأيام.';
  }

  @override
  String get hoursOpens => 'يفتح';

  @override
  String get hoursCloses => 'يغلق';

  @override
  String hoursRangeNextDay(String range) {
    return '$range (اليوم التالي)';
  }

  @override
  String get hoursNextDayShort => 'اليوم التالي';

  @override
  String hoursMaxRanges(int count) {
    return 'حتى $count فترات في اليوم.';
  }

  @override
  String get hoursErrOverlap => 'تتداخل هذه الفترة مع فترة أخرى في اليوم نفسه.';

  @override
  String hoursErrTooMany(int count) {
    return 'لا يمكن أن يتجاوز اليوم $count فترات.';
  }

  @override
  String get hoursFixErrors => 'صحّح الساعات المشار إليها قبل الحفظ.';

  @override
  String get hoursSaved => 'تم تحديث ساعات العمل.';

  @override
  String get hoursDiscardTitle => 'تجاهل التغييرات؟';

  @override
  String get hoursDiscardBody =>
      'لم تُحفظ التغييرات التي أجريتها على ساعات العمل.';

  @override
  String get hoursDiscard => 'تجاهل';

  @override
  String get hoursKeepEditing => 'متابعة التعديل';

  @override
  String hoursTimezone(String zone) {
    return 'الأوقات حسب توقيت $zone.';
  }

  @override
  String get hoursPauseHint =>
      'إيقاف استقبال الطلبات يمنع الطلبات الجديدة حتى خلال ساعات العمل.';

  @override
  String get hoursSummaryNotSet => 'غير محددة · مفتوح دائمًا';

  @override
  String hoursSummaryToday(String hours) {
    return 'اليوم $hours';
  }

  @override
  String get hoursSummaryClosedToday => 'مغلق اليوم';

  @override
  String hoursSummaryClosedDays(String days) {
    return 'مغلق: $days';
  }

  @override
  String get hoursSummaryAlwaysOpen => 'مفتوح على مدار الساعة طوال الأسبوع';

  @override
  String get hoursStatusPaused => 'متوقف مؤقتًا';

  @override
  String get hoursStatusPausedBody => 'لا يستقبل طلبات جديدة';

  @override
  String hoursUntil(String time) {
    return 'حتى $time';
  }

  @override
  String hoursOpensAt(String time) {
    return 'يفتح $time';
  }

  @override
  String get hoursNoSetHours => 'دون ساعات عمل محددة';

  @override
  String get hoursManage => 'إدارة';

  @override
  String get ledgerTypeRefundClawback => 'استرداد للعميل';

  @override
  String ledgerRefundOf(String amount) {
    return 'حصتك من استرداد بقيمة $amount';
  }

  @override
  String get ledgerSubtitleWithRefunds =>
      'كل الأرباح والمبالغ المستردة والإلغاءات والدفعات';

  @override
  String get ordMoneyCustomerPaid => 'دفع العميل';

  @override
  String get ordMoneyYourPayout => 'مستحقاتك';

  @override
  String get ordMoneyPayment => 'الدفع';

  @override
  String get ordMoneyRefundedFull => 'مُسترد للعميل';

  @override
  String get ordMoneyRefundedPartly => 'مُسترد جزئيًا للعميل';

  @override
  String get ordMoneyStatusPaid => 'مدفوع';

  @override
  String get ordMoneyStatusRefunded => 'مُسترد';

  @override
  String get ordMoneyStatusFailed => 'فشل الدفع';

  @override
  String get ordMoneyStatusCollect => 'التحصيل عند التسليم';

  @override
  String get ordMoneyStatusPending => 'بانتظار الدفع';

  @override
  String get ordMoneyFundedByYou => 'مموَّل منك';

  @override
  String get ordMoneyFundedByPlatform => 'مموَّل من المنصة';

  @override
  String get ordMoneyCofunded => 'تمويل مشترك';

  @override
  String get ordMoneyNotEarned => 'غير مكتسب';

  @override
  String get ordMoneyNotEarnedRejected =>
      'رفضت هذا الطلب، لذا لم يُضَف لك أي مبلغ.';

  @override
  String get ordMoneyNotEarnedCancelled =>
      'أُلغي هذا الطلب، لذا لم يُضَف لك أي مبلغ.';

  @override
  String get ordMoneyItems => 'العناصر';

  @override
  String get ordMoneyShopDiscount => 'خصم مموَّل منك';

  @override
  String ordMoneyCommissionRate(String rate) {
    return 'العمولة ($rate٪)';
  }

  @override
  String get ordMoneyRefundShare => 'استرداد مخصوم من أرباحك';

  @override
  String get ordMoneyAfterRefunds => 'المستحقات بعد الاسترداد';

  @override
  String ordMoneyPlatformNote(String amount) {
    return 'دفعت المنصة $amount من الخصم، وتذهب رسوم التوصيل إلى التوصيل — لا يُخصم أي منهما من مستحقاتك.';
  }

  @override
  String get ordMoneyDeliveryNote =>
      'تذهب رسوم التوصيل إلى التوصيل وليست جزءًا من مستحقاتك.';

  @override
  String get ordTlTitle => 'المسار الزمني';

  @override
  String get ordTlPlaced => 'تم تقديم الطلب';

  @override
  String get ordTlAccepted => 'تم القبول';

  @override
  String get ordTlReady => 'جاهز للاستلام';

  @override
  String get ordTlPickedUp => 'استلمه المندوب';

  @override
  String get ordTlDelivered => 'تم التسليم';

  @override
  String get ordTlCancelled => 'تم الإلغاء';

  @override
  String get ordTlRejected => 'تم الرفض';

  @override
  String ordTlPrepTook(int minutes) {
    return 'تم التحضير خلال $minutes دقيقة';
  }

  @override
  String get ordPrepCustom => 'أخرى';

  @override
  String get ordPrepCustomHint => 'دقائق';

  @override
  String get ordPrepCustomSuffix => 'د';

  @override
  String ordPrepCustomInvalid(int max) {
    return 'أدخل من 1 إلى $max دقيقة';
  }

  @override
  String get alarmChannelName => 'منبّه الطلب الجديد';

  @override
  String get alarmChannelDescription => 'تنبيه عالٍ ومتكرر للطلبات الجديدة';

  @override
  String get alarmNewOrderTitle => 'طلب جديد!';

  @override
  String alarmNewOrdersTitle(int count) {
    return '$count طلبات جديدة!';
  }

  @override
  String get alarmBody =>
      'يوجد عميل بانتظارك. اقبل الطلب أو ارفضه لإيقاف التنبيه.';

  @override
  String get alarmOpenOrder => 'فتح الطلب';

  @override
  String get alarmSilence => 'كتم الصوت';

  @override
  String get alarmSettingsTitle => 'منبّه الطلبات';

  @override
  String get alarmSettingsIntro =>
      'كيف ينبّهك التطبيق للطلبات الجديدة أثناء فتحه.';

  @override
  String get alarmSettingsEnabled => 'رنين عند الطلبات الجديدة';

  @override
  String get alarmSettingsEnabledBody =>
      'يشغّل صوتًا عاليًا متكررًا مع تنبيه بملء الشاشة حتى تقبل الطلب أو ترفضه أو تفتحه.';

  @override
  String get alarmSettingsSound => 'الصوت';

  @override
  String get alarmSoundBell => 'جرس عالٍ';

  @override
  String get alarmSoundChime => 'رنين خفيف';

  @override
  String get alarmSettingsVolume => 'مستوى الصوت';

  @override
  String get alarmSettingsTest => 'تجربة';

  @override
  String get alarmSettingsVibrate => 'الاهتزاز';

  @override
  String get alarmSettingsKeepAwake => 'إبقاء الشاشة مضاءة أثناء الفتح';

  @override
  String get alarmSettingsKeepAwakeBody =>
      'تبقى الشاشة مضاءة طالما متجرك يستقبل الطلبات والتطبيق مفتوح.';

  @override
  String get alarmSettingsBackgroundNote =>
      'عند إغلاق التطبيق، تصل الطلبات الجديدة كإشعارات. أبقِ الإشعارات مفعّلة لهذا التطبيق حتى لا يفوتك أي طلب.';

  @override
  String get busyButton => 'مشغول؟';

  @override
  String busyBadge(int minutes) {
    return '+$minutes د';
  }

  @override
  String get busyTitle => 'مشغول جدًا الآن؟';

  @override
  String get busyBody =>
      'خذ استراحة قصيرة من الطلبات الجديدة أو امنح نفسك وقت تحضير أطول. ينتهي كلاهما تلقائيًا.';

  @override
  String get busySwitchOff =>
      'متجرك متوقف مؤقتًا من إعدادات المتجر. فعّل الطلبات من هناك مرة أخرى.';

  @override
  String busyPausedUntil(String time) {
    return 'متوقف · يعود الساعة $time';
  }

  @override
  String get busyResumeNow => 'استئناف الآن';

  @override
  String get busyPauseHeader => 'إيقاف الطلبات الجديدة لمدة';

  @override
  String busyPauseMinutes(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get busyPauseTomorrow => 'حتى فتح الغد';

  @override
  String get busyPrepTitle => 'وضع الانشغال';

  @override
  String get busyPrepBody =>
      'أضف 15 دقيقة لوقت التحضير لديك خلال الساعة القادمة.';

  @override
  String busyPrepActive(int minutes, String time) {
    return '+$minutes دقيقة لوقت التحضير حتى $time';
  }

  @override
  String get busyPrepStart => '+15 دقيقة';

  @override
  String get busyPrepEnd => 'إنهاء';

  @override
  String get insTitle => 'الإحصاءات';

  @override
  String get insEntryBody => 'المبيعات والأكثر مبيعًا وأوقات الذروة';

  @override
  String get insRangeToday => 'اليوم';

  @override
  String get insRange7d => '7 أيام';

  @override
  String get insRange30d => '30 يومًا';

  @override
  String get insRangeCustom => 'مخصص';

  @override
  String get insRangeTooLong => 'اختر مدة لا تتجاوز 92 يومًا';

  @override
  String get insSales => 'المبيعات';

  @override
  String get insOrders => 'الطلبات';

  @override
  String get insAvgOrder => 'متوسط الطلب';

  @override
  String get insEarnings => 'أرباحك';

  @override
  String get insSalesByDay => 'المبيعات حسب اليوم';

  @override
  String get insOrdersByHour => 'الطلبات حسب الساعة';

  @override
  String insBestDay(String day, String amount) {
    return 'أفضل يوم: $day · $amount';
  }

  @override
  String insOrdersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طلب',
      many: '$count طلبًا',
      few: '$count طلبات',
      two: 'طلبان',
      one: 'طلب واحد',
    );
    return '$_temp0';
  }

  @override
  String get insOperations => 'العمليات';

  @override
  String get insAcceptance => 'معدل القبول';

  @override
  String get insPrepTime => 'متوسط وقت التحضير';

  @override
  String insMinutes(int minutes) {
    return '$minutes د';
  }

  @override
  String get insCancellation => 'ملغى أو مرفوض';

  @override
  String get insOrdersPlaced => 'الطلبات المستلمة';

  @override
  String get insBusyTimes => 'أوقات الذروة';

  @override
  String get insTopItems => 'الأكثر مبيعًا';

  @override
  String insSoldQty(int qty) {
    return 'تم بيع $qty';
  }

  @override
  String get insRatings => 'التقييمات';

  @override
  String insReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تقييم',
      many: '$count تقييمًا',
      few: '$count تقييمات',
      two: 'تقييمان',
      one: 'تقييم واحد',
    );
    return '$_temp0';
  }

  @override
  String get insNoSales => 'لا توجد مبيعات في هذه الفترة.';

  @override
  String get insNoReviews => 'لا توجد تقييمات في هذه الفترة.';

  @override
  String get insEmptyTitle => 'لا شيء لعرضه بعد';

  @override
  String get insEmptyBody => 'تظهر الأرقام هنا بمجرد ورود طلبات لهذه الفترة.';

  @override
  String get insLoadFailed => 'تعذّر تحميل الإحصاءات';

  @override
  String get accountDeleteTitle => 'حذف الحساب';

  @override
  String accountDeleteIntro(int days) {
    return 'يُحذف حسابك بعد $days يومًا من تأكيدك. يمكنك حتى ذلك الوقت تسجيل الدخول وإلغاء الحذف.';
  }

  @override
  String get accountDeleteIntroNow => 'يُحذف حسابك بعد وقت قصير من تأكيدك.';

  @override
  String get accountDeleteWhatGoes => 'ما الذي نحذفه';

  @override
  String get accountDeleteWhatStays => 'ما الذي نحتفظ به';

  @override
  String get accountDeleteBlockedTitle => 'أكمل هذه الأمور أولاً';

  @override
  String accountDeleteWalletWarning(String amount) {
    return 'لا يزال في محفظتك $amount. حذف حسابك يعني التنازل عنه، ولا يمكن استرداده بعد ذلك.';
  }

  @override
  String get accountDeleteWalletConsent => 'أدرك أنني سأفقد رصيد محفظتي';

  @override
  String get accountDeleteReasonLabel => 'لماذا تغادر؟ (اختياري)';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'اكتب $word للتأكيد';
  }

  @override
  String get accountDeleteConfirmWord => 'حذف';

  @override
  String get accountDeleteButton => 'حذف حسابي';

  @override
  String get accountDeleteCodeTitle => 'تأكيد أنها أنت';

  @override
  String accountDeleteCodeBody(String phone) {
    return 'أدخل الرمز المكوّن من 6 أرقام الذي أرسلناه إلى $phone.';
  }

  @override
  String get accountDeleteCodeButton => 'تأكيد وحذف';

  @override
  String get accountDeletePendingTitle => 'تم جدولة الحذف';

  @override
  String accountDeletePendingBody(String date) {
    return 'سيُحذف حسابك في $date. يمكنك تغيير رأيك حتى ذلك الحين.';
  }

  @override
  String get accountDeleteCancelButton => 'إلغاء الحذف';

  @override
  String get accountDeleteCancelled => 'تم إلغاء الحذف. يبقى حسابك نشطًا.';

  @override
  String accountDeleteScheduledToast(String date) {
    return 'سيُحذف حسابك في $date. سجّل الدخول قبل ذلك الموعد لإلغاء الحذف.';
  }

  @override
  String get accountDeleteReauthNeeded =>
      'أكّد أنها أنت بتسجيل الدخول مرة أخرى.';

  @override
  String get accountDeletePromptTitle => 'حسابك مُجدوَل للحذف';

  @override
  String accountDeletePromptBody(String date) {
    return 'سيُحذف في $date. هل تريد الاحتفاظ به؟';
  }

  @override
  String get accountDeleteKeepButton => 'الاحتفاظ بحسابي';

  @override
  String get accountDeleteContinueButton => 'المتابعة في الحذف';

  @override
  String get accountDeleteLoadFailed =>
      'تعذّر تحميل تفاصيل حسابك. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String get accountDeleteWalletTitle => 'المحفظة';

  @override
  String get profDeleteAccount => 'حذف الحساب';

  @override
  String get authPhoneInUseOtherAccount =>
      'رقم الهاتف هذا يخص حسابًا آخر يسجّل الدخول بطريقة مختلفة. سجّل الدخول بتلك الطريقة، أو استخدم رقمًا آخر.';

  @override
  String get authEmailInUseOtherAccount =>
      'هذا البريد الإلكتروني يخص حسابًا آخر يسجّل الدخول بطريقة مختلفة. سجّل الدخول بتلك الطريقة بدلاً من ذلك (برقم هاتفك مثلاً).';

  @override
  String get pushPrimerTitle => 'لا تفوّت الطلبات الجديدة';

  @override
  String get pushPrimerBody =>
      'فعّل الإشعارات لتصلك الطلبات الجديدة حتى عندما يكون التطبيق مغلقًا. العملاء بانتظار قبولك لطلباتهم.';

  @override
  String get pushPrimerAllow => 'تفعيل الإشعارات';

  @override
  String get pushPrimerLater => 'ليس الآن';

  @override
  String get bankStatusVerified => 'موثّق';

  @override
  String get bankStatusPending => 'قيد المراجعة';

  @override
  String get bankStatusRejected => 'مرفوض';

  @override
  String get bankFirstNotice =>
      'أضف الحساب الذي ستُحوَّل إليه مستحقاتك. نتحقق منه قبل أول عملية سحب.';

  @override
  String get bankPendingNotice =>
      'نحن نتحقق من هذا الحساب. يمكنك طلب السحب بمجرد توثيقه.';

  @override
  String get bankRejectedNotice =>
      'تعذّر توثيق هذا الحساب. راجع التفاصيل واحفظها مرة أخرى.';

  @override
  String get bankReverifyNotice =>
      'تغيير هذه التفاصيل يعيد الحساب للمراجعة. تتوقف عمليات السحب حتى تتم إعادة توثيقه.';

  @override
  String get bankSavedReverify =>
      'تم الحفظ. سيُوثَّق حسابك الجديد قبل عملية السحب التالية.';

  @override
  String get earnNoBankNotice => 'أضف حسابًا بنكيًا للسحب';

  @override
  String get earnBankPendingNotice =>
      'جارٍ توثيق حسابك البنكي — ستُتاح السحوبات بمجرد توثيقه';

  @override
  String get earnBankRejectedNotice =>
      'تعذّر توثيق حسابك البنكي — حدّثه لتتمكن من السحب';

  @override
  String get earnRefunds30Days => 'الاستردادات المخصومة · آخر 30 يومًا';

  @override
  String get helpSection => 'المساعدة';

  @override
  String get helpSupport => 'المساعدة والدعم';

  @override
  String get helpBody => 'أسئلة حول الطلبات أو السحب أو متجرك؟ تواصل معنا.';

  @override
  String get helpTerms => 'شروط الخدمة';

  @override
  String get helpPrivacy => 'سياسة الخصوصية';

  @override
  String get quickAvailableLabel => 'متاح للطلب';

  @override
  String quickBackAt(String time) {
    return 'نفدت الكمية · يعود $time';
  }

  @override
  String get quickSoldOutBadge => 'نفدت الكمية';

  @override
  String get quickLockedBadge => 'أُزيل من البيع';

  @override
  String get quickLockedTitle => 'أزالته المنصة من البيع';

  @override
  String get quickLockedBody =>
      'أزالت المنصة هذا المنتج من البيع. لا يزال بإمكانك تعديله، لكن الدعم فقط يمكنه إعادته للبيع.';

  @override
  String quickLockedReason(String reason) {
    return 'السبب: $reason. تواصل مع الدعم لإعادته للبيع.';
  }

  @override
  String get quickMarkSoldOut => 'وضع علامة نفدت الكمية';

  @override
  String get quickMarkSoldOutBody => 'حتى تعيد تفعيله';

  @override
  String get quickSoldOutToday => 'نفدت الكمية حتى الغد';

  @override
  String get quickSoldOutTodayBody => 'يعود تلقائيًا عند فتح متجرك غدًا';

  @override
  String get quickMarkAvailable => 'وضع علامة متاح';

  @override
  String get quickOptionOn => 'الخيار متاح';

  @override
  String get quickOptionOff => 'نفدت كمية الخيار';

  @override
  String get quickRestockTitle => 'إعادته للبيع؟';

  @override
  String get quickRestockBody =>
      'أضفت مخزونًا لمنتج مُعلَّم بأنه نفد. فعّله ليتمكن العملاء من طلبه مرة أخرى.';

  @override
  String get quickRestockKeep => 'إبقاؤه نافدًا';

  @override
  String get quickRestockActivate => 'تفعيل';

  @override
  String get quickSearchHint => 'ابحث عن منتجات أو رمز SKU';

  @override
  String get quickSearchEmptyTitle => 'لا توجد منتجات مطابقة';

  @override
  String get quickSearchEmptyBody => 'جرّب اسمًا آخر أو رمز SKU مختلفًا.';

  @override
  String get quickStockUntracked => 'المخزون غير متتبَّع';

  @override
  String get quickTrackStock => 'تتبّع المخزون';

  @override
  String get quickTrackStockOn => 'ينفد تلقائيًا عندما يصل العدد إلى صفر.';

  @override
  String get quickTrackStockOff =>
      'لا يُحتفظ بعدد — يبقى متاحًا حتى تضع علامة نفدت الكمية.';

  @override
  String zoneInside(String zone) {
    return 'منطقة التوصيل: $zone';
  }

  @override
  String get zoneOutside =>
      'هذا العنوان خارج مناطق التوصيل لدينا، لذا قد لا يرى العملاء متجرك بعد.';

  @override
  String get engRevMore => 'المزيد';

  @override
  String get engRevReport => 'الإبلاغ عن التقييم';

  @override
  String get engRevReported => 'تم الإبلاغ';

  @override
  String get engRevHiddenByTeam =>
      'أخفاه فريقنا — لا يراه العملاء ولا يُحتسب ضمن تقييمك.';

  @override
  String get engRevReportTitle => 'الإبلاغ عن هذا التقييم';

  @override
  String get engRevReportBody =>
      'يراجع فريقنا كل بلاغ. تُخفى التقييمات التي تخالف القواعد.';

  @override
  String get engRevReportNoteHint => 'أضف تفاصيل لفريقنا (اختياري)';

  @override
  String get engRevReportSend => 'إرسال البلاغ';

  @override
  String get engRevReportedTitle => 'تم إرسال البلاغ';

  @override
  String get engRevReportedBody => 'شكرًا — سيراجعه فريقنا.';

  @override
  String get engRevReasonSpam => 'رسائل مزعجة أو إعلانات';

  @override
  String get engRevReasonOffensive => 'مسيء أو مهين';

  @override
  String get engRevReasonFake => 'مزيّف أو مضلِّل';

  @override
  String get engRevReasonIrrelevant => 'لا علاقة له بمتجري أو منتجاتي';

  @override
  String get engRevReasonPersonalInfo => 'يشارك معلومات شخصية';

  @override
  String get engRevReasonOther => 'شيء آخر';

  @override
  String get rxAdd => 'إضافة';

  @override
  String get rxAddUnavailable => 'أضف دواءً لا يمكنك توفيره';

  @override
  String get rxAlreadyVerified =>
      'تم التحقق من هذه الوصفة بالفعل. اقبل الطلب من قسم الطلبات.';

  @override
  String get rxApprove => 'الوصفة سليمة';

  @override
  String get rxApprovedBefore => 'اعتُمدت سابقًا';

  @override
  String get rxBuildQuote => 'إنشاء عرض سعر';

  @override
  String get rxCurrentQuote => 'عرض السعر الحالي';

  @override
  String get rxDeskTitle => 'الوصفات الطبية';

  @override
  String get rxEmptyQuoted => 'تظهر هنا عروض الأسعار التي ترسلها.';

  @override
  String get rxEmptyRequests => 'لا توجد طلبات عروض أسعار حاليًا.';

  @override
  String get rxEmptyVerify => 'لا توجد طلبات بانتظار التحقق من وصفة.';

  @override
  String rxInsteadOf(String name) {
    return 'بدلاً من $name';
  }

  @override
  String get rxLess => 'أقل بواحد';

  @override
  String get rxLineUnavailable => 'غير متاح';

  @override
  String get rxMarkSubstitute => 'بديل عن…';

  @override
  String get rxMore => 'أكثر بواحد';

  @override
  String get rxNearbyBadge => 'قريب';

  @override
  String get rxNewBadge => 'جديد';

  @override
  String get rxNewQuote => 'إرسال عرض سعر جديد';

  @override
  String get rxNoFiles => 'لا توجد صفحات مرفوعة.';

  @override
  String get rxNoLongerPending => 'لم تعد هذه الوصفة بحاجة إلى إجراء.';

  @override
  String get rxNotSubstitute => 'ليس بديلاً';

  @override
  String rxOpenPage(int number) {
    return 'فتح الصفحة $number';
  }

  @override
  String get rxOrderItems => 'عناصر الطلب';

  @override
  String get rxOrderPrescriptions => 'الوصفة الطبية';

  @override
  String get rxOrderRejected => 'تم رفض الطلب. تم استرداد المبلغ للعميل.';

  @override
  String rxPatientAge(int years) {
    return '$years سنة';
  }

  @override
  String get rxPatientCustomer => 'العميل';

  @override
  String get rxProductRequires => 'تتطلب وصفة طبية';

  @override
  String get rxProductRequiresHelp =>
      'يجب على العملاء إرفاق وصفة طبية، وعليك التحقق منها قبل قبول الطلب.';

  @override
  String get rxQuoteAcceptedBadge => 'تم الطلب';

  @override
  String get rxQuoteDeclinedBadge => 'مرفوض';

  @override
  String get rxQuoteExpiredBadge => 'منتهي الصلاحية';

  @override
  String get rxQuoteNotesHint => 'ملاحظة للعميل (اختياري)';

  @override
  String get rxQuoteSent => 'تم إرسال عرض السعر إلى العميل.';

  @override
  String get rxQuoteSentBadge => 'تم إرسال عرض السعر';

  @override
  String get rxReject => 'رفض';

  @override
  String get rxRejectAlsoPrescription =>
      'تُرفض الوصفة أيضًا ويُطلب من العميل رفعها مرة أخرى.';

  @override
  String get rxRejectConfirm => 'رفض';

  @override
  String get rxRejectNote => 'ملاحظة للعميل (اختياري)';

  @override
  String get rxRejectNoteRequired => 'اذكر السبب (مطلوب)';

  @override
  String get rxRejectTitle => 'لماذا ترفضها؟';

  @override
  String get rxRejectedBadge => 'مرفوضة';

  @override
  String get rxRemoveLine => 'إزالة';

  @override
  String get rxRequestRejected =>
      'تم رفض الوصفة. يُطلب من العميل رفعها مرة أخرى.';

  @override
  String rxRequestTitle(int id) {
    return 'الوصفة رقم $id';
  }

  @override
  String get rxSearchProducts => 'ابحث في منتجاتك';

  @override
  String get rxSendQuote => 'إرسال عرض السعر';

  @override
  String rxSendQuoteTotal(String total) {
    return 'إرسال عرض السعر · $total';
  }

  @override
  String get rxSubstituteFor => 'بديل عن أي دواء موصوف؟';

  @override
  String get rxSubstituteHint => 'مثال: أوجمنتين 625';

  @override
  String get rxTabQuoted => 'تم التسعير';

  @override
  String get rxTabRequests => 'طلبات عروض الأسعار';

  @override
  String get rxTabVerify => 'للتحقق';

  @override
  String get rxUnavailableHint => 'اسم الدواء';

  @override
  String get rxVerified => 'تم التحقق من الوصفة. يمكنك الآن قبول الطلب.';

  @override
  String get rxVerifiedBadge => 'تم التحقق';

  @override
  String get rxVerifyBadge => 'تحقق من الوصفة';

  @override
  String get rxVerifyCta => 'تحقق من الوصفة';

  @override
  String get rxVerifyTitle => 'تحقق من الوصفة';

  @override
  String get ordMoneyTaxYouRemit =>
      'الضريبة المحصَّلة (تدفعها أنت لمصلحة الضرائب)';

  @override
  String get ordMoneyTaxPlatformRemits => 'الضريبة ضمن السعر (تدفعها المنصة)';

  @override
  String get supportTicketsTitle => 'طلبات الدعم الخاصة بي';

  @override
  String get supportNewTicket => 'طلب جديد';

  @override
  String get supportTicketsEmptyBody =>
      'لا توجد طلبات دعم بعد. اسألنا عن الطلبات أو السحب أو منتجاتك أو حسابك — نرد هنا.';

  @override
  String get supportLoadFailed =>
      'تعذّر تحميل هذا. تحقّق من اتصالك وحاول مرة أخرى.';

  @override
  String get supportRetry => 'حاول مرة أخرى';

  @override
  String get supportShowMore => 'عرض المزيد';

  @override
  String get supportNewTitle => 'التواصل مع الدعم';

  @override
  String get supportWhatAbout => 'ما الموضوع؟';

  @override
  String supportAboutOrder(String number) {
    return 'بخصوص الطلب $number';
  }

  @override
  String get supportMessageLabel => 'صف المشكلة';

  @override
  String get supportMessageHint => 'أخبرنا بما حدث. الصور تساعد.';

  @override
  String get supportAddPhoto => 'إضافة صورة';

  @override
  String get supportRemovePhoto => 'إزالة الصورة';

  @override
  String get supportSend => 'إرسال';

  @override
  String get supportSendRequest => 'إرسال الطلب';

  @override
  String get supportMessageTooShort => 'يرجى كتابة المزيد لنتمكن من المساعدة.';

  @override
  String get supportChooseCategory => 'اختر موضوع طلبك.';

  @override
  String get supportSendFailed => 'تعذّر إرسال ذلك. حاول مرة أخرى.';

  @override
  String get supportReplyHint => 'اكتب ردًا…';

  @override
  String get supportClose => 'إغلاق';

  @override
  String get supportReopen => 'إعادة الفتح';

  @override
  String get supportClosedNote =>
      'هذا الطلب مغلق. أعد فتحه إذا كنت لا تزال بحاجة إلى مساعدة.';

  @override
  String get supportYou => 'أنت';

  @override
  String get supportAgent => 'الدعم';

  @override
  String get supportStatusOpen => 'بانتظار رد الدعم';

  @override
  String get supportStatusPending => 'رد الدعم';

  @override
  String get supportStatusResolved => 'تم الحل';

  @override
  String get supportStatusClosed => 'مغلق';

  @override
  String get alarmBackgroundNoteAndroid =>
      'عند تشغيل التطبيق في الخلفية، يرنّ الطلب الجديد كتنبيه منبّه لمدة تصل إلى 3 دقائق، حتى على شاشة القفل (دون تفاصيل الطلب). أبقِ الإشعارات مفعّلة وتحسين استهلاك البطارية متوقفًا لهذا التطبيق.';

  @override
  String get alarmBackgroundNoteIos =>
      'عند تشغيل التطبيق في الخلفية أو قفل الهاتف، يشغّل الآيفون صوت الطلب الجديد مرة واحدة كتنبيه حسّاس للوقت؛ ولا يمكنه الاستمرار بالرنين. أبقِ الإشعارات والتنبيهات الحسّاسة للوقت مفعّلة، وأبقِ التطبيق مفتوحًا على الكاونتر أثناء فتح المتجر.';

  @override
  String get alarmBatteryPromptTitle => 'لا تفوّت الطلبات الجديدة';

  @override
  String get alarmBatteryPromptBody =>
      'قد يؤخّر نظام Android تنبيهات الطلبات لتوفير البطارية أثناء عدم استخدام الهاتف. اسمح للتطبيق بالعمل دون قيود على البطارية حتى ترن الطلبات الجديدة فورًا.';

  @override
  String get alarmBatteryPromptAllow => 'السماح';

  @override
  String get alarmBatteryPromptLater => 'ليس الآن';

  @override
  String get alarmBgTitle => 'طلب جديد';

  @override
  String get alarmBgBody =>
      'يوجد عميل بانتظارك. افتح التطبيق لقبول الطلب أو رفضه.';

  @override
  String get alarmOpen => 'فتح';

  @override
  String get alarmReadyTitle => 'قد لا يُسمع المنبّه';

  @override
  String get alarmReadyNotifications =>
      'الإشعارات متوقفة لهذا التطبيق، لذا تصل الطلبات الجديدة بصمت.';

  @override
  String get alarmReadyChannel =>
      'إشعارات \"منبّه الطلب الجديد\" مكتومة أو متوقفة.';

  @override
  String get alarmReadyBattery =>
      'يمكن أن يؤخّر تحسين استهلاك البطارية تنبيهات الطلبات الجديدة أثناء عدم استخدام الهاتف.';

  @override
  String get alarmReadyFullScreen =>
      'تنبيهات بملء الشاشة متوقفة، لذا لا يمكن للمنبّه أن يضيء هاتفًا مقفلاً.';

  @override
  String get alarmReadyFix => 'إصلاح';

  @override
  String get alarmShow => 'عرض';

  @override
  String alarmMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوجد $count طلب جديد آخر بانتظارك',
      many: 'يوجد $count طلبًا جديدًا آخر بانتظارك',
      few: 'يوجد $count طلبات جديدة أخرى بانتظارك',
      two: 'يوجد طلبان جديدان آخران بانتظارك',
      one: 'يوجد طلب جديد آخر بانتظارك',
    );
    return '$_temp0';
  }

  @override
  String get onbAccountMenu => 'الحساب';

  @override
  String get ordCancelOrder => 'إلغاء الطلب';

  @override
  String get ordCancelTitle => 'هل تريد إلغاء هذا الطلب؟';

  @override
  String get ordCancelBody =>
      'لقد قبلت هذا الطلب بالفعل. سيُسترد مبلغ العميل ويُبلَّغ بالسبب. الإلغاءات المتكررة قد تؤثر على متجرك.';

  @override
  String get ordCancelKeep => 'الإبقاء على الطلب';

  @override
  String get ordCancelConfirm => 'إلغاء الطلب';

  @override
  String get ordCancelReasonItemUnavailable => 'أحد العناصر غير متوفر';

  @override
  String get ordCancelReasonClosing => 'يجب إغلاق المتجر';

  @override
  String get ordGetHelp => 'احصل على مساعدة بخصوص هذا الطلب';

  @override
  String get ordRiderStatusAtDropoff => 'وصل إلى باب العميل';

  @override
  String get ordRiderStatusReturning => 'فشل التوصيل · يعيد العناصر';

  @override
  String get ordRiderStatusReturned => 'تمت إعادة العناصر إلى المتجر';

  @override
  String get profZoneReviewTitle => 'تم إرسال تغيير المنطقة للمراجعة';

  @override
  String get profZoneReviewBody =>
      'يبقى متجرك في منطقته الحالية حتى يوافق فريقنا على النقل.';

  @override
  String profZoneReviewBodyZone(String zone) {
    return 'المطلوب: $zone. يبقى متجرك في منطقته الحالية حتى يوافق فريقنا على النقل.';
  }

  @override
  String get profZoneReviewWithdraw => 'سحب الطلب';

  @override
  String get rxClaimTitle => 'أخذ هذا الطلب';

  @override
  String get rxClaimBody =>
      'يمكن للصيدليات القريبة رؤية هذا الطلب. خذه لتقديم عرض السعر بنفسك ورؤية كامل تفاصيل المريض.';

  @override
  String get rxClaimAction => 'أخذ الطلب';

  @override
  String get rxPrivacyNote =>
      'لا تظهر سوى الأحرف الأولى من الاسم والفئة العمرية حتى تأخذ صيدليتك الطلب.';

  @override
  String rxPatientAgeBand(String band) {
    return 'العمر $band';
  }

  @override
  String rxHiddenFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملف بانتظارك.',
      many: '$count ملفًا بانتظارك.',
      few: '$count ملفات بانتظارك.',
      two: 'ملفان بانتظارك.',
      one: 'ملف واحد بانتظارك.',
    );
    return '$_temp0';
  }

  @override
  String get rxClaimedNote =>
      'هذا الطلب لدى صيدليتك الآن. أرسل عرض سعر خلال 30 دقيقة، وإلا سيعود إلى الصيدليات القريبة.';

  @override
  String get rxReleaseAction => 'إعادة الطلب';

  @override
  String get prodSectionSpecs => 'المواصفات';

  @override
  String get prodSpecsHelp => 'تظهر في صفحة المنتج. اترك ما لا تعرفه فارغًا.';

  @override
  String get prodSpecNotSet => 'غير محدد';

  @override
  String get commonYes => 'نعم';

  @override
  String get commonNo => 'لا';

  @override
  String ordScheduledFor(String slot) {
    return 'مجدول · $slot';
  }

  @override
  String get posTitle => 'نقطة البيع';

  @override
  String get posEntryBody =>
      'بِع عند الكاونتر: امسح المنتجات، استلم نقدًا أو بالبطاقة، واطبع الإيصالات';

  @override
  String get posLock => 'قفل';

  @override
  String get posSetupTitle => 'جهّز الصندوق';

  @override
  String get posSetupBody =>
      'ستكون مدير الصندوق. أضف الكاشير لاحقًا، ولكل منهم رقمه السري.';

  @override
  String get posSetupNameHint => 'اسمك';

  @override
  String get posSetupPinHint => 'الرقم السري (من 4 إلى 6 أرقام)';

  @override
  String get posSetupPinAgainHint => 'أعد الرقم السري';

  @override
  String get posSetupPinRule => 'أدخل اسمك ورقمًا سريًا من 4 إلى 6 أرقام.';

  @override
  String get posSetupPinMismatch => 'الرقمان السريان غير متطابقين.';

  @override
  String get posSetupStart => 'ابدأ البيع';

  @override
  String get posDefaultTillName => 'الكاونتر الأمامي';

  @override
  String get posTillNameHint => 'اسم الصندوق';

  @override
  String get posPickTillTitle => 'أي صندوق هذا؟';

  @override
  String get posPickTillBody =>
      'اختر الصندوق الذي يمثله هذا الجهاز، أو أضف صندوقًا جديدًا.';

  @override
  String get posAddTill => 'إضافة صندوق';

  @override
  String get posAdd => 'إضافة';

  @override
  String get posShiftOpen => 'الوردية مفتوحة';

  @override
  String get posWhoIsSelling => 'من عند الصندوق؟';

  @override
  String get posManager => 'المدير';

  @override
  String get posCashier => 'الكاشير';

  @override
  String posHelloName(String name) {
    return 'مرحبًا $name';
  }

  @override
  String get posEnterPin => 'أدخل رقمك السري';

  @override
  String get posNotYou => 'لست أنت؟';

  @override
  String get posPinDelete => 'حذف';

  @override
  String get posPinEnter => 'إدخال';

  @override
  String get posOpenShiftTitle => 'افتح وردية';

  @override
  String posOpenShiftBody(String name, String till) {
    return '$name على $till. عُدّ النقد في الدرج للبدء.';
  }

  @override
  String get posOpenShift => 'فتح الوردية';

  @override
  String get posSales => 'المبيعات';

  @override
  String get posShift => 'الوردية';

  @override
  String get posSettings => 'إعدادات الصندوق';

  @override
  String get posSearchHint => 'ابحث عن منتج أو امسحه';

  @override
  String get posAll => 'الكل';

  @override
  String get posNoProducts => 'لا توجد منتجات للبيع بعد. أضف منتجات أولًا.';

  @override
  String get posNoMatch => 'لا توجد نتائج';

  @override
  String get posOutOfStock => 'نفد';

  @override
  String posCodeNotFound(String code) {
    return 'لا يوجد في متجرك ما يحمل الرمز $code';
  }

  @override
  String get posScanTitle => 'امسح باركود';

  @override
  String get posScanBody => 'ضع الرمز داخل الإطار';

  @override
  String get posRequired => 'مطلوب';

  @override
  String posAddForPrice(String price) {
    return 'إضافة · $price';
  }

  @override
  String get posCart => 'السلة';

  @override
  String posViewCart(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
    );
    return '$_temp0 · $total';
  }

  @override
  String get posCartEmpty => 'امسح المنتجات أو المسها لبدء عملية بيع';

  @override
  String get posWalkIn => 'عميل في المتجر';

  @override
  String get posAddCustomer => 'إضافة عميل';

  @override
  String get posAddCustomerBody => 'ستظهر عمليته ضمن طلباته في Taste Track';

  @override
  String get posPhoneHint => 'رقم الهاتف';

  @override
  String get posFindCustomer => 'ابحث عن العميل';

  @override
  String get posCustomerNotFound => 'لا يوجد عميل بهذا الرقم';

  @override
  String get posCustomer => 'العميل';

  @override
  String get posMore => 'المزيد';

  @override
  String get posParkedSales => 'عمليات البيع المعلّقة';

  @override
  String get posParkSale => 'تعليق هذه العملية';

  @override
  String get posPark => 'تعليق';

  @override
  String get posParkLabelHint => 'سمّها (اختياري)، مثل: جاكيت أزرق';

  @override
  String get posParked => 'تم تعليق العملية';

  @override
  String get posNoParked => 'لا توجد عمليات بيع معلّقة';

  @override
  String posParkedItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سطر',
      many: '$count سطرًا',
      few: '$count أسطر',
      two: 'سطران',
      one: 'سطر واحد',
    );
    return '$_temp0';
  }

  @override
  String get posResume => 'متابعة';

  @override
  String get posFinishCurrentFirst =>
      'أنهِ عملية البيع الحالية أو علّقها أولًا';

  @override
  String get posClearCart => 'إفراغ السلة';

  @override
  String posPriceChanged(String price) {
    return 'السعر $price';
  }

  @override
  String posPercentOffShort(String percent) {
    return 'خصم $percent%';
  }

  @override
  String posAmountOffShort(String amount) {
    return 'خصم $amount';
  }

  @override
  String get posPriceNeedsManager =>
      'سيُطلب من المدير الموافقة على السعر الجديد';

  @override
  String get posSubtotal => 'المجموع الفرعي';

  @override
  String get posDiscount => 'الخصم';

  @override
  String get posDiscountApplied => 'تم تطبيق خصم';

  @override
  String get posSaleDiscount => 'خصم على العملية';

  @override
  String get posTax => 'الضريبة';

  @override
  String get posTaxIncluded => 'الضريبة مشمولة';

  @override
  String get posRounding => 'التقريب';

  @override
  String get posTotal => 'الإجمالي';

  @override
  String get posCharge => 'تحصيل';

  @override
  String get posPercentOff => '% خصم';

  @override
  String get posAmountOff => 'مبلغ الخصم';

  @override
  String get posNewPrice => 'السعر الجديد';

  @override
  String get posReasonHint => 'السبب (اختياري)';

  @override
  String get posRemove => 'إزالة';

  @override
  String get posApply => 'تطبيق';

  @override
  String get posApprovalTitle => 'موافقة المدير';

  @override
  String get posApprovalBody => 'يدخل المدير رقمه السري للسماح بذلك';

  @override
  String get posTotalDue => 'المبلغ المستحق';

  @override
  String posRoundedBy(String amount) {
    return 'تقريب بمقدار $amount للدفع النقدي';
  }

  @override
  String get posCash => 'نقدًا';

  @override
  String get posCardMachine => 'جهاز البطاقات';

  @override
  String get posSplit => 'تقسيم';

  @override
  String get posOnCard => 'بالبطاقة';

  @override
  String get posSlipReference => 'رقم الإيصال (اختياري)';

  @override
  String get posCashReceived => 'النقد المستلم';

  @override
  String posCashPart(String amount) {
    return 'الجزء النقدي: $amount';
  }

  @override
  String get posExact => 'المبلغ بالضبط';

  @override
  String get posChangeDue => 'الباقي';

  @override
  String get posStillDue => 'المتبقي';

  @override
  String get posTakePayment => 'استلام الدفع';

  @override
  String get posSaleComplete => 'تمت العملية';

  @override
  String get posPrint => 'طباعة';

  @override
  String get posSendReceipt => 'إرسال الإيصال';

  @override
  String get posNewSale => 'عملية جديدة';

  @override
  String posReceiptShareText(String store, String url) {
    return 'إيصالك من $store: $url';
  }

  @override
  String get posLinkCopied => 'تم نسخ رابط الإيصال';

  @override
  String get posReceiptNumber => 'الإيصال';

  @override
  String posReceiptTaxNo(String number) {
    return 'الرقم الضريبي $number';
  }

  @override
  String get posChange => 'الباقي';

  @override
  String get posRefunded => 'مُسترد';

  @override
  String get posPartlyRefunded => 'مُسترد جزئيًا';

  @override
  String get posSearchReceipt => 'رقم الإيصال';

  @override
  String get posThisShift => 'هذه الوردية';

  @override
  String get posAllSales => 'كل المبيعات';

  @override
  String get posNoSales => 'لا توجد مبيعات بعد';

  @override
  String get posLoadMore => 'عرض المزيد';

  @override
  String get posRefund => 'استرداد';

  @override
  String get posRefundDone => 'تم الاسترداد';

  @override
  String posReturnableOf(int left, int total) {
    return 'يمكن إرجاع $left من $total';
  }

  @override
  String get posCashFromDrawer => 'نقد من الدرج';

  @override
  String get posBackOnShelf => 'إعادته إلى الرف';

  @override
  String get posBackOnShelfBody =>
      'يعيد العناصر إلى المخزون. أوقفه للبضاعة التالفة.';

  @override
  String posRefundAmount(String amount) {
    return 'استرداد $amount';
  }

  @override
  String get posPickItemsToReturn => 'اختر العناصر المرجعة';

  @override
  String get posZReport => 'تقرير Z';

  @override
  String get posShiftSummary => 'الوردية';

  @override
  String get posOpenedAt => 'وقت الفتح';

  @override
  String get posClosedAt => 'وقت الإغلاق';

  @override
  String get posSalesCount => 'المبيعات';

  @override
  String get posGrossSales => 'إجمالي المبيعات';

  @override
  String get posDiscounts => 'الخصومات';

  @override
  String posRefundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عملية استرداد',
      many: '$count عملية استرداد',
      few: '$count عمليات استرداد',
      two: 'استردادان',
      one: 'استرداد واحد',
    );
    return '$_temp0';
  }

  @override
  String get posByPayment => 'حسب طريقة الدفع';

  @override
  String get posByCashier => 'حسب الكاشير';

  @override
  String get posDrawer => 'درج النقد';

  @override
  String get posOpeningFloat => 'نقد بداية الوردية';

  @override
  String get posCashSales => 'المبيعات النقدية';

  @override
  String get posPayIn => 'إيداع';

  @override
  String get posPayOut => 'سحب';

  @override
  String get posCashDrop => 'تسليم نقد';

  @override
  String get posCashRefunds => 'الاستردادات النقدية';

  @override
  String get posExpectedCash => 'المتوقع في الدرج';

  @override
  String get posCountedCash => 'المعدود';

  @override
  String get posDifference => 'الفرق';

  @override
  String get posCloseShift => 'إغلاق الوردية';

  @override
  String get posCountDrawer => 'عُدّ النقد في الدرج';

  @override
  String get posCountMatches => 'العدّ مطابق';

  @override
  String posCountOffBy(String amount) {
    return 'فرق بمقدار $amount';
  }

  @override
  String get posCloseNotesHint => 'ملاحظات (مطلوبة إذا كان العدّ مختلفًا)';

  @override
  String get posShiftClosed => 'تم إغلاق الوردية';

  @override
  String get posDone => 'تم';

  @override
  String get posSave => 'حفظ';

  @override
  String get posPrinter => 'طابعة الإيصالات';

  @override
  String get posNoPrinter => 'لا توجد طابعة بعد';

  @override
  String get posPrinterBluetooth => 'Bluetooth';

  @override
  String get posPrinterLan => 'الشبكة';

  @override
  String get posChoosePrinter => 'اختر الطابعة';

  @override
  String get posTestPrint => 'طباعة تجريبية';

  @override
  String get posTestPrintBody => 'Taste Track POS\nالطابعة متصلة';

  @override
  String get posPrinterHelp =>
      'اقترن بالطابعة أولًا من إعدادات Bluetooth في هاتفك. تعرض أجهزة Sunmi طابعتها المدمجة باسم InnerPrinter.';

  @override
  String get posPrinterIpHint => 'عنوان الطابعة، مثل 192.168.1.50';

  @override
  String get posNoPairedPrinters =>
      'لا توجد طابعات مقترنة. اقترن بواحدة من إعدادات Bluetooth ثم عد.';

  @override
  String get posPrinterNotSet => 'جهّز طابعة إيصالات من إعدادات الصندوق';

  @override
  String get posPrinterUnreachable =>
      'تعذّر الوصول إلى الطابعة. تأكد أنها تعمل ومقترنة.';

  @override
  String get posStaff => 'الكاشير';

  @override
  String posCashierCap(String percent) {
    return 'كاشير · خصومات حتى $percent%';
  }

  @override
  String get posResetPin => 'تغيير الرقم السري';

  @override
  String posResetPinFor(String name) {
    return 'رقم سري جديد لـ $name';
  }

  @override
  String get posAddCashier => 'إضافة كاشير';

  @override
  String get posManagerBody =>
      'يمكنه الموافقة على الخصومات والاستردادات والنقد، وإدارة الموظفين';

  @override
  String get posDiscountCap => 'أكبر خصم يمكنه تقديمه';

  @override
  String get posPermRefund => 'الاستردادات';

  @override
  String get posPermPrice => 'تغيير الأسعار';

  @override
  String get posPermCash => 'الإيداع والسحب';

  @override
  String get posPermVariance => 'إغلاق وردية بها فرق';

  @override
  String get posStaffAdded => 'تمت إضافة الكاشير';

  @override
  String get ordPickup => 'استلام';

  @override
  String get ordHandedOver => 'تم التسليم';

  @override
  String get storePickupTitle => 'يمكن للعملاء الاستلام';

  @override
  String get storePickupBody =>
      'بدون رسوم توصيل أو مندوب. تسلّم الطلب للعميل عند الكاشير.';

  @override
  String get storePickupInstructionsHint => 'مكان الاستلام، مثل: الكاشير 2';

  @override
  String get posScanPass => 'امسح رمز Taste Track الخاص بالعميل';

  @override
  String get posPassExpired =>
      'انتهت صلاحية هذا الرمز. اطلب من العميل عرضه مرة أخرى.';

  @override
  String posCustomerAdded(String name) {
    return 'تمت إضافة $name إلى عملية البيع';
  }

  @override
  String posWalletAvailable(String amount) {
    return 'المحفظة: حتى $amount';
  }

  @override
  String get posWallet => 'المحفظة';

  @override
  String posFromWallet(String amount) {
    return '$amount من محفظة Taste Track الخاصة بالعميل';
  }

  @override
  String get posRefundToWallet => 'إلى المحفظة';

  @override
  String get insOnline => 'المبيعات عبر الإنترنت';

  @override
  String get insInStore => 'مبيعات المتجر';

  @override
  String get posOffline => 'غير متصل';

  @override
  String get posOfflineBanner =>
      'لا يوجد اتصال. تُحفظ مبيعات النقد وجهاز البطاقات هنا وتُزامن عند عودة الإنترنت.';

  @override
  String posOfflineWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عملية بيع بانتظار المزامنة',
      many: '$count عملية بيع بانتظار المزامنة',
      few: '$count عمليات بيع بانتظار المزامنة',
      two: 'عمليتا بيع بانتظار المزامنة',
      one: 'عملية بيع واحدة بانتظار المزامنة',
    );
    return '$_temp0';
  }

  @override
  String get posOfflineSyncNow => 'زامن الآن';

  @override
  String get posOfflinePinUnknown =>
      'لم يفتح هذا الكاشير هذا الصندوق عبر الإنترنت خلال آخر يوم. اتصل بالإنترنت لتسجيل الدخول.';

  @override
  String get posOfflineWrongPin => 'رمز PIN خاطئ.';

  @override
  String get posOfflineTooManyTries =>
      'عدد كبير من رموز PIN الخاطئة. حاول مرة أخرى بعد دقائق.';

  @override
  String get posOfflineNotInPriceList =>
      'أُضيف هذا الصنف بعد آخر اتصال للصندوق بالإنترنت. اتصل بالإنترنت لبيعه.';

  @override
  String get posOfflinePackExpired =>
      'أسعار الصندوق مضى عليها أكثر من يوم. اتصل بالإنترنت لمتابعة البيع.';

  @override
  String get posOfflineNoWallet =>
      'الدفع بالمحفظة يحتاج إلى الإنترنت. استخدم النقد أو جهاز البطاقات.';

  @override
  String get posOfflineNeedsManager =>
      'موافقة المدير تحتاج إلى الإنترنت. أزل الخصم أو تغيير السعر، أو أعد الاتصال.';

  @override
  String get posOfflineNoShift => 'اتصل بالإنترنت لفتح الوردية أو إغلاقها.';

  @override
  String posOfflineCloseBlocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يجب مزامنة $count عملية بيع دون اتصال قبل إغلاق الوردية.',
      many: 'يجب مزامنة $count عملية بيع دون اتصال قبل إغلاق الوردية.',
      few: 'يجب مزامنة $count عمليات بيع دون اتصال قبل إغلاق الوردية.',
      two: 'يجب مزامنة عمليتي بيع دون اتصال قبل إغلاق الوردية.',
      one: 'يجب مزامنة عملية بيع واحدة دون اتصال قبل إغلاق الوردية.',
    );
    return '$_temp0';
  }

  @override
  String get posOfflineReceipt => 'بيع دون اتصال';

  @override
  String get posOfflineQueued =>
      'تم الحفظ على هذا الصندوق. ستُزامن عند عودة الإنترنت.';

  @override
  String get posOfflineNotSynced => 'تعذّرت المزامنة';

  @override
  String get posOfflineCheck => 'تحقّق';

  @override
  String get posOfflineAfterSync =>
      'تتوفر المرتجعات ورابط الإيصال بعد مزامنة هذه العملية.';

  @override
  String posWeighTitle(String name) {
    return 'زِن $name';
  }

  @override
  String get posWeightKg => 'الوزن (كغ)';

  @override
  String posPerKg(String price) {
    return '$price/كغ';
  }

  @override
  String posWeightLine(String weight, String price) {
    return '$weight كغ × $price/كغ';
  }

  @override
  String get posWeigh => 'زِن';

  @override
  String get posScaleLabels => 'ملصقات الميزان';

  @override
  String get posScaleLabelsBody =>
      'تبدأ الباركودات التي يطبعها ميزانك بالرقم 2، ثم رمز الميزان للصنف (5 أرقام)، ثم 5 أرقام للوزن أو السعر.';

  @override
  String get posScaleOff => 'بدون ملصقات ميزان';

  @override
  String get posScaleWeight => 'الملصق يحمل الوزن (بالغرام)';

  @override
  String get posScalePrice => 'الملصق يحمل السعر';

  @override
  String get posSoldByWeight => 'يُباع بالوزن';

  @override
  String get posSoldByWeightBody =>
      'السعر لكل كيلوغرام. يُوزن عند الصندوق لديك، ولا يمكن للعملاء طلبه عبر التطبيق.';

  @override
  String get posScaleCode => 'رمز الميزان';

  @override
  String get posScaleCodeHint => '5 أرقام، كما في ملصقات ميزانك';

  @override
  String get prodBarcode => 'الباركود';

  @override
  String get prodScaleCodeError => 'استخدم 5 أرقام.';

  @override
  String get posTables => 'الطاولات';

  @override
  String get posNewTable => 'طاولة جديدة';

  @override
  String get posTableNumber => 'الطاولة';

  @override
  String get posTableHint => 'رقم الطاولة أو اسمها';

  @override
  String get posGuests => 'الضيوف';

  @override
  String posTableLabel(String table) {
    return 'الطاولة $table';
  }

  @override
  String posTableGuests(String table, int count) {
    return 'الطاولة $table · $count ضيوف';
  }

  @override
  String get posNoTables =>
      'لا توجد طاولات مفتوحة. افتح واحدة عندما يجلس الضيوف.';

  @override
  String posTabItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صنف',
      many: '$count صنفًا',
      few: '$count أصناف',
      two: 'صنفان',
      one: 'صنف واحد',
    );
    return '$_temp0';
  }

  @override
  String get posSendToKitchen => 'إرسال إلى المطبخ';

  @override
  String get posSentToKitchen => 'أُرسل إلى المطبخ';

  @override
  String get posNothingNew => 'لا جديد للمطبخ.';

  @override
  String get posSaveTab => 'حفظ الطاولة';

  @override
  String get posTabSaved => 'تم حفظ الطاولة';

  @override
  String get posCloseTab => 'إغلاق الطاولة';

  @override
  String get posCloseTabBody => 'يُمسح طلب الطاولة دون تسجيل عملية بيع.';

  @override
  String get posTabsNeedInternet => 'الطاولات تحتاج إلى الإنترنت.';

  @override
  String get posKitchenPrinters => 'طابعات المطبخ';

  @override
  String get posKitchenPrintersBody =>
      'تستلم كل طابعة أصناف فئاتها عند إرسال الطلب إلى المطبخ. لا تختر شيئًا لترسل إليها كل شيء.';

  @override
  String get posAddKitchenPrinter => 'إضافة طابعة مطبخ';

  @override
  String get posKitchenName => 'الاسم، مثل الشواء أو البار';

  @override
  String get posAllCategories => 'كل الفئات';

  @override
  String get posKitchenTicket => 'المطبخ';

  @override
  String get posKitchenAdded => 'إضافة';

  @override
  String posKitchenUnreachable(String name) {
    return 'تعذّرت الطباعة على $name.';
  }

  @override
  String get loadErrorOfflineTitle => 'أنت غير متصل';

  @override
  String get loadErrorOfflineBody => 'تحقق من اتصالك بالإنترنت وحاول مرة أخرى.';

  @override
  String get loadErrorFailedTitle => 'حدث خطأ ما';

  @override
  String get loadErrorFailedBody => 'تعذّر تحميل هذا. حاول مرة أخرى بعد قليل.';

  @override
  String get loadErrorInlineTitle => 'تعذّر التحميل';

  @override
  String get loadErrorInlineOfflineBody => 'تحقق من اتصالك.';

  @override
  String get loadErrorInlineFailedBody => 'حاول مرة أخرى.';

  @override
  String get loadErrorMore => 'تعذّر تحميل المزيد';

  @override
  String get loadErrorRetry => 'إعادة المحاولة';

  @override
  String get loadErrorTryAgain => 'حاول مرة أخرى';
}
