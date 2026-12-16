// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Taste Track Seller';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonSaving => 'Saving…';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonRetry => 'Try again';

  @override
  String get commonDone => 'Done';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonClose => 'Close';

  @override
  String get commonBack => 'Back';

  @override
  String get commonNext => 'Next';

  @override
  String get commonSeeAll => 'See all';

  @override
  String get commonSaved => 'Saved';

  @override
  String get commonError => 'Something went wrong';

  @override
  String get commonLoading => 'Loading…';

  @override
  String get commonOptional => 'Optional';

  @override
  String get commonToday => 'Today';

  @override
  String get commonYesterday => 'Yesterday';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageSubtitle =>
      'Choose the language for the app. Your store\'s product names stay as you wrote them.';

  @override
  String get languageApplied => 'Language updated';

  @override
  String get prodTitle => 'Products';

  @override
  String get prodSnapToList => 'Snap to List';

  @override
  String get prodAddProduct => 'Add product';

  @override
  String get prodEditProduct => 'Edit product';

  @override
  String get prodCoverImage => 'Cover image';

  @override
  String get prodOtherImageSubTitle => 'Add up to 5 images.';

  @override
  String get prodFilterAll => 'All';

  @override
  String get prodFilterActive => 'Active';

  @override
  String get prodFilterOut => 'Out';

  @override
  String get prodFilterPaused => 'Paused';

  @override
  String get prodEmptyActiveTitle => 'No active products';

  @override
  String get prodEmptyActiveBody => 'Publish a listing to start selling.';

  @override
  String get prodEmptyOutTitle => 'Nothing out of stock';

  @override
  String get prodEmptyOutBody => 'Products that run out will appear here.';

  @override
  String get prodEmptyPausedTitle => 'No paused products';

  @override
  String get prodEmptyPausedBody => 'Paused listings will show up in this tab.';

  @override
  String get prodEmptyAllTitle => 'No products yet';

  @override
  String get prodEmptyAllBody =>
      'Add a product manually or use Snap to List to create one from a photo.';

  @override
  String get prodLoadFailedTitle => 'Couldn\'t load products';

  @override
  String get prodOutOfStock => 'Out of stock';

  @override
  String prodStockLeft(int count) {
    return '$count left';
  }

  @override
  String prodInStock(int count) {
    return '$count in stock';
  }

  @override
  String get prodAiBadge => 'AI';

  @override
  String get prodStatusActive => 'Active';

  @override
  String get prodStatusPaused => 'Paused';

  @override
  String get prodStatusOutOfStock => 'Out of stock';

  @override
  String get prodStatusDraft => 'Draft';

  @override
  String get prodAddPhoto => 'Add product photo';

  @override
  String get prodChangePhoto => 'Change';

  @override
  String get prodSectionBasics => 'Basics';

  @override
  String get prodFieldTitle => 'Title';

  @override
  String get prodFieldTitleHint => 'Product name';

  @override
  String get prodFieldDescription => 'Description';

  @override
  String get prodFieldDescriptionHint => 'What shoppers should know';

  @override
  String get prodSectionPricing => 'Pricing';

  @override
  String get prodFieldSalePrice => 'Sale price';

  @override
  String get prodFieldOriginalPrice => 'Original price';

  @override
  String get prodPricingHelp =>
      'Set an original price higher than the sale price to show a discount.';

  @override
  String get prodSectionInventory => 'Inventory';

  @override
  String get prodFieldStock => 'Stock';

  @override
  String get prodFieldSku => 'SKU';

  @override
  String get prodFieldTags => 'Tags';

  @override
  String get prodFieldTagsHint => 'Comma separated, e.g. organic, bestseller';

  @override
  String get prodSectionListing => 'Listing';

  @override
  String get prodFieldStatus => 'Status';

  @override
  String get prodFieldCategory => 'Category';

  @override
  String get prodSelectCategoryHint => 'Select a category';

  @override
  String get prodSelectCategoryTitle => 'Select category';

  @override
  String get prodNoCategories => 'No categories available';

  @override
  String get prodSectionOptions => 'Variations & add-ons';

  @override
  String get prodOptionsHelp =>
      'Use variations for one choice (Size, Color). Use add-ons for extras shoppers can pick together.';

  @override
  String get prodAddVariation => 'Add variation';

  @override
  String get prodAddAddons => 'Add add-ons';

  @override
  String get prodGroupVariation => 'Variation';

  @override
  String get prodGroupAddons => 'Add-ons';

  @override
  String get prodGroupNameHintAddons => 'Group name, e.g. Toppings';

  @override
  String get prodGroupNameHintVariation => 'Group name, e.g. Size';

  @override
  String get prodDefaultVariationName => 'Size';

  @override
  String get prodSingleChoice => 'Single choice';

  @override
  String get prodMultiChoice => 'Multi choice';

  @override
  String get prodRequiredForCheckout => 'Required for checkout';

  @override
  String get prodOptionNameHint => 'Option name';

  @override
  String get prodOptionValueHint => 'Value, e.g. Large';

  @override
  String get prodOptionPriceHint => 'Price +/-';

  @override
  String get prodAddOption => 'Add option';

  @override
  String get prodSaveProduct => 'Save product';

  @override
  String get prodErrorOriginalPriceInvalid =>
      'Enter a valid original price, or leave it blank.';

  @override
  String get prodErrorOriginalPriceLow =>
      'Original price should be higher than the sale price.';

  @override
  String get prodErrorSelectCategory => 'Select a category.';

  @override
  String get prodSnackCreated => 'Product added';

  @override
  String get prodSnackUpdated => 'Product updated';

  @override
  String get snapTitle => 'Snap to List';

  @override
  String get snapAiBadge => 'AI';

  @override
  String get snapDiscard => 'Discard';

  @override
  String get snapPublish => 'Publish listing';

  @override
  String get snapCamera => 'Camera';

  @override
  String get snapGallery => 'Gallery';

  @override
  String get snapAnalyzing => 'Analyzing your photo…';

  @override
  String get snapAiUnavailable =>
      'Snap to List isn\'t available yet. Add your product details yourself.';

  @override
  String get snapAnalyzingSub => 'Writing title, description & price';

  @override
  String get snapDraftReady =>
      'Draft generated — review & edit before publishing.';

  @override
  String get snapFieldTitle => 'Title';

  @override
  String get snapFieldCategory => 'Category';

  @override
  String get snapFieldSuggestedPrice => 'Suggested price';

  @override
  String get snapFieldDescription => 'Description';

  @override
  String snapBenchmark(String price, int percent) {
    return 'Suggested $price · $percent% confidence';
  }

  @override
  String get snapErrorSelectCategory => 'Select a category.';

  @override
  String get snapPublished => 'Listing published';

  @override
  String get earnTitle => 'Earnings';

  @override
  String get earnAvailableBalance => 'Available balance';

  @override
  String get earnMinimumPayout => 'Minimum payout';

  @override
  String get earnWithdraw => 'Withdraw';

  @override
  String get earnPayoutHistory => 'Payout history';

  @override
  String get earnNoPayouts => 'No payouts yet';

  @override
  String get earnRequestPayout => 'Request payout';

  @override
  String get earnSubmitting => 'Submitting…';

  @override
  String get earnConfirmWithdraw => 'Confirm withdraw';

  @override
  String get earnPayoutRequestedTitle => 'Payout requested';

  @override
  String get earnPayoutRequestedBody => 'We will process it shortly';

  @override
  String get earnInvalidAmount => 'Enter a valid amount.';

  @override
  String get earnPayoutFallback => 'Payout';

  @override
  String get earnStatusPending => 'Awaiting review';

  @override
  String get earnStatusApproved => 'Approved';

  @override
  String get earnStatusPaid => 'Paid';

  @override
  String get earnStatusRejected => 'Rejected';

  @override
  String get earnStatusCancelled => 'Cancelled';

  @override
  String get revTitle => 'Reviews';

  @override
  String revCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$_temp0';
  }

  @override
  String get revFilterAll => 'All';

  @override
  String get revFilterFiveStar => '5 ★';

  @override
  String get revFilterWithPhotos => 'With photos';

  @override
  String get revEmptyTitle => 'No reviews yet';

  @override
  String get revEmptyBody =>
      'Customer reviews will show up here once shoppers leave feedback.';

  @override
  String get revYouReplied => 'You replied';

  @override
  String get revReply => 'Reply';

  @override
  String get revReplyTitle => 'Reply to review';

  @override
  String get revReplyHint => 'Write a thoughtful reply…';

  @override
  String get revSendReply => 'Send reply';

  @override
  String get revReplySentTitle => 'Reply sent';

  @override
  String get revReplySentBody => 'Your reply is live';

  @override
  String get revReplyEmpty => 'Write a reply first.';

  @override
  String get revCustomerFallback => 'Customer';

  @override
  String get revProductFallback => 'Product';

  @override
  String get revAgoNow => 'Just now';

  @override
  String get profStoreFallback => 'Store';

  @override
  String get profSellerFallback => 'Seller';

  @override
  String get profStatusActive => 'Active seller';

  @override
  String get profStatusPending => 'Pending review';

  @override
  String get profStatusDraft => 'Setup incomplete';

  @override
  String get profStatusSuspended => 'Suspended';

  @override
  String get profRating => 'Rating';

  @override
  String get profOrders => 'Orders';

  @override
  String get profResponse => 'Response';

  @override
  String profResponseHours(int hours) {
    return '~${hours}h';
  }

  @override
  String profResponseMinutes(int minutes) {
    return '~${minutes}m';
  }

  @override
  String get profSectionStore => 'Store';

  @override
  String get profSectionAccount => 'Account';

  @override
  String get profStoreDetails => 'Store details';

  @override
  String get profReviews => 'Reviews';

  @override
  String get profAddProduct => 'Add product';

  @override
  String get profPayoutSettings => 'Payout settings';

  @override
  String get profDocuments => 'Documents';

  @override
  String get profSignOut => 'Sign out';

  @override
  String get profStoreName => 'Store name';

  @override
  String get profBusinessType => 'Business type';

  @override
  String get profDescription => 'Description';

  @override
  String get profStoreNameRequired => 'Store name is required.';

  @override
  String get profStoreUpdated => 'Store details updated';

  @override
  String profCurrentAccount(String account) {
    return 'Current account $account';
  }

  @override
  String get profAccountHolder => 'Account holder';

  @override
  String get profBankName => 'Bank name';

  @override
  String get profBankRequired =>
      'Enter account holder, bank name, and account number.';

  @override
  String get profSaveBank => 'Save bank account';

  @override
  String get profPayoutUpdated => 'Payout account updated';

  @override
  String get navHome => 'Home';

  @override
  String get navProducts => 'Products';

  @override
  String get navOrders => 'Orders';

  @override
  String get navEarnings => 'Earnings';

  @override
  String get navProfile => 'Profile';

  @override
  String get ordTitle => 'Orders';

  @override
  String get ordStatusNew => 'New';

  @override
  String get ordStatusPreparing => 'Preparing';

  @override
  String get ordStatusReady => 'Ready';

  @override
  String get ordStatusDone => 'Done';

  @override
  String get ordEmpty => 'No orders here';

  @override
  String get ordLoadFailed => 'Couldn\'t load orders';

  @override
  String get ordActionFailed => 'Couldn\'t update the order. Please try again.';

  @override
  String get ordReject => 'Reject';

  @override
  String get ordAccept => 'Accept order';

  @override
  String get ordMarkReady => 'Mark ready for pickup';

  @override
  String ordFirstItemAndMore(String title, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$title + $count more',
      one: '$title + 1 more',
    );
    return '$_temp0';
  }

  @override
  String ordItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get ordNoItems => 'No items';

  @override
  String ordNumber(String number) {
    return 'Order #$number';
  }

  @override
  String ordPlacedAgo(String ago) {
    return 'Placed $ago';
  }

  @override
  String ordItemsHeader(int count) {
    return 'Items · $count';
  }

  @override
  String ordQtyTimesPrice(int qty, String price) {
    return 'Qty $qty × $price';
  }

  @override
  String get ordSummary => 'Summary';

  @override
  String get ordSubtotal => 'Subtotal';

  @override
  String get ordDelivery => 'Delivery';

  @override
  String get ordFree => 'Free';

  @override
  String get ordDiscount => 'Discount';

  @override
  String get ordTotal => 'Total';

  @override
  String get ordFulfilment => 'Fulfilment';

  @override
  String get ordRiderAfterAccept => 'Rider assigned after you accept';

  @override
  String get ordRiderPending => 'Waiting for a rider to be assigned';

  @override
  String ordRiderAssigned(String name) {
    return 'Rider: $name';
  }

  @override
  String get ordPaymentCash => 'Cash on delivery';

  @override
  String get ordPaymentCard => 'Card';

  @override
  String get ordPaymentWallet => 'Wallet';

  @override
  String get ordPaymentPrepaid => 'Prepaid';

  @override
  String get ordCustomerFallback => 'Customer';

  @override
  String get ordTimeJustNow => 'Just now';

  @override
  String ordTimeMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}m ago',
    );
    return '$_temp0';
  }

  @override
  String ordTimeHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}h ago',
    );
    return '$_temp0';
  }

  @override
  String ordTimeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}d ago',
    );
    return '$_temp0';
  }

  @override
  String get dashGreetingMorning => 'Good morning';

  @override
  String get dashGreetingAfternoon => 'Good afternoon';

  @override
  String get dashGreetingEvening => 'Good evening';

  @override
  String get dashStoreFallback => 'Store';

  @override
  String get dashOrdersToday => 'Orders today';

  @override
  String get dashActiveListings => 'Active listings';

  @override
  String get dashPending => 'Pending';

  @override
  String get dashInsightsBadge => 'STORE INSIGHT';

  @override
  String get dashInsightPendingTitle => 'Orders waiting';

  @override
  String dashInsightPendingBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You have $count new orders to accept.',
      one: 'You have 1 new order to accept.',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightLowStockTitle => 'Low stock alert';

  @override
  String dashInsightLowStockBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count listings are at 5 units or fewer — restock soon.',
      one: '1 listing is at 5 units or fewer — restock soon.',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightGoodDayTitle => 'Solid day so far';

  @override
  String dashInsightGoodDayBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You\'ve received $count orders today. Keep listings fresh.',
      one: 'You\'ve received 1 order today. Keep listings fresh.',
    );
    return '$_temp0';
  }

  @override
  String get dashInsightReadyTitle => 'Ready for orders';

  @override
  String get dashInsightReadyBody =>
      'No pending orders. Check stock and Snap to List to grow your catalog.';

  @override
  String get dashReviewOrders => 'Review orders';

  @override
  String get dashRestock => 'Restock';

  @override
  String dashLowStockCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count products low on stock',
      one: '1 product low on stock',
    );
    return '$_temp0';
  }

  @override
  String dashLowStockItem(String name, int count) {
    return '$name · $count left';
  }

  @override
  String get dashRecentOrders => 'Recent orders';

  @override
  String get dashNoOrdersTitle => 'No orders yet';

  @override
  String get dashNoOrdersBody =>
      'When shoppers place an order, it will show up here.';

  @override
  String get dashAddProducts => 'Add products';

  @override
  String get dashLoadFailed => 'Couldn\'t load your dashboard';

  @override
  String get notifTitle => 'Notifications';

  @override
  String get notifMarkAllRead => 'Mark all read';

  @override
  String get notifEmptyTitle => 'No notifications yet';

  @override
  String get notifEmptyBody =>
      'New orders and important updates will show up here.';

  @override
  String get notifFallbackTitle => 'Notification';

  @override
  String get notifNewOrderTitle => 'New order received';

  @override
  String notifNewOrderBody(String number, String amount) {
    return 'Order #$number · $amount';
  }

  @override
  String get notifChannelName => 'Order Notifications';

  @override
  String get notifChannelDescription => 'Notifications for new seller orders';

  @override
  String get onbPhoneHeroBody =>
      'List with a photo, reach shoppers near you, and get paid fast.';

  @override
  String get onbOtpHeroTitle => 'Enter the code';

  @override
  String onbOtpHeroBody(String phone) {
    return 'We sent a 6-digit code to $phone.';
  }

  @override
  String get onbPhoneFormTitle => 'Enter your phone';

  @override
  String get onbPhoneFormSubtitle =>
      'We\'ll text you a 6-digit code to verify.';

  @override
  String get onbPleaseWait => 'Please wait…';

  @override
  String get onbOrContinueWith => 'or continue with';

  @override
  String get onbOtpFormTitle => 'Verification code';

  @override
  String get onbOtpFormSubtitle => 'Enter the 6-digit code we texted you.';

  @override
  String get onbVerifying => 'Verifying…';

  @override
  String get onbVerifyAndContinue => 'Verify & continue';

  @override
  String get onbLegalJoiner => ' & ';

  @override
  String get onbSellerTerms => 'Seller Terms';

  @override
  String get onbPrivacyPolicy => 'Privacy Policy';

  @override
  String get onbAgreeJoiner => ' and ';

  @override
  String get onbSearchCountry => 'Search country';

  @override
  String onbInvalidPhoneForCountry(String country) {
    return 'Enter a valid phone number for $country.';
  }

  @override
  String get onbEnterOtp => 'Enter the 6-digit code.';

  @override
  String get onbCreateTitle => 'Create your account';

  @override
  String get onbCreateSubtitle =>
      'A few details about you — you\'ll set up your store next.';

  @override
  String get onbFullName => 'Full name';

  @override
  String get onbEmail => 'Email';

  @override
  String get onbPhone => 'Phone';

  @override
  String get onbVerifiedPhone => 'Verified phone';

  @override
  String get onbVerified => 'Verified';

  @override
  String get onbCreateAccountContinue => 'Create account & continue';

  @override
  String get onbErrFullName => 'Enter your full name.';

  @override
  String get onbErrAgreeTerms =>
      'Please agree to Seller Terms & Privacy Policy.';

  @override
  String onbStepOf(int step, int total) {
    return 'STEP $step OF $total';
  }

  @override
  String get onbStepDetails => 'Details';

  @override
  String get onbStepDocuments => 'Documents';

  @override
  String get onbStepReview => 'Review';

  @override
  String get onbBizTitle => 'Tell us about your store';

  @override
  String get onbBizSubtitle =>
      'This is what shoppers will see on your storefront.';

  @override
  String get onbStoreName => 'Store name';

  @override
  String get onbCategory => 'Category';

  @override
  String get onbBusinessType => 'Business type';

  @override
  String get onbTypeIndividual => 'Individual';

  @override
  String get onbTypeRegistered => 'Registered business';

  @override
  String get onbPickupAddress => 'Pickup address';

  @override
  String get onbAddressHint => 'Street, city';

  @override
  String get onbShortBio => 'Short bio';

  @override
  String get onbBioHint => 'Describe your store';

  @override
  String get onbContinueToDocuments => 'Continue to documents';

  @override
  String get onbErrStoreName => 'Enter your store name.';

  @override
  String get onbErrCategory => 'Select a category.';

  @override
  String get onbErrAddressMissing => 'Search and select a pickup address.';

  @override
  String get onbErrAddressPick => 'Pick an address from the suggestions.';

  @override
  String get onbDocsTitle => 'Verify your identity';

  @override
  String get onbDocGovId => 'Government ID';

  @override
  String get onbDocGovIdDone => 'Identity document · uploaded';

  @override
  String get onbBadgeUploaded => 'Uploaded';

  @override
  String get onbUpload => 'Upload';

  @override
  String get onbDocSelfie => 'Selfie check';

  @override
  String get onbDocSelfieDone => 'Selfie · uploaded';

  @override
  String get onbDocSelfieHint => 'Take a selfie with your camera';

  @override
  String get onbStart => 'Start';

  @override
  String get onbDocRegistration => 'Business registration';

  @override
  String get onbDocRegistrationDone => 'Business license · uploaded';

  @override
  String get onbDocRegistrationHint => 'Photo of your license · required';

  @override
  String get onbDocBank => 'Bank account';

  @override
  String get onbDocBankHint => 'For payouts · required';

  @override
  String get onbAdd => 'Add';

  @override
  String get onbAccountHolder => 'Account holder';

  @override
  String get onbBankName => 'Bank name';

  @override
  String get onbSaveBank => 'Save bank account';

  @override
  String get onbDocsEncrypted =>
      'Your documents are encrypted and used only for verification — never shown on your storefront.';

  @override
  String get onbSubmitting => 'Submitting…';

  @override
  String get onbSubmitForReview => 'Submit for review';

  @override
  String get onbErrBankFields =>
      'Enter account holder, bank name, and account number.';

  @override
  String get onbErrDocsIncomplete =>
      'Upload ID, take a selfie, upload business registration, and add a bank account to continue.';

  @override
  String get onbReviewTitle => 'We\'re verifying your account';

  @override
  String get onbReviewBody =>
      'Your documents are with our team. We\'ll notify you the moment you\'re approved.';

  @override
  String get onbReviewEta => 'Usually within 1–2 business days';

  @override
  String get onbProgress => 'PROGRESS';

  @override
  String get onbStepDetailsSubmitted => 'Details submitted';

  @override
  String get onbStepDetailsSubmittedSub => 'Store profile complete';

  @override
  String get onbStepDocsReceived => 'Documents received';

  @override
  String get onbStepDocsReceivedSub => 'ID & bank details uploaded';

  @override
  String get onbStepUnderReview => 'Under review';

  @override
  String get onbStepUnderReviewSub => 'Our team is verifying your documents';

  @override
  String get onbStepActivated => 'Account activated';

  @override
  String get onbStepActivatedSub => 'Go live & start receiving orders';

  @override
  String get onbStepNow => 'Now';

  @override
  String get onbStepReady => 'Ready';

  @override
  String get onbStepReviewPassed => 'Review passed';

  @override
  String get onbStepReviewPassedSub => 'Your documents are verified';

  @override
  String get onbApprovedTitle => 'You\'re approved!';

  @override
  String get onbApprovedBody =>
      'Your store is ready to go live. Taking you there now.';

  @override
  String get onbChecking => 'Checking…';

  @override
  String get onbRefreshStatus => 'Refresh status';

  @override
  String get authInvalidPhone => 'Enter a valid phone number.';

  @override
  String get authInvalidCode => 'That code is incorrect. Try again.';

  @override
  String get authCodeExpired => 'This code expired. Request a new one.';

  @override
  String get authTooManyRequests => 'Too many attempts. Try again later.';

  @override
  String get authSignInCancelled => 'Sign-in was cancelled.';

  @override
  String get authAccountExistsDifferentCredential =>
      'This account already exists with a different sign-in method.';

  @override
  String get authVerificationUnavailable =>
      'Phone verification is unavailable right now. Please try again later.';

  @override
  String get authSignInUnavailable =>
      'Sign-in isn\'t available right now. Please try again later.';

  @override
  String get authFailed => 'Authentication failed.';

  @override
  String get authSessionInvalid =>
      'We couldn\'t verify your sign-in. Please try again.';

  @override
  String get authPhoneUsedByCustomer =>
      'This phone number is used for a customer account. Use a different number to register as a seller.';

  @override
  String get authPhoneUsedByDelivery =>
      'This phone number is used for a delivery account. Use a different number to register as a seller.';

  @override
  String get authPhoneDifferentAccountType =>
      'This phone number is already registered with a different account type.';

  @override
  String get authPhoneVerificationFailed => 'Phone verification failed.';

  @override
  String get authGoogleCancelled => 'Google sign-in was cancelled.';

  @override
  String get snapFieldStock => 'Stock';

  @override
  String get snapStockHint => 'How many do you have?';

  @override
  String get snapChooseCategory => 'Choose a category';

  @override
  String get snapErrorStock => 'Enter how many you have in stock.';

  @override
  String get snapNoCategories =>
      'Categories couldn\'t load. Check your connection and try again.';

  @override
  String get earnLoadFailedTitle => 'Couldn\'t load your earnings';

  @override
  String get earnNet30Days => 'Net · last 30 days';

  @override
  String get earnPendingPayouts => 'Payouts in progress';

  @override
  String get earnClearing => 'Clearing';

  @override
  String earnClearingHint(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return 'Earnings become available to withdraw $_temp0 after delivery.';
  }

  @override
  String earnPayoutSchedule(String cycle) {
    return 'Payout schedule: $cycle';
  }

  @override
  String get earnCycleManual => 'on request';

  @override
  String get earnCycleWeekly => 'weekly';

  @override
  String get earnCycleBiweekly => 'every 2 weeks';

  @override
  String get earnCycleMonthly => 'monthly';

  @override
  String earnBelowMinimumNotice(String minimum) {
    return 'You need at least $minimum available to withdraw.';
  }

  @override
  String get earnNothingToWithdraw => 'Nothing available to withdraw yet.';

  @override
  String earnWithdrawAvailable(String available) {
    return 'Available to withdraw: $available';
  }

  @override
  String earnWithdrawMinimum(String minimum) {
    return 'Minimum payout: $minimum';
  }

  @override
  String earnAmountBelowMinimum(String minimum) {
    return 'The minimum payout is $minimum.';
  }

  @override
  String earnAmountAboveAvailable(String available) {
    return 'You can withdraw up to $available.';
  }

  @override
  String earnRequestedOn(String date) {
    return 'Requested $date';
  }

  @override
  String earnPaidOn(String date) {
    return 'Paid $date';
  }

  @override
  String earnRejectionReason(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get earnLoadMoreFailed => 'Couldn\'t load more. Tap to try again.';

  @override
  String get ledgerTitle => 'Transactions';

  @override
  String get ledgerSubtitle => 'Every earning, reversal and payout';

  @override
  String get ledgerEmptyTitle => 'No transactions yet';

  @override
  String get ledgerEmptyBody =>
      'Earnings from delivered orders will appear here.';

  @override
  String get ledgerLoadFailed => 'Couldn\'t load your transactions';

  @override
  String get ledgerTypeSale => 'Order earning';

  @override
  String get ledgerTypeSaleReversal => 'Order reversed';

  @override
  String get ledgerTypeAdjustment => 'Adjustment';

  @override
  String get ledgerTypePayout => 'Payout';

  @override
  String get ledgerTypePayoutReversal => 'Payout returned';

  @override
  String ledgerOrderRef(String number) {
    return 'Order #$number';
  }

  @override
  String ledgerBalanceAfter(String amount) {
    return 'Balance $amount';
  }

  @override
  String get revLoadFailedTitle => 'Couldn\'t load reviews';

  @override
  String get revSending => 'Sending…';

  @override
  String get revNoRatingYet => 'No rating yet';

  @override
  String revAgoMinutesV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}m ago',
      one: '1m ago',
    );
    return '$_temp0';
  }

  @override
  String revAgoHoursV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}h ago',
      one: '1h ago',
    );
    return '$_temp0';
  }

  @override
  String revAgoDaysV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}d ago',
      one: '1d ago',
    );
    return '$_temp0';
  }

  @override
  String revAgoWeeksV2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}w ago',
      one: '1w ago',
    );
    return '$_temp0';
  }

  @override
  String get prodFilterDrafts => 'Drafts';

  @override
  String get prodEmptyDraftsTitle => 'No drafts';

  @override
  String get prodEmptyDraftsBody =>
      'Products you save as drafts will appear here.';

  @override
  String get prodDeleteTitle => 'Delete this product?';

  @override
  String prodDeleteBody(String title) {
    return '“$title” will be removed from your store. This can\'t be undone.';
  }

  @override
  String get prodDeleted => 'Product deleted';

  @override
  String get prodDeleteFailed => 'Couldn\'t delete the product. Try again.';

  @override
  String get prodDeleteProduct => 'Delete product';

  @override
  String get prodMoreActions => 'More actions';

  @override
  String get prodRemovePhoto => 'Remove';

  @override
  String get prodUploadingPhoto => 'Uploading photo…';

  @override
  String get prodPhotoPickFailed =>
      'Couldn\'t open your photos. Check photo access in Settings and try again.';

  @override
  String get prodPhotoUploadFailed => 'Photo upload failed. Try again.';

  @override
  String get prodWaitForUpload => 'Wait for the photo to finish uploading.';

  @override
  String get prodErrorTitleRequired => 'Enter a title.';

  @override
  String get prodErrorPriceInvalid => 'Enter a valid price.';

  @override
  String get prodErrorStockInvalid => 'Enter a whole number, 0 or more.';

  @override
  String get prodErrorAmountInvalid => 'Enter a valid amount.';

  @override
  String get prodErrorFixFields => 'Check the highlighted fields.';

  @override
  String get prodOptionAvailable => 'Available';

  @override
  String get prodOptionUnavailable => 'Unavailable';

  @override
  String get prodLoadMoreFailed => 'Couldn\'t load more products.';

  @override
  String get snapPickFailed =>
      'Couldn\'t open the camera or your photos. Check permissions in Settings.';

  @override
  String get snapPublishing => 'Publishing…';

  @override
  String get snapAnalyzeFailed =>
      'Couldn\'t analyze the photo. Try again or choose another one.';

  @override
  String get ordStatusCancelled => 'Cancelled';

  @override
  String get ordStatusRejected => 'Rejected';

  @override
  String get ordStatusAccepted => 'Accepted';

  @override
  String get ordStatusPickedUp => 'Picked up';

  @override
  String get ordStatusOnTheWay => 'On the way';

  @override
  String get ordStatusDelivered => 'Delivered';

  @override
  String get ordMarkPreparing => 'Start preparing';

  @override
  String get ordMarkReadyShort => 'Ready';

  @override
  String get ordRejectTitle => 'Reject this order?';

  @override
  String get ordRejectBody =>
      'The customer will be notified. Pick a reason so they know what happened.';

  @override
  String get ordRejectReasonOutOfStock => 'Items out of stock';

  @override
  String get ordRejectReasonTooBusy => 'Store is too busy right now';

  @override
  String get ordRejectReasonClosing => 'Store is closing soon';

  @override
  String get ordRejectReasonItemIssue => 'Problem with an item or price';

  @override
  String get ordRejectReasonOther => 'Other reason';

  @override
  String get ordRejectNoteHint => 'Add a note for the customer (optional)';

  @override
  String get ordRejectConfirm => 'Reject order';

  @override
  String get ordAcceptTitle => 'How long to prepare?';

  @override
  String get ordAcceptBody =>
      'The customer sees this as the time until the order is ready.';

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
  String get ordPrepStoreDefault => 'Your usual';

  @override
  String ordAcceptWithTime(String time) {
    return 'Accept · $time';
  }

  @override
  String get ordCallCustomer => 'Call customer';

  @override
  String get ordCallRider => 'Call rider';

  @override
  String get ordCallFailed => 'Couldn\'t start the call';

  @override
  String ordItemNote(String note) {
    return 'Note: $note';
  }

  @override
  String get ordDeliveryNotes => 'Delivery notes';

  @override
  String get ordYourEarning => 'Your earning';

  @override
  String get ordCommission => 'Platform commission';

  @override
  String ordReasonLabel(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get ordNotFoundTitle => 'Order not found';

  @override
  String get ordNotFoundBody =>
      'This order may have been removed or belongs to another store.';

  @override
  String get ordLoadOneFailed => 'Couldn\'t load this order';

  @override
  String get ordLoadMoreFailed => 'Couldn\'t load more orders';

  @override
  String ordBrandDelivery(String brand) {
    return '$brand delivery';
  }

  @override
  String get ordRiderStatusAssigned => 'Rider assigned';

  @override
  String get ordRiderStatusHeadingToPickup => 'Heading to your store';

  @override
  String get ordRiderStatusAtPickup => 'At your store';

  @override
  String get ordRiderStatusHeadingToDropoff => 'Heading to the customer';

  @override
  String get ordEmptyNew => 'No new orders right now';

  @override
  String get ordEmptyCancelled => 'No cancelled or rejected orders';

  @override
  String get dashEarningsToday => 'Earnings today';

  @override
  String get dashVerifiedStore => 'Verified store';

  @override
  String notifNewOrderBodyNumber(String number) {
    return 'Order #$number';
  }

  @override
  String get notifUpdatesChannelName => 'Store updates';

  @override
  String get notifUpdatesChannelDescription =>
      'Order changes, payouts, reviews and other store updates';

  @override
  String get notifOrderUpdateTitle => 'Order update';

  @override
  String get notifOrderCancelledTitle => 'Order cancelled';

  @override
  String get notifPayoutTitle => 'Payout update';

  @override
  String get notifReviewTitle => 'New review';

  @override
  String get common2ServerError =>
      'Our server is having trouble. Please try again in a moment.';

  @override
  String get common2Offline =>
      'Couldn\'t reach the server. Check your connection and try again.';

  @override
  String common2CannotOpen(String url) {
    return 'Couldn\'t open $url';
  }

  @override
  String get common2Change => 'Change';

  @override
  String get common2Remove => 'Remove';

  @override
  String get authSessionExpired =>
      'Your session has ended. Please sign in again.';

  @override
  String get authAccountBanned =>
      'This account has been suspended. Contact support for help.';

  @override
  String uiAppTitle(String app) {
    return '$app Seller';
  }

  @override
  String uiLanguageAppliedBody(String language) {
    return 'The app is now in $language.';
  }

  @override
  String get uiOfflineTitle => 'Can\'t connect right now';

  @override
  String onbPhoneHeroTitleBrand(String app) {
    return 'Start selling on $app';
  }

  @override
  String onbLegalContinuePrefixBrand(String app) {
    return 'By continuing you agree to $app\'s ';
  }

  @override
  String onbAgreePrefixBrand(String app) {
    return 'I agree to $app\'s ';
  }

  @override
  String onbLegalSuffixBrand(String app) {
    return '.';
  }

  @override
  String onbCreateKickerBrand(String app) {
    return 'Welcome to $app';
  }

  @override
  String onbDocsSubtitleBrand(String app) {
    return 'We verify every seller to keep $app safe. Usually reviewed within 1–2 business days.';
  }

  @override
  String get onbDocGovIdHintFull =>
      'National ID, passport or driver\'s license';

  @override
  String get onbOtpResend => 'Resend code';

  @override
  String onbOtpResendIn(int seconds) {
    return 'Resend code in ${seconds}s';
  }

  @override
  String get onbOtpResent => 'We sent you a new code.';

  @override
  String get onbRejectedTitle => 'Your application needs changes';

  @override
  String onbRejectedReason(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get onbRejectedBody =>
      'Fix the items marked below, then submit again.';

  @override
  String get onbDocRejected => 'Rejected';

  @override
  String onbDocRejectedReason(String reason) {
    return 'Rejected: $reason. Upload a new one.';
  }

  @override
  String get onbDocRejectedNoReason => 'Rejected. Upload a new one.';

  @override
  String get onbReupload => 'Re-upload';

  @override
  String get onbDocInReview => 'In review';

  @override
  String get onbDocApproved => 'Approved';

  @override
  String get onbUploading => 'Uploading…';

  @override
  String get onbDocsViewTitle => 'Your documents';

  @override
  String get onbDocsViewSubtitle =>
      'What you submitted for verification and where each item stands.';

  @override
  String get onbDocsLockedNote =>
      'Documents can\'t be changed after approval. Contact support if something needs updating.';

  @override
  String get onbDocsPendingNote =>
      'Your documents are being reviewed. If our team needs changes, you\'ll be able to update them here.';

  @override
  String get onbEditBusinessDetails => 'Edit business details';

  @override
  String get onbReviewAutoRefresh =>
      'This page updates by itself, and we\'ll notify you as soon as you\'re approved.';

  @override
  String get onbViewDocuments => 'View submitted documents';

  @override
  String get onbSuspendedTitle => 'Your store is suspended';

  @override
  String get onbSuspendedBody =>
      'While it\'s suspended you can\'t receive orders or manage your store. Contact support to find out why and how to reactivate it.';

  @override
  String get onbEmailSupport => 'Email support';

  @override
  String get onbCallSupport => 'Call support';

  @override
  String get onbNoSupportContact =>
      'Support contact details aren\'t available right now. Please try again later.';

  @override
  String get profBankCode => 'Bank code (SWIFT / routing)';

  @override
  String get profAccountNumberIban => 'Account number or IBAN';

  @override
  String get profAppearance => 'Appearance';

  @override
  String get profAppearanceSubtitle =>
      'Choose how the app looks. System default follows your device setting.';

  @override
  String get profAppearanceSystem => 'System default';

  @override
  String get profAppearanceLight => 'Light';

  @override
  String get profAppearanceDark => 'Dark';

  @override
  String get profLogo => 'Logo & cover photo';

  @override
  String get profUploadLogo => 'Upload logo';

  @override
  String get profAddCover => 'Add cover photo (optional)';

  @override
  String get profAcceptingOrders => 'Accepting orders';

  @override
  String get profAcceptingOrdersOn => 'Shoppers can order from your store.';

  @override
  String get profAcceptingOrdersOff =>
      'Paused — shoppers can\'t place new orders.';

  @override
  String get profPrepTime => 'Preparation time';

  @override
  String get profPrepTimeHint =>
      'How long you usually need before an order is ready for pickup.';

  @override
  String profMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get prodOptStock => 'Stock';

  @override
  String get prodOptStockHint => 'Leave empty to not track';

  @override
  String get prodOptStockInvalid =>
      'Enter a whole number from 0 to 100000, or leave empty';

  @override
  String get prodOptOutOfStock => 'Out of stock';

  @override
  String prodOptStockLeft(int count) {
    return '$count left';
  }

  @override
  String get hoursTitle => 'Opening hours';

  @override
  String get hoursSetSwitch => 'Set opening hours';

  @override
  String get hoursSetSwitchOn => 'Shoppers can order only while you\'re open.';

  @override
  String get hoursSetSwitchOff => 'Not set — your store counts as always open.';

  @override
  String get hoursOpen => 'Open';

  @override
  String get hoursClosed => 'Closed';

  @override
  String get hoursClosedAllDay => 'Closed all day';

  @override
  String get hoursOpen24 => 'Open 24 hours';

  @override
  String get hoursAddRange => 'Add hours';

  @override
  String get hoursRemoveRange => 'Remove these hours';

  @override
  String get hoursCopyToAll => 'Copy to all days';

  @override
  String hoursCopiedToAll(String day) {
    return '$day\'s hours now apply to every day.';
  }

  @override
  String get hoursOpens => 'Opens';

  @override
  String get hoursCloses => 'Closes';

  @override
  String hoursRangeNextDay(String range) {
    return '$range (next day)';
  }

  @override
  String get hoursNextDayShort => 'Next day';

  @override
  String hoursMaxRanges(int count) {
    return 'Up to $count time ranges a day.';
  }

  @override
  String get hoursErrOverlap =>
      'These hours overlap another range on this day.';

  @override
  String hoursErrTooMany(int count) {
    return 'A day can have at most $count time ranges.';
  }

  @override
  String get hoursFixErrors => 'Fix the highlighted hours before saving.';

  @override
  String get hoursSaved => 'Opening hours updated.';

  @override
  String get hoursDiscardTitle => 'Discard changes?';

  @override
  String get hoursDiscardBody =>
      'Your changes to opening hours haven\'t been saved.';

  @override
  String get hoursDiscard => 'Discard';

  @override
  String get hoursKeepEditing => 'Keep editing';

  @override
  String hoursTimezone(String zone) {
    return 'Times are in $zone time.';
  }

  @override
  String get hoursPauseHint =>
      'Pause stops new orders even during opening hours.';

  @override
  String get hoursSummaryNotSet => 'Not set · always open';

  @override
  String hoursSummaryToday(String hours) {
    return 'Today $hours';
  }

  @override
  String get hoursSummaryClosedToday => 'Closed today';

  @override
  String hoursSummaryClosedDays(String days) {
    return 'Closed $days';
  }

  @override
  String get hoursSummaryAlwaysOpen => 'Open 24 hours, every day';

  @override
  String get hoursStatusPaused => 'Paused';

  @override
  String get hoursStatusPausedBody => 'not taking new orders';

  @override
  String hoursUntil(String time) {
    return 'until $time';
  }

  @override
  String hoursOpensAt(String time) {
    return 'opens $time';
  }

  @override
  String get hoursNoSetHours => 'no set hours';

  @override
  String get hoursManage => 'Manage';

  @override
  String get ledgerTypeRefundClawback => 'Refund to customer';

  @override
  String ledgerRefundOf(String amount) {
    return 'Your share of a $amount refund';
  }

  @override
  String get ledgerSubtitleWithRefunds =>
      'Every earning, refund, reversal and payout';

  @override
  String get ordMoneyCustomerPaid => 'Customer paid';

  @override
  String get ordMoneyYourPayout => 'Your payout';

  @override
  String get ordMoneyPayment => 'Payment';

  @override
  String get ordMoneyRefundedFull => 'Refunded to customer';

  @override
  String get ordMoneyRefundedPartly => 'Partly refunded to customer';

  @override
  String get ordMoneyStatusPaid => 'Paid';

  @override
  String get ordMoneyStatusRefunded => 'Refunded';

  @override
  String get ordMoneyStatusFailed => 'Payment failed';

  @override
  String get ordMoneyStatusCollect => 'Collect on delivery';

  @override
  String get ordMoneyStatusPending => 'Awaiting payment';

  @override
  String get ordMoneyFundedByYou => 'Funded by you';

  @override
  String get ordMoneyFundedByPlatform => 'Funded by the platform';

  @override
  String get ordMoneyCofunded => 'Co-funded';

  @override
  String get ordMoneyNotEarned => 'Not earned';

  @override
  String get ordMoneyNotEarnedRejected =>
      'You rejected this order, so nothing is credited to you.';

  @override
  String get ordMoneyNotEarnedCancelled =>
      'This order was cancelled, so nothing is credited to you.';

  @override
  String get ordMoneyItems => 'Items';

  @override
  String get ordMoneyShopDiscount => 'Discount funded by you';

  @override
  String ordMoneyCommissionRate(String rate) {
    return 'Commission ($rate%)';
  }

  @override
  String get ordMoneyRefundShare => 'Refund taken from your earnings';

  @override
  String get ordMoneyAfterRefunds => 'Payout after refunds';

  @override
  String ordMoneyPlatformNote(String amount) {
    return 'The platform paid $amount of the discount, and the delivery fee goes to delivery — neither comes out of your payout.';
  }

  @override
  String get ordMoneyDeliveryNote =>
      'The delivery fee goes to delivery and is not part of your payout.';

  @override
  String get ordTlTitle => 'Timeline';

  @override
  String get ordTlPlaced => 'Order placed';

  @override
  String get ordTlAccepted => 'Accepted';

  @override
  String get ordTlReady => 'Ready for pickup';

  @override
  String get ordTlPickedUp => 'Picked up by rider';

  @override
  String get ordTlDelivered => 'Delivered';

  @override
  String get ordTlCancelled => 'Cancelled';

  @override
  String get ordTlRejected => 'Rejected';

  @override
  String ordTlPrepTook(int minutes) {
    return 'Prepared in $minutes min';
  }

  @override
  String get ordPrepCustom => 'Other';

  @override
  String get ordPrepCustomHint => 'Minutes';

  @override
  String get ordPrepCustomSuffix => 'min';

  @override
  String ordPrepCustomInvalid(int max) {
    return 'Enter 1 to $max minutes';
  }

  @override
  String get alarmChannelName => 'New order alarm';

  @override
  String get alarmChannelDescription => 'Loud, repeating alert for new orders';

  @override
  String get alarmNewOrderTitle => 'New order!';

  @override
  String alarmNewOrdersTitle(int count) {
    return '$count new orders!';
  }

  @override
  String get alarmBody =>
      'A customer is waiting. Accept or reject it to stop the alarm.';

  @override
  String get alarmOpenOrder => 'Open order';

  @override
  String get alarmSilence => 'Silence';

  @override
  String get alarmSettingsTitle => 'Order alarm';

  @override
  String get alarmSettingsIntro =>
      'How the app alerts you to new orders while it is open.';

  @override
  String get alarmSettingsEnabled => 'Ring for new orders';

  @override
  String get alarmSettingsEnabledBody =>
      'Plays a loud, repeating sound with a full-screen alert until you accept, reject or open the order.';

  @override
  String get alarmSettingsSound => 'Sound';

  @override
  String get alarmSoundBell => 'Loud bell';

  @override
  String get alarmSoundChime => 'Chime';

  @override
  String get alarmSettingsVolume => 'Volume';

  @override
  String get alarmSettingsTest => 'Test';

  @override
  String get alarmSettingsVibrate => 'Vibrate';

  @override
  String get alarmSettingsKeepAwake => 'Keep screen on while open';

  @override
  String get alarmSettingsKeepAwakeBody =>
      'The screen stays on while your store is taking orders and the app is open.';

  @override
  String get alarmSettingsBackgroundNote =>
      'When the app is closed, new orders arrive as notifications. Keep notifications allowed for this app so you never miss one.';

  @override
  String get busyButton => 'Busy?';

  @override
  String busyBadge(int minutes) {
    return '+$minutes min';
  }

  @override
  String get busyTitle => 'Too busy right now?';

  @override
  String get busyBody =>
      'Take a short break from new orders or give yourself more prep time. Both end by themselves.';

  @override
  String get busySwitchOff =>
      'Your store is paused in store settings. Turn orders back on there.';

  @override
  String busyPausedUntil(String time) {
    return 'Paused · back at $time';
  }

  @override
  String get busyResumeNow => 'Resume now';

  @override
  String get busyPauseHeader => 'Pause new orders for';

  @override
  String busyPauseMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get busyPauseTomorrow => 'Until tomorrow\'s opening';

  @override
  String get busyPrepTitle => 'Busy mode';

  @override
  String get busyPrepBody =>
      'Add 15 minutes to your prep time for the next hour.';

  @override
  String busyPrepActive(int minutes, String time) {
    return '+$minutes min prep time until $time';
  }

  @override
  String get busyPrepStart => '+15 min';

  @override
  String get busyPrepEnd => 'End';

  @override
  String get insTitle => 'Insights';

  @override
  String get insEntryBody => 'Sales, best sellers and busy times';

  @override
  String get insRangeToday => 'Today';

  @override
  String get insRange7d => '7 days';

  @override
  String get insRange30d => '30 days';

  @override
  String get insRangeCustom => 'Custom';

  @override
  String get insRangeTooLong => 'Choose a range of at most 92 days';

  @override
  String get insSales => 'Sales';

  @override
  String get insOrders => 'Orders';

  @override
  String get insAvgOrder => 'Average order';

  @override
  String get insEarnings => 'Your earnings';

  @override
  String get insSalesByDay => 'Sales by day';

  @override
  String get insOrdersByHour => 'Orders by hour';

  @override
  String insBestDay(String day, String amount) {
    return 'Best day: $day · $amount';
  }

  @override
  String insOrdersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orders',
      one: '1 order',
    );
    return '$_temp0';
  }

  @override
  String get insOperations => 'Operations';

  @override
  String get insAcceptance => 'Acceptance rate';

  @override
  String get insPrepTime => 'Average prep time';

  @override
  String insMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get insCancellation => 'Cancelled or rejected';

  @override
  String get insOrdersPlaced => 'Orders received';

  @override
  String get insBusyTimes => 'Busy times';

  @override
  String get insTopItems => 'Best sellers';

  @override
  String insSoldQty(int qty) {
    return '$qty sold';
  }

  @override
  String get insRatings => 'Ratings';

  @override
  String insReviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$_temp0';
  }

  @override
  String get insNoSales => 'No sales in this period.';

  @override
  String get insNoReviews => 'No reviews in this period.';

  @override
  String get insEmptyTitle => 'Nothing to show yet';

  @override
  String get insEmptyBody =>
      'Figures appear here once orders come in for this period.';

  @override
  String get insLoadFailed => 'Couldn\'t load insights';

  @override
  String get accountDeleteTitle => 'Delete account';

  @override
  String accountDeleteIntro(int days) {
    return 'Your account is deleted $days days after you confirm. Until then you can sign in and cancel.';
  }

  @override
  String get accountDeleteIntroNow =>
      'Your account is deleted shortly after you confirm.';

  @override
  String get accountDeleteWhatGoes => 'What we delete';

  @override
  String get accountDeleteWhatStays => 'What we keep';

  @override
  String get accountDeleteBlockedTitle => 'Finish these first';

  @override
  String accountDeleteWalletWarning(String amount) {
    return 'Your wallet still has $amount. Deleting your account gives it up, and it can\'t be refunded afterwards.';
  }

  @override
  String get accountDeleteWalletConsent =>
      'I understand I lose my wallet balance';

  @override
  String get accountDeleteReasonLabel => 'Why are you leaving? (optional)';

  @override
  String accountDeleteTypeToConfirm(String word) {
    return 'Type $word to confirm';
  }

  @override
  String get accountDeleteConfirmWord => 'DELETE';

  @override
  String get accountDeleteButton => 'Delete my account';

  @override
  String get accountDeleteCodeTitle => 'Confirm it\'s you';

  @override
  String accountDeleteCodeBody(String phone) {
    return 'Enter the 6-digit code we sent to $phone.';
  }

  @override
  String get accountDeleteCodeButton => 'Confirm and delete';

  @override
  String get accountDeletePendingTitle => 'Deletion scheduled';

  @override
  String accountDeletePendingBody(String date) {
    return 'Your account will be deleted on $date. You can still change your mind until then.';
  }

  @override
  String get accountDeleteCancelButton => 'Cancel deletion';

  @override
  String get accountDeleteCancelled =>
      'Deletion cancelled. Your account stays active.';

  @override
  String accountDeleteScheduledToast(String date) {
    return 'Your account will be deleted on $date. Sign in before then to cancel.';
  }

  @override
  String get accountDeleteReauthNeeded =>
      'Confirm it\'s you by signing in again.';

  @override
  String get accountDeletePromptTitle =>
      'Your account is scheduled for deletion';

  @override
  String accountDeletePromptBody(String date) {
    return 'It will be deleted on $date. Do you want to keep it?';
  }

  @override
  String get accountDeleteKeepButton => 'Keep my account';

  @override
  String get accountDeleteContinueButton => 'Continue with deletion';

  @override
  String get accountDeleteLoadFailed =>
      'Couldn\'t load your account details. Check your connection and try again.';

  @override
  String get accountDeleteWalletTitle => 'Wallet';

  @override
  String get profDeleteAccount => 'Delete account';

  @override
  String get authPhoneInUseOtherAccount =>
      'This phone number belongs to another account that signs in a different way. Sign in that way, or use another number.';

  @override
  String get authEmailInUseOtherAccount =>
      'This email belongs to another account that signs in a different way. Sign in with that method (for example your phone number) instead.';

  @override
  String get pushPrimerTitle => 'Don\'t miss new orders';

  @override
  String get pushPrimerBody =>
      'Turn on notifications so new orders reach you even when the app is closed. Customers are waiting on you to accept them.';

  @override
  String get pushPrimerAllow => 'Turn on notifications';

  @override
  String get pushPrimerLater => 'Not now';

  @override
  String get bankStatusVerified => 'Verified';

  @override
  String get bankStatusPending => 'Pending review';

  @override
  String get bankStatusRejected => 'Rejected';

  @override
  String get bankFirstNotice =>
      'Add the account your payouts should go to. We verify it before the first payout.';

  @override
  String get bankPendingNotice =>
      'We\'re verifying this account. You can request payouts once it\'s verified.';

  @override
  String get bankRejectedNotice =>
      'This account couldn\'t be verified. Check the details and save them again.';

  @override
  String get bankReverifyNotice =>
      'Changing these details sends the account back for verification. Payouts pause until it\'s verified again.';

  @override
  String get bankSavedReverify =>
      'Saved. Your new account will be verified before the next payout.';

  @override
  String get earnNoBankNotice => 'Add a bank account to withdraw';

  @override
  String get earnBankPendingNotice =>
      'Your bank account is being verified — withdrawals open once it\'s verified';

  @override
  String get earnBankRejectedNotice =>
      'Your bank account couldn\'t be verified — update it to withdraw';

  @override
  String get earnRefunds30Days => 'Refunds taken back · last 30 days';

  @override
  String get helpSection => 'Help';

  @override
  String get helpSupport => 'Help & support';

  @override
  String get helpBody =>
      'Questions about orders, payouts or your store? Get in touch.';

  @override
  String get helpTerms => 'Terms of service';

  @override
  String get helpPrivacy => 'Privacy policy';

  @override
  String get quickAvailableLabel => 'Available to order';

  @override
  String quickBackAt(String time) {
    return 'Sold out · back $time';
  }

  @override
  String get quickSoldOutBadge => 'Sold out';

  @override
  String get quickLockedBadge => 'Taken off sale';

  @override
  String get quickLockedTitle => 'Taken off sale by the platform';

  @override
  String get quickLockedBody =>
      'The platform took this product off sale. You can still edit it, but only support can put it back on sale.';

  @override
  String quickLockedReason(String reason) {
    return 'Reason: $reason. Contact support to put it back on sale.';
  }

  @override
  String get quickMarkSoldOut => 'Mark sold out';

  @override
  String get quickMarkSoldOutBody => 'Until you switch it back on';

  @override
  String get quickSoldOutToday => 'Sold out until tomorrow';

  @override
  String get quickSoldOutTodayBody =>
      'Comes back by itself when you open tomorrow';

  @override
  String get quickMarkAvailable => 'Mark available';

  @override
  String get quickOptionOn => 'Option available';

  @override
  String get quickOptionOff => 'Option sold out';

  @override
  String get quickRestockTitle => 'Put it back on sale?';

  @override
  String get quickRestockBody =>
      'You added stock to a product that\'s marked out of stock. Set it to Active so customers can order it again.';

  @override
  String get quickRestockKeep => 'Keep out of stock';

  @override
  String get quickRestockActivate => 'Set active';

  @override
  String get quickSearchHint => 'Search products or SKU';

  @override
  String get quickSearchEmptyTitle => 'No matching products';

  @override
  String get quickSearchEmptyBody => 'Try another name or SKU.';

  @override
  String get quickStockUntracked => 'Stock not tracked';

  @override
  String get quickTrackStock => 'Track stock';

  @override
  String get quickTrackStockOn =>
      'Sells out automatically when the count reaches zero.';

  @override
  String get quickTrackStockOff =>
      'No count kept — it stays available until you mark it sold out.';

  @override
  String zoneInside(String zone) {
    return 'Delivery zone: $zone';
  }

  @override
  String get zoneOutside =>
      'This address is outside our delivery zones, so customers may not see your store yet.';

  @override
  String get engRevMore => 'More';

  @override
  String get engRevReport => 'Report review';

  @override
  String get engRevReported => 'Reported';

  @override
  String get engRevHiddenByTeam =>
      'Hidden by our team — customers don\'t see it and it doesn\'t count towards your rating.';

  @override
  String get engRevReportTitle => 'Report this review';

  @override
  String get engRevReportBody =>
      'Our team checks every report. Reviews that break the rules are hidden.';

  @override
  String get engRevReportNoteHint => 'Add details for our team (optional)';

  @override
  String get engRevReportSend => 'Send report';

  @override
  String get engRevReportedTitle => 'Report sent';

  @override
  String get engRevReportedBody => 'Thanks — our team will review it.';

  @override
  String get engRevReasonSpam => 'Spam or advertising';

  @override
  String get engRevReasonOffensive => 'Offensive or abusive';

  @override
  String get engRevReasonFake => 'Fake or misleading';

  @override
  String get engRevReasonIrrelevant => 'Not about my store or products';

  @override
  String get engRevReasonPersonalInfo => 'Shares personal information';

  @override
  String get engRevReasonOther => 'Something else';

  @override
  String get rxAdd => 'Add';

  @override
  String get rxAddUnavailable => 'Add a medicine you can\'t supply';

  @override
  String get rxAlreadyVerified =>
      'This prescription is already verified. Accept the order from Orders.';

  @override
  String get rxApprove => 'Prescription OK';

  @override
  String get rxApprovedBefore => 'Approved before';

  @override
  String get rxBuildQuote => 'Build a quote';

  @override
  String get rxCurrentQuote => 'Current quote';

  @override
  String get rxDeskTitle => 'Prescriptions';

  @override
  String get rxEmptyQuoted => 'Quotes you send appear here.';

  @override
  String get rxEmptyRequests => 'No quote requests right now.';

  @override
  String get rxEmptyVerify => 'No orders waiting for a prescription check.';

  @override
  String rxInsteadOf(String name) {
    return 'Instead of $name';
  }

  @override
  String get rxLess => 'One less';

  @override
  String get rxLineUnavailable => 'Not available';

  @override
  String get rxMarkSubstitute => 'Substitute for…';

  @override
  String get rxMore => 'One more';

  @override
  String get rxNearbyBadge => 'Nearby';

  @override
  String get rxNewBadge => 'New';

  @override
  String get rxNewQuote => 'Send a new quote';

  @override
  String get rxNoFiles => 'No pages uploaded.';

  @override
  String get rxNoLongerPending => 'This prescription no longer needs action.';

  @override
  String get rxNotSubstitute => 'Not a substitute';

  @override
  String rxOpenPage(int number) {
    return 'Open page $number';
  }

  @override
  String get rxOrderItems => 'Items in the order';

  @override
  String get rxOrderPrescriptions => 'Prescription';

  @override
  String get rxOrderRejected => 'Order rejected. The customer is refunded.';

  @override
  String rxPatientAge(int years) {
    return '$years yrs';
  }

  @override
  String get rxPatientCustomer => 'Customer';

  @override
  String get rxProductRequires => 'Prescription required';

  @override
  String get rxProductRequiresHelp =>
      'Customers must attach a prescription, and you check it before accepting the order.';

  @override
  String get rxQuoteAcceptedBadge => 'Ordered';

  @override
  String get rxQuoteDeclinedBadge => 'Declined';

  @override
  String get rxQuoteExpiredBadge => 'Expired';

  @override
  String get rxQuoteNotesHint => 'Note for the customer (optional)';

  @override
  String get rxQuoteSent => 'Quote sent to the customer.';

  @override
  String get rxQuoteSentBadge => 'Quote sent';

  @override
  String get rxReject => 'Reject';

  @override
  String get rxRejectAlsoPrescription =>
      'The prescription is rejected too and the customer is asked to upload it again.';

  @override
  String get rxRejectConfirm => 'Reject';

  @override
  String get rxRejectNote => 'Note for the customer (optional)';

  @override
  String get rxRejectNoteRequired => 'Say why (required)';

  @override
  String get rxRejectTitle => 'Why are you rejecting it?';

  @override
  String get rxRejectedBadge => 'Rejected';

  @override
  String get rxRemoveLine => 'Remove';

  @override
  String get rxRequestRejected =>
      'Prescription rejected. The customer is asked to upload it again.';

  @override
  String rxRequestTitle(int id) {
    return 'Prescription #$id';
  }

  @override
  String get rxSearchProducts => 'Search your products';

  @override
  String get rxSendQuote => 'Send quote';

  @override
  String rxSendQuoteTotal(String total) {
    return 'Send quote · $total';
  }

  @override
  String get rxSubstituteFor => 'Replaces which prescribed medicine?';

  @override
  String get rxSubstituteHint => 'e.g. Augmentin 625';

  @override
  String get rxTabQuoted => 'Quoted';

  @override
  String get rxTabRequests => 'Quote requests';

  @override
  String get rxTabVerify => 'To verify';

  @override
  String get rxUnavailableHint => 'Medicine name';

  @override
  String get rxVerified =>
      'Prescription verified. You can accept the order now.';

  @override
  String get rxVerifiedBadge => 'Verified';

  @override
  String get rxVerifyBadge => 'Check prescription';

  @override
  String get rxVerifyCta => 'Check prescription';

  @override
  String get rxVerifyTitle => 'Check prescription';

  @override
  String get ordMoneyTaxYouRemit =>
      'Tax collected (you pay it to the tax office)';

  @override
  String get ordMoneyTaxPlatformRemits =>
      'Tax in the price (the platform pays it)';

  @override
  String get supportTicketsTitle => 'My support requests';

  @override
  String get supportNewTicket => 'New request';

  @override
  String get supportTicketsEmptyBody =>
      'No support requests yet. Ask us about orders, payouts, your products or your account — we reply here.';

  @override
  String get supportLoadFailed =>
      'We couldn\'t load this. Check your connection and try again.';

  @override
  String get supportRetry => 'Try again';

  @override
  String get supportShowMore => 'Show more';

  @override
  String get supportNewTitle => 'Contact support';

  @override
  String get supportWhatAbout => 'What is it about?';

  @override
  String supportAboutOrder(String number) {
    return 'About order $number';
  }

  @override
  String get supportMessageLabel => 'Describe the problem';

  @override
  String get supportMessageHint => 'Tell us what happened. Photos help.';

  @override
  String get supportAddPhoto => 'Add photo';

  @override
  String get supportRemovePhoto => 'Remove photo';

  @override
  String get supportSend => 'Send';

  @override
  String get supportSendRequest => 'Send request';

  @override
  String get supportMessageTooShort =>
      'Please write a little more so we can help.';

  @override
  String get supportChooseCategory => 'Choose what your request is about.';

  @override
  String get supportSendFailed => 'We couldn\'t send that. Try again.';

  @override
  String get supportReplyHint => 'Write a reply…';

  @override
  String get supportClose => 'Close';

  @override
  String get supportReopen => 'Reopen';

  @override
  String get supportClosedNote =>
      'This request is closed. Reopen it if you still need help.';

  @override
  String get supportYou => 'You';

  @override
  String get supportAgent => 'Support';

  @override
  String get supportStatusOpen => 'Waiting for support';

  @override
  String get supportStatusPending => 'Support replied';

  @override
  String get supportStatusResolved => 'Resolved';

  @override
  String get supportStatusClosed => 'Closed';

  @override
  String get alarmBackgroundNoteAndroid =>
      'With the app in the background, a new order rings as an alarm notification for up to 3 minutes, even on the lock screen (without the order\'s details). Keep notifications allowed and battery optimisation off for this app.';

  @override
  String get alarmBackgroundNoteIos =>
      'With the app in the background or the phone locked, iPhone plays the new-order sound once as a time-sensitive notification; it can\'t keep ringing. Keep notifications and Time Sensitive alerts allowed, and keep the app open on the counter while the store is open.';

  @override
  String get alarmBatteryPromptTitle => 'Don\'t miss new orders';

  @override
  String get alarmBatteryPromptBody =>
      'Android may delay order alerts to save battery while the phone sits idle. Allow the app to run without battery restrictions so new orders ring right away.';

  @override
  String get alarmBatteryPromptAllow => 'Allow';

  @override
  String get alarmBatteryPromptLater => 'Not now';

  @override
  String get alarmBgTitle => 'New order';

  @override
  String get alarmBgBody =>
      'A customer is waiting. Open the app to accept or reject it.';

  @override
  String get alarmOpen => 'Open';

  @override
  String get alarmReadyTitle => 'The alarm may not be heard';

  @override
  String get alarmReadyNotifications =>
      'Notifications are off for this app, so new orders arrive silently.';

  @override
  String get alarmReadyChannel =>
      'The \"New order alarm\" notifications are muted or turned off.';

  @override
  String get alarmReadyBattery =>
      'Battery optimisation can delay new-order alerts while the phone is idle.';

  @override
  String get alarmReadyFullScreen =>
      'Full-screen alerts are off, so the alarm can\'t light up a locked phone.';

  @override
  String get alarmReadyFix => 'Fix';

  @override
  String get alarmShow => 'Show';

  @override
  String alarmMoreWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more new orders are waiting',
      one: '1 more new order is waiting',
    );
    return '$_temp0';
  }

  @override
  String get onbAccountMenu => 'Account';

  @override
  String get ordCancelOrder => 'Cancel order';

  @override
  String get ordCancelTitle => 'Cancel this order?';

  @override
  String get ordCancelBody =>
      'You accepted it already. The customer is refunded and told why. Frequent cancellations can affect your store.';

  @override
  String get ordCancelKeep => 'Keep order';

  @override
  String get ordCancelConfirm => 'Cancel order';

  @override
  String get ordCancelReasonItemUnavailable => 'An item is unavailable';

  @override
  String get ordCancelReasonClosing => 'The store has to close';

  @override
  String get ordGetHelp => 'Get help with this order';

  @override
  String get ordRiderStatusAtDropoff => 'At the customer\'s door';

  @override
  String get ordRiderStatusReturning =>
      'Delivery failed · bringing the items back';

  @override
  String get ordRiderStatusReturned => 'Items returned to the store';

  @override
  String get profZoneReviewTitle => 'Zone change submitted for review';

  @override
  String get profZoneReviewBody =>
      'Your store stays in its current zone until our team approves the move.';

  @override
  String profZoneReviewBodyZone(String zone) {
    return 'Requested: $zone. Your store stays in its current zone until our team approves the move.';
  }

  @override
  String get profZoneReviewWithdraw => 'Withdraw request';

  @override
  String get rxClaimTitle => 'Take this request';

  @override
  String get rxClaimBody =>
      'Nearby pharmacies can see this request. Take it to quote it yourself and see the patient\'s full details.';

  @override
  String get rxClaimAction => 'Take request';

  @override
  String get rxPrivacyNote =>
      'Only initials and an age range are shown until your pharmacy takes the request.';

  @override
  String rxPatientAgeBand(String band) {
    return 'Age $band';
  }

  @override
  String rxHiddenFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files are waiting.',
      one: '1 file is waiting.',
    );
    return '$_temp0';
  }

  @override
  String get rxClaimedNote =>
      'Your pharmacy has this request. Send a quote within 30 minutes or it goes back to nearby pharmacies.';

  @override
  String get rxReleaseAction => 'Hand back';

  @override
  String get prodSectionSpecs => 'Specifications';

  @override
  String get prodSpecsHelp =>
      'Shown on the product page. Leave any you don\'t know empty.';

  @override
  String get prodSpecNotSet => 'Not set';

  @override
  String get commonYes => 'Yes';

  @override
  String get commonNo => 'No';

  @override
  String ordScheduledFor(String slot) {
    return 'Scheduled · $slot';
  }

  @override
  String get posTitle => 'Point of sale';

  @override
  String get posEntryBody =>
      'Sell at the counter: scan, take cash or card, print receipts';

  @override
  String get posLock => 'Lock';

  @override
  String get posSetupTitle => 'Set up your till';

  @override
  String get posSetupBody =>
      'You\'ll be the till\'s manager. Add cashiers later, each with their own PIN.';

  @override
  String get posSetupNameHint => 'Your name';

  @override
  String get posSetupPinHint => 'PIN (4 to 6 digits)';

  @override
  String get posSetupPinAgainHint => 'PIN again';

  @override
  String get posSetupPinRule => 'Enter your name and a 4 to 6 digit PIN.';

  @override
  String get posSetupPinMismatch => 'The two PINs don\'t match.';

  @override
  String get posSetupStart => 'Start selling';

  @override
  String get posDefaultTillName => 'Front counter';

  @override
  String get posTillNameHint => 'Till name';

  @override
  String get posPickTillTitle => 'Which till is this?';

  @override
  String get posPickTillBody =>
      'Pick the till this device is, or add a new one.';

  @override
  String get posAddTill => 'Add a till';

  @override
  String get posAdd => 'Add';

  @override
  String get posShiftOpen => 'Shift open';

  @override
  String get posWhoIsSelling => 'Who\'s at the till?';

  @override
  String get posManager => 'Manager';

  @override
  String get posCashier => 'Cashier';

  @override
  String posHelloName(String name) {
    return 'Hi $name';
  }

  @override
  String get posEnterPin => 'Enter your PIN';

  @override
  String get posNotYou => 'Not you?';

  @override
  String get posPinDelete => 'Delete';

  @override
  String get posPinEnter => 'Enter';

  @override
  String get posOpenShiftTitle => 'Open a shift';

  @override
  String posOpenShiftBody(String name, String till) {
    return '$name on $till. Count the cash in the drawer to start.';
  }

  @override
  String get posOpenShift => 'Open shift';

  @override
  String get posSales => 'Sales';

  @override
  String get posShift => 'Shift';

  @override
  String get posSettings => 'Till settings';

  @override
  String get posSearchHint => 'Search or scan a product';

  @override
  String get posAll => 'All';

  @override
  String get posNoProducts => 'No products to sell yet. Add products first.';

  @override
  String get posNoMatch => 'Nothing matches';

  @override
  String get posOutOfStock => 'Sold out';

  @override
  String posCodeNotFound(String code) {
    return 'Nothing in your store has the code $code';
  }

  @override
  String get posScanTitle => 'Scan a barcode';

  @override
  String get posScanBody => 'Hold the code inside the frame';

  @override
  String get posRequired => 'required';

  @override
  String posAddForPrice(String price) {
    return 'Add · $price';
  }

  @override
  String get posCart => 'Cart';

  @override
  String posViewCart(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0 · $total';
  }

  @override
  String get posCartEmpty => 'Scan or tap products to start a sale';

  @override
  String get posWalkIn => 'Walk-in customer';

  @override
  String get posAddCustomer => 'Add customer';

  @override
  String get posAddCustomerBody =>
      'Their sale shows in their Taste Track orders';

  @override
  String get posPhoneHint => 'Phone number';

  @override
  String get posFindCustomer => 'Find customer';

  @override
  String get posCustomerNotFound => 'No customer has this number';

  @override
  String get posCustomer => 'Customer';

  @override
  String get posMore => 'More';

  @override
  String get posParkedSales => 'Parked sales';

  @override
  String get posParkSale => 'Park this sale';

  @override
  String get posPark => 'Park';

  @override
  String get posParkLabelHint => 'Name it (optional), e.g. blue jacket';

  @override
  String get posParked => 'Sale parked';

  @override
  String get posNoParked => 'No parked sales';

  @override
  String posParkedItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines',
      one: '1 line',
    );
    return '$_temp0';
  }

  @override
  String get posResume => 'Resume';

  @override
  String get posFinishCurrentFirst => 'Finish or park the current sale first';

  @override
  String get posClearCart => 'Clear cart';

  @override
  String posPriceChanged(String price) {
    return 'Price $price';
  }

  @override
  String posPercentOffShort(String percent) {
    return '$percent% off';
  }

  @override
  String posAmountOffShort(String amount) {
    return '$amount off';
  }

  @override
  String get posPriceNeedsManager =>
      'A manager will be asked to approve the new price';

  @override
  String get posSubtotal => 'Subtotal';

  @override
  String get posDiscount => 'Discount';

  @override
  String get posDiscountApplied => 'Discount on';

  @override
  String get posSaleDiscount => 'Discount on the sale';

  @override
  String get posTax => 'Tax';

  @override
  String get posTaxIncluded => 'Tax included';

  @override
  String get posRounding => 'Rounding';

  @override
  String get posTotal => 'Total';

  @override
  String get posCharge => 'Charge';

  @override
  String get posPercentOff => '% off';

  @override
  String get posAmountOff => 'Amount off';

  @override
  String get posNewPrice => 'New price';

  @override
  String get posReasonHint => 'Reason (optional)';

  @override
  String get posRemove => 'Remove';

  @override
  String get posApply => 'Apply';

  @override
  String get posApprovalTitle => 'Manager approval';

  @override
  String get posApprovalBody => 'A manager enters their PIN to allow this';

  @override
  String get posTotalDue => 'Total due';

  @override
  String posRoundedBy(String amount) {
    return 'Rounded by $amount for cash';
  }

  @override
  String get posCash => 'Cash';

  @override
  String get posCardMachine => 'Card machine';

  @override
  String get posSplit => 'Split';

  @override
  String get posOnCard => 'On card';

  @override
  String get posSlipReference => 'Slip number (optional)';

  @override
  String get posCashReceived => 'Cash received';

  @override
  String posCashPart(String amount) {
    return 'Cash part: $amount';
  }

  @override
  String get posExact => 'Exact';

  @override
  String get posChangeDue => 'Change';

  @override
  String get posStillDue => 'Still due';

  @override
  String get posTakePayment => 'Take payment';

  @override
  String get posSaleComplete => 'Sale complete';

  @override
  String get posPrint => 'Print';

  @override
  String get posSendReceipt => 'Send receipt';

  @override
  String get posNewSale => 'New sale';

  @override
  String posReceiptShareText(String store, String url) {
    return 'Your receipt from $store: $url';
  }

  @override
  String get posLinkCopied => 'Receipt link copied';

  @override
  String get posReceiptNumber => 'Receipt';

  @override
  String posReceiptTaxNo(String number) {
    return 'Tax no. $number';
  }

  @override
  String get posChange => 'Change';

  @override
  String get posRefunded => 'Refunded';

  @override
  String get posPartlyRefunded => 'Part refunded';

  @override
  String get posSearchReceipt => 'Receipt number';

  @override
  String get posThisShift => 'This shift';

  @override
  String get posAllSales => 'All sales';

  @override
  String get posNoSales => 'No sales yet';

  @override
  String get posLoadMore => 'Load more';

  @override
  String get posRefund => 'Refund';

  @override
  String get posRefundDone => 'Refund done';

  @override
  String posReturnableOf(int left, int total) {
    return '$left of $total can be returned';
  }

  @override
  String get posCashFromDrawer => 'Cash from drawer';

  @override
  String get posBackOnShelf => 'Back on the shelf';

  @override
  String get posBackOnShelfBody =>
      'Adds the items back to stock. Turn off for damaged goods.';

  @override
  String posRefundAmount(String amount) {
    return 'Refund $amount';
  }

  @override
  String get posPickItemsToReturn => 'Pick the items being returned';

  @override
  String get posZReport => 'Z report';

  @override
  String get posShiftSummary => 'Shift';

  @override
  String get posOpenedAt => 'Opened';

  @override
  String get posClosedAt => 'Closed';

  @override
  String get posSalesCount => 'Sales';

  @override
  String get posGrossSales => 'Total sales';

  @override
  String get posDiscounts => 'Discounts';

  @override
  String posRefundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count refunds',
      one: '1 refund',
    );
    return '$_temp0';
  }

  @override
  String get posByPayment => 'By payment';

  @override
  String get posByCashier => 'By cashier';

  @override
  String get posDrawer => 'Cash drawer';

  @override
  String get posOpeningFloat => 'Opening float';

  @override
  String get posCashSales => 'Cash sales';

  @override
  String get posPayIn => 'Pay in';

  @override
  String get posPayOut => 'Pay out';

  @override
  String get posCashDrop => 'Cash drop';

  @override
  String get posCashRefunds => 'Cash refunds';

  @override
  String get posExpectedCash => 'Expected in drawer';

  @override
  String get posCountedCash => 'Counted';

  @override
  String get posDifference => 'Difference';

  @override
  String get posCloseShift => 'Close shift';

  @override
  String get posCountDrawer => 'Count the cash in the drawer';

  @override
  String get posCountMatches => 'The count matches';

  @override
  String posCountOffBy(String amount) {
    return 'Off by $amount';
  }

  @override
  String get posCloseNotesHint => 'Notes (needed if the count is off)';

  @override
  String get posShiftClosed => 'Shift closed';

  @override
  String get posDone => 'Done';

  @override
  String get posSave => 'Save';

  @override
  String get posPrinter => 'Receipt printer';

  @override
  String get posNoPrinter => 'No printer yet';

  @override
  String get posPrinterBluetooth => 'Bluetooth';

  @override
  String get posPrinterLan => 'Network';

  @override
  String get posChoosePrinter => 'Choose printer';

  @override
  String get posTestPrint => 'Test print';

  @override
  String get posTestPrintBody => 'Taste Track POS\nPrinter connected';

  @override
  String get posPrinterHelp =>
      'Pair the printer in your phone\'s Bluetooth settings first. Sunmi devices show their built-in printer as InnerPrinter.';

  @override
  String get posPrinterIpHint => 'Printer address, e.g. 192.168.1.50';

  @override
  String get posNoPairedPrinters =>
      'No paired printers. Pair one in Bluetooth settings, then come back.';

  @override
  String get posPrinterNotSet => 'Set up a receipt printer in Till settings';

  @override
  String get posPrinterUnreachable =>
      'Couldn\'t reach the printer. Check it\'s on and paired.';

  @override
  String get posStaff => 'Cashiers';

  @override
  String posCashierCap(String percent) {
    return 'Cashier · discounts up to $percent%';
  }

  @override
  String get posResetPin => 'Change PIN';

  @override
  String posResetPinFor(String name) {
    return 'New PIN for $name';
  }

  @override
  String get posAddCashier => 'Add a cashier';

  @override
  String get posManagerBody =>
      'Can approve discounts, refunds and cash, and manage staff';

  @override
  String get posDiscountCap => 'Biggest discount they can give';

  @override
  String get posPermRefund => 'Refunds';

  @override
  String get posPermPrice => 'Change prices';

  @override
  String get posPermCash => 'Pay in and pay out';

  @override
  String get posPermVariance => 'Close a shift with a difference';

  @override
  String get posStaffAdded => 'Cashier added';

  @override
  String get ordPickup => 'Pickup';

  @override
  String get ordHandedOver => 'Handed over';

  @override
  String get storePickupTitle => 'Customers can collect';

  @override
  String get storePickupBody =>
      'No delivery fee or rider. You hand the order over at the counter.';

  @override
  String get storePickupInstructionsHint => 'Where to collect, e.g. counter 2';

  @override
  String get posScanPass => 'Scan their Taste Track code';

  @override
  String get posPassExpired =>
      'That code has expired. Ask the customer to show it again.';

  @override
  String posCustomerAdded(String name) {
    return '$name added to the sale';
  }

  @override
  String posWalletAvailable(String amount) {
    return 'Wallet: up to $amount';
  }

  @override
  String get posWallet => 'Wallet';

  @override
  String posFromWallet(String amount) {
    return '$amount from their Taste Track wallet';
  }

  @override
  String get posRefundToWallet => 'To wallet';

  @override
  String get insOnline => 'Online sales';

  @override
  String get insInStore => 'In-store sales';

  @override
  String get posOffline => 'Offline';

  @override
  String get posOfflineBanner =>
      'Offline. Cash and card machine sales are saved here and sync when the internet is back.';

  @override
  String posOfflineWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sales waiting to sync',
      one: '1 sale waiting to sync',
    );
    return '$_temp0';
  }

  @override
  String get posOfflineSyncNow => 'Sync now';

  @override
  String get posOfflinePinUnknown =>
      'This cashier hasn\'t unlocked this till online in the last day. Connect to the internet to sign in.';

  @override
  String get posOfflineWrongPin => 'Wrong PIN.';

  @override
  String get posOfflineTooManyTries =>
      'Too many wrong PINs. Try again in a few minutes.';

  @override
  String get posOfflineNotInPriceList =>
      'This item was added after the till was last online. Connect to the internet to sell it.';

  @override
  String get posOfflinePackExpired =>
      'The till\'s prices are more than a day old. Connect to the internet to keep selling.';

  @override
  String get posOfflineNoWallet =>
      'Wallet payments need the internet. Take cash or the card machine.';

  @override
  String get posOfflineNeedsManager =>
      'A manager\'s approval needs the internet. Remove the discount or price change, or reconnect.';

  @override
  String get posOfflineNoShift =>
      'Connect to the internet to open or close a shift.';

  @override
  String posOfflineCloseBlocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count offline sales still have to sync before the shift can close.',
      one: '1 offline sale still has to sync before the shift can close.',
    );
    return '$_temp0';
  }

  @override
  String get posOfflineReceipt => 'Offline sale';

  @override
  String get posOfflineQueued =>
      'Saved on this till. It syncs when the internet is back.';

  @override
  String get posOfflineNotSynced => 'Couldn\'t sync';

  @override
  String get posOfflineCheck => 'Check';

  @override
  String get posOfflineAfterSync =>
      'Refunds and the receipt link are ready once this sale syncs.';

  @override
  String posWeighTitle(String name) {
    return 'Weigh $name';
  }

  @override
  String get posWeightKg => 'Weight (kg)';

  @override
  String posPerKg(String price) {
    return '$price/kg';
  }

  @override
  String posWeightLine(String weight, String price) {
    return '$weight kg × $price/kg';
  }

  @override
  String get posWeigh => 'Weigh';

  @override
  String get posScaleLabels => 'Scale labels';

  @override
  String get posScaleLabelsBody =>
      'Barcodes your scale prints start with 2, then the item\'s 5-digit scale code, then 5 digits for the weight or the price.';

  @override
  String get posScaleOff => 'No scale labels';

  @override
  String get posScaleWeight => 'Label carries the weight (grams)';

  @override
  String get posScalePrice => 'Label carries the price';

  @override
  String get posSoldByWeight => 'Sold by weight';

  @override
  String get posSoldByWeightBody =>
      'The price is per kilogram. It\'s weighed at your till; customers can\'t order it in the app.';

  @override
  String get posScaleCode => 'Scale code';

  @override
  String get posScaleCodeHint => '5 digits, as on your scale\'s labels';

  @override
  String get prodBarcode => 'Barcode';

  @override
  String get prodScaleCodeError => 'Use 5 digits.';

  @override
  String get posTables => 'Tables';

  @override
  String get posNewTable => 'New table';

  @override
  String get posTableNumber => 'Table';

  @override
  String get posTableHint => 'Table number or name';

  @override
  String get posGuests => 'Guests';

  @override
  String posTableLabel(String table) {
    return 'Table $table';
  }

  @override
  String posTableGuests(String table, int count) {
    return 'Table $table · $count guests';
  }

  @override
  String get posNoTables => 'No open tables. Start one when guests sit down.';

  @override
  String posTabItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get posSendToKitchen => 'Send to kitchen';

  @override
  String get posSentToKitchen => 'Sent to the kitchen';

  @override
  String get posNothingNew => 'Nothing new for the kitchen.';

  @override
  String get posSaveTab => 'Save table';

  @override
  String get posTabSaved => 'Table saved';

  @override
  String get posCloseTab => 'Close table';

  @override
  String get posCloseTabBody => 'The table\'s order is cleared without a sale.';

  @override
  String get posTabsNeedInternet => 'Tables need the internet.';

  @override
  String get posKitchenPrinters => 'Kitchen printers';

  @override
  String get posKitchenPrintersBody =>
      'Each printer gets the items of its categories when an order goes to the kitchen. Pick none to send it everything.';

  @override
  String get posAddKitchenPrinter => 'Add a kitchen printer';

  @override
  String get posKitchenName => 'Name, e.g. Grill or Bar';

  @override
  String get posAllCategories => 'Every category';

  @override
  String get posKitchenTicket => 'KITCHEN';

  @override
  String get posKitchenAdded => 'ADDED';

  @override
  String posKitchenUnreachable(String name) {
    return 'Couldn\'t print to $name.';
  }

  @override
  String get loadErrorOfflineTitle => 'You\'re offline';

  @override
  String get loadErrorOfflineBody =>
      'Check your internet connection and try again.';

  @override
  String get loadErrorFailedTitle => 'Something went wrong';

  @override
  String get loadErrorFailedBody =>
      'We couldn\'t load this. Please try again in a moment.';

  @override
  String get loadErrorInlineTitle => 'Couldn\'t load this';

  @override
  String get loadErrorInlineOfflineBody => 'Check your connection.';

  @override
  String get loadErrorInlineFailedBody => 'Please try again.';

  @override
  String get loadErrorMore => 'Couldn\'t load more';

  @override
  String get loadErrorRetry => 'Retry';

  @override
  String get loadErrorTryAgain => 'Try again';
}
