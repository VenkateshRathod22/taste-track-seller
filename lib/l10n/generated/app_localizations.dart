import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('tr'),
    Locale('ur')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Taste Track Seller'**
  String get appTitle;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get commonSaving;

  /// No description provided for @commonContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get commonContinue;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonRetry;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get commonNext;

  /// No description provided for @commonSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get commonSeeAll;

  /// No description provided for @commonSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get commonSaved;

  /// No description provided for @commonError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get commonError;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get commonLoading;

  /// No description provided for @commonOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get commonOptional;

  /// No description provided for @commonToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get commonToday;

  /// No description provided for @commonYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get commonYesterday;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the language for the app. Your store\'s product names stay as you wrote them.'**
  String get languageSubtitle;

  /// No description provided for @languageApplied.
  ///
  /// In en, this message translates to:
  /// **'Language updated'**
  String get languageApplied;

  /// No description provided for @prodTitle.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get prodTitle;

  /// No description provided for @prodSnapToList.
  ///
  /// In en, this message translates to:
  /// **'Snap to List'**
  String get prodSnapToList;

  /// No description provided for @prodAddProduct.
  ///
  /// In en, this message translates to:
  /// **'Add product'**
  String get prodAddProduct;

  /// No description provided for @prodEditProduct.
  ///
  /// In en, this message translates to:
  /// **'Edit product'**
  String get prodEditProduct;

  /// No description provided for @prodCoverImage.
  ///
  /// In en, this message translates to:
  /// **'Cover image'**
  String get prodCoverImage;

  /// No description provided for @prodOtherImageSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Add up to 5 images.'**
  String get prodOtherImageSubTitle;

  /// No description provided for @prodFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get prodFilterAll;

  /// No description provided for @prodFilterActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get prodFilterActive;

  /// No description provided for @prodFilterOut.
  ///
  /// In en, this message translates to:
  /// **'Out'**
  String get prodFilterOut;

  /// No description provided for @prodFilterPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get prodFilterPaused;

  /// No description provided for @prodEmptyActiveTitle.
  ///
  /// In en, this message translates to:
  /// **'No active products'**
  String get prodEmptyActiveTitle;

  /// No description provided for @prodEmptyActiveBody.
  ///
  /// In en, this message translates to:
  /// **'Publish a listing to start selling.'**
  String get prodEmptyActiveBody;

  /// No description provided for @prodEmptyOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing out of stock'**
  String get prodEmptyOutTitle;

  /// No description provided for @prodEmptyOutBody.
  ///
  /// In en, this message translates to:
  /// **'Products that run out will appear here.'**
  String get prodEmptyOutBody;

  /// No description provided for @prodEmptyPausedTitle.
  ///
  /// In en, this message translates to:
  /// **'No paused products'**
  String get prodEmptyPausedTitle;

  /// No description provided for @prodEmptyPausedBody.
  ///
  /// In en, this message translates to:
  /// **'Paused listings will show up in this tab.'**
  String get prodEmptyPausedBody;

  /// No description provided for @prodEmptyAllTitle.
  ///
  /// In en, this message translates to:
  /// **'No products yet'**
  String get prodEmptyAllTitle;

  /// No description provided for @prodEmptyAllBody.
  ///
  /// In en, this message translates to:
  /// **'Add a product manually or use Snap to List to create one from a photo.'**
  String get prodEmptyAllBody;

  /// No description provided for @prodLoadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load products'**
  String get prodLoadFailedTitle;

  /// No description provided for @prodOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get prodOutOfStock;

  /// No description provided for @prodStockLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String prodStockLeft(int count);

  /// No description provided for @prodInStock.
  ///
  /// In en, this message translates to:
  /// **'{count} in stock'**
  String prodInStock(int count);

  /// No description provided for @prodAiBadge.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get prodAiBadge;

  /// No description provided for @prodStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get prodStatusActive;

  /// No description provided for @prodStatusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get prodStatusPaused;

  /// No description provided for @prodStatusOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get prodStatusOutOfStock;

  /// No description provided for @prodStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get prodStatusDraft;

  /// No description provided for @prodAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add product photo'**
  String get prodAddPhoto;

  /// No description provided for @prodChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get prodChangePhoto;

  /// No description provided for @prodSectionBasics.
  ///
  /// In en, this message translates to:
  /// **'Basics'**
  String get prodSectionBasics;

  /// No description provided for @prodFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get prodFieldTitle;

  /// No description provided for @prodFieldTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Product name'**
  String get prodFieldTitleHint;

  /// No description provided for @prodFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get prodFieldDescription;

  /// No description provided for @prodFieldDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'What shoppers should know'**
  String get prodFieldDescriptionHint;

  /// No description provided for @prodSectionPricing.
  ///
  /// In en, this message translates to:
  /// **'Pricing'**
  String get prodSectionPricing;

  /// No description provided for @prodFieldSalePrice.
  ///
  /// In en, this message translates to:
  /// **'Sale price'**
  String get prodFieldSalePrice;

  /// No description provided for @prodFieldOriginalPrice.
  ///
  /// In en, this message translates to:
  /// **'Original price'**
  String get prodFieldOriginalPrice;

  /// No description provided for @prodPricingHelp.
  ///
  /// In en, this message translates to:
  /// **'Set an original price higher than the sale price to show a discount.'**
  String get prodPricingHelp;

  /// No description provided for @prodSectionInventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get prodSectionInventory;

  /// No description provided for @prodFieldStock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get prodFieldStock;

  /// No description provided for @prodFieldSku.
  ///
  /// In en, this message translates to:
  /// **'SKU'**
  String get prodFieldSku;

  /// No description provided for @prodFieldTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get prodFieldTags;

  /// No description provided for @prodFieldTagsHint.
  ///
  /// In en, this message translates to:
  /// **'Comma separated, e.g. organic, bestseller'**
  String get prodFieldTagsHint;

  /// No description provided for @prodSectionListing.
  ///
  /// In en, this message translates to:
  /// **'Listing'**
  String get prodSectionListing;

  /// No description provided for @prodFieldStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get prodFieldStatus;

  /// No description provided for @prodFieldCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get prodFieldCategory;

  /// No description provided for @prodSelectCategoryHint.
  ///
  /// In en, this message translates to:
  /// **'Select a category'**
  String get prodSelectCategoryHint;

  /// No description provided for @prodSelectCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Select category'**
  String get prodSelectCategoryTitle;

  /// No description provided for @prodNoCategories.
  ///
  /// In en, this message translates to:
  /// **'No categories available'**
  String get prodNoCategories;

  /// No description provided for @prodSectionOptions.
  ///
  /// In en, this message translates to:
  /// **'Variations & add-ons'**
  String get prodSectionOptions;

  /// No description provided for @prodOptionsHelp.
  ///
  /// In en, this message translates to:
  /// **'Use variations for one choice (Size, Color). Use add-ons for extras shoppers can pick together.'**
  String get prodOptionsHelp;

  /// No description provided for @prodAddVariation.
  ///
  /// In en, this message translates to:
  /// **'Add variation'**
  String get prodAddVariation;

  /// No description provided for @prodAddAddons.
  ///
  /// In en, this message translates to:
  /// **'Add add-ons'**
  String get prodAddAddons;

  /// No description provided for @prodGroupVariation.
  ///
  /// In en, this message translates to:
  /// **'Variation'**
  String get prodGroupVariation;

  /// No description provided for @prodGroupAddons.
  ///
  /// In en, this message translates to:
  /// **'Add-ons'**
  String get prodGroupAddons;

  /// No description provided for @prodGroupNameHintAddons.
  ///
  /// In en, this message translates to:
  /// **'Group name, e.g. Toppings'**
  String get prodGroupNameHintAddons;

  /// No description provided for @prodGroupNameHintVariation.
  ///
  /// In en, this message translates to:
  /// **'Group name, e.g. Size'**
  String get prodGroupNameHintVariation;

  /// No description provided for @prodDefaultVariationName.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get prodDefaultVariationName;

  /// No description provided for @prodSingleChoice.
  ///
  /// In en, this message translates to:
  /// **'Single choice'**
  String get prodSingleChoice;

  /// No description provided for @prodMultiChoice.
  ///
  /// In en, this message translates to:
  /// **'Multi choice'**
  String get prodMultiChoice;

  /// No description provided for @prodRequiredForCheckout.
  ///
  /// In en, this message translates to:
  /// **'Required for checkout'**
  String get prodRequiredForCheckout;

  /// No description provided for @prodOptionNameHint.
  ///
  /// In en, this message translates to:
  /// **'Option name'**
  String get prodOptionNameHint;

  /// No description provided for @prodOptionValueHint.
  ///
  /// In en, this message translates to:
  /// **'Value, e.g. Large'**
  String get prodOptionValueHint;

  /// No description provided for @prodOptionPriceHint.
  ///
  /// In en, this message translates to:
  /// **'Price +/-'**
  String get prodOptionPriceHint;

  /// No description provided for @prodAddOption.
  ///
  /// In en, this message translates to:
  /// **'Add option'**
  String get prodAddOption;

  /// No description provided for @prodSaveProduct.
  ///
  /// In en, this message translates to:
  /// **'Save product'**
  String get prodSaveProduct;

  /// No description provided for @prodErrorOriginalPriceInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid original price, or leave it blank.'**
  String get prodErrorOriginalPriceInvalid;

  /// No description provided for @prodErrorOriginalPriceLow.
  ///
  /// In en, this message translates to:
  /// **'Original price should be higher than the sale price.'**
  String get prodErrorOriginalPriceLow;

  /// No description provided for @prodErrorSelectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select a category.'**
  String get prodErrorSelectCategory;

  /// No description provided for @prodSnackCreated.
  ///
  /// In en, this message translates to:
  /// **'Product added'**
  String get prodSnackCreated;

  /// No description provided for @prodSnackUpdated.
  ///
  /// In en, this message translates to:
  /// **'Product updated'**
  String get prodSnackUpdated;

  /// No description provided for @snapTitle.
  ///
  /// In en, this message translates to:
  /// **'Snap to List'**
  String get snapTitle;

  /// No description provided for @snapAiBadge.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get snapAiBadge;

  /// No description provided for @snapDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get snapDiscard;

  /// No description provided for @snapPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish listing'**
  String get snapPublish;

  /// No description provided for @snapCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get snapCamera;

  /// No description provided for @snapGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get snapGallery;

  /// No description provided for @snapAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing your photo…'**
  String get snapAnalyzing;

  /// Snap to List error when the marketplace has no AI provider set up.
  ///
  /// In en, this message translates to:
  /// **'Snap to List isn\'t available yet. Add your product details yourself.'**
  String get snapAiUnavailable;

  /// No description provided for @snapAnalyzingSub.
  ///
  /// In en, this message translates to:
  /// **'Writing title, description & price'**
  String get snapAnalyzingSub;

  /// No description provided for @snapDraftReady.
  ///
  /// In en, this message translates to:
  /// **'Draft generated — review & edit before publishing.'**
  String get snapDraftReady;

  /// No description provided for @snapFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get snapFieldTitle;

  /// No description provided for @snapFieldCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get snapFieldCategory;

  /// No description provided for @snapFieldSuggestedPrice.
  ///
  /// In en, this message translates to:
  /// **'Suggested price'**
  String get snapFieldSuggestedPrice;

  /// No description provided for @snapFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get snapFieldDescription;

  /// No description provided for @snapBenchmark.
  ///
  /// In en, this message translates to:
  /// **'Suggested {price} · {percent}% confidence'**
  String snapBenchmark(String price, int percent);

  /// No description provided for @snapErrorSelectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select a category.'**
  String get snapErrorSelectCategory;

  /// No description provided for @snapPublished.
  ///
  /// In en, this message translates to:
  /// **'Listing published'**
  String get snapPublished;

  /// No description provided for @earnTitle.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get earnTitle;

  /// No description provided for @earnAvailableBalance.
  ///
  /// In en, this message translates to:
  /// **'Available balance'**
  String get earnAvailableBalance;

  /// No description provided for @earnMinimumPayout.
  ///
  /// In en, this message translates to:
  /// **'Minimum payout'**
  String get earnMinimumPayout;

  /// No description provided for @earnWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get earnWithdraw;

  /// No description provided for @earnPayoutHistory.
  ///
  /// In en, this message translates to:
  /// **'Payout history'**
  String get earnPayoutHistory;

  /// No description provided for @earnNoPayouts.
  ///
  /// In en, this message translates to:
  /// **'No payouts yet'**
  String get earnNoPayouts;

  /// No description provided for @earnRequestPayout.
  ///
  /// In en, this message translates to:
  /// **'Request payout'**
  String get earnRequestPayout;

  /// No description provided for @earnSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting…'**
  String get earnSubmitting;

  /// No description provided for @earnConfirmWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Confirm withdraw'**
  String get earnConfirmWithdraw;

  /// No description provided for @earnPayoutRequestedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payout requested'**
  String get earnPayoutRequestedTitle;

  /// No description provided for @earnPayoutRequestedBody.
  ///
  /// In en, this message translates to:
  /// **'We will process it shortly'**
  String get earnPayoutRequestedBody;

  /// No description provided for @earnInvalidAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount.'**
  String get earnInvalidAmount;

  /// No description provided for @earnPayoutFallback.
  ///
  /// In en, this message translates to:
  /// **'Payout'**
  String get earnPayoutFallback;

  /// No description provided for @earnStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Awaiting review'**
  String get earnStatusPending;

  /// No description provided for @earnStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get earnStatusApproved;

  /// No description provided for @earnStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get earnStatusPaid;

  /// No description provided for @earnStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get earnStatusRejected;

  /// No description provided for @earnStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get earnStatusCancelled;

  /// No description provided for @revTitle.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get revTitle;

  /// No description provided for @revCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 review} other{{count} reviews}}'**
  String revCount(int count);

  /// No description provided for @revFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get revFilterAll;

  /// No description provided for @revFilterFiveStar.
  ///
  /// In en, this message translates to:
  /// **'5 ★'**
  String get revFilterFiveStar;

  /// No description provided for @revFilterWithPhotos.
  ///
  /// In en, this message translates to:
  /// **'With photos'**
  String get revFilterWithPhotos;

  /// No description provided for @revEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get revEmptyTitle;

  /// No description provided for @revEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Customer reviews will show up here once shoppers leave feedback.'**
  String get revEmptyBody;

  /// No description provided for @revYouReplied.
  ///
  /// In en, this message translates to:
  /// **'You replied'**
  String get revYouReplied;

  /// No description provided for @revReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get revReply;

  /// No description provided for @revReplyTitle.
  ///
  /// In en, this message translates to:
  /// **'Reply to review'**
  String get revReplyTitle;

  /// No description provided for @revReplyHint.
  ///
  /// In en, this message translates to:
  /// **'Write a thoughtful reply…'**
  String get revReplyHint;

  /// No description provided for @revSendReply.
  ///
  /// In en, this message translates to:
  /// **'Send reply'**
  String get revSendReply;

  /// No description provided for @revReplySentTitle.
  ///
  /// In en, this message translates to:
  /// **'Reply sent'**
  String get revReplySentTitle;

  /// No description provided for @revReplySentBody.
  ///
  /// In en, this message translates to:
  /// **'Your reply is live'**
  String get revReplySentBody;

  /// No description provided for @revReplyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Write a reply first.'**
  String get revReplyEmpty;

  /// No description provided for @revCustomerFallback.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get revCustomerFallback;

  /// No description provided for @revProductFallback.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get revProductFallback;

  /// No description provided for @revAgoNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get revAgoNow;

  /// No description provided for @profStoreFallback.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get profStoreFallback;

  /// No description provided for @profSellerFallback.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get profSellerFallback;

  /// No description provided for @profStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active seller'**
  String get profStatusActive;

  /// No description provided for @profStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending review'**
  String get profStatusPending;

  /// No description provided for @profStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Setup incomplete'**
  String get profStatusDraft;

  /// No description provided for @profStatusSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get profStatusSuspended;

  /// No description provided for @profRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get profRating;

  /// No description provided for @profOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get profOrders;

  /// No description provided for @profResponse.
  ///
  /// In en, this message translates to:
  /// **'Response'**
  String get profResponse;

  /// No description provided for @profResponseHours.
  ///
  /// In en, this message translates to:
  /// **'~{hours}h'**
  String profResponseHours(int hours);

  /// No description provided for @profResponseMinutes.
  ///
  /// In en, this message translates to:
  /// **'~{minutes}m'**
  String profResponseMinutes(int minutes);

  /// No description provided for @profSectionStore.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get profSectionStore;

  /// No description provided for @profSectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profSectionAccount;

  /// No description provided for @profStoreDetails.
  ///
  /// In en, this message translates to:
  /// **'Store details'**
  String get profStoreDetails;

  /// No description provided for @profReviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get profReviews;

  /// No description provided for @profAddProduct.
  ///
  /// In en, this message translates to:
  /// **'Add product'**
  String get profAddProduct;

  /// No description provided for @profPayoutSettings.
  ///
  /// In en, this message translates to:
  /// **'Payout settings'**
  String get profPayoutSettings;

  /// No description provided for @profDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get profDocuments;

  /// No description provided for @profSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get profSignOut;

  /// No description provided for @profStoreName.
  ///
  /// In en, this message translates to:
  /// **'Store name'**
  String get profStoreName;

  /// No description provided for @profBusinessType.
  ///
  /// In en, this message translates to:
  /// **'Business type'**
  String get profBusinessType;

  /// No description provided for @profDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get profDescription;

  /// No description provided for @profStoreNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Store name is required.'**
  String get profStoreNameRequired;

  /// No description provided for @profStoreUpdated.
  ///
  /// In en, this message translates to:
  /// **'Store details updated'**
  String get profStoreUpdated;

  /// No description provided for @profCurrentAccount.
  ///
  /// In en, this message translates to:
  /// **'Current account {account}'**
  String profCurrentAccount(String account);

  /// No description provided for @profAccountHolder.
  ///
  /// In en, this message translates to:
  /// **'Account holder'**
  String get profAccountHolder;

  /// No description provided for @profBankName.
  ///
  /// In en, this message translates to:
  /// **'Bank name'**
  String get profBankName;

  /// No description provided for @profBankRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter account holder, bank name, and account number.'**
  String get profBankRequired;

  /// No description provided for @profSaveBank.
  ///
  /// In en, this message translates to:
  /// **'Save bank account'**
  String get profSaveBank;

  /// No description provided for @profPayoutUpdated.
  ///
  /// In en, this message translates to:
  /// **'Payout account updated'**
  String get profPayoutUpdated;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get navProducts;

  /// No description provided for @navOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get navOrders;

  /// No description provided for @navEarnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get navEarnings;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @ordTitle.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get ordTitle;

  /// No description provided for @ordStatusNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get ordStatusNew;

  /// No description provided for @ordStatusPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing'**
  String get ordStatusPreparing;

  /// No description provided for @ordStatusReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get ordStatusReady;

  /// No description provided for @ordStatusDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get ordStatusDone;

  /// No description provided for @ordEmpty.
  ///
  /// In en, this message translates to:
  /// **'No orders here'**
  String get ordEmpty;

  /// No description provided for @ordLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load orders'**
  String get ordLoadFailed;

  /// No description provided for @ordActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update the order. Please try again.'**
  String get ordActionFailed;

  /// No description provided for @ordReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get ordReject;

  /// No description provided for @ordAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept order'**
  String get ordAccept;

  /// No description provided for @ordMarkReady.
  ///
  /// In en, this message translates to:
  /// **'Mark ready for pickup'**
  String get ordMarkReady;

  /// No description provided for @ordFirstItemAndMore.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{title} + 1 more} other{{title} + {count} more}}'**
  String ordFirstItemAndMore(String title, int count);

  /// No description provided for @ordItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String ordItemCount(int count);

  /// No description provided for @ordNoItems.
  ///
  /// In en, this message translates to:
  /// **'No items'**
  String get ordNoItems;

  /// No description provided for @ordNumber.
  ///
  /// In en, this message translates to:
  /// **'Order #{number}'**
  String ordNumber(String number);

  /// No description provided for @ordPlacedAgo.
  ///
  /// In en, this message translates to:
  /// **'Placed {ago}'**
  String ordPlacedAgo(String ago);

  /// No description provided for @ordItemsHeader.
  ///
  /// In en, this message translates to:
  /// **'Items · {count}'**
  String ordItemsHeader(int count);

  /// No description provided for @ordQtyTimesPrice.
  ///
  /// In en, this message translates to:
  /// **'Qty {qty} × {price}'**
  String ordQtyTimesPrice(int qty, String price);

  /// No description provided for @ordSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get ordSummary;

  /// No description provided for @ordSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get ordSubtotal;

  /// No description provided for @ordDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get ordDelivery;

  /// No description provided for @ordFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get ordFree;

  /// No description provided for @ordDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get ordDiscount;

  /// No description provided for @ordTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get ordTotal;

  /// No description provided for @ordFulfilment.
  ///
  /// In en, this message translates to:
  /// **'Fulfilment'**
  String get ordFulfilment;

  /// No description provided for @ordRiderAfterAccept.
  ///
  /// In en, this message translates to:
  /// **'Rider assigned after you accept'**
  String get ordRiderAfterAccept;

  /// No description provided for @ordRiderPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a rider to be assigned'**
  String get ordRiderPending;

  /// No description provided for @ordRiderAssigned.
  ///
  /// In en, this message translates to:
  /// **'Rider: {name}'**
  String ordRiderAssigned(String name);

  /// No description provided for @ordPaymentCash.
  ///
  /// In en, this message translates to:
  /// **'Cash on delivery'**
  String get ordPaymentCash;

  /// No description provided for @ordPaymentCard.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get ordPaymentCard;

  /// No description provided for @ordPaymentWallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get ordPaymentWallet;

  /// No description provided for @ordPaymentPrepaid.
  ///
  /// In en, this message translates to:
  /// **'Prepaid'**
  String get ordPaymentPrepaid;

  /// No description provided for @ordCustomerFallback.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get ordCustomerFallback;

  /// No description provided for @ordTimeJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get ordTimeJustNow;

  /// No description provided for @ordTimeMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count}m ago}}'**
  String ordTimeMinutesAgo(int count);

  /// No description provided for @ordTimeHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count}h ago}}'**
  String ordTimeHoursAgo(int count);

  /// No description provided for @ordTimeDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, other{{count}d ago}}'**
  String ordTimeDaysAgo(int count);

  /// No description provided for @dashGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get dashGreetingMorning;

  /// No description provided for @dashGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get dashGreetingAfternoon;

  /// No description provided for @dashGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get dashGreetingEvening;

  /// No description provided for @dashStoreFallback.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get dashStoreFallback;

  /// No description provided for @dashOrdersToday.
  ///
  /// In en, this message translates to:
  /// **'Orders today'**
  String get dashOrdersToday;

  /// No description provided for @dashActiveListings.
  ///
  /// In en, this message translates to:
  /// **'Active listings'**
  String get dashActiveListings;

  /// No description provided for @dashPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get dashPending;

  /// No description provided for @dashInsightsBadge.
  ///
  /// In en, this message translates to:
  /// **'STORE INSIGHT'**
  String get dashInsightsBadge;

  /// No description provided for @dashInsightPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Orders waiting'**
  String get dashInsightPendingTitle;

  /// No description provided for @dashInsightPendingBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You have 1 new order to accept.} other{You have {count} new orders to accept.}}'**
  String dashInsightPendingBody(int count);

  /// No description provided for @dashInsightLowStockTitle.
  ///
  /// In en, this message translates to:
  /// **'Low stock alert'**
  String get dashInsightLowStockTitle;

  /// No description provided for @dashInsightLowStockBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 listing is at 5 units or fewer — restock soon.} other{{count} listings are at 5 units or fewer — restock soon.}}'**
  String dashInsightLowStockBody(int count);

  /// No description provided for @dashInsightGoodDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Solid day so far'**
  String get dashInsightGoodDayTitle;

  /// No description provided for @dashInsightGoodDayBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You\'ve received 1 order today. Keep listings fresh.} other{You\'ve received {count} orders today. Keep listings fresh.}}'**
  String dashInsightGoodDayBody(int count);

  /// No description provided for @dashInsightReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready for orders'**
  String get dashInsightReadyTitle;

  /// No description provided for @dashInsightReadyBody.
  ///
  /// In en, this message translates to:
  /// **'No pending orders. Check stock and Snap to List to grow your catalog.'**
  String get dashInsightReadyBody;

  /// No description provided for @dashReviewOrders.
  ///
  /// In en, this message translates to:
  /// **'Review orders'**
  String get dashReviewOrders;

  /// No description provided for @dashRestock.
  ///
  /// In en, this message translates to:
  /// **'Restock'**
  String get dashRestock;

  /// No description provided for @dashLowStockCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 product low on stock} other{{count} products low on stock}}'**
  String dashLowStockCount(int count);

  /// No description provided for @dashLowStockItem.
  ///
  /// In en, this message translates to:
  /// **'{name} · {count} left'**
  String dashLowStockItem(String name, int count);

  /// No description provided for @dashRecentOrders.
  ///
  /// In en, this message translates to:
  /// **'Recent orders'**
  String get dashRecentOrders;

  /// No description provided for @dashNoOrdersTitle.
  ///
  /// In en, this message translates to:
  /// **'No orders yet'**
  String get dashNoOrdersTitle;

  /// No description provided for @dashNoOrdersBody.
  ///
  /// In en, this message translates to:
  /// **'When shoppers place an order, it will show up here.'**
  String get dashNoOrdersBody;

  /// No description provided for @dashAddProducts.
  ///
  /// In en, this message translates to:
  /// **'Add products'**
  String get dashAddProducts;

  /// No description provided for @dashLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your dashboard'**
  String get dashLoadFailed;

  /// No description provided for @notifTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifTitle;

  /// No description provided for @notifMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notifMarkAllRead;

  /// No description provided for @notifEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get notifEmptyTitle;

  /// No description provided for @notifEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'New orders and important updates will show up here.'**
  String get notifEmptyBody;

  /// No description provided for @notifFallbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notifFallbackTitle;

  /// No description provided for @notifNewOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'New order received'**
  String get notifNewOrderTitle;

  /// No description provided for @notifNewOrderBody.
  ///
  /// In en, this message translates to:
  /// **'Order #{number} · {amount}'**
  String notifNewOrderBody(String number, String amount);

  /// No description provided for @notifChannelName.
  ///
  /// In en, this message translates to:
  /// **'Order Notifications'**
  String get notifChannelName;

  /// No description provided for @notifChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Notifications for new seller orders'**
  String get notifChannelDescription;

  /// No description provided for @onbPhoneHeroBody.
  ///
  /// In en, this message translates to:
  /// **'List with a photo, reach shoppers near you, and get paid fast.'**
  String get onbPhoneHeroBody;

  /// No description provided for @onbOtpHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get onbOtpHeroTitle;

  /// No description provided for @onbOtpHeroBody.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to {phone}.'**
  String onbOtpHeroBody(String phone);

  /// No description provided for @onbPhoneFormTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone'**
  String get onbPhoneFormTitle;

  /// No description provided for @onbPhoneFormSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll text you a 6-digit code to verify.'**
  String get onbPhoneFormSubtitle;

  /// No description provided for @onbPleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait…'**
  String get onbPleaseWait;

  /// No description provided for @onbOrContinueWith.
  ///
  /// In en, this message translates to:
  /// **'or continue with'**
  String get onbOrContinueWith;

  /// No description provided for @onbOtpFormTitle.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get onbOtpFormTitle;

  /// No description provided for @onbOtpFormSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code we texted you.'**
  String get onbOtpFormSubtitle;

  /// No description provided for @onbVerifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying…'**
  String get onbVerifying;

  /// No description provided for @onbVerifyAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Verify & continue'**
  String get onbVerifyAndContinue;

  /// No description provided for @onbLegalJoiner.
  ///
  /// In en, this message translates to:
  /// **' & '**
  String get onbLegalJoiner;

  /// No description provided for @onbSellerTerms.
  ///
  /// In en, this message translates to:
  /// **'Seller Terms'**
  String get onbSellerTerms;

  /// No description provided for @onbPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get onbPrivacyPolicy;

  /// No description provided for @onbAgreeJoiner.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get onbAgreeJoiner;

  /// No description provided for @onbSearchCountry.
  ///
  /// In en, this message translates to:
  /// **'Search country'**
  String get onbSearchCountry;

  /// No description provided for @onbInvalidPhoneForCountry.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number for {country}.'**
  String onbInvalidPhoneForCountry(String country);

  /// No description provided for @onbEnterOtp.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code.'**
  String get onbEnterOtp;

  /// No description provided for @onbCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get onbCreateTitle;

  /// No description provided for @onbCreateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A few details about you — you\'ll set up your store next.'**
  String get onbCreateSubtitle;

  /// No description provided for @onbFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get onbFullName;

  /// No description provided for @onbEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get onbEmail;

  /// No description provided for @onbPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get onbPhone;

  /// No description provided for @onbVerifiedPhone.
  ///
  /// In en, this message translates to:
  /// **'Verified phone'**
  String get onbVerifiedPhone;

  /// No description provided for @onbVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get onbVerified;

  /// No description provided for @onbCreateAccountContinue.
  ///
  /// In en, this message translates to:
  /// **'Create account & continue'**
  String get onbCreateAccountContinue;

  /// No description provided for @onbErrFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name.'**
  String get onbErrFullName;

  /// No description provided for @onbErrAgreeTerms.
  ///
  /// In en, this message translates to:
  /// **'Please agree to Seller Terms & Privacy Policy.'**
  String get onbErrAgreeTerms;

  /// No description provided for @onbStepOf.
  ///
  /// In en, this message translates to:
  /// **'STEP {step} OF {total}'**
  String onbStepOf(int step, int total);

  /// No description provided for @onbStepDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get onbStepDetails;

  /// No description provided for @onbStepDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get onbStepDocuments;

  /// No description provided for @onbStepReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get onbStepReview;

  /// No description provided for @onbBizTitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your store'**
  String get onbBizTitle;

  /// No description provided for @onbBizSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This is what shoppers will see on your storefront.'**
  String get onbBizSubtitle;

  /// No description provided for @onbStoreName.
  ///
  /// In en, this message translates to:
  /// **'Store name'**
  String get onbStoreName;

  /// No description provided for @onbCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get onbCategory;

  /// No description provided for @onbBusinessType.
  ///
  /// In en, this message translates to:
  /// **'Business type'**
  String get onbBusinessType;

  /// No description provided for @onbTypeIndividual.
  ///
  /// In en, this message translates to:
  /// **'Individual'**
  String get onbTypeIndividual;

  /// No description provided for @onbTypeRegistered.
  ///
  /// In en, this message translates to:
  /// **'Registered business'**
  String get onbTypeRegistered;

  /// No description provided for @onbPickupAddress.
  ///
  /// In en, this message translates to:
  /// **'Pickup address'**
  String get onbPickupAddress;

  /// No description provided for @onbAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Street, city'**
  String get onbAddressHint;

  /// No description provided for @onbShortBio.
  ///
  /// In en, this message translates to:
  /// **'Short bio'**
  String get onbShortBio;

  /// No description provided for @onbBioHint.
  ///
  /// In en, this message translates to:
  /// **'Describe your store'**
  String get onbBioHint;

  /// No description provided for @onbContinueToDocuments.
  ///
  /// In en, this message translates to:
  /// **'Continue to documents'**
  String get onbContinueToDocuments;

  /// No description provided for @onbErrStoreName.
  ///
  /// In en, this message translates to:
  /// **'Enter your store name.'**
  String get onbErrStoreName;

  /// No description provided for @onbErrCategory.
  ///
  /// In en, this message translates to:
  /// **'Select a category.'**
  String get onbErrCategory;

  /// No description provided for @onbErrAddressMissing.
  ///
  /// In en, this message translates to:
  /// **'Search and select a pickup address.'**
  String get onbErrAddressMissing;

  /// No description provided for @onbErrAddressPick.
  ///
  /// In en, this message translates to:
  /// **'Pick an address from the suggestions.'**
  String get onbErrAddressPick;

  /// No description provided for @onbDocsTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your identity'**
  String get onbDocsTitle;

  /// No description provided for @onbDocGovId.
  ///
  /// In en, this message translates to:
  /// **'Government ID'**
  String get onbDocGovId;

  /// No description provided for @onbDocGovIdDone.
  ///
  /// In en, this message translates to:
  /// **'Identity document · uploaded'**
  String get onbDocGovIdDone;

  /// No description provided for @onbBadgeUploaded.
  ///
  /// In en, this message translates to:
  /// **'Uploaded'**
  String get onbBadgeUploaded;

  /// No description provided for @onbUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get onbUpload;

  /// No description provided for @onbDocSelfie.
  ///
  /// In en, this message translates to:
  /// **'Selfie check'**
  String get onbDocSelfie;

  /// No description provided for @onbDocSelfieDone.
  ///
  /// In en, this message translates to:
  /// **'Selfie · uploaded'**
  String get onbDocSelfieDone;

  /// No description provided for @onbDocSelfieHint.
  ///
  /// In en, this message translates to:
  /// **'Take a selfie with your camera'**
  String get onbDocSelfieHint;

  /// No description provided for @onbStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get onbStart;

  /// No description provided for @onbDocRegistration.
  ///
  /// In en, this message translates to:
  /// **'Business registration'**
  String get onbDocRegistration;

  /// No description provided for @onbDocRegistrationDone.
  ///
  /// In en, this message translates to:
  /// **'Business license · uploaded'**
  String get onbDocRegistrationDone;

  /// No description provided for @onbDocRegistrationHint.
  ///
  /// In en, this message translates to:
  /// **'Photo of your license · required'**
  String get onbDocRegistrationHint;

  /// No description provided for @onbDocBank.
  ///
  /// In en, this message translates to:
  /// **'Bank account'**
  String get onbDocBank;

  /// No description provided for @onbDocBankHint.
  ///
  /// In en, this message translates to:
  /// **'For payouts · required'**
  String get onbDocBankHint;

  /// No description provided for @onbAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get onbAdd;

  /// No description provided for @onbAccountHolder.
  ///
  /// In en, this message translates to:
  /// **'Account holder'**
  String get onbAccountHolder;

  /// No description provided for @onbBankName.
  ///
  /// In en, this message translates to:
  /// **'Bank name'**
  String get onbBankName;

  /// No description provided for @onbSaveBank.
  ///
  /// In en, this message translates to:
  /// **'Save bank account'**
  String get onbSaveBank;

  /// No description provided for @onbDocsEncrypted.
  ///
  /// In en, this message translates to:
  /// **'Your documents are encrypted and used only for verification — never shown on your storefront.'**
  String get onbDocsEncrypted;

  /// No description provided for @onbSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting…'**
  String get onbSubmitting;

  /// No description provided for @onbSubmitForReview.
  ///
  /// In en, this message translates to:
  /// **'Submit for review'**
  String get onbSubmitForReview;

  /// No description provided for @onbErrBankFields.
  ///
  /// In en, this message translates to:
  /// **'Enter account holder, bank name, and account number.'**
  String get onbErrBankFields;

  /// No description provided for @onbErrDocsIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Upload ID, take a selfie, upload business registration, and add a bank account to continue.'**
  String get onbErrDocsIncomplete;

  /// No description provided for @onbReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'We\'re verifying your account'**
  String get onbReviewTitle;

  /// No description provided for @onbReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Your documents are with our team. We\'ll notify you the moment you\'re approved.'**
  String get onbReviewBody;

  /// No description provided for @onbReviewEta.
  ///
  /// In en, this message translates to:
  /// **'Usually within 1–2 business days'**
  String get onbReviewEta;

  /// No description provided for @onbProgress.
  ///
  /// In en, this message translates to:
  /// **'PROGRESS'**
  String get onbProgress;

  /// No description provided for @onbStepDetailsSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Details submitted'**
  String get onbStepDetailsSubmitted;

  /// No description provided for @onbStepDetailsSubmittedSub.
  ///
  /// In en, this message translates to:
  /// **'Store profile complete'**
  String get onbStepDetailsSubmittedSub;

  /// No description provided for @onbStepDocsReceived.
  ///
  /// In en, this message translates to:
  /// **'Documents received'**
  String get onbStepDocsReceived;

  /// No description provided for @onbStepDocsReceivedSub.
  ///
  /// In en, this message translates to:
  /// **'ID & bank details uploaded'**
  String get onbStepDocsReceivedSub;

  /// No description provided for @onbStepUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get onbStepUnderReview;

  /// No description provided for @onbStepUnderReviewSub.
  ///
  /// In en, this message translates to:
  /// **'Our team is verifying your documents'**
  String get onbStepUnderReviewSub;

  /// No description provided for @onbStepActivated.
  ///
  /// In en, this message translates to:
  /// **'Account activated'**
  String get onbStepActivated;

  /// No description provided for @onbStepActivatedSub.
  ///
  /// In en, this message translates to:
  /// **'Go live & start receiving orders'**
  String get onbStepActivatedSub;

  /// No description provided for @onbStepNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get onbStepNow;

  /// No description provided for @onbStepReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get onbStepReady;

  /// No description provided for @onbStepReviewPassed.
  ///
  /// In en, this message translates to:
  /// **'Review passed'**
  String get onbStepReviewPassed;

  /// No description provided for @onbStepReviewPassedSub.
  ///
  /// In en, this message translates to:
  /// **'Your documents are verified'**
  String get onbStepReviewPassedSub;

  /// No description provided for @onbApprovedTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re approved!'**
  String get onbApprovedTitle;

  /// No description provided for @onbApprovedBody.
  ///
  /// In en, this message translates to:
  /// **'Your store is ready to go live. Taking you there now.'**
  String get onbApprovedBody;

  /// No description provided for @onbChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get onbChecking;

  /// No description provided for @onbRefreshStatus.
  ///
  /// In en, this message translates to:
  /// **'Refresh status'**
  String get onbRefreshStatus;

  /// No description provided for @authInvalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number.'**
  String get authInvalidPhone;

  /// No description provided for @authInvalidCode.
  ///
  /// In en, this message translates to:
  /// **'That code is incorrect. Try again.'**
  String get authInvalidCode;

  /// No description provided for @authCodeExpired.
  ///
  /// In en, this message translates to:
  /// **'This code expired. Request a new one.'**
  String get authCodeExpired;

  /// No description provided for @authTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again later.'**
  String get authTooManyRequests;

  /// No description provided for @authSignInCancelled.
  ///
  /// In en, this message translates to:
  /// **'Sign-in was cancelled.'**
  String get authSignInCancelled;

  /// No description provided for @authAccountExistsDifferentCredential.
  ///
  /// In en, this message translates to:
  /// **'This account already exists with a different sign-in method.'**
  String get authAccountExistsDifferentCredential;

  /// No description provided for @authVerificationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Phone verification is unavailable right now. Please try again later.'**
  String get authVerificationUnavailable;

  /// No description provided for @authSignInUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sign-in isn\'t available right now. Please try again later.'**
  String get authSignInUnavailable;

  /// No description provided for @authFailed.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed.'**
  String get authFailed;

  /// No description provided for @authSessionInvalid.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t verify your sign-in. Please try again.'**
  String get authSessionInvalid;

  /// No description provided for @authPhoneUsedByCustomer.
  ///
  /// In en, this message translates to:
  /// **'This phone number is used for a customer account. Use a different number to register as a seller.'**
  String get authPhoneUsedByCustomer;

  /// No description provided for @authPhoneUsedByDelivery.
  ///
  /// In en, this message translates to:
  /// **'This phone number is used for a delivery account. Use a different number to register as a seller.'**
  String get authPhoneUsedByDelivery;

  /// No description provided for @authPhoneDifferentAccountType.
  ///
  /// In en, this message translates to:
  /// **'This phone number is already registered with a different account type.'**
  String get authPhoneDifferentAccountType;

  /// No description provided for @authPhoneVerificationFailed.
  ///
  /// In en, this message translates to:
  /// **'Phone verification failed.'**
  String get authPhoneVerificationFailed;

  /// No description provided for @authGoogleCancelled.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in was cancelled.'**
  String get authGoogleCancelled;

  /// No description provided for @snapFieldStock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get snapFieldStock;

  /// No description provided for @snapStockHint.
  ///
  /// In en, this message translates to:
  /// **'How many do you have?'**
  String get snapStockHint;

  /// No description provided for @snapChooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose a category'**
  String get snapChooseCategory;

  /// No description provided for @snapErrorStock.
  ///
  /// In en, this message translates to:
  /// **'Enter how many you have in stock.'**
  String get snapErrorStock;

  /// No description provided for @snapNoCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories couldn\'t load. Check your connection and try again.'**
  String get snapNoCategories;

  /// No description provided for @earnLoadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your earnings'**
  String get earnLoadFailedTitle;

  /// No description provided for @earnNet30Days.
  ///
  /// In en, this message translates to:
  /// **'Net · last 30 days'**
  String get earnNet30Days;

  /// No description provided for @earnPendingPayouts.
  ///
  /// In en, this message translates to:
  /// **'Payouts in progress'**
  String get earnPendingPayouts;

  /// No description provided for @earnClearing.
  ///
  /// In en, this message translates to:
  /// **'Clearing'**
  String get earnClearing;

  /// No description provided for @earnClearingHint.
  ///
  /// In en, this message translates to:
  /// **'Earnings become available to withdraw {days, plural, =1{1 day} other{{days} days}} after delivery.'**
  String earnClearingHint(int days);

  /// No description provided for @earnPayoutSchedule.
  ///
  /// In en, this message translates to:
  /// **'Payout schedule: {cycle}'**
  String earnPayoutSchedule(String cycle);

  /// No description provided for @earnCycleManual.
  ///
  /// In en, this message translates to:
  /// **'on request'**
  String get earnCycleManual;

  /// No description provided for @earnCycleWeekly.
  ///
  /// In en, this message translates to:
  /// **'weekly'**
  String get earnCycleWeekly;

  /// No description provided for @earnCycleBiweekly.
  ///
  /// In en, this message translates to:
  /// **'every 2 weeks'**
  String get earnCycleBiweekly;

  /// No description provided for @earnCycleMonthly.
  ///
  /// In en, this message translates to:
  /// **'monthly'**
  String get earnCycleMonthly;

  /// No description provided for @earnBelowMinimumNotice.
  ///
  /// In en, this message translates to:
  /// **'You need at least {minimum} available to withdraw.'**
  String earnBelowMinimumNotice(String minimum);

  /// No description provided for @earnNothingToWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Nothing available to withdraw yet.'**
  String get earnNothingToWithdraw;

  /// No description provided for @earnWithdrawAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available to withdraw: {available}'**
  String earnWithdrawAvailable(String available);

  /// No description provided for @earnWithdrawMinimum.
  ///
  /// In en, this message translates to:
  /// **'Minimum payout: {minimum}'**
  String earnWithdrawMinimum(String minimum);

  /// No description provided for @earnAmountBelowMinimum.
  ///
  /// In en, this message translates to:
  /// **'The minimum payout is {minimum}.'**
  String earnAmountBelowMinimum(String minimum);

  /// No description provided for @earnAmountAboveAvailable.
  ///
  /// In en, this message translates to:
  /// **'You can withdraw up to {available}.'**
  String earnAmountAboveAvailable(String available);

  /// No description provided for @earnRequestedOn.
  ///
  /// In en, this message translates to:
  /// **'Requested {date}'**
  String earnRequestedOn(String date);

  /// No description provided for @earnPaidOn.
  ///
  /// In en, this message translates to:
  /// **'Paid {date}'**
  String earnPaidOn(String date);

  /// No description provided for @earnRejectionReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String earnRejectionReason(String reason);

  /// No description provided for @earnLoadMoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load more. Tap to try again.'**
  String get earnLoadMoreFailed;

  /// No description provided for @ledgerTitle.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get ledgerTitle;

  /// No description provided for @ledgerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Every earning, reversal and payout'**
  String get ledgerSubtitle;

  /// No description provided for @ledgerEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet'**
  String get ledgerEmptyTitle;

  /// No description provided for @ledgerEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Earnings from delivered orders will appear here.'**
  String get ledgerEmptyBody;

  /// No description provided for @ledgerLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your transactions'**
  String get ledgerLoadFailed;

  /// No description provided for @ledgerTypeSale.
  ///
  /// In en, this message translates to:
  /// **'Order earning'**
  String get ledgerTypeSale;

  /// No description provided for @ledgerTypeSaleReversal.
  ///
  /// In en, this message translates to:
  /// **'Order reversed'**
  String get ledgerTypeSaleReversal;

  /// No description provided for @ledgerTypeAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Adjustment'**
  String get ledgerTypeAdjustment;

  /// No description provided for @ledgerTypePayout.
  ///
  /// In en, this message translates to:
  /// **'Payout'**
  String get ledgerTypePayout;

  /// No description provided for @ledgerTypePayoutReversal.
  ///
  /// In en, this message translates to:
  /// **'Payout returned'**
  String get ledgerTypePayoutReversal;

  /// No description provided for @ledgerOrderRef.
  ///
  /// In en, this message translates to:
  /// **'Order #{number}'**
  String ledgerOrderRef(String number);

  /// No description provided for @ledgerBalanceAfter.
  ///
  /// In en, this message translates to:
  /// **'Balance {amount}'**
  String ledgerBalanceAfter(String amount);

  /// No description provided for @revLoadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load reviews'**
  String get revLoadFailedTitle;

  /// No description provided for @revSending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get revSending;

  /// No description provided for @revNoRatingYet.
  ///
  /// In en, this message translates to:
  /// **'No rating yet'**
  String get revNoRatingYet;

  /// No description provided for @revAgoMinutesV2.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1m ago} other{{count}m ago}}'**
  String revAgoMinutesV2(int count);

  /// No description provided for @revAgoHoursV2.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1h ago} other{{count}h ago}}'**
  String revAgoHoursV2(int count);

  /// No description provided for @revAgoDaysV2.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1d ago} other{{count}d ago}}'**
  String revAgoDaysV2(int count);

  /// No description provided for @revAgoWeeksV2.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1w ago} other{{count}w ago}}'**
  String revAgoWeeksV2(int count);

  /// No description provided for @prodFilterDrafts.
  ///
  /// In en, this message translates to:
  /// **'Drafts'**
  String get prodFilterDrafts;

  /// No description provided for @prodEmptyDraftsTitle.
  ///
  /// In en, this message translates to:
  /// **'No drafts'**
  String get prodEmptyDraftsTitle;

  /// No description provided for @prodEmptyDraftsBody.
  ///
  /// In en, this message translates to:
  /// **'Products you save as drafts will appear here.'**
  String get prodEmptyDraftsBody;

  /// No description provided for @prodDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this product?'**
  String get prodDeleteTitle;

  /// No description provided for @prodDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'“{title}” will be removed from your store. This can\'t be undone.'**
  String prodDeleteBody(String title);

  /// No description provided for @prodDeleted.
  ///
  /// In en, this message translates to:
  /// **'Product deleted'**
  String get prodDeleted;

  /// No description provided for @prodDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the product. Try again.'**
  String get prodDeleteFailed;

  /// No description provided for @prodDeleteProduct.
  ///
  /// In en, this message translates to:
  /// **'Delete product'**
  String get prodDeleteProduct;

  /// No description provided for @prodMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get prodMoreActions;

  /// No description provided for @prodRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get prodRemovePhoto;

  /// No description provided for @prodUploadingPhoto.
  ///
  /// In en, this message translates to:
  /// **'Uploading photo…'**
  String get prodUploadingPhoto;

  /// No description provided for @prodPhotoPickFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open your photos. Check photo access in Settings and try again.'**
  String get prodPhotoPickFailed;

  /// No description provided for @prodPhotoUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Photo upload failed. Try again.'**
  String get prodPhotoUploadFailed;

  /// No description provided for @prodWaitForUpload.
  ///
  /// In en, this message translates to:
  /// **'Wait for the photo to finish uploading.'**
  String get prodWaitForUpload;

  /// No description provided for @prodErrorTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a title.'**
  String get prodErrorTitleRequired;

  /// No description provided for @prodErrorPriceInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid price.'**
  String get prodErrorPriceInvalid;

  /// No description provided for @prodErrorStockInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number, 0 or more.'**
  String get prodErrorStockInvalid;

  /// No description provided for @prodErrorAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount.'**
  String get prodErrorAmountInvalid;

  /// No description provided for @prodErrorFixFields.
  ///
  /// In en, this message translates to:
  /// **'Check the highlighted fields.'**
  String get prodErrorFixFields;

  /// No description provided for @prodOptionAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get prodOptionAvailable;

  /// No description provided for @prodOptionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get prodOptionUnavailable;

  /// No description provided for @prodLoadMoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load more products.'**
  String get prodLoadMoreFailed;

  /// No description provided for @snapPickFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the camera or your photos. Check permissions in Settings.'**
  String get snapPickFailed;

  /// No description provided for @snapPublishing.
  ///
  /// In en, this message translates to:
  /// **'Publishing…'**
  String get snapPublishing;

  /// No description provided for @snapAnalyzeFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t analyze the photo. Try again or choose another one.'**
  String get snapAnalyzeFailed;

  /// No description provided for @ordStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get ordStatusCancelled;

  /// No description provided for @ordStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get ordStatusRejected;

  /// No description provided for @ordStatusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get ordStatusAccepted;

  /// No description provided for @ordStatusPickedUp.
  ///
  /// In en, this message translates to:
  /// **'Picked up'**
  String get ordStatusPickedUp;

  /// No description provided for @ordStatusOnTheWay.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get ordStatusOnTheWay;

  /// No description provided for @ordStatusDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get ordStatusDelivered;

  /// No description provided for @ordMarkPreparing.
  ///
  /// In en, this message translates to:
  /// **'Start preparing'**
  String get ordMarkPreparing;

  /// No description provided for @ordMarkReadyShort.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get ordMarkReadyShort;

  /// No description provided for @ordRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject this order?'**
  String get ordRejectTitle;

  /// No description provided for @ordRejectBody.
  ///
  /// In en, this message translates to:
  /// **'The customer will be notified. Pick a reason so they know what happened.'**
  String get ordRejectBody;

  /// No description provided for @ordRejectReasonOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Items out of stock'**
  String get ordRejectReasonOutOfStock;

  /// No description provided for @ordRejectReasonTooBusy.
  ///
  /// In en, this message translates to:
  /// **'Store is too busy right now'**
  String get ordRejectReasonTooBusy;

  /// No description provided for @ordRejectReasonClosing.
  ///
  /// In en, this message translates to:
  /// **'Store is closing soon'**
  String get ordRejectReasonClosing;

  /// No description provided for @ordRejectReasonItemIssue.
  ///
  /// In en, this message translates to:
  /// **'Problem with an item or price'**
  String get ordRejectReasonItemIssue;

  /// No description provided for @ordRejectReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other reason'**
  String get ordRejectReasonOther;

  /// No description provided for @ordRejectNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note for the customer (optional)'**
  String get ordRejectNoteHint;

  /// No description provided for @ordRejectConfirm.
  ///
  /// In en, this message translates to:
  /// **'Reject order'**
  String get ordRejectConfirm;

  /// No description provided for @ordAcceptTitle.
  ///
  /// In en, this message translates to:
  /// **'How long to prepare?'**
  String get ordAcceptTitle;

  /// No description provided for @ordAcceptBody.
  ///
  /// In en, this message translates to:
  /// **'The customer sees this as the time until the order is ready.'**
  String get ordAcceptBody;

  /// No description provided for @ordPrepMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 min} other{{count} min}}'**
  String ordPrepMinutes(int count);

  /// No description provided for @ordPrepStoreDefault.
  ///
  /// In en, this message translates to:
  /// **'Your usual'**
  String get ordPrepStoreDefault;

  /// No description provided for @ordAcceptWithTime.
  ///
  /// In en, this message translates to:
  /// **'Accept · {time}'**
  String ordAcceptWithTime(String time);

  /// No description provided for @ordCallCustomer.
  ///
  /// In en, this message translates to:
  /// **'Call customer'**
  String get ordCallCustomer;

  /// No description provided for @ordCallRider.
  ///
  /// In en, this message translates to:
  /// **'Call rider'**
  String get ordCallRider;

  /// No description provided for @ordCallFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start the call'**
  String get ordCallFailed;

  /// No description provided for @ordItemNote.
  ///
  /// In en, this message translates to:
  /// **'Note: {note}'**
  String ordItemNote(String note);

  /// No description provided for @ordDeliveryNotes.
  ///
  /// In en, this message translates to:
  /// **'Delivery notes'**
  String get ordDeliveryNotes;

  /// No description provided for @ordYourEarning.
  ///
  /// In en, this message translates to:
  /// **'Your earning'**
  String get ordYourEarning;

  /// No description provided for @ordCommission.
  ///
  /// In en, this message translates to:
  /// **'Platform commission'**
  String get ordCommission;

  /// No description provided for @ordReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String ordReasonLabel(String reason);

  /// No description provided for @ordNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Order not found'**
  String get ordNotFoundTitle;

  /// No description provided for @ordNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This order may have been removed or belongs to another store.'**
  String get ordNotFoundBody;

  /// No description provided for @ordLoadOneFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this order'**
  String get ordLoadOneFailed;

  /// No description provided for @ordLoadMoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load more orders'**
  String get ordLoadMoreFailed;

  /// No description provided for @ordBrandDelivery.
  ///
  /// In en, this message translates to:
  /// **'{brand} delivery'**
  String ordBrandDelivery(String brand);

  /// No description provided for @ordRiderStatusAssigned.
  ///
  /// In en, this message translates to:
  /// **'Rider assigned'**
  String get ordRiderStatusAssigned;

  /// No description provided for @ordRiderStatusHeadingToPickup.
  ///
  /// In en, this message translates to:
  /// **'Heading to your store'**
  String get ordRiderStatusHeadingToPickup;

  /// No description provided for @ordRiderStatusAtPickup.
  ///
  /// In en, this message translates to:
  /// **'At your store'**
  String get ordRiderStatusAtPickup;

  /// No description provided for @ordRiderStatusHeadingToDropoff.
  ///
  /// In en, this message translates to:
  /// **'Heading to the customer'**
  String get ordRiderStatusHeadingToDropoff;

  /// No description provided for @ordEmptyNew.
  ///
  /// In en, this message translates to:
  /// **'No new orders right now'**
  String get ordEmptyNew;

  /// No description provided for @ordEmptyCancelled.
  ///
  /// In en, this message translates to:
  /// **'No cancelled or rejected orders'**
  String get ordEmptyCancelled;

  /// No description provided for @dashEarningsToday.
  ///
  /// In en, this message translates to:
  /// **'Earnings today'**
  String get dashEarningsToday;

  /// No description provided for @dashVerifiedStore.
  ///
  /// In en, this message translates to:
  /// **'Verified store'**
  String get dashVerifiedStore;

  /// No description provided for @notifNewOrderBodyNumber.
  ///
  /// In en, this message translates to:
  /// **'Order #{number}'**
  String notifNewOrderBodyNumber(String number);

  /// No description provided for @notifUpdatesChannelName.
  ///
  /// In en, this message translates to:
  /// **'Store updates'**
  String get notifUpdatesChannelName;

  /// No description provided for @notifUpdatesChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Order changes, payouts, reviews and other store updates'**
  String get notifUpdatesChannelDescription;

  /// No description provided for @notifOrderUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Order update'**
  String get notifOrderUpdateTitle;

  /// No description provided for @notifOrderCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'Order cancelled'**
  String get notifOrderCancelledTitle;

  /// No description provided for @notifPayoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Payout update'**
  String get notifPayoutTitle;

  /// No description provided for @notifReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'New review'**
  String get notifReviewTitle;

  /// No description provided for @common2ServerError.
  ///
  /// In en, this message translates to:
  /// **'Our server is having trouble. Please try again in a moment.'**
  String get common2ServerError;

  /// No description provided for @common2Offline.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the server. Check your connection and try again.'**
  String get common2Offline;

  /// No description provided for @common2CannotOpen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open {url}'**
  String common2CannotOpen(String url);

  /// No description provided for @common2Change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get common2Change;

  /// No description provided for @common2Remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get common2Remove;

  /// No description provided for @authSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session has ended. Please sign in again.'**
  String get authSessionExpired;

  /// No description provided for @authAccountBanned.
  ///
  /// In en, this message translates to:
  /// **'This account has been suspended. Contact support for help.'**
  String get authAccountBanned;

  /// No description provided for @uiAppTitle.
  ///
  /// In en, this message translates to:
  /// **'{app} Seller'**
  String uiAppTitle(String app);

  /// No description provided for @uiLanguageAppliedBody.
  ///
  /// In en, this message translates to:
  /// **'The app is now in {language}.'**
  String uiLanguageAppliedBody(String language);

  /// No description provided for @uiOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'Can\'t connect right now'**
  String get uiOfflineTitle;

  /// No description provided for @onbPhoneHeroTitleBrand.
  ///
  /// In en, this message translates to:
  /// **'Start selling on {app}'**
  String onbPhoneHeroTitleBrand(String app);

  /// No description provided for @onbLegalContinuePrefixBrand.
  ///
  /// In en, this message translates to:
  /// **'By continuing you agree to {app}\'s '**
  String onbLegalContinuePrefixBrand(String app);

  /// No description provided for @onbAgreePrefixBrand.
  ///
  /// In en, this message translates to:
  /// **'I agree to {app}\'s '**
  String onbAgreePrefixBrand(String app);

  /// No description provided for @onbLegalSuffixBrand.
  ///
  /// In en, this message translates to:
  /// **'.'**
  String onbLegalSuffixBrand(String app);

  /// No description provided for @onbCreateKickerBrand.
  ///
  /// In en, this message translates to:
  /// **'Welcome to {app}'**
  String onbCreateKickerBrand(String app);

  /// No description provided for @onbDocsSubtitleBrand.
  ///
  /// In en, this message translates to:
  /// **'We verify every seller to keep {app} safe. Usually reviewed within 1–2 business days.'**
  String onbDocsSubtitleBrand(String app);

  /// No description provided for @onbDocGovIdHintFull.
  ///
  /// In en, this message translates to:
  /// **'National ID, passport or driver\'s license'**
  String get onbDocGovIdHintFull;

  /// No description provided for @onbOtpResend.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get onbOtpResend;

  /// No description provided for @onbOtpResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend code in {seconds}s'**
  String onbOtpResendIn(int seconds);

  /// No description provided for @onbOtpResent.
  ///
  /// In en, this message translates to:
  /// **'We sent you a new code.'**
  String get onbOtpResent;

  /// No description provided for @onbRejectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your application needs changes'**
  String get onbRejectedTitle;

  /// No description provided for @onbRejectedReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String onbRejectedReason(String reason);

  /// No description provided for @onbRejectedBody.
  ///
  /// In en, this message translates to:
  /// **'Fix the items marked below, then submit again.'**
  String get onbRejectedBody;

  /// No description provided for @onbDocRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get onbDocRejected;

  /// No description provided for @onbDocRejectedReason.
  ///
  /// In en, this message translates to:
  /// **'Rejected: {reason}. Upload a new one.'**
  String onbDocRejectedReason(String reason);

  /// No description provided for @onbDocRejectedNoReason.
  ///
  /// In en, this message translates to:
  /// **'Rejected. Upload a new one.'**
  String get onbDocRejectedNoReason;

  /// No description provided for @onbReupload.
  ///
  /// In en, this message translates to:
  /// **'Re-upload'**
  String get onbReupload;

  /// No description provided for @onbDocInReview.
  ///
  /// In en, this message translates to:
  /// **'In review'**
  String get onbDocInReview;

  /// No description provided for @onbDocApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get onbDocApproved;

  /// No description provided for @onbUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading…'**
  String get onbUploading;

  /// No description provided for @onbDocsViewTitle.
  ///
  /// In en, this message translates to:
  /// **'Your documents'**
  String get onbDocsViewTitle;

  /// No description provided for @onbDocsViewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What you submitted for verification and where each item stands.'**
  String get onbDocsViewSubtitle;

  /// No description provided for @onbDocsLockedNote.
  ///
  /// In en, this message translates to:
  /// **'Documents can\'t be changed after approval. Contact support if something needs updating.'**
  String get onbDocsLockedNote;

  /// No description provided for @onbDocsPendingNote.
  ///
  /// In en, this message translates to:
  /// **'Your documents are being reviewed. If our team needs changes, you\'ll be able to update them here.'**
  String get onbDocsPendingNote;

  /// No description provided for @onbEditBusinessDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit business details'**
  String get onbEditBusinessDetails;

  /// No description provided for @onbReviewAutoRefresh.
  ///
  /// In en, this message translates to:
  /// **'This page updates by itself, and we\'ll notify you as soon as you\'re approved.'**
  String get onbReviewAutoRefresh;

  /// No description provided for @onbViewDocuments.
  ///
  /// In en, this message translates to:
  /// **'View submitted documents'**
  String get onbViewDocuments;

  /// No description provided for @onbSuspendedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your store is suspended'**
  String get onbSuspendedTitle;

  /// No description provided for @onbSuspendedBody.
  ///
  /// In en, this message translates to:
  /// **'While it\'s suspended you can\'t receive orders or manage your store. Contact support to find out why and how to reactivate it.'**
  String get onbSuspendedBody;

  /// No description provided for @onbEmailSupport.
  ///
  /// In en, this message translates to:
  /// **'Email support'**
  String get onbEmailSupport;

  /// No description provided for @onbCallSupport.
  ///
  /// In en, this message translates to:
  /// **'Call support'**
  String get onbCallSupport;

  /// No description provided for @onbNoSupportContact.
  ///
  /// In en, this message translates to:
  /// **'Support contact details aren\'t available right now. Please try again later.'**
  String get onbNoSupportContact;

  /// No description provided for @profBankCode.
  ///
  /// In en, this message translates to:
  /// **'Bank code (SWIFT / routing)'**
  String get profBankCode;

  /// No description provided for @profAccountNumberIban.
  ///
  /// In en, this message translates to:
  /// **'Account number or IBAN'**
  String get profAccountNumberIban;

  /// No description provided for @profAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get profAppearance;

  /// No description provided for @profAppearanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose how the app looks. System default follows your device setting.'**
  String get profAppearanceSubtitle;

  /// No description provided for @profAppearanceSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get profAppearanceSystem;

  /// No description provided for @profAppearanceLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get profAppearanceLight;

  /// No description provided for @profAppearanceDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get profAppearanceDark;

  /// No description provided for @profLogo.
  ///
  /// In en, this message translates to:
  /// **'Logo & cover photo'**
  String get profLogo;

  /// No description provided for @profUploadLogo.
  ///
  /// In en, this message translates to:
  /// **'Upload logo'**
  String get profUploadLogo;

  /// No description provided for @profAddCover.
  ///
  /// In en, this message translates to:
  /// **'Add cover photo (optional)'**
  String get profAddCover;

  /// No description provided for @profAcceptingOrders.
  ///
  /// In en, this message translates to:
  /// **'Accepting orders'**
  String get profAcceptingOrders;

  /// No description provided for @profAcceptingOrdersOn.
  ///
  /// In en, this message translates to:
  /// **'Shoppers can order from your store.'**
  String get profAcceptingOrdersOn;

  /// No description provided for @profAcceptingOrdersOff.
  ///
  /// In en, this message translates to:
  /// **'Paused — shoppers can\'t place new orders.'**
  String get profAcceptingOrdersOff;

  /// No description provided for @profPrepTime.
  ///
  /// In en, this message translates to:
  /// **'Preparation time'**
  String get profPrepTime;

  /// No description provided for @profPrepTimeHint.
  ///
  /// In en, this message translates to:
  /// **'How long you usually need before an order is ready for pickup.'**
  String get profPrepTimeHint;

  /// No description provided for @profMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String profMinutes(int minutes);

  /// No description provided for @prodOptStock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get prodOptStock;

  /// No description provided for @prodOptStockHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to not track'**
  String get prodOptStockHint;

  /// No description provided for @prodOptStockInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from 0 to 100000, or leave empty'**
  String get prodOptStockInvalid;

  /// No description provided for @prodOptOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get prodOptOutOfStock;

  /// No description provided for @prodOptStockLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String prodOptStockLeft(int count);

  /// No description provided for @hoursTitle.
  ///
  /// In en, this message translates to:
  /// **'Opening hours'**
  String get hoursTitle;

  /// No description provided for @hoursSetSwitch.
  ///
  /// In en, this message translates to:
  /// **'Set opening hours'**
  String get hoursSetSwitch;

  /// No description provided for @hoursSetSwitchOn.
  ///
  /// In en, this message translates to:
  /// **'Shoppers can order only while you\'re open.'**
  String get hoursSetSwitchOn;

  /// No description provided for @hoursSetSwitchOff.
  ///
  /// In en, this message translates to:
  /// **'Not set — your store counts as always open.'**
  String get hoursSetSwitchOff;

  /// No description provided for @hoursOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get hoursOpen;

  /// No description provided for @hoursClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get hoursClosed;

  /// No description provided for @hoursClosedAllDay.
  ///
  /// In en, this message translates to:
  /// **'Closed all day'**
  String get hoursClosedAllDay;

  /// No description provided for @hoursOpen24.
  ///
  /// In en, this message translates to:
  /// **'Open 24 hours'**
  String get hoursOpen24;

  /// No description provided for @hoursAddRange.
  ///
  /// In en, this message translates to:
  /// **'Add hours'**
  String get hoursAddRange;

  /// No description provided for @hoursRemoveRange.
  ///
  /// In en, this message translates to:
  /// **'Remove these hours'**
  String get hoursRemoveRange;

  /// No description provided for @hoursCopyToAll.
  ///
  /// In en, this message translates to:
  /// **'Copy to all days'**
  String get hoursCopyToAll;

  /// No description provided for @hoursCopiedToAll.
  ///
  /// In en, this message translates to:
  /// **'{day}\'s hours now apply to every day.'**
  String hoursCopiedToAll(String day);

  /// No description provided for @hoursOpens.
  ///
  /// In en, this message translates to:
  /// **'Opens'**
  String get hoursOpens;

  /// No description provided for @hoursCloses.
  ///
  /// In en, this message translates to:
  /// **'Closes'**
  String get hoursCloses;

  /// No description provided for @hoursRangeNextDay.
  ///
  /// In en, this message translates to:
  /// **'{range} (next day)'**
  String hoursRangeNextDay(String range);

  /// No description provided for @hoursNextDayShort.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get hoursNextDayShort;

  /// No description provided for @hoursMaxRanges.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} time ranges a day.'**
  String hoursMaxRanges(int count);

  /// No description provided for @hoursErrOverlap.
  ///
  /// In en, this message translates to:
  /// **'These hours overlap another range on this day.'**
  String get hoursErrOverlap;

  /// No description provided for @hoursErrTooMany.
  ///
  /// In en, this message translates to:
  /// **'A day can have at most {count} time ranges.'**
  String hoursErrTooMany(int count);

  /// No description provided for @hoursFixErrors.
  ///
  /// In en, this message translates to:
  /// **'Fix the highlighted hours before saving.'**
  String get hoursFixErrors;

  /// No description provided for @hoursSaved.
  ///
  /// In en, this message translates to:
  /// **'Opening hours updated.'**
  String get hoursSaved;

  /// No description provided for @hoursDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get hoursDiscardTitle;

  /// No description provided for @hoursDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'Your changes to opening hours haven\'t been saved.'**
  String get hoursDiscardBody;

  /// No description provided for @hoursDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get hoursDiscard;

  /// No description provided for @hoursKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get hoursKeepEditing;

  /// No description provided for @hoursTimezone.
  ///
  /// In en, this message translates to:
  /// **'Times are in {zone} time.'**
  String hoursTimezone(String zone);

  /// No description provided for @hoursPauseHint.
  ///
  /// In en, this message translates to:
  /// **'Pause stops new orders even during opening hours.'**
  String get hoursPauseHint;

  /// No description provided for @hoursSummaryNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set · always open'**
  String get hoursSummaryNotSet;

  /// No description provided for @hoursSummaryToday.
  ///
  /// In en, this message translates to:
  /// **'Today {hours}'**
  String hoursSummaryToday(String hours);

  /// No description provided for @hoursSummaryClosedToday.
  ///
  /// In en, this message translates to:
  /// **'Closed today'**
  String get hoursSummaryClosedToday;

  /// No description provided for @hoursSummaryClosedDays.
  ///
  /// In en, this message translates to:
  /// **'Closed {days}'**
  String hoursSummaryClosedDays(String days);

  /// No description provided for @hoursSummaryAlwaysOpen.
  ///
  /// In en, this message translates to:
  /// **'Open 24 hours, every day'**
  String get hoursSummaryAlwaysOpen;

  /// No description provided for @hoursStatusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get hoursStatusPaused;

  /// No description provided for @hoursStatusPausedBody.
  ///
  /// In en, this message translates to:
  /// **'not taking new orders'**
  String get hoursStatusPausedBody;

  /// No description provided for @hoursUntil.
  ///
  /// In en, this message translates to:
  /// **'until {time}'**
  String hoursUntil(String time);

  /// No description provided for @hoursOpensAt.
  ///
  /// In en, this message translates to:
  /// **'opens {time}'**
  String hoursOpensAt(String time);

  /// No description provided for @hoursNoSetHours.
  ///
  /// In en, this message translates to:
  /// **'no set hours'**
  String get hoursNoSetHours;

  /// No description provided for @hoursManage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get hoursManage;

  /// No description provided for @ledgerTypeRefundClawback.
  ///
  /// In en, this message translates to:
  /// **'Refund to customer'**
  String get ledgerTypeRefundClawback;

  /// No description provided for @ledgerRefundOf.
  ///
  /// In en, this message translates to:
  /// **'Your share of a {amount} refund'**
  String ledgerRefundOf(String amount);

  /// No description provided for @ledgerSubtitleWithRefunds.
  ///
  /// In en, this message translates to:
  /// **'Every earning, refund, reversal and payout'**
  String get ledgerSubtitleWithRefunds;

  /// No description provided for @ordMoneyCustomerPaid.
  ///
  /// In en, this message translates to:
  /// **'Customer paid'**
  String get ordMoneyCustomerPaid;

  /// No description provided for @ordMoneyYourPayout.
  ///
  /// In en, this message translates to:
  /// **'Your payout'**
  String get ordMoneyYourPayout;

  /// No description provided for @ordMoneyPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get ordMoneyPayment;

  /// No description provided for @ordMoneyRefundedFull.
  ///
  /// In en, this message translates to:
  /// **'Refunded to customer'**
  String get ordMoneyRefundedFull;

  /// No description provided for @ordMoneyRefundedPartly.
  ///
  /// In en, this message translates to:
  /// **'Partly refunded to customer'**
  String get ordMoneyRefundedPartly;

  /// No description provided for @ordMoneyStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get ordMoneyStatusPaid;

  /// No description provided for @ordMoneyStatusRefunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get ordMoneyStatusRefunded;

  /// No description provided for @ordMoneyStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get ordMoneyStatusFailed;

  /// No description provided for @ordMoneyStatusCollect.
  ///
  /// In en, this message translates to:
  /// **'Collect on delivery'**
  String get ordMoneyStatusCollect;

  /// No description provided for @ordMoneyStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Awaiting payment'**
  String get ordMoneyStatusPending;

  /// No description provided for @ordMoneyFundedByYou.
  ///
  /// In en, this message translates to:
  /// **'Funded by you'**
  String get ordMoneyFundedByYou;

  /// No description provided for @ordMoneyFundedByPlatform.
  ///
  /// In en, this message translates to:
  /// **'Funded by the platform'**
  String get ordMoneyFundedByPlatform;

  /// No description provided for @ordMoneyCofunded.
  ///
  /// In en, this message translates to:
  /// **'Co-funded'**
  String get ordMoneyCofunded;

  /// No description provided for @ordMoneyNotEarned.
  ///
  /// In en, this message translates to:
  /// **'Not earned'**
  String get ordMoneyNotEarned;

  /// No description provided for @ordMoneyNotEarnedRejected.
  ///
  /// In en, this message translates to:
  /// **'You rejected this order, so nothing is credited to you.'**
  String get ordMoneyNotEarnedRejected;

  /// No description provided for @ordMoneyNotEarnedCancelled.
  ///
  /// In en, this message translates to:
  /// **'This order was cancelled, so nothing is credited to you.'**
  String get ordMoneyNotEarnedCancelled;

  /// No description provided for @ordMoneyItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get ordMoneyItems;

  /// No description provided for @ordMoneyShopDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount funded by you'**
  String get ordMoneyShopDiscount;

  /// No description provided for @ordMoneyCommissionRate.
  ///
  /// In en, this message translates to:
  /// **'Commission ({rate}%)'**
  String ordMoneyCommissionRate(String rate);

  /// No description provided for @ordMoneyRefundShare.
  ///
  /// In en, this message translates to:
  /// **'Refund taken from your earnings'**
  String get ordMoneyRefundShare;

  /// No description provided for @ordMoneyAfterRefunds.
  ///
  /// In en, this message translates to:
  /// **'Payout after refunds'**
  String get ordMoneyAfterRefunds;

  /// No description provided for @ordMoneyPlatformNote.
  ///
  /// In en, this message translates to:
  /// **'The platform paid {amount} of the discount, and the delivery fee goes to delivery — neither comes out of your payout.'**
  String ordMoneyPlatformNote(String amount);

  /// No description provided for @ordMoneyDeliveryNote.
  ///
  /// In en, this message translates to:
  /// **'The delivery fee goes to delivery and is not part of your payout.'**
  String get ordMoneyDeliveryNote;

  /// No description provided for @ordTlTitle.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get ordTlTitle;

  /// No description provided for @ordTlPlaced.
  ///
  /// In en, this message translates to:
  /// **'Order placed'**
  String get ordTlPlaced;

  /// No description provided for @ordTlAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get ordTlAccepted;

  /// No description provided for @ordTlReady.
  ///
  /// In en, this message translates to:
  /// **'Ready for pickup'**
  String get ordTlReady;

  /// No description provided for @ordTlPickedUp.
  ///
  /// In en, this message translates to:
  /// **'Picked up by rider'**
  String get ordTlPickedUp;

  /// No description provided for @ordTlDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get ordTlDelivered;

  /// No description provided for @ordTlCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get ordTlCancelled;

  /// No description provided for @ordTlRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get ordTlRejected;

  /// No description provided for @ordTlPrepTook.
  ///
  /// In en, this message translates to:
  /// **'Prepared in {minutes} min'**
  String ordTlPrepTook(int minutes);

  /// No description provided for @ordPrepCustom.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get ordPrepCustom;

  /// No description provided for @ordPrepCustomHint.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get ordPrepCustomHint;

  /// No description provided for @ordPrepCustomSuffix.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get ordPrepCustomSuffix;

  /// No description provided for @ordPrepCustomInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 1 to {max} minutes'**
  String ordPrepCustomInvalid(int max);

  /// No description provided for @alarmChannelName.
  ///
  /// In en, this message translates to:
  /// **'New order alarm'**
  String get alarmChannelName;

  /// No description provided for @alarmChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Loud, repeating alert for new orders'**
  String get alarmChannelDescription;

  /// No description provided for @alarmNewOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'New order!'**
  String get alarmNewOrderTitle;

  /// No description provided for @alarmNewOrdersTitle.
  ///
  /// In en, this message translates to:
  /// **'{count} new orders!'**
  String alarmNewOrdersTitle(int count);

  /// No description provided for @alarmBody.
  ///
  /// In en, this message translates to:
  /// **'A customer is waiting. Accept or reject it to stop the alarm.'**
  String get alarmBody;

  /// No description provided for @alarmOpenOrder.
  ///
  /// In en, this message translates to:
  /// **'Open order'**
  String get alarmOpenOrder;

  /// No description provided for @alarmSilence.
  ///
  /// In en, this message translates to:
  /// **'Silence'**
  String get alarmSilence;

  /// No description provided for @alarmSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Order alarm'**
  String get alarmSettingsTitle;

  /// No description provided for @alarmSettingsIntro.
  ///
  /// In en, this message translates to:
  /// **'How the app alerts you to new orders while it is open.'**
  String get alarmSettingsIntro;

  /// No description provided for @alarmSettingsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Ring for new orders'**
  String get alarmSettingsEnabled;

  /// No description provided for @alarmSettingsEnabledBody.
  ///
  /// In en, this message translates to:
  /// **'Plays a loud, repeating sound with a full-screen alert until you accept, reject or open the order.'**
  String get alarmSettingsEnabledBody;

  /// No description provided for @alarmSettingsSound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get alarmSettingsSound;

  /// No description provided for @alarmSoundBell.
  ///
  /// In en, this message translates to:
  /// **'Loud bell'**
  String get alarmSoundBell;

  /// No description provided for @alarmSoundChime.
  ///
  /// In en, this message translates to:
  /// **'Chime'**
  String get alarmSoundChime;

  /// No description provided for @alarmSettingsVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get alarmSettingsVolume;

  /// No description provided for @alarmSettingsTest.
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get alarmSettingsTest;

  /// No description provided for @alarmSettingsVibrate.
  ///
  /// In en, this message translates to:
  /// **'Vibrate'**
  String get alarmSettingsVibrate;

  /// No description provided for @alarmSettingsKeepAwake.
  ///
  /// In en, this message translates to:
  /// **'Keep screen on while open'**
  String get alarmSettingsKeepAwake;

  /// No description provided for @alarmSettingsKeepAwakeBody.
  ///
  /// In en, this message translates to:
  /// **'The screen stays on while your store is taking orders and the app is open.'**
  String get alarmSettingsKeepAwakeBody;

  /// No description provided for @alarmSettingsBackgroundNote.
  ///
  /// In en, this message translates to:
  /// **'When the app is closed, new orders arrive as notifications. Keep notifications allowed for this app so you never miss one.'**
  String get alarmSettingsBackgroundNote;

  /// No description provided for @busyButton.
  ///
  /// In en, this message translates to:
  /// **'Busy?'**
  String get busyButton;

  /// No description provided for @busyBadge.
  ///
  /// In en, this message translates to:
  /// **'+{minutes} min'**
  String busyBadge(int minutes);

  /// No description provided for @busyTitle.
  ///
  /// In en, this message translates to:
  /// **'Too busy right now?'**
  String get busyTitle;

  /// No description provided for @busyBody.
  ///
  /// In en, this message translates to:
  /// **'Take a short break from new orders or give yourself more prep time. Both end by themselves.'**
  String get busyBody;

  /// No description provided for @busySwitchOff.
  ///
  /// In en, this message translates to:
  /// **'Your store is paused in store settings. Turn orders back on there.'**
  String get busySwitchOff;

  /// No description provided for @busyPausedUntil.
  ///
  /// In en, this message translates to:
  /// **'Paused · back at {time}'**
  String busyPausedUntil(String time);

  /// No description provided for @busyResumeNow.
  ///
  /// In en, this message translates to:
  /// **'Resume now'**
  String get busyResumeNow;

  /// No description provided for @busyPauseHeader.
  ///
  /// In en, this message translates to:
  /// **'Pause new orders for'**
  String get busyPauseHeader;

  /// No description provided for @busyPauseMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String busyPauseMinutes(int minutes);

  /// No description provided for @busyPauseTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Until tomorrow\'s opening'**
  String get busyPauseTomorrow;

  /// No description provided for @busyPrepTitle.
  ///
  /// In en, this message translates to:
  /// **'Busy mode'**
  String get busyPrepTitle;

  /// No description provided for @busyPrepBody.
  ///
  /// In en, this message translates to:
  /// **'Add 15 minutes to your prep time for the next hour.'**
  String get busyPrepBody;

  /// No description provided for @busyPrepActive.
  ///
  /// In en, this message translates to:
  /// **'+{minutes} min prep time until {time}'**
  String busyPrepActive(int minutes, String time);

  /// No description provided for @busyPrepStart.
  ///
  /// In en, this message translates to:
  /// **'+15 min'**
  String get busyPrepStart;

  /// No description provided for @busyPrepEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get busyPrepEnd;

  /// No description provided for @insTitle.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get insTitle;

  /// No description provided for @insEntryBody.
  ///
  /// In en, this message translates to:
  /// **'Sales, best sellers and busy times'**
  String get insEntryBody;

  /// No description provided for @insRangeToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get insRangeToday;

  /// No description provided for @insRange7d.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get insRange7d;

  /// No description provided for @insRange30d.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get insRange30d;

  /// No description provided for @insRangeCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get insRangeCustom;

  /// No description provided for @insRangeTooLong.
  ///
  /// In en, this message translates to:
  /// **'Choose a range of at most 92 days'**
  String get insRangeTooLong;

  /// No description provided for @insSales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get insSales;

  /// No description provided for @insOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get insOrders;

  /// No description provided for @insAvgOrder.
  ///
  /// In en, this message translates to:
  /// **'Average order'**
  String get insAvgOrder;

  /// No description provided for @insEarnings.
  ///
  /// In en, this message translates to:
  /// **'Your earnings'**
  String get insEarnings;

  /// No description provided for @insSalesByDay.
  ///
  /// In en, this message translates to:
  /// **'Sales by day'**
  String get insSalesByDay;

  /// No description provided for @insOrdersByHour.
  ///
  /// In en, this message translates to:
  /// **'Orders by hour'**
  String get insOrdersByHour;

  /// No description provided for @insBestDay.
  ///
  /// In en, this message translates to:
  /// **'Best day: {day} · {amount}'**
  String insBestDay(String day, String amount);

  /// No description provided for @insOrdersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 order} other{{count} orders}}'**
  String insOrdersCount(int count);

  /// No description provided for @insOperations.
  ///
  /// In en, this message translates to:
  /// **'Operations'**
  String get insOperations;

  /// No description provided for @insAcceptance.
  ///
  /// In en, this message translates to:
  /// **'Acceptance rate'**
  String get insAcceptance;

  /// No description provided for @insPrepTime.
  ///
  /// In en, this message translates to:
  /// **'Average prep time'**
  String get insPrepTime;

  /// No description provided for @insMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String insMinutes(int minutes);

  /// No description provided for @insCancellation.
  ///
  /// In en, this message translates to:
  /// **'Cancelled or rejected'**
  String get insCancellation;

  /// No description provided for @insOrdersPlaced.
  ///
  /// In en, this message translates to:
  /// **'Orders received'**
  String get insOrdersPlaced;

  /// No description provided for @insBusyTimes.
  ///
  /// In en, this message translates to:
  /// **'Busy times'**
  String get insBusyTimes;

  /// No description provided for @insTopItems.
  ///
  /// In en, this message translates to:
  /// **'Best sellers'**
  String get insTopItems;

  /// No description provided for @insSoldQty.
  ///
  /// In en, this message translates to:
  /// **'{qty} sold'**
  String insSoldQty(int qty);

  /// No description provided for @insRatings.
  ///
  /// In en, this message translates to:
  /// **'Ratings'**
  String get insRatings;

  /// No description provided for @insReviewCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 review} other{{count} reviews}}'**
  String insReviewCount(int count);

  /// No description provided for @insNoSales.
  ///
  /// In en, this message translates to:
  /// **'No sales in this period.'**
  String get insNoSales;

  /// No description provided for @insNoReviews.
  ///
  /// In en, this message translates to:
  /// **'No reviews in this period.'**
  String get insNoReviews;

  /// No description provided for @insEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to show yet'**
  String get insEmptyTitle;

  /// No description provided for @insEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Figures appear here once orders come in for this period.'**
  String get insEmptyBody;

  /// No description provided for @insLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load insights'**
  String get insLoadFailed;

  /// No description provided for @accountDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDeleteTitle;

  /// No description provided for @accountDeleteIntro.
  ///
  /// In en, this message translates to:
  /// **'Your account is deleted {days} days after you confirm. Until then you can sign in and cancel.'**
  String accountDeleteIntro(int days);

  /// No description provided for @accountDeleteIntroNow.
  ///
  /// In en, this message translates to:
  /// **'Your account is deleted shortly after you confirm.'**
  String get accountDeleteIntroNow;

  /// No description provided for @accountDeleteWhatGoes.
  ///
  /// In en, this message translates to:
  /// **'What we delete'**
  String get accountDeleteWhatGoes;

  /// No description provided for @accountDeleteWhatStays.
  ///
  /// In en, this message translates to:
  /// **'What we keep'**
  String get accountDeleteWhatStays;

  /// No description provided for @accountDeleteBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish these first'**
  String get accountDeleteBlockedTitle;

  /// No description provided for @accountDeleteWalletWarning.
  ///
  /// In en, this message translates to:
  /// **'Your wallet still has {amount}. Deleting your account gives it up, and it can\'t be refunded afterwards.'**
  String accountDeleteWalletWarning(String amount);

  /// No description provided for @accountDeleteWalletConsent.
  ///
  /// In en, this message translates to:
  /// **'I understand I lose my wallet balance'**
  String get accountDeleteWalletConsent;

  /// No description provided for @accountDeleteReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Why are you leaving? (optional)'**
  String get accountDeleteReasonLabel;

  /// No description provided for @accountDeleteTypeToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Type {word} to confirm'**
  String accountDeleteTypeToConfirm(String word);

  /// No description provided for @accountDeleteConfirmWord.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get accountDeleteConfirmWord;

  /// No description provided for @accountDeleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get accountDeleteButton;

  /// No description provided for @accountDeleteCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm it\'s you'**
  String get accountDeleteCodeTitle;

  /// No description provided for @accountDeleteCodeBody.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code we sent to {phone}.'**
  String accountDeleteCodeBody(String phone);

  /// No description provided for @accountDeleteCodeButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm and delete'**
  String get accountDeleteCodeButton;

  /// No description provided for @accountDeletePendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Deletion scheduled'**
  String get accountDeletePendingTitle;

  /// No description provided for @accountDeletePendingBody.
  ///
  /// In en, this message translates to:
  /// **'Your account will be deleted on {date}. You can still change your mind until then.'**
  String accountDeletePendingBody(String date);

  /// No description provided for @accountDeleteCancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel deletion'**
  String get accountDeleteCancelButton;

  /// No description provided for @accountDeleteCancelled.
  ///
  /// In en, this message translates to:
  /// **'Deletion cancelled. Your account stays active.'**
  String get accountDeleteCancelled;

  /// No description provided for @accountDeleteScheduledToast.
  ///
  /// In en, this message translates to:
  /// **'Your account will be deleted on {date}. Sign in before then to cancel.'**
  String accountDeleteScheduledToast(String date);

  /// No description provided for @accountDeleteReauthNeeded.
  ///
  /// In en, this message translates to:
  /// **'Confirm it\'s you by signing in again.'**
  String get accountDeleteReauthNeeded;

  /// No description provided for @accountDeletePromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Your account is scheduled for deletion'**
  String get accountDeletePromptTitle;

  /// No description provided for @accountDeletePromptBody.
  ///
  /// In en, this message translates to:
  /// **'It will be deleted on {date}. Do you want to keep it?'**
  String accountDeletePromptBody(String date);

  /// No description provided for @accountDeleteKeepButton.
  ///
  /// In en, this message translates to:
  /// **'Keep my account'**
  String get accountDeleteKeepButton;

  /// No description provided for @accountDeleteContinueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue with deletion'**
  String get accountDeleteContinueButton;

  /// No description provided for @accountDeleteLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your account details. Check your connection and try again.'**
  String get accountDeleteLoadFailed;

  /// No description provided for @accountDeleteWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get accountDeleteWalletTitle;

  /// No description provided for @profDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get profDeleteAccount;

  /// No description provided for @authPhoneInUseOtherAccount.
  ///
  /// In en, this message translates to:
  /// **'This phone number belongs to another account that signs in a different way. Sign in that way, or use another number.'**
  String get authPhoneInUseOtherAccount;

  /// No description provided for @authEmailInUseOtherAccount.
  ///
  /// In en, this message translates to:
  /// **'This email belongs to another account that signs in a different way. Sign in with that method (for example your phone number) instead.'**
  String get authEmailInUseOtherAccount;

  /// No description provided for @pushPrimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Don\'t miss new orders'**
  String get pushPrimerTitle;

  /// No description provided for @pushPrimerBody.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications so new orders reach you even when the app is closed. Customers are waiting on you to accept them.'**
  String get pushPrimerBody;

  /// No description provided for @pushPrimerAllow.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications'**
  String get pushPrimerAllow;

  /// No description provided for @pushPrimerLater.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get pushPrimerLater;

  /// No description provided for @bankStatusVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get bankStatusVerified;

  /// No description provided for @bankStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending review'**
  String get bankStatusPending;

  /// No description provided for @bankStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get bankStatusRejected;

  /// No description provided for @bankFirstNotice.
  ///
  /// In en, this message translates to:
  /// **'Add the account your payouts should go to. We verify it before the first payout.'**
  String get bankFirstNotice;

  /// No description provided for @bankPendingNotice.
  ///
  /// In en, this message translates to:
  /// **'We\'re verifying this account. You can request payouts once it\'s verified.'**
  String get bankPendingNotice;

  /// No description provided for @bankRejectedNotice.
  ///
  /// In en, this message translates to:
  /// **'This account couldn\'t be verified. Check the details and save them again.'**
  String get bankRejectedNotice;

  /// No description provided for @bankReverifyNotice.
  ///
  /// In en, this message translates to:
  /// **'Changing these details sends the account back for verification. Payouts pause until it\'s verified again.'**
  String get bankReverifyNotice;

  /// No description provided for @bankSavedReverify.
  ///
  /// In en, this message translates to:
  /// **'Saved. Your new account will be verified before the next payout.'**
  String get bankSavedReverify;

  /// No description provided for @earnNoBankNotice.
  ///
  /// In en, this message translates to:
  /// **'Add a bank account to withdraw'**
  String get earnNoBankNotice;

  /// No description provided for @earnBankPendingNotice.
  ///
  /// In en, this message translates to:
  /// **'Your bank account is being verified — withdrawals open once it\'s verified'**
  String get earnBankPendingNotice;

  /// No description provided for @earnBankRejectedNotice.
  ///
  /// In en, this message translates to:
  /// **'Your bank account couldn\'t be verified — update it to withdraw'**
  String get earnBankRejectedNotice;

  /// No description provided for @earnRefunds30Days.
  ///
  /// In en, this message translates to:
  /// **'Refunds taken back · last 30 days'**
  String get earnRefunds30Days;

  /// No description provided for @helpSection.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get helpSection;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & support'**
  String get helpSupport;

  /// No description provided for @helpBody.
  ///
  /// In en, this message translates to:
  /// **'Questions about orders, payouts or your store? Get in touch.'**
  String get helpBody;

  /// No description provided for @helpTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of service'**
  String get helpTerms;

  /// No description provided for @helpPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get helpPrivacy;

  /// No description provided for @quickAvailableLabel.
  ///
  /// In en, this message translates to:
  /// **'Available to order'**
  String get quickAvailableLabel;

  /// No description provided for @quickBackAt.
  ///
  /// In en, this message translates to:
  /// **'Sold out · back {time}'**
  String quickBackAt(String time);

  /// No description provided for @quickSoldOutBadge.
  ///
  /// In en, this message translates to:
  /// **'Sold out'**
  String get quickSoldOutBadge;

  /// No description provided for @quickLockedBadge.
  ///
  /// In en, this message translates to:
  /// **'Taken off sale'**
  String get quickLockedBadge;

  /// No description provided for @quickLockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Taken off sale by the platform'**
  String get quickLockedTitle;

  /// No description provided for @quickLockedBody.
  ///
  /// In en, this message translates to:
  /// **'The platform took this product off sale. You can still edit it, but only support can put it back on sale.'**
  String get quickLockedBody;

  /// No description provided for @quickLockedReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}. Contact support to put it back on sale.'**
  String quickLockedReason(String reason);

  /// No description provided for @quickMarkSoldOut.
  ///
  /// In en, this message translates to:
  /// **'Mark sold out'**
  String get quickMarkSoldOut;

  /// No description provided for @quickMarkSoldOutBody.
  ///
  /// In en, this message translates to:
  /// **'Until you switch it back on'**
  String get quickMarkSoldOutBody;

  /// No description provided for @quickSoldOutToday.
  ///
  /// In en, this message translates to:
  /// **'Sold out until tomorrow'**
  String get quickSoldOutToday;

  /// No description provided for @quickSoldOutTodayBody.
  ///
  /// In en, this message translates to:
  /// **'Comes back by itself when you open tomorrow'**
  String get quickSoldOutTodayBody;

  /// No description provided for @quickMarkAvailable.
  ///
  /// In en, this message translates to:
  /// **'Mark available'**
  String get quickMarkAvailable;

  /// No description provided for @quickOptionOn.
  ///
  /// In en, this message translates to:
  /// **'Option available'**
  String get quickOptionOn;

  /// No description provided for @quickOptionOff.
  ///
  /// In en, this message translates to:
  /// **'Option sold out'**
  String get quickOptionOff;

  /// No description provided for @quickRestockTitle.
  ///
  /// In en, this message translates to:
  /// **'Put it back on sale?'**
  String get quickRestockTitle;

  /// No description provided for @quickRestockBody.
  ///
  /// In en, this message translates to:
  /// **'You added stock to a product that\'s marked out of stock. Set it to Active so customers can order it again.'**
  String get quickRestockBody;

  /// No description provided for @quickRestockKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep out of stock'**
  String get quickRestockKeep;

  /// No description provided for @quickRestockActivate.
  ///
  /// In en, this message translates to:
  /// **'Set active'**
  String get quickRestockActivate;

  /// No description provided for @quickSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search products or SKU'**
  String get quickSearchHint;

  /// No description provided for @quickSearchEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No matching products'**
  String get quickSearchEmptyTitle;

  /// No description provided for @quickSearchEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try another name or SKU.'**
  String get quickSearchEmptyBody;

  /// No description provided for @quickStockUntracked.
  ///
  /// In en, this message translates to:
  /// **'Stock not tracked'**
  String get quickStockUntracked;

  /// No description provided for @quickTrackStock.
  ///
  /// In en, this message translates to:
  /// **'Track stock'**
  String get quickTrackStock;

  /// No description provided for @quickTrackStockOn.
  ///
  /// In en, this message translates to:
  /// **'Sells out automatically when the count reaches zero.'**
  String get quickTrackStockOn;

  /// No description provided for @quickTrackStockOff.
  ///
  /// In en, this message translates to:
  /// **'No count kept — it stays available until you mark it sold out.'**
  String get quickTrackStockOff;

  /// No description provided for @zoneInside.
  ///
  /// In en, this message translates to:
  /// **'Delivery zone: {zone}'**
  String zoneInside(String zone);

  /// No description provided for @zoneOutside.
  ///
  /// In en, this message translates to:
  /// **'This address is outside our delivery zones, so customers may not see your store yet.'**
  String get zoneOutside;

  /// No description provided for @engRevMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get engRevMore;

  /// No description provided for @engRevReport.
  ///
  /// In en, this message translates to:
  /// **'Report review'**
  String get engRevReport;

  /// No description provided for @engRevReported.
  ///
  /// In en, this message translates to:
  /// **'Reported'**
  String get engRevReported;

  /// No description provided for @engRevHiddenByTeam.
  ///
  /// In en, this message translates to:
  /// **'Hidden by our team — customers don\'t see it and it doesn\'t count towards your rating.'**
  String get engRevHiddenByTeam;

  /// No description provided for @engRevReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report this review'**
  String get engRevReportTitle;

  /// No description provided for @engRevReportBody.
  ///
  /// In en, this message translates to:
  /// **'Our team checks every report. Reviews that break the rules are hidden.'**
  String get engRevReportBody;

  /// No description provided for @engRevReportNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add details for our team (optional)'**
  String get engRevReportNoteHint;

  /// No description provided for @engRevReportSend.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get engRevReportSend;

  /// No description provided for @engRevReportedTitle.
  ///
  /// In en, this message translates to:
  /// **'Report sent'**
  String get engRevReportedTitle;

  /// No description provided for @engRevReportedBody.
  ///
  /// In en, this message translates to:
  /// **'Thanks — our team will review it.'**
  String get engRevReportedBody;

  /// No description provided for @engRevReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam or advertising'**
  String get engRevReasonSpam;

  /// No description provided for @engRevReasonOffensive.
  ///
  /// In en, this message translates to:
  /// **'Offensive or abusive'**
  String get engRevReasonOffensive;

  /// No description provided for @engRevReasonFake.
  ///
  /// In en, this message translates to:
  /// **'Fake or misleading'**
  String get engRevReasonFake;

  /// No description provided for @engRevReasonIrrelevant.
  ///
  /// In en, this message translates to:
  /// **'Not about my store or products'**
  String get engRevReasonIrrelevant;

  /// No description provided for @engRevReasonPersonalInfo.
  ///
  /// In en, this message translates to:
  /// **'Shares personal information'**
  String get engRevReasonPersonalInfo;

  /// No description provided for @engRevReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get engRevReasonOther;

  /// No description provided for @rxAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get rxAdd;

  /// No description provided for @rxAddUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Add a medicine you can\'t supply'**
  String get rxAddUnavailable;

  /// No description provided for @rxAlreadyVerified.
  ///
  /// In en, this message translates to:
  /// **'This prescription is already verified. Accept the order from Orders.'**
  String get rxAlreadyVerified;

  /// No description provided for @rxApprove.
  ///
  /// In en, this message translates to:
  /// **'Prescription OK'**
  String get rxApprove;

  /// No description provided for @rxApprovedBefore.
  ///
  /// In en, this message translates to:
  /// **'Approved before'**
  String get rxApprovedBefore;

  /// No description provided for @rxBuildQuote.
  ///
  /// In en, this message translates to:
  /// **'Build a quote'**
  String get rxBuildQuote;

  /// No description provided for @rxCurrentQuote.
  ///
  /// In en, this message translates to:
  /// **'Current quote'**
  String get rxCurrentQuote;

  /// No description provided for @rxDeskTitle.
  ///
  /// In en, this message translates to:
  /// **'Prescriptions'**
  String get rxDeskTitle;

  /// No description provided for @rxEmptyQuoted.
  ///
  /// In en, this message translates to:
  /// **'Quotes you send appear here.'**
  String get rxEmptyQuoted;

  /// No description provided for @rxEmptyRequests.
  ///
  /// In en, this message translates to:
  /// **'No quote requests right now.'**
  String get rxEmptyRequests;

  /// No description provided for @rxEmptyVerify.
  ///
  /// In en, this message translates to:
  /// **'No orders waiting for a prescription check.'**
  String get rxEmptyVerify;

  /// No description provided for @rxInsteadOf.
  ///
  /// In en, this message translates to:
  /// **'Instead of {name}'**
  String rxInsteadOf(String name);

  /// No description provided for @rxLess.
  ///
  /// In en, this message translates to:
  /// **'One less'**
  String get rxLess;

  /// No description provided for @rxLineUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get rxLineUnavailable;

  /// No description provided for @rxMarkSubstitute.
  ///
  /// In en, this message translates to:
  /// **'Substitute for…'**
  String get rxMarkSubstitute;

  /// No description provided for @rxMore.
  ///
  /// In en, this message translates to:
  /// **'One more'**
  String get rxMore;

  /// No description provided for @rxNearbyBadge.
  ///
  /// In en, this message translates to:
  /// **'Nearby'**
  String get rxNearbyBadge;

  /// No description provided for @rxNewBadge.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get rxNewBadge;

  /// No description provided for @rxNewQuote.
  ///
  /// In en, this message translates to:
  /// **'Send a new quote'**
  String get rxNewQuote;

  /// No description provided for @rxNoFiles.
  ///
  /// In en, this message translates to:
  /// **'No pages uploaded.'**
  String get rxNoFiles;

  /// No description provided for @rxNoLongerPending.
  ///
  /// In en, this message translates to:
  /// **'This prescription no longer needs action.'**
  String get rxNoLongerPending;

  /// No description provided for @rxNotSubstitute.
  ///
  /// In en, this message translates to:
  /// **'Not a substitute'**
  String get rxNotSubstitute;

  /// No description provided for @rxOpenPage.
  ///
  /// In en, this message translates to:
  /// **'Open page {number}'**
  String rxOpenPage(int number);

  /// No description provided for @rxOrderItems.
  ///
  /// In en, this message translates to:
  /// **'Items in the order'**
  String get rxOrderItems;

  /// No description provided for @rxOrderPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'Prescription'**
  String get rxOrderPrescriptions;

  /// No description provided for @rxOrderRejected.
  ///
  /// In en, this message translates to:
  /// **'Order rejected. The customer is refunded.'**
  String get rxOrderRejected;

  /// No description provided for @rxPatientAge.
  ///
  /// In en, this message translates to:
  /// **'{years} yrs'**
  String rxPatientAge(int years);

  /// No description provided for @rxPatientCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get rxPatientCustomer;

  /// No description provided for @rxProductRequires.
  ///
  /// In en, this message translates to:
  /// **'Prescription required'**
  String get rxProductRequires;

  /// No description provided for @rxProductRequiresHelp.
  ///
  /// In en, this message translates to:
  /// **'Customers must attach a prescription, and you check it before accepting the order.'**
  String get rxProductRequiresHelp;

  /// No description provided for @rxQuoteAcceptedBadge.
  ///
  /// In en, this message translates to:
  /// **'Ordered'**
  String get rxQuoteAcceptedBadge;

  /// No description provided for @rxQuoteDeclinedBadge.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get rxQuoteDeclinedBadge;

  /// No description provided for @rxQuoteExpiredBadge.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get rxQuoteExpiredBadge;

  /// No description provided for @rxQuoteNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Note for the customer (optional)'**
  String get rxQuoteNotesHint;

  /// No description provided for @rxQuoteSent.
  ///
  /// In en, this message translates to:
  /// **'Quote sent to the customer.'**
  String get rxQuoteSent;

  /// No description provided for @rxQuoteSentBadge.
  ///
  /// In en, this message translates to:
  /// **'Quote sent'**
  String get rxQuoteSentBadge;

  /// No description provided for @rxReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get rxReject;

  /// No description provided for @rxRejectAlsoPrescription.
  ///
  /// In en, this message translates to:
  /// **'The prescription is rejected too and the customer is asked to upload it again.'**
  String get rxRejectAlsoPrescription;

  /// No description provided for @rxRejectConfirm.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get rxRejectConfirm;

  /// No description provided for @rxRejectNote.
  ///
  /// In en, this message translates to:
  /// **'Note for the customer (optional)'**
  String get rxRejectNote;

  /// No description provided for @rxRejectNoteRequired.
  ///
  /// In en, this message translates to:
  /// **'Say why (required)'**
  String get rxRejectNoteRequired;

  /// No description provided for @rxRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Why are you rejecting it?'**
  String get rxRejectTitle;

  /// No description provided for @rxRejectedBadge.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rxRejectedBadge;

  /// No description provided for @rxRemoveLine.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get rxRemoveLine;

  /// No description provided for @rxRequestRejected.
  ///
  /// In en, this message translates to:
  /// **'Prescription rejected. The customer is asked to upload it again.'**
  String get rxRequestRejected;

  /// No description provided for @rxRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Prescription #{id}'**
  String rxRequestTitle(int id);

  /// No description provided for @rxSearchProducts.
  ///
  /// In en, this message translates to:
  /// **'Search your products'**
  String get rxSearchProducts;

  /// No description provided for @rxSendQuote.
  ///
  /// In en, this message translates to:
  /// **'Send quote'**
  String get rxSendQuote;

  /// No description provided for @rxSendQuoteTotal.
  ///
  /// In en, this message translates to:
  /// **'Send quote · {total}'**
  String rxSendQuoteTotal(String total);

  /// No description provided for @rxSubstituteFor.
  ///
  /// In en, this message translates to:
  /// **'Replaces which prescribed medicine?'**
  String get rxSubstituteFor;

  /// No description provided for @rxSubstituteHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Augmentin 625'**
  String get rxSubstituteHint;

  /// No description provided for @rxTabQuoted.
  ///
  /// In en, this message translates to:
  /// **'Quoted'**
  String get rxTabQuoted;

  /// No description provided for @rxTabRequests.
  ///
  /// In en, this message translates to:
  /// **'Quote requests'**
  String get rxTabRequests;

  /// No description provided for @rxTabVerify.
  ///
  /// In en, this message translates to:
  /// **'To verify'**
  String get rxTabVerify;

  /// No description provided for @rxUnavailableHint.
  ///
  /// In en, this message translates to:
  /// **'Medicine name'**
  String get rxUnavailableHint;

  /// No description provided for @rxVerified.
  ///
  /// In en, this message translates to:
  /// **'Prescription verified. You can accept the order now.'**
  String get rxVerified;

  /// No description provided for @rxVerifiedBadge.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get rxVerifiedBadge;

  /// No description provided for @rxVerifyBadge.
  ///
  /// In en, this message translates to:
  /// **'Check prescription'**
  String get rxVerifyBadge;

  /// No description provided for @rxVerifyCta.
  ///
  /// In en, this message translates to:
  /// **'Check prescription'**
  String get rxVerifyCta;

  /// No description provided for @rxVerifyTitle.
  ///
  /// In en, this message translates to:
  /// **'Check prescription'**
  String get rxVerifyTitle;

  /// No description provided for @ordMoneyTaxYouRemit.
  ///
  /// In en, this message translates to:
  /// **'Tax collected (you pay it to the tax office)'**
  String get ordMoneyTaxYouRemit;

  /// No description provided for @ordMoneyTaxPlatformRemits.
  ///
  /// In en, this message translates to:
  /// **'Tax in the price (the platform pays it)'**
  String get ordMoneyTaxPlatformRemits;

  /// No description provided for @supportTicketsTitle.
  ///
  /// In en, this message translates to:
  /// **'My support requests'**
  String get supportTicketsTitle;

  /// No description provided for @supportNewTicket.
  ///
  /// In en, this message translates to:
  /// **'New request'**
  String get supportNewTicket;

  /// No description provided for @supportTicketsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No support requests yet. Ask us about orders, payouts, your products or your account — we reply here.'**
  String get supportTicketsEmptyBody;

  /// No description provided for @supportLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load this. Check your connection and try again.'**
  String get supportLoadFailed;

  /// No description provided for @supportRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get supportRetry;

  /// No description provided for @supportShowMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get supportShowMore;

  /// No description provided for @supportNewTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get supportNewTitle;

  /// No description provided for @supportWhatAbout.
  ///
  /// In en, this message translates to:
  /// **'What is it about?'**
  String get supportWhatAbout;

  /// No description provided for @supportAboutOrder.
  ///
  /// In en, this message translates to:
  /// **'About order {number}'**
  String supportAboutOrder(String number);

  /// No description provided for @supportMessageLabel.
  ///
  /// In en, this message translates to:
  /// **'Describe the problem'**
  String get supportMessageLabel;

  /// No description provided for @supportMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Tell us what happened. Photos help.'**
  String get supportMessageHint;

  /// No description provided for @supportAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get supportAddPhoto;

  /// No description provided for @supportRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get supportRemovePhoto;

  /// No description provided for @supportSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get supportSend;

  /// No description provided for @supportSendRequest.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get supportSendRequest;

  /// No description provided for @supportMessageTooShort.
  ///
  /// In en, this message translates to:
  /// **'Please write a little more so we can help.'**
  String get supportMessageTooShort;

  /// No description provided for @supportChooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose what your request is about.'**
  String get supportChooseCategory;

  /// No description provided for @supportSendFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t send that. Try again.'**
  String get supportSendFailed;

  /// No description provided for @supportReplyHint.
  ///
  /// In en, this message translates to:
  /// **'Write a reply…'**
  String get supportReplyHint;

  /// No description provided for @supportClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get supportClose;

  /// No description provided for @supportReopen.
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get supportReopen;

  /// No description provided for @supportClosedNote.
  ///
  /// In en, this message translates to:
  /// **'This request is closed. Reopen it if you still need help.'**
  String get supportClosedNote;

  /// No description provided for @supportYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get supportYou;

  /// No description provided for @supportAgent.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supportAgent;

  /// No description provided for @supportStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Waiting for support'**
  String get supportStatusOpen;

  /// No description provided for @supportStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Support replied'**
  String get supportStatusPending;

  /// No description provided for @supportStatusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get supportStatusResolved;

  /// No description provided for @supportStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get supportStatusClosed;

  /// No description provided for @alarmBackgroundNoteAndroid.
  ///
  /// In en, this message translates to:
  /// **'With the app in the background, a new order rings as an alarm notification for up to 3 minutes, even on the lock screen (without the order\'s details). Keep notifications allowed and battery optimisation off for this app.'**
  String get alarmBackgroundNoteAndroid;

  /// No description provided for @alarmBackgroundNoteIos.
  ///
  /// In en, this message translates to:
  /// **'With the app in the background or the phone locked, iPhone plays the new-order sound once as a time-sensitive notification; it can\'t keep ringing. Keep notifications and Time Sensitive alerts allowed, and keep the app open on the counter while the store is open.'**
  String get alarmBackgroundNoteIos;

  /// No description provided for @alarmBatteryPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Don\'t miss new orders'**
  String get alarmBatteryPromptTitle;

  /// No description provided for @alarmBatteryPromptBody.
  ///
  /// In en, this message translates to:
  /// **'Android may delay order alerts to save battery while the phone sits idle. Allow the app to run without battery restrictions so new orders ring right away.'**
  String get alarmBatteryPromptBody;

  /// No description provided for @alarmBatteryPromptAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get alarmBatteryPromptAllow;

  /// No description provided for @alarmBatteryPromptLater.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get alarmBatteryPromptLater;

  /// No description provided for @alarmBgTitle.
  ///
  /// In en, this message translates to:
  /// **'New order'**
  String get alarmBgTitle;

  /// No description provided for @alarmBgBody.
  ///
  /// In en, this message translates to:
  /// **'A customer is waiting. Open the app to accept or reject it.'**
  String get alarmBgBody;

  /// No description provided for @alarmOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get alarmOpen;

  /// No description provided for @alarmReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'The alarm may not be heard'**
  String get alarmReadyTitle;

  /// No description provided for @alarmReadyNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for this app, so new orders arrive silently.'**
  String get alarmReadyNotifications;

  /// No description provided for @alarmReadyChannel.
  ///
  /// In en, this message translates to:
  /// **'The \"New order alarm\" notifications are muted or turned off.'**
  String get alarmReadyChannel;

  /// No description provided for @alarmReadyBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery optimisation can delay new-order alerts while the phone is idle.'**
  String get alarmReadyBattery;

  /// No description provided for @alarmReadyFullScreen.
  ///
  /// In en, this message translates to:
  /// **'Full-screen alerts are off, so the alarm can\'t light up a locked phone.'**
  String get alarmReadyFullScreen;

  /// No description provided for @alarmReadyFix.
  ///
  /// In en, this message translates to:
  /// **'Fix'**
  String get alarmReadyFix;

  /// No description provided for @alarmShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get alarmShow;

  /// No description provided for @alarmMoreWaiting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more new order is waiting} other{{count} more new orders are waiting}}'**
  String alarmMoreWaiting(int count);

  /// No description provided for @onbAccountMenu.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get onbAccountMenu;

  /// No description provided for @ordCancelOrder.
  ///
  /// In en, this message translates to:
  /// **'Cancel order'**
  String get ordCancelOrder;

  /// No description provided for @ordCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this order?'**
  String get ordCancelTitle;

  /// No description provided for @ordCancelBody.
  ///
  /// In en, this message translates to:
  /// **'You accepted it already. The customer is refunded and told why. Frequent cancellations can affect your store.'**
  String get ordCancelBody;

  /// No description provided for @ordCancelKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep order'**
  String get ordCancelKeep;

  /// No description provided for @ordCancelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel order'**
  String get ordCancelConfirm;

  /// No description provided for @ordCancelReasonItemUnavailable.
  ///
  /// In en, this message translates to:
  /// **'An item is unavailable'**
  String get ordCancelReasonItemUnavailable;

  /// No description provided for @ordCancelReasonClosing.
  ///
  /// In en, this message translates to:
  /// **'The store has to close'**
  String get ordCancelReasonClosing;

  /// No description provided for @ordGetHelp.
  ///
  /// In en, this message translates to:
  /// **'Get help with this order'**
  String get ordGetHelp;

  /// No description provided for @ordRiderStatusAtDropoff.
  ///
  /// In en, this message translates to:
  /// **'At the customer\'s door'**
  String get ordRiderStatusAtDropoff;

  /// No description provided for @ordRiderStatusReturning.
  ///
  /// In en, this message translates to:
  /// **'Delivery failed · bringing the items back'**
  String get ordRiderStatusReturning;

  /// No description provided for @ordRiderStatusReturned.
  ///
  /// In en, this message translates to:
  /// **'Items returned to the store'**
  String get ordRiderStatusReturned;

  /// No description provided for @profZoneReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Zone change submitted for review'**
  String get profZoneReviewTitle;

  /// No description provided for @profZoneReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Your store stays in its current zone until our team approves the move.'**
  String get profZoneReviewBody;

  /// No description provided for @profZoneReviewBodyZone.
  ///
  /// In en, this message translates to:
  /// **'Requested: {zone}. Your store stays in its current zone until our team approves the move.'**
  String profZoneReviewBodyZone(String zone);

  /// No description provided for @profZoneReviewWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw request'**
  String get profZoneReviewWithdraw;

  /// No description provided for @rxClaimTitle.
  ///
  /// In en, this message translates to:
  /// **'Take this request'**
  String get rxClaimTitle;

  /// No description provided for @rxClaimBody.
  ///
  /// In en, this message translates to:
  /// **'Nearby pharmacies can see this request. Take it to quote it yourself and see the patient\'s full details.'**
  String get rxClaimBody;

  /// No description provided for @rxClaimAction.
  ///
  /// In en, this message translates to:
  /// **'Take request'**
  String get rxClaimAction;

  /// No description provided for @rxPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Only initials and an age range are shown until your pharmacy takes the request.'**
  String get rxPrivacyNote;

  /// No description provided for @rxPatientAgeBand.
  ///
  /// In en, this message translates to:
  /// **'Age {band}'**
  String rxPatientAgeBand(String band);

  /// No description provided for @rxHiddenFiles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file is waiting.} other{{count} files are waiting.}}'**
  String rxHiddenFiles(int count);

  /// No description provided for @rxClaimedNote.
  ///
  /// In en, this message translates to:
  /// **'Your pharmacy has this request. Send a quote within 30 minutes or it goes back to nearby pharmacies.'**
  String get rxClaimedNote;

  /// No description provided for @rxReleaseAction.
  ///
  /// In en, this message translates to:
  /// **'Hand back'**
  String get rxReleaseAction;

  /// Product form section title
  ///
  /// In en, this message translates to:
  /// **'Specifications'**
  String get prodSectionSpecs;

  /// Help under the specifications section title
  ///
  /// In en, this message translates to:
  /// **'Shown on the product page. Leave any you don\'t know empty.'**
  String get prodSpecsHelp;

  /// Specification field placeholder
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get prodSpecNotSet;

  /// Yes
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYes;

  /// No
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get commonNo;

  /// Order card strip: the customer booked a delivery slot
  ///
  /// In en, this message translates to:
  /// **'Scheduled · {slot}'**
  String ordScheduledFor(String slot);

  /// No description provided for @posTitle.
  ///
  /// In en, this message translates to:
  /// **'Point of sale'**
  String get posTitle;

  /// No description provided for @posEntryBody.
  ///
  /// In en, this message translates to:
  /// **'Sell at the counter: scan, take cash or card, print receipts'**
  String get posEntryBody;

  /// No description provided for @posLock.
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get posLock;

  /// No description provided for @posSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up your till'**
  String get posSetupTitle;

  /// No description provided for @posSetupBody.
  ///
  /// In en, this message translates to:
  /// **'You\'ll be the till\'s manager. Add cashiers later, each with their own PIN.'**
  String get posSetupBody;

  /// No description provided for @posSetupNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get posSetupNameHint;

  /// No description provided for @posSetupPinHint.
  ///
  /// In en, this message translates to:
  /// **'PIN (4 to 6 digits)'**
  String get posSetupPinHint;

  /// No description provided for @posSetupPinAgainHint.
  ///
  /// In en, this message translates to:
  /// **'PIN again'**
  String get posSetupPinAgainHint;

  /// No description provided for @posSetupPinRule.
  ///
  /// In en, this message translates to:
  /// **'Enter your name and a 4 to 6 digit PIN.'**
  String get posSetupPinRule;

  /// No description provided for @posSetupPinMismatch.
  ///
  /// In en, this message translates to:
  /// **'The two PINs don\'t match.'**
  String get posSetupPinMismatch;

  /// No description provided for @posSetupStart.
  ///
  /// In en, this message translates to:
  /// **'Start selling'**
  String get posSetupStart;

  /// No description provided for @posDefaultTillName.
  ///
  /// In en, this message translates to:
  /// **'Front counter'**
  String get posDefaultTillName;

  /// No description provided for @posTillNameHint.
  ///
  /// In en, this message translates to:
  /// **'Till name'**
  String get posTillNameHint;

  /// No description provided for @posPickTillTitle.
  ///
  /// In en, this message translates to:
  /// **'Which till is this?'**
  String get posPickTillTitle;

  /// No description provided for @posPickTillBody.
  ///
  /// In en, this message translates to:
  /// **'Pick the till this device is, or add a new one.'**
  String get posPickTillBody;

  /// No description provided for @posAddTill.
  ///
  /// In en, this message translates to:
  /// **'Add a till'**
  String get posAddTill;

  /// No description provided for @posAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get posAdd;

  /// No description provided for @posShiftOpen.
  ///
  /// In en, this message translates to:
  /// **'Shift open'**
  String get posShiftOpen;

  /// No description provided for @posWhoIsSelling.
  ///
  /// In en, this message translates to:
  /// **'Who\'s at the till?'**
  String get posWhoIsSelling;

  /// No description provided for @posManager.
  ///
  /// In en, this message translates to:
  /// **'Manager'**
  String get posManager;

  /// No description provided for @posCashier.
  ///
  /// In en, this message translates to:
  /// **'Cashier'**
  String get posCashier;

  /// No description provided for @posHelloName.
  ///
  /// In en, this message translates to:
  /// **'Hi {name}'**
  String posHelloName(String name);

  /// No description provided for @posEnterPin.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN'**
  String get posEnterPin;

  /// No description provided for @posNotYou.
  ///
  /// In en, this message translates to:
  /// **'Not you?'**
  String get posNotYou;

  /// No description provided for @posPinDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get posPinDelete;

  /// No description provided for @posPinEnter.
  ///
  /// In en, this message translates to:
  /// **'Enter'**
  String get posPinEnter;

  /// No description provided for @posOpenShiftTitle.
  ///
  /// In en, this message translates to:
  /// **'Open a shift'**
  String get posOpenShiftTitle;

  /// No description provided for @posOpenShiftBody.
  ///
  /// In en, this message translates to:
  /// **'{name} on {till}. Count the cash in the drawer to start.'**
  String posOpenShiftBody(String name, String till);

  /// No description provided for @posOpenShift.
  ///
  /// In en, this message translates to:
  /// **'Open shift'**
  String get posOpenShift;

  /// No description provided for @posSales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get posSales;

  /// No description provided for @posShift.
  ///
  /// In en, this message translates to:
  /// **'Shift'**
  String get posShift;

  /// No description provided for @posSettings.
  ///
  /// In en, this message translates to:
  /// **'Till settings'**
  String get posSettings;

  /// No description provided for @posSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search or scan a product'**
  String get posSearchHint;

  /// No description provided for @posAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get posAll;

  /// No description provided for @posNoProducts.
  ///
  /// In en, this message translates to:
  /// **'No products to sell yet. Add products first.'**
  String get posNoProducts;

  /// No description provided for @posNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches'**
  String get posNoMatch;

  /// No description provided for @posOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Sold out'**
  String get posOutOfStock;

  /// No description provided for @posCodeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Nothing in your store has the code {code}'**
  String posCodeNotFound(String code);

  /// No description provided for @posScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan a barcode'**
  String get posScanTitle;

  /// No description provided for @posScanBody.
  ///
  /// In en, this message translates to:
  /// **'Hold the code inside the frame'**
  String get posScanBody;

  /// No description provided for @posRequired.
  ///
  /// In en, this message translates to:
  /// **'required'**
  String get posRequired;

  /// No description provided for @posAddForPrice.
  ///
  /// In en, this message translates to:
  /// **'Add · {price}'**
  String posAddForPrice(String price);

  /// No description provided for @posCart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get posCart;

  /// No description provided for @posViewCart.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}} · {total}'**
  String posViewCart(int count, String total);

  /// No description provided for @posCartEmpty.
  ///
  /// In en, this message translates to:
  /// **'Scan or tap products to start a sale'**
  String get posCartEmpty;

  /// No description provided for @posWalkIn.
  ///
  /// In en, this message translates to:
  /// **'Walk-in customer'**
  String get posWalkIn;

  /// No description provided for @posAddCustomer.
  ///
  /// In en, this message translates to:
  /// **'Add customer'**
  String get posAddCustomer;

  /// No description provided for @posAddCustomerBody.
  ///
  /// In en, this message translates to:
  /// **'Their sale shows in their Taste Track orders'**
  String get posAddCustomerBody;

  /// No description provided for @posPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get posPhoneHint;

  /// No description provided for @posFindCustomer.
  ///
  /// In en, this message translates to:
  /// **'Find customer'**
  String get posFindCustomer;

  /// No description provided for @posCustomerNotFound.
  ///
  /// In en, this message translates to:
  /// **'No customer has this number'**
  String get posCustomerNotFound;

  /// No description provided for @posCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get posCustomer;

  /// No description provided for @posMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get posMore;

  /// No description provided for @posParkedSales.
  ///
  /// In en, this message translates to:
  /// **'Parked sales'**
  String get posParkedSales;

  /// No description provided for @posParkSale.
  ///
  /// In en, this message translates to:
  /// **'Park this sale'**
  String get posParkSale;

  /// No description provided for @posPark.
  ///
  /// In en, this message translates to:
  /// **'Park'**
  String get posPark;

  /// No description provided for @posParkLabelHint.
  ///
  /// In en, this message translates to:
  /// **'Name it (optional), e.g. blue jacket'**
  String get posParkLabelHint;

  /// No description provided for @posParked.
  ///
  /// In en, this message translates to:
  /// **'Sale parked'**
  String get posParked;

  /// No description provided for @posNoParked.
  ///
  /// In en, this message translates to:
  /// **'No parked sales'**
  String get posNoParked;

  /// No description provided for @posParkedItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 line} other{{count} lines}}'**
  String posParkedItems(int count);

  /// No description provided for @posResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get posResume;

  /// No description provided for @posFinishCurrentFirst.
  ///
  /// In en, this message translates to:
  /// **'Finish or park the current sale first'**
  String get posFinishCurrentFirst;

  /// No description provided for @posClearCart.
  ///
  /// In en, this message translates to:
  /// **'Clear cart'**
  String get posClearCart;

  /// No description provided for @posPriceChanged.
  ///
  /// In en, this message translates to:
  /// **'Price {price}'**
  String posPriceChanged(String price);

  /// No description provided for @posPercentOffShort.
  ///
  /// In en, this message translates to:
  /// **'{percent}% off'**
  String posPercentOffShort(String percent);

  /// No description provided for @posAmountOffShort.
  ///
  /// In en, this message translates to:
  /// **'{amount} off'**
  String posAmountOffShort(String amount);

  /// No description provided for @posPriceNeedsManager.
  ///
  /// In en, this message translates to:
  /// **'A manager will be asked to approve the new price'**
  String get posPriceNeedsManager;

  /// No description provided for @posSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get posSubtotal;

  /// No description provided for @posDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get posDiscount;

  /// No description provided for @posDiscountApplied.
  ///
  /// In en, this message translates to:
  /// **'Discount on'**
  String get posDiscountApplied;

  /// No description provided for @posSaleDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount on the sale'**
  String get posSaleDiscount;

  /// No description provided for @posTax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get posTax;

  /// No description provided for @posTaxIncluded.
  ///
  /// In en, this message translates to:
  /// **'Tax included'**
  String get posTaxIncluded;

  /// No description provided for @posRounding.
  ///
  /// In en, this message translates to:
  /// **'Rounding'**
  String get posRounding;

  /// No description provided for @posTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get posTotal;

  /// No description provided for @posCharge.
  ///
  /// In en, this message translates to:
  /// **'Charge'**
  String get posCharge;

  /// No description provided for @posPercentOff.
  ///
  /// In en, this message translates to:
  /// **'% off'**
  String get posPercentOff;

  /// No description provided for @posAmountOff.
  ///
  /// In en, this message translates to:
  /// **'Amount off'**
  String get posAmountOff;

  /// No description provided for @posNewPrice.
  ///
  /// In en, this message translates to:
  /// **'New price'**
  String get posNewPrice;

  /// No description provided for @posReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get posReasonHint;

  /// No description provided for @posRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get posRemove;

  /// No description provided for @posApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get posApply;

  /// No description provided for @posApprovalTitle.
  ///
  /// In en, this message translates to:
  /// **'Manager approval'**
  String get posApprovalTitle;

  /// No description provided for @posApprovalBody.
  ///
  /// In en, this message translates to:
  /// **'A manager enters their PIN to allow this'**
  String get posApprovalBody;

  /// No description provided for @posTotalDue.
  ///
  /// In en, this message translates to:
  /// **'Total due'**
  String get posTotalDue;

  /// No description provided for @posRoundedBy.
  ///
  /// In en, this message translates to:
  /// **'Rounded by {amount} for cash'**
  String posRoundedBy(String amount);

  /// No description provided for @posCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get posCash;

  /// No description provided for @posCardMachine.
  ///
  /// In en, this message translates to:
  /// **'Card machine'**
  String get posCardMachine;

  /// No description provided for @posSplit.
  ///
  /// In en, this message translates to:
  /// **'Split'**
  String get posSplit;

  /// No description provided for @posOnCard.
  ///
  /// In en, this message translates to:
  /// **'On card'**
  String get posOnCard;

  /// No description provided for @posSlipReference.
  ///
  /// In en, this message translates to:
  /// **'Slip number (optional)'**
  String get posSlipReference;

  /// No description provided for @posCashReceived.
  ///
  /// In en, this message translates to:
  /// **'Cash received'**
  String get posCashReceived;

  /// No description provided for @posCashPart.
  ///
  /// In en, this message translates to:
  /// **'Cash part: {amount}'**
  String posCashPart(String amount);

  /// No description provided for @posExact.
  ///
  /// In en, this message translates to:
  /// **'Exact'**
  String get posExact;

  /// No description provided for @posChangeDue.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get posChangeDue;

  /// No description provided for @posStillDue.
  ///
  /// In en, this message translates to:
  /// **'Still due'**
  String get posStillDue;

  /// No description provided for @posTakePayment.
  ///
  /// In en, this message translates to:
  /// **'Take payment'**
  String get posTakePayment;

  /// No description provided for @posSaleComplete.
  ///
  /// In en, this message translates to:
  /// **'Sale complete'**
  String get posSaleComplete;

  /// No description provided for @posPrint.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get posPrint;

  /// No description provided for @posSendReceipt.
  ///
  /// In en, this message translates to:
  /// **'Send receipt'**
  String get posSendReceipt;

  /// No description provided for @posNewSale.
  ///
  /// In en, this message translates to:
  /// **'New sale'**
  String get posNewSale;

  /// No description provided for @posReceiptShareText.
  ///
  /// In en, this message translates to:
  /// **'Your receipt from {store}: {url}'**
  String posReceiptShareText(String store, String url);

  /// No description provided for @posLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Receipt link copied'**
  String get posLinkCopied;

  /// No description provided for @posReceiptNumber.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get posReceiptNumber;

  /// No description provided for @posReceiptTaxNo.
  ///
  /// In en, this message translates to:
  /// **'Tax no. {number}'**
  String posReceiptTaxNo(String number);

  /// No description provided for @posChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get posChange;

  /// No description provided for @posRefunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get posRefunded;

  /// No description provided for @posPartlyRefunded.
  ///
  /// In en, this message translates to:
  /// **'Part refunded'**
  String get posPartlyRefunded;

  /// No description provided for @posSearchReceipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt number'**
  String get posSearchReceipt;

  /// No description provided for @posThisShift.
  ///
  /// In en, this message translates to:
  /// **'This shift'**
  String get posThisShift;

  /// No description provided for @posAllSales.
  ///
  /// In en, this message translates to:
  /// **'All sales'**
  String get posAllSales;

  /// No description provided for @posNoSales.
  ///
  /// In en, this message translates to:
  /// **'No sales yet'**
  String get posNoSales;

  /// No description provided for @posLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get posLoadMore;

  /// No description provided for @posRefund.
  ///
  /// In en, this message translates to:
  /// **'Refund'**
  String get posRefund;

  /// No description provided for @posRefundDone.
  ///
  /// In en, this message translates to:
  /// **'Refund done'**
  String get posRefundDone;

  /// No description provided for @posReturnableOf.
  ///
  /// In en, this message translates to:
  /// **'{left} of {total} can be returned'**
  String posReturnableOf(int left, int total);

  /// No description provided for @posCashFromDrawer.
  ///
  /// In en, this message translates to:
  /// **'Cash from drawer'**
  String get posCashFromDrawer;

  /// No description provided for @posBackOnShelf.
  ///
  /// In en, this message translates to:
  /// **'Back on the shelf'**
  String get posBackOnShelf;

  /// No description provided for @posBackOnShelfBody.
  ///
  /// In en, this message translates to:
  /// **'Adds the items back to stock. Turn off for damaged goods.'**
  String get posBackOnShelfBody;

  /// No description provided for @posRefundAmount.
  ///
  /// In en, this message translates to:
  /// **'Refund {amount}'**
  String posRefundAmount(String amount);

  /// No description provided for @posPickItemsToReturn.
  ///
  /// In en, this message translates to:
  /// **'Pick the items being returned'**
  String get posPickItemsToReturn;

  /// No description provided for @posZReport.
  ///
  /// In en, this message translates to:
  /// **'Z report'**
  String get posZReport;

  /// No description provided for @posShiftSummary.
  ///
  /// In en, this message translates to:
  /// **'Shift'**
  String get posShiftSummary;

  /// No description provided for @posOpenedAt.
  ///
  /// In en, this message translates to:
  /// **'Opened'**
  String get posOpenedAt;

  /// No description provided for @posClosedAt.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get posClosedAt;

  /// No description provided for @posSalesCount.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get posSalesCount;

  /// No description provided for @posGrossSales.
  ///
  /// In en, this message translates to:
  /// **'Total sales'**
  String get posGrossSales;

  /// No description provided for @posDiscounts.
  ///
  /// In en, this message translates to:
  /// **'Discounts'**
  String get posDiscounts;

  /// No description provided for @posRefundsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 refund} other{{count} refunds}}'**
  String posRefundsCount(int count);

  /// No description provided for @posByPayment.
  ///
  /// In en, this message translates to:
  /// **'By payment'**
  String get posByPayment;

  /// No description provided for @posByCashier.
  ///
  /// In en, this message translates to:
  /// **'By cashier'**
  String get posByCashier;

  /// No description provided for @posDrawer.
  ///
  /// In en, this message translates to:
  /// **'Cash drawer'**
  String get posDrawer;

  /// No description provided for @posOpeningFloat.
  ///
  /// In en, this message translates to:
  /// **'Opening float'**
  String get posOpeningFloat;

  /// No description provided for @posCashSales.
  ///
  /// In en, this message translates to:
  /// **'Cash sales'**
  String get posCashSales;

  /// No description provided for @posPayIn.
  ///
  /// In en, this message translates to:
  /// **'Pay in'**
  String get posPayIn;

  /// No description provided for @posPayOut.
  ///
  /// In en, this message translates to:
  /// **'Pay out'**
  String get posPayOut;

  /// No description provided for @posCashDrop.
  ///
  /// In en, this message translates to:
  /// **'Cash drop'**
  String get posCashDrop;

  /// No description provided for @posCashRefunds.
  ///
  /// In en, this message translates to:
  /// **'Cash refunds'**
  String get posCashRefunds;

  /// No description provided for @posExpectedCash.
  ///
  /// In en, this message translates to:
  /// **'Expected in drawer'**
  String get posExpectedCash;

  /// No description provided for @posCountedCash.
  ///
  /// In en, this message translates to:
  /// **'Counted'**
  String get posCountedCash;

  /// No description provided for @posDifference.
  ///
  /// In en, this message translates to:
  /// **'Difference'**
  String get posDifference;

  /// No description provided for @posCloseShift.
  ///
  /// In en, this message translates to:
  /// **'Close shift'**
  String get posCloseShift;

  /// No description provided for @posCountDrawer.
  ///
  /// In en, this message translates to:
  /// **'Count the cash in the drawer'**
  String get posCountDrawer;

  /// No description provided for @posCountMatches.
  ///
  /// In en, this message translates to:
  /// **'The count matches'**
  String get posCountMatches;

  /// No description provided for @posCountOffBy.
  ///
  /// In en, this message translates to:
  /// **'Off by {amount}'**
  String posCountOffBy(String amount);

  /// No description provided for @posCloseNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Notes (needed if the count is off)'**
  String get posCloseNotesHint;

  /// No description provided for @posShiftClosed.
  ///
  /// In en, this message translates to:
  /// **'Shift closed'**
  String get posShiftClosed;

  /// No description provided for @posDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get posDone;

  /// No description provided for @posSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get posSave;

  /// No description provided for @posPrinter.
  ///
  /// In en, this message translates to:
  /// **'Receipt printer'**
  String get posPrinter;

  /// No description provided for @posNoPrinter.
  ///
  /// In en, this message translates to:
  /// **'No printer yet'**
  String get posNoPrinter;

  /// No description provided for @posPrinterBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth'**
  String get posPrinterBluetooth;

  /// No description provided for @posPrinterLan.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get posPrinterLan;

  /// No description provided for @posChoosePrinter.
  ///
  /// In en, this message translates to:
  /// **'Choose printer'**
  String get posChoosePrinter;

  /// No description provided for @posTestPrint.
  ///
  /// In en, this message translates to:
  /// **'Test print'**
  String get posTestPrint;

  /// No description provided for @posTestPrintBody.
  ///
  /// In en, this message translates to:
  /// **'Taste Track POS\nPrinter connected'**
  String get posTestPrintBody;

  /// No description provided for @posPrinterHelp.
  ///
  /// In en, this message translates to:
  /// **'Pair the printer in your phone\'s Bluetooth settings first. Sunmi devices show their built-in printer as InnerPrinter.'**
  String get posPrinterHelp;

  /// No description provided for @posPrinterIpHint.
  ///
  /// In en, this message translates to:
  /// **'Printer address, e.g. 192.168.1.50'**
  String get posPrinterIpHint;

  /// No description provided for @posNoPairedPrinters.
  ///
  /// In en, this message translates to:
  /// **'No paired printers. Pair one in Bluetooth settings, then come back.'**
  String get posNoPairedPrinters;

  /// No description provided for @posPrinterNotSet.
  ///
  /// In en, this message translates to:
  /// **'Set up a receipt printer in Till settings'**
  String get posPrinterNotSet;

  /// No description provided for @posPrinterUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the printer. Check it\'s on and paired.'**
  String get posPrinterUnreachable;

  /// No description provided for @posStaff.
  ///
  /// In en, this message translates to:
  /// **'Cashiers'**
  String get posStaff;

  /// No description provided for @posCashierCap.
  ///
  /// In en, this message translates to:
  /// **'Cashier · discounts up to {percent}%'**
  String posCashierCap(String percent);

  /// No description provided for @posResetPin.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get posResetPin;

  /// No description provided for @posResetPinFor.
  ///
  /// In en, this message translates to:
  /// **'New PIN for {name}'**
  String posResetPinFor(String name);

  /// No description provided for @posAddCashier.
  ///
  /// In en, this message translates to:
  /// **'Add a cashier'**
  String get posAddCashier;

  /// No description provided for @posManagerBody.
  ///
  /// In en, this message translates to:
  /// **'Can approve discounts, refunds and cash, and manage staff'**
  String get posManagerBody;

  /// No description provided for @posDiscountCap.
  ///
  /// In en, this message translates to:
  /// **'Biggest discount they can give'**
  String get posDiscountCap;

  /// No description provided for @posPermRefund.
  ///
  /// In en, this message translates to:
  /// **'Refunds'**
  String get posPermRefund;

  /// No description provided for @posPermPrice.
  ///
  /// In en, this message translates to:
  /// **'Change prices'**
  String get posPermPrice;

  /// No description provided for @posPermCash.
  ///
  /// In en, this message translates to:
  /// **'Pay in and pay out'**
  String get posPermCash;

  /// No description provided for @posPermVariance.
  ///
  /// In en, this message translates to:
  /// **'Close a shift with a difference'**
  String get posPermVariance;

  /// No description provided for @posStaffAdded.
  ///
  /// In en, this message translates to:
  /// **'Cashier added'**
  String get posStaffAdded;

  /// No description provided for @ordPickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get ordPickup;

  /// No description provided for @ordHandedOver.
  ///
  /// In en, this message translates to:
  /// **'Handed over'**
  String get ordHandedOver;

  /// No description provided for @storePickupTitle.
  ///
  /// In en, this message translates to:
  /// **'Customers can collect'**
  String get storePickupTitle;

  /// No description provided for @storePickupBody.
  ///
  /// In en, this message translates to:
  /// **'No delivery fee or rider. You hand the order over at the counter.'**
  String get storePickupBody;

  /// No description provided for @storePickupInstructionsHint.
  ///
  /// In en, this message translates to:
  /// **'Where to collect, e.g. counter 2'**
  String get storePickupInstructionsHint;

  /// No description provided for @posScanPass.
  ///
  /// In en, this message translates to:
  /// **'Scan their Taste Track code'**
  String get posScanPass;

  /// No description provided for @posPassExpired.
  ///
  /// In en, this message translates to:
  /// **'That code has expired. Ask the customer to show it again.'**
  String get posPassExpired;

  /// No description provided for @posCustomerAdded.
  ///
  /// In en, this message translates to:
  /// **'{name} added to the sale'**
  String posCustomerAdded(String name);

  /// No description provided for @posWalletAvailable.
  ///
  /// In en, this message translates to:
  /// **'Wallet: up to {amount}'**
  String posWalletAvailable(String amount);

  /// No description provided for @posWallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get posWallet;

  /// No description provided for @posFromWallet.
  ///
  /// In en, this message translates to:
  /// **'{amount} from their Taste Track wallet'**
  String posFromWallet(String amount);

  /// No description provided for @posRefundToWallet.
  ///
  /// In en, this message translates to:
  /// **'To wallet'**
  String get posRefundToWallet;

  /// No description provided for @insOnline.
  ///
  /// In en, this message translates to:
  /// **'Online sales'**
  String get insOnline;

  /// No description provided for @insInStore.
  ///
  /// In en, this message translates to:
  /// **'In-store sales'**
  String get insInStore;

  /// No description provided for @posOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get posOffline;

  /// No description provided for @posOfflineBanner.
  ///
  /// In en, this message translates to:
  /// **'Offline. Cash and card machine sales are saved here and sync when the internet is back.'**
  String get posOfflineBanner;

  /// No description provided for @posOfflineWaiting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 sale waiting to sync} other{{count} sales waiting to sync}}'**
  String posOfflineWaiting(int count);

  /// No description provided for @posOfflineSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get posOfflineSyncNow;

  /// No description provided for @posOfflinePinUnknown.
  ///
  /// In en, this message translates to:
  /// **'This cashier hasn\'t unlocked this till online in the last day. Connect to the internet to sign in.'**
  String get posOfflinePinUnknown;

  /// No description provided for @posOfflineWrongPin.
  ///
  /// In en, this message translates to:
  /// **'Wrong PIN.'**
  String get posOfflineWrongPin;

  /// No description provided for @posOfflineTooManyTries.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong PINs. Try again in a few minutes.'**
  String get posOfflineTooManyTries;

  /// No description provided for @posOfflineNotInPriceList.
  ///
  /// In en, this message translates to:
  /// **'This item was added after the till was last online. Connect to the internet to sell it.'**
  String get posOfflineNotInPriceList;

  /// No description provided for @posOfflinePackExpired.
  ///
  /// In en, this message translates to:
  /// **'The till\'s prices are more than a day old. Connect to the internet to keep selling.'**
  String get posOfflinePackExpired;

  /// No description provided for @posOfflineNoWallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet payments need the internet. Take cash or the card machine.'**
  String get posOfflineNoWallet;

  /// No description provided for @posOfflineNeedsManager.
  ///
  /// In en, this message translates to:
  /// **'A manager\'s approval needs the internet. Remove the discount or price change, or reconnect.'**
  String get posOfflineNeedsManager;

  /// No description provided for @posOfflineNoShift.
  ///
  /// In en, this message translates to:
  /// **'Connect to the internet to open or close a shift.'**
  String get posOfflineNoShift;

  /// No description provided for @posOfflineCloseBlocked.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 offline sale still has to sync before the shift can close.} other{{count} offline sales still have to sync before the shift can close.}}'**
  String posOfflineCloseBlocked(int count);

  /// No description provided for @posOfflineReceipt.
  ///
  /// In en, this message translates to:
  /// **'Offline sale'**
  String get posOfflineReceipt;

  /// No description provided for @posOfflineQueued.
  ///
  /// In en, this message translates to:
  /// **'Saved on this till. It syncs when the internet is back.'**
  String get posOfflineQueued;

  /// No description provided for @posOfflineNotSynced.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t sync'**
  String get posOfflineNotSynced;

  /// No description provided for @posOfflineCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get posOfflineCheck;

  /// No description provided for @posOfflineAfterSync.
  ///
  /// In en, this message translates to:
  /// **'Refunds and the receipt link are ready once this sale syncs.'**
  String get posOfflineAfterSync;

  /// No description provided for @posWeighTitle.
  ///
  /// In en, this message translates to:
  /// **'Weigh {name}'**
  String posWeighTitle(String name);

  /// No description provided for @posWeightKg.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get posWeightKg;

  /// No description provided for @posPerKg.
  ///
  /// In en, this message translates to:
  /// **'{price}/kg'**
  String posPerKg(String price);

  /// No description provided for @posWeightLine.
  ///
  /// In en, this message translates to:
  /// **'{weight} kg × {price}/kg'**
  String posWeightLine(String weight, String price);

  /// No description provided for @posWeigh.
  ///
  /// In en, this message translates to:
  /// **'Weigh'**
  String get posWeigh;

  /// No description provided for @posScaleLabels.
  ///
  /// In en, this message translates to:
  /// **'Scale labels'**
  String get posScaleLabels;

  /// No description provided for @posScaleLabelsBody.
  ///
  /// In en, this message translates to:
  /// **'Barcodes your scale prints start with 2, then the item\'s 5-digit scale code, then 5 digits for the weight or the price.'**
  String get posScaleLabelsBody;

  /// No description provided for @posScaleOff.
  ///
  /// In en, this message translates to:
  /// **'No scale labels'**
  String get posScaleOff;

  /// No description provided for @posScaleWeight.
  ///
  /// In en, this message translates to:
  /// **'Label carries the weight (grams)'**
  String get posScaleWeight;

  /// No description provided for @posScalePrice.
  ///
  /// In en, this message translates to:
  /// **'Label carries the price'**
  String get posScalePrice;

  /// No description provided for @posSoldByWeight.
  ///
  /// In en, this message translates to:
  /// **'Sold by weight'**
  String get posSoldByWeight;

  /// No description provided for @posSoldByWeightBody.
  ///
  /// In en, this message translates to:
  /// **'The price is per kilogram. It\'s weighed at your till; customers can\'t order it in the app.'**
  String get posSoldByWeightBody;

  /// No description provided for @posScaleCode.
  ///
  /// In en, this message translates to:
  /// **'Scale code'**
  String get posScaleCode;

  /// No description provided for @posScaleCodeHint.
  ///
  /// In en, this message translates to:
  /// **'5 digits, as on your scale\'s labels'**
  String get posScaleCodeHint;

  /// No description provided for @prodBarcode.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get prodBarcode;

  /// No description provided for @prodScaleCodeError.
  ///
  /// In en, this message translates to:
  /// **'Use 5 digits.'**
  String get prodScaleCodeError;

  /// No description provided for @posTables.
  ///
  /// In en, this message translates to:
  /// **'Tables'**
  String get posTables;

  /// No description provided for @posNewTable.
  ///
  /// In en, this message translates to:
  /// **'New table'**
  String get posNewTable;

  /// No description provided for @posTableNumber.
  ///
  /// In en, this message translates to:
  /// **'Table'**
  String get posTableNumber;

  /// No description provided for @posTableHint.
  ///
  /// In en, this message translates to:
  /// **'Table number or name'**
  String get posTableHint;

  /// No description provided for @posGuests.
  ///
  /// In en, this message translates to:
  /// **'Guests'**
  String get posGuests;

  /// No description provided for @posTableLabel.
  ///
  /// In en, this message translates to:
  /// **'Table {table}'**
  String posTableLabel(String table);

  /// No description provided for @posTableGuests.
  ///
  /// In en, this message translates to:
  /// **'Table {table} · {count} guests'**
  String posTableGuests(String table, int count);

  /// No description provided for @posNoTables.
  ///
  /// In en, this message translates to:
  /// **'No open tables. Start one when guests sit down.'**
  String get posNoTables;

  /// No description provided for @posTabItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String posTabItems(int count);

  /// No description provided for @posSendToKitchen.
  ///
  /// In en, this message translates to:
  /// **'Send to kitchen'**
  String get posSendToKitchen;

  /// No description provided for @posSentToKitchen.
  ///
  /// In en, this message translates to:
  /// **'Sent to the kitchen'**
  String get posSentToKitchen;

  /// No description provided for @posNothingNew.
  ///
  /// In en, this message translates to:
  /// **'Nothing new for the kitchen.'**
  String get posNothingNew;

  /// No description provided for @posSaveTab.
  ///
  /// In en, this message translates to:
  /// **'Save table'**
  String get posSaveTab;

  /// No description provided for @posTabSaved.
  ///
  /// In en, this message translates to:
  /// **'Table saved'**
  String get posTabSaved;

  /// No description provided for @posCloseTab.
  ///
  /// In en, this message translates to:
  /// **'Close table'**
  String get posCloseTab;

  /// No description provided for @posCloseTabBody.
  ///
  /// In en, this message translates to:
  /// **'The table\'s order is cleared without a sale.'**
  String get posCloseTabBody;

  /// No description provided for @posTabsNeedInternet.
  ///
  /// In en, this message translates to:
  /// **'Tables need the internet.'**
  String get posTabsNeedInternet;

  /// No description provided for @posKitchenPrinters.
  ///
  /// In en, this message translates to:
  /// **'Kitchen printers'**
  String get posKitchenPrinters;

  /// No description provided for @posKitchenPrintersBody.
  ///
  /// In en, this message translates to:
  /// **'Each printer gets the items of its categories when an order goes to the kitchen. Pick none to send it everything.'**
  String get posKitchenPrintersBody;

  /// No description provided for @posAddKitchenPrinter.
  ///
  /// In en, this message translates to:
  /// **'Add a kitchen printer'**
  String get posAddKitchenPrinter;

  /// No description provided for @posKitchenName.
  ///
  /// In en, this message translates to:
  /// **'Name, e.g. Grill or Bar'**
  String get posKitchenName;

  /// No description provided for @posAllCategories.
  ///
  /// In en, this message translates to:
  /// **'Every category'**
  String get posAllCategories;

  /// No description provided for @posKitchenTicket.
  ///
  /// In en, this message translates to:
  /// **'KITCHEN'**
  String get posKitchenTicket;

  /// No description provided for @posKitchenAdded.
  ///
  /// In en, this message translates to:
  /// **'ADDED'**
  String get posKitchenAdded;

  /// No description provided for @posKitchenUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t print to {name}.'**
  String posKitchenUnreachable(String name);

  /// No description provided for @loadErrorOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline'**
  String get loadErrorOfflineTitle;

  /// No description provided for @loadErrorOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection and try again.'**
  String get loadErrorOfflineBody;

  /// No description provided for @loadErrorFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get loadErrorFailedTitle;

  /// No description provided for @loadErrorFailedBody.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load this. Please try again in a moment.'**
  String get loadErrorFailedBody;

  /// No description provided for @loadErrorInlineTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this'**
  String get loadErrorInlineTitle;

  /// No description provided for @loadErrorInlineOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'Check your connection.'**
  String get loadErrorInlineOfflineBody;

  /// No description provided for @loadErrorInlineFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Please try again.'**
  String get loadErrorInlineFailedBody;

  /// No description provided for @loadErrorMore.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load more'**
  String get loadErrorMore;

  /// No description provided for @loadErrorRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get loadErrorRetry;

  /// No description provided for @loadErrorTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get loadErrorTryAgain;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'en',
        'es',
        'fr',
        'hi',
        'tr',
        'ur'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
