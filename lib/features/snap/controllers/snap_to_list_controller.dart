import 'dart:convert';
import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/data/products_repository.dart';
import '../../../core/data/upload_repository.dart';
import '../../../core/models/seller_onboarding.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/money/money.dart';
import '../../../core/network/api_exception.dart';
import '../../products/controllers/product_edit_controller.dart'
    show ProductLimits;
import '../../products/controllers/products_controller.dart';

class SnapToListController extends GetxController {
  SnapToListController({
    ProductsRepository? products,
    UploadRepository? uploads,
  })  : _products = products ?? ProductsRepository(),
        _uploads = uploads ?? UploadRepository();

  final ProductsRepository _products;
  final UploadRepository _uploads;
  final ImagePicker _picker = ImagePicker();

  static const titleMaxLength = ProductLimits.title;
  static const descriptionMaxLength = ProductLimits.description;

  final phase = 'pick'.obs; // pick | analyzing | review
  final title = ''.obs;
  final category = ''.obs;
  final price = ''.obs;

  /// Entered by the seller on the review step; never guessed.
  final stock = ''.obs;
  final description = ''.obs;

  /// AI price suggestion and confidence (0-100); null when the AI gave none.
  final suggestedPrice = RxnDouble();
  final confidencePercent = RxnInt();
  final tags = <String>[].obs;
  final errorMessage = ''.obs;
  final imagePath = RxnString();
  final imageUrl = RxnString();
  final categoryId = RxnInt();
  final categories = <CatalogCategory>[].obs;
  final isPublishing = false.obs;

  // Inline field errors on the review step.
  final titleError = RxnString();
  final priceError = RxnString();
  final stockError = RxnString();
  final categoryError = RxnString();

  /// The AI's category guesses, kept so matching can re-run when the
  /// category list arrives after the analysis.
  List<String> _categoryHints = const [];

  /// The hero-image upload, started in the background once the draft is
  /// ready so publishing doesn't wait on it.
  Future<String>? _upload;

  @override
  void onInit() {
    super.onInit();
    ever<List<CatalogCategory>>(categories, (_) => _matchCategory());
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      categories.assignAll(await _products.categories());
    } catch (_) {}
  }

  Future<void> pickFromCamera() => _pick(ImageSource.camera);

  Future<void> pickFromGallery() => _pick(ImageSource.gallery);

  Future<void> _pick(ImageSource source) async {
    if (phase.value == 'analyzing') return;
    errorMessage.value = '';
    XFile? file;
    try {
      file = await _picker.pickImage(
          source: source, imageQuality: 85, maxWidth: 1600);
    } catch (_) {
      errorMessage.value = l10n.snapPickFailed;
      return;
    }
    if (file == null) return;
    imagePath.value = file.path;
    imageUrl.value = null;
    _upload = null;
    await analyze();
  }

  String get _mimeType {
    final path = imagePath.value?.toLowerCase() ?? '';
    if (path.endsWith('.png')) return 'image/png';
    if (path.endsWith('.webp')) return 'image/webp';
    return 'image/jpeg';
  }

  // Any of the app's bundled languages, so the AI drafts the listing in the
  // seller's own language rather than only English/Arabic.
  String get _locale => RapidLanguages.byCode(Get.locale?.languageCode).code;

  Future<void> analyze() async {
    final path = imagePath.value;
    if (path == null) return;

    phase.value = 'analyzing';
    errorMessage.value = '';
    _clearFieldErrors();
    try {
      final bytes = await File(path).readAsBytes();
      final draft = await _products.generateListing(
        imageBase64: base64Encode(bytes),
        mimeType: _mimeType,
        locale: _locale,
      );

      title.value = draft.title.length > titleMaxLength
          ? draft.title.substring(0, titleMaxLength)
          : draft.title;
      description.value = draft.description.length > descriptionMaxLength
          ? draft.description.substring(0, descriptionMaxLength)
          : draft.description;
      final suggested = draft.suggestedPrice;
      price.value = suggested == null ? '' : Money.editText(suggested);
      suggestedPrice.value = suggested;
      confidencePercent.value =
          draft.confidence == null ? null : (draft.confidence! * 100).round();
      tags.assignAll(draft.tags);

      _categoryHints = draft.categoryHints;
      categoryId.value = null;
      category.value = '';
      _matchCategory();

      if (draft.imageUrl != null && draft.imageUrl!.isNotEmpty) {
        // The server kept the photo; no second upload needed.
        imageUrl.value = draft.imageUrl;
      } else {
        _startUpload(path);
      }

      phase.value = 'review';
    } catch (e) {
      // ApiException hides every 5xx body, so name the one the seller can
      // act on: no AI provider set up on this marketplace.
      errorMessage.value = e is ApiException
          ? (e.code == 'ai_not_configured' ? l10n.snapAiUnavailable : e.message)
          : l10n.snapAnalyzeFailed;
      phase.value = 'pick';
    }
  }

  void _startUpload(String path) {
    final upload = _uploads.upload(file: File(path), folder: 'product-images');
    _upload = upload;
    upload.then((url) {
      if (_upload == upload) imageUrl.value = url;
    }, onError: (_) {
      // Retried on publish.
    });
  }

  /// Pre-selects a category only on a real match against the AI's hints;
  /// otherwise the seller picks. Never overrides the seller's own choice.
  void _matchCategory() {
    if (categoryId.value != null || categories.isEmpty) return;
    final hints = _categoryHints
        .map((h) => h.trim().toLowerCase())
        .where((h) => h.isNotEmpty)
        .toList();
    if (hints.isEmpty) return;
    for (final hint in hints) {
      for (final c in categories) {
        final name = c.name.toLowerCase();
        final slug = c.slug.toLowerCase();
        if (name == hint ||
            slug == hint ||
            name.contains(hint) ||
            hint.contains(name)) {
          selectCategory(c);
          return;
        }
      }
    }
  }

  void selectCategory(CatalogCategory value) {
    categoryId.value = value.id;
    category.value = value.name;
    categoryError.value = null;
  }

  Future<void> reloadCategories() => _loadCategories();

  void discard() => Get.back(closeOverlays: true);

  void _clearFieldErrors() {
    titleError.value = null;
    priceError.value = null;
    stockError.value = null;
    categoryError.value = null;
  }

  Future<String?> _heroUrl() async {
    if (imageUrl.value != null) return imageUrl.value;
    final path = imagePath.value;
    if (path == null) return null;
    try {
      final url = await (_upload ??
          _uploads.upload(file: File(path), folder: 'product-images'));
      imageUrl.value = url;
      return url;
    } catch (_) {
      // A failed background upload is retried once here.
      _upload = null;
      final url =
          await _uploads.upload(file: File(path), folder: 'product-images');
      imageUrl.value = url;
      return url;
    }
  }

  Future<void> publish() async {
    if (isPublishing.value) return;
    errorMessage.value = '';
    final parsedPrice = Money.parse(price.value);
    final parsedStock = Money.parseInt(stock.value);

    titleError.value =
        title.value.trim().isEmpty ? l10n.prodErrorTitleRequired : null;
    priceError.value = parsedPrice == null || parsedPrice < 0
        ? l10n.prodErrorPriceInvalid
        : null;
    stockError.value =
        parsedStock == null || parsedStock < 0 ? l10n.snapErrorStock : null;
    categoryError.value =
        categoryId.value == null ? l10n.snapErrorSelectCategory : null;
    if (titleError.value != null ||
        priceError.value != null ||
        stockError.value != null ||
        categoryError.value != null) {
      errorMessage.value = l10n.prodErrorFixFields;
      return;
    }

    isPublishing.value = true;
    try {
      String? hero;
      try {
        hero = await _heroUrl();
      } catch (e) {
        errorMessage.value =
            e is ApiException ? e.message : l10n.prodPhotoUploadFailed;
        return;
      }
      await _products.create({
        'title': title.value.trim(),
        'description': description.value.trim(),
        'price': parsedPrice,
        'stock_qty': parsedStock,
        'status': 'active',
        'category_id': categoryId.value,
        'ai_generated': true,
        'tags': tags.toList(),
        if (hero != null) 'hero_image_url': hero,
      });
      if (Get.isRegistered<ProductsController>()) {
        Get.find<ProductsController>().loadData();
      }
      final published = title.value.trim();
      Get.back(result: true, closeOverlays: true);
      RapidToast.success(published, title: l10n.snapPublished);
    } catch (e) {
      if (e is ApiException && e.fieldErrors != null) {
        final f = e.fieldErrors!;
        titleError.value = f['title']?.firstOrNull;
        priceError.value = f['price']?.firstOrNull;
        stockError.value = f['stock_qty']?.firstOrNull;
        categoryError.value = f['category_id']?.firstOrNull;
      }
      errorMessage.value = friendlyError(e);
    } finally {
      isPublishing.value = false;
    }
  }
}
