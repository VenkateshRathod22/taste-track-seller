import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/data/products_repository.dart';
import '../../../core/data/upload_repository.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/models/seller_onboarding.dart';
import '../../../core/models/seller_product.dart';
import '../../../core/money/money.dart';
import '../../../core/network/api_exception.dart';
import '../../profile/controllers/profile_controller.dart';
import 'products_controller.dart';

/// Server limits (SellerProductController::validated).
abstract final class ProductLimits {
  static const title = 200;
  static const description = 10000;
  static const sku = 80;
  static const optionText = 80;
  static const optionStock = 100000;
}

class EditableOptionRow {
  EditableOptionRow({
    this.id,
    String value = '',
    String priceDelta = '',
    this.initialStock,
    this.sku,
    this.isAvailable = true,
  })  : value = TextEditingController(text: value),
        priceDelta = TextEditingController(text: priceDelta),
        stock = TextEditingController(
            text: initialStock == null ? '' : '$initialStock');

  factory EditableOptionRow.fromModel(SellerProductOption option) {
    return EditableOptionRow(
      id: option.id,
      value: option.value,
      priceDelta:
          option.priceDelta == 0 ? '' : Money.editText(option.priceDelta),
      initialStock: option.stockQty,
      sku: option.sku,
      isAvailable: option.isAvailable,
    );
  }

  /// Server id; sent back so the option keeps its identity (carts and past
  /// orders point at it).
  final int? id;
  final TextEditingController value;
  final TextEditingController priceDelta;

  /// Stock as loaded from the server: null = not tracked. Orders change
  /// it server-side, so the field is only sent when the seller edits it.
  final int? initialStock;

  /// Optional units left; empty means "don't track".
  final TextEditingController stock;
  final String? sku;
  bool isAvailable;

  /// Inline error under the price field; null when valid.
  String? priceError;

  /// Inline error under the stock field; null when valid.
  String? stockError;

  bool get isOutOfStock => initialStock != null && initialStock! <= 0;

  void dispose() {
    value.dispose();
    priceDelta.dispose();
    stock.dispose();
  }

  /// Reads the stock field: (ok, value). Empty → (true, null).
  (bool, int?) _parseStock() {
    final raw = stock.text.trim();
    if (raw.isEmpty) return (true, null);
    final parsed = Money.parseInt(raw);
    if (parsed == null || parsed < 0 || parsed > ProductLimits.optionStock) {
      return (false, null);
    }
    return (true, parsed);
  }

  /// Null when the row is blank (skipped). Sets [priceError] and returns
  /// null when the amount can't be read.
  Map<String, dynamic>? toPayload() {
    final label = value.text.trim();
    final rawDelta = priceDelta.text.trim();
    priceError = null;
    stockError = null;
    if (label.isEmpty) return null;
    double delta = 0;
    if (rawDelta.isNotEmpty) {
      final parsed = Money.parse(rawDelta);
      if (parsed == null) {
        priceError = l10n.prodErrorAmountInvalid;
      } else {
        delta = parsed;
      }
    }
    final (stockOk, stockValue) = _parseStock();
    if (!stockOk) stockError = l10n.prodOptStockInvalid;
    if (priceError != null || stockError != null) return null;
    // Only when changed: an untouched field must not overwrite stock that
    // orders have used since the screen loaded. null clears tracking.
    final stockChanged =
        id == null ? stockValue != null : stockValue != initialStock;
    return {
      if (id != null) 'id': id,
      'value': label,
      'price_delta': delta,
      if (stockChanged) 'stock_qty': stockValue,
      'is_available': isAvailable,
      if (sku != null && sku!.isNotEmpty) 'sku': sku,
    };
  }
}

class EditableOptionGroup {
  EditableOptionGroup({
    this.id,
    required this.name,
    this.selectionType = 'single',
    this.isRequired = false,
    List<EditableOptionRow>? options,
  }) : options = options ?? [EditableOptionRow()];

  final int? id;
  final TextEditingController name;
  String selectionType;
  bool isRequired;
  final List<EditableOptionRow> options;

  factory EditableOptionGroup.create({
    required String name,
    required String selectionType,
    bool isRequired = false,
  }) {
    return EditableOptionGroup(
      name: TextEditingController(text: name),
      selectionType: selectionType,
      isRequired: isRequired,
      options: [EditableOptionRow()],
    );
  }

  factory EditableOptionGroup.fromModel(SellerProductOptionGroup group) {
    return EditableOptionGroup(
      id: group.id,
      name: TextEditingController(text: group.name),
      selectionType: group.selectionType,
      isRequired: group.isRequired,
      options: group.options.isEmpty
          ? [EditableOptionRow()]
          : group.options.map(EditableOptionRow.fromModel).toList(),
    );
  }

  bool get hasErrors =>
      options.any((o) => o.priceError != null || o.stockError != null);

  void dispose() {
    name.dispose();
    for (final option in options) {
      option.dispose();
    }
  }

  Map<String, dynamic>? toPayload() {
    final groupName = name.text.trim();
    // Run every row so each one gets its own error state.
    final opts = options.map((o) => o.toPayload()).toList();
    if (groupName.isEmpty) return null;
    final valid = opts.whereType<Map<String, dynamic>>().toList();
    if (valid.isEmpty) return null;
    return {
      if (id != null) 'id': id,
      'name': groupName,
      'selection_type': selectionType,
      'is_required': isRequired,
      'min_select': isRequired ? 1 : 0,
      if (selectionType == 'single') 'max_select': 1,
      'options': valid,
    };
  }
}

class ProductEditController extends GetxController {
  ProductEditController({
    ProductsRepository? products,
    UploadRepository? uploads,
  })  : _products = products ?? ProductsRepository(),
        _uploads = uploads ?? UploadRepository();

  final ProductsRepository _products;
  final UploadRepository _uploads;
  final ImagePicker _picker = ImagePicker();

  final isLoading = false.obs;
  final isSaving = false.obs;
  final isDeleting = false.obs;
  final isUploading = false.obs;
  final errorMessage = ''.obs;
  final title = TextEditingController();
  final description = TextEditingController();
  final price = TextEditingController();
  final compareAtPrice = TextEditingController();

  /// Starts empty for a new product: the seller must say how many they have.
  final stock = TextEditingController();
  final sku = TextEditingController();
  final barcode = TextEditingController();
  final scaleCode = TextEditingController();
  final soldByWeight = false.obs;
  final tags = TextEditingController();
  final status = 'active'.obs;
  final categoryId = RxnInt();

  /// Name of the product's saved category, shown when it isn't in the
  /// picker list (e.g. it was deactivated).
  final categoryName = RxnString();
  final heroImageUrl = RxnString();

  /// Local file shown while its upload is in flight.
  final pendingImagePath = RxnString();
  final categories = <CatalogCategory>[].obs;
  final optionGroups = <EditableOptionGroup>[].obs;
  final isNew = true.obs;
  int? productId;

  // Inline field errors.
  final titleError = RxnString();
  final priceError = RxnString();
  final compareError = RxnString();
  final stockError = RxnString();
  final skuError = RxnString();
  final scaleCodeError = RxnString();
  final categoryError = RxnString();

  /// The option groups as loaded, so a save only sends them when changed.
  String _initialGroupsJson = '[]';

  /// Stock as loaded. Orders decrement stock on the server while this screen
  /// is open, so a save only sends stock when the seller actually changed it.
  int? _initialStock;

  /// "Track stock": off = no count kept (null stock_qty), the product never
  /// sells out by count. Off by default for restaurants.
  final trackStock = true.obs;

  /// Pharmacy stores mark prescription-only medicines (docs/PRESCRIPTIONS.md).
  final requiresPrescription = false.obs;
  bool get isPharmacy =>
      Get.isRegistered<ProfileController>() &&
      Get.find<ProfileController>().onboarding?.module == 'pharmacy';
  bool _initialTracked = true;

  /// The status as loaded, for the restock prompt.
  String _initialStatus = 'active';

  /// An admin took the product off sale: only paused/draft can be chosen.
  final adminLocked = false.obs;
  final adminLockReason = RxnString();

  /// Specifications the category asks for, and their values by key.
  final specFields = <SpecField>[].obs;
  final specValues = <String, String>{}.obs;
  final Map<String, TextEditingController> _specText = {};
  final specsError = RxnString();
  Map<String, String> _initialSpecs = const {};
  int _specsToken = 0;

  /// The text field for a text / number spec.
  TextEditingController specText(String key) => _specText.putIfAbsent(
      key, () => TextEditingController(text: specValues[key] ?? ''));

  /// Options whose quick switch is in flight.
  final optionBusy = <int>{}.obs;
  bool _heroRemoved = false;

  bool get isBusy =>
      isSaving.value ||
      isUploading.value ||
      isDeleting.value ||
      otherImageUploading.any((e) => e.value);

  // Additional product images (5 slots).
  final otherImagePaths = <String?>[
    null,
    null,
    null,
    null,
    null,
  ].obs;

  final otherImageUrls = <String?>[
    null,
    null,
    null,
    null,
    null,
  ].obs;

// Independent loading state for each image.
  final otherImageUploading = List.generate(
    5,
    (_) => false.obs,
  );

  @override
  void onInit() {
    super.onInit();
    final idParam = Get.parameters['id'];
    isNew.value = idParam == null || idParam == 'new';
    _loadCategories();
    ever<int?>(categoryId, _loadSpecFields);
    if (!isNew.value) {
      productId = int.tryParse(idParam!);
      if (productId != null) _load(productId!);
    } else {
      // Restaurants cook to order: new dishes start without a stock count.
      final module = Get.isRegistered<ProfileController>()
          ? Get.find<ProfileController>().onboarding?.module
          : null;
      trackStock.value = module != 'food';
    }
  }

  Future<void> pickOtherImage(int index) async {
    if (index < 0 || index >= 5 || otherImageUploading[index].value) {
      return;
    }

    errorMessage.value = '';

    XFile? file;

    try {
      file = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1600,
        imageQuality: 85,
      );
    } catch (_) {
      errorMessage.value = l10n.prodPhotoPickFailed;
      return;
    }

    if (file == null) return;

    // Show selected local image immediately.
    otherImagePaths[index] = file.path;
    otherImageUrls[index] = null;

    // Only this image shows its loading indicator.
    otherImageUploading[index].value = true;

    try {
      final url = await _uploads.upload(
        file: File(file.path),
        folder: 'product-images',
      );

      otherImageUrls[index] = url;
      otherImagePaths[index] = null;
    } catch (e) {
      errorMessage.value =
          e is ApiException ? e.message : l10n.prodPhotoUploadFailed;
    } finally {
      otherImageUploading[index].value = false;
    }
  }

  void removeOtherImage(int index) {
    if (otherImageUploading[index].value) return;

    otherImagePaths[index] = null;
    otherImageUrls[index] = null;
  }

  Future<void> _loadCategories() async {
    try {
      categories.assignAll(await _products.categories());
    } catch (_) {}
  }

  Future<void> reloadCategories() => _loadCategories();

  Future<void> _loadSpecFields(int? id) async {
    final token = ++_specsToken;
    if (id == null) {
      specFields.clear();
      return;
    }
    try {
      final fields = await _products.specFields(id);
      if (token != _specsToken) return;
      specFields.assignAll(fields);
    } catch (_) {
      if (token == _specsToken) specFields.clear();
    }
  }

  /// Current spec values for the fields on screen ("" = not set).
  Map<String, String> _specsPayload() => {
        for (final f in specFields)
          f.key: (f.type == 'text' || f.type == 'number')
              ? specText(f.key).text.trim()
              : (specValues[f.key] ?? ''),
      };

  Future<void> _load(int id) async {
    isLoading.value = true;
    try {
      final product = await _products.show(id);
      _apply(product);
    } catch (e) {
      errorMessage.value = friendlyError(e);
    } finally {
      isLoading.value = false;
    }
  }

  void _apply(SellerProduct product) {
    title.text = product.title;
    description.text = product.description ?? '';
    price.text = Money.editText(product.price);
    compareAtPrice.text = product.compareAtPrice == null
        ? ''
        : Money.editText(product.compareAtPrice!);
    stock.text = product.stock == null ? '' : '${product.stock}';
    _initialStock = product.stock;
    trackStock.value = product.tracksStock;
    _initialTracked = product.tracksStock;
    requiresPrescription.value = product.requiresPrescription;
    _initialStatus = product.statusApiValue;
    adminLocked.value = product.adminLocked;
    adminLockReason.value = product.adminLockReason;
    sku.text = product.sku ?? '';
    barcode.text = product.barcode ?? '';
    scaleCode.text = product.scaleCode ?? '';
    soldByWeight.value = product.soldByWeight;
    tags.text = product.tags.join(', ');
    status.value = product.statusApiValue;
    specValues.assignAll(product.specs);
    _initialSpecs = Map.of(product.specs);
    for (final entry in _specText.entries) {
      entry.value.text = product.specs[entry.key] ?? '';
    }
    categoryId.value = product.categoryId;
    categoryName.value = product.categoryName;
// Load the main product image.
    heroImageUrl.value = product.heroImageUrl;

// Load remaining images into the five additional slots.
    final heroUrl = heroImageUrl.value?.trim();

    final additionalImages = product.images
        .map((image) => image.url.trim())
        .where((url) => url.isNotEmpty && url != heroUrl)
        .toList(growable: false);

    for (var i = 0; i < 5; i++) {
      otherImageUrls[i] =
          i < additionalImages.length ? additionalImages[i] : null;

      otherImagePaths[i] = null;
      otherImageUploading[i].value = false;
    }
    for (final group in optionGroups) {
      group.dispose();
    }
    optionGroups.assignAll(
      product.optionGroups.map(EditableOptionGroup.fromModel).toList(),
    );
    _initialGroupsJson = jsonEncode(_groupsPayload());
  }

  Future<void> pickImage() async {
    if (isUploading.value) return;
    errorMessage.value = '';
    XFile? file;
    try {
      file = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1600,
        imageQuality: 85,
      );
    } catch (_) {
      errorMessage.value = l10n.prodPhotoPickFailed;
      return;
    }
    if (file == null) return;

    isUploading.value = true;
    pendingImagePath.value = file.path;
    try {
      heroImageUrl.value = await _uploads.upload(
          file: File(file.path), folder: 'product-images');
      _heroRemoved = false;
    } catch (e) {
      errorMessage.value =
          e is ApiException ? e.message : l10n.prodPhotoUploadFailed;
    } finally {
      pendingImagePath.value = null;
      isUploading.value = false;
    }
  }

  void removeImage() {
    if (isUploading.value) return;
    heroImageUrl.value = null;
    _heroRemoved = true;
  }

  void addVariationGroup() {
    optionGroups.add(
      EditableOptionGroup.create(
        name: l10n.prodDefaultVariationName,
        selectionType: 'single',
        isRequired: true,
      ),
    );
  }

  void addAddonGroup() {
    optionGroups.add(
      EditableOptionGroup.create(
        name: l10n.prodGroupAddons,
        selectionType: 'multiple',
        isRequired: false,
      ),
    );
  }

  void removeGroup(int index) {
    final group = optionGroups.removeAt(index);
    group.dispose();
  }

  void addOption(int groupIndex) {
    optionGroups[groupIndex].options.add(EditableOptionRow());
    optionGroups.refresh();
  }

  void removeOption(int groupIndex, int optionIndex) {
    final group = optionGroups[groupIndex];
    if (group.options.length <= 1) return;
    final option = group.options.removeAt(optionIndex);
    option.dispose();
    optionGroups.refresh();
  }

  void setOptionAvailable(int groupIndex, int optionIndex, bool value) {
    final option = optionGroups[groupIndex].options[optionIndex];
    final id = productId;
    // A saved option on a saved product switches right away (sold out /
    // back) without the rest of the form having to be saved.
    if (option.id != null && id != null && !isNew.value) {
      _saveOptionNow(id, option, value);
      return;
    }
    option.isAvailable = value;
    optionGroups.refresh();
  }

  Future<void> _saveOptionNow(
      int productId, EditableOptionRow option, bool value) async {
    final optionId = option.id!;
    if (optionBusy.contains(optionId)) return;
    optionBusy.add(optionId);
    final before = option.isAvailable;
    option.isAvailable = value;
    optionGroups.refresh();
    try {
      await _products.setOptionAvailable(productId, optionId, available: value);
      // Keep the "unchanged" snapshot in step so Save doesn't resend it.
      final groups = jsonDecode(_initialGroupsJson);
      if (groups is List) {
        for (final group in groups) {
          for (final o in (group is Map ? group['options'] as List? : null) ??
              const []) {
            if (o is Map && o['id'] == optionId) o['is_available'] = value;
          }
        }
        _initialGroupsJson = jsonEncode(groups);
      }
      RapidToast.show(
        option.value.text.trim(),
        title: value ? l10n.quickOptionOn : l10n.quickOptionOff,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      option.isAvailable = before;
      RapidToast.error(friendlyError(e));
    } finally {
      optionBusy.remove(optionId);
      optionGroups.refresh();
    }
  }

  void setTrackStock(bool value) {
    trackStock.value = value;
    if (!value) stockError.value = null;
  }

  void setGroupRequired(int index, bool value) {
    optionGroups[index].isRequired = value;
    optionGroups.refresh();
  }

  void setGroupSelectionType(int index, String type) {
    optionGroups[index].selectionType = type;
    optionGroups.refresh();
  }

  List<Map<String, dynamic>> _groupsPayload() => optionGroups
      .map((g) => g.toPayload())
      .whereType<Map<String, dynamic>>()
      .toList(growable: false);

  /// Validates every field, setting inline errors. True when all are valid.
  bool _validate({
    required double? parsedPrice,
    required int? parsedStock,
    required double? parsedCompare,
    required String compareRaw,
  }) {
    titleError.value =
        title.text.trim().isEmpty ? l10n.prodErrorTitleRequired : null;
    priceError.value = parsedPrice == null || parsedPrice < 0
        ? l10n.prodErrorPriceInvalid
        : null;
    stockError.value =
        trackStock.value && (parsedStock == null || parsedStock < 0)
            ? l10n.prodErrorStockInvalid
            : null;
    if (compareRaw.isNotEmpty && (parsedCompare == null || parsedCompare < 0)) {
      compareError.value = l10n.prodErrorOriginalPriceInvalid;
    } else if (parsedCompare != null &&
        parsedPrice != null &&
        parsedCompare < parsedPrice) {
      compareError.value = l10n.prodErrorOriginalPriceLow;
    } else {
      compareError.value = null;
    }
    categoryError.value =
        categoryId.value == null ? l10n.prodErrorSelectCategory : null;
    skuError.value = null;
    final scale = scaleCode.text.trim();
    scaleCodeError.value = scale.isEmpty || RegExp(r'^\d{5}$').hasMatch(scale)
        ? null
        : l10n.prodScaleCodeError;

    return titleError.value == null &&
        scaleCodeError.value == null &&
        priceError.value == null &&
        stockError.value == null &&
        compareError.value == null &&
        categoryError.value == null;
  }

  /// Maps a 422's field errors onto the inline errors. True if any matched.
  bool _applyServerErrors(ApiException e) {
    final fields = e.fieldErrors;
    if (fields == null || fields.isEmpty) return false;
    String? first(String key) => fields[key]?.firstOrNull;
    titleError.value = first('title');
    priceError.value = first('price');
    compareError.value = first('compare_at_price');
    stockError.value = first('stock_qty');
    skuError.value = first('sku');
    scaleCodeError.value = first('scale_code');
    categoryError.value = first('category_id');
    specsError.value = first('specs');
    return [
      specsError.value,
      titleError.value,
      priceError.value,
      compareError.value,
      stockError.value,
      skuError.value,
      scaleCodeError.value,
      categoryError.value,
    ].any((v) => v != null);
  }

  List<Map<String, dynamic>> _imagesPayload() {
    final galleryUrls = <String>[];

    // Collect uploaded additional image URLs.
    for (final rawUrl in otherImageUrls) {
      final url = rawUrl?.trim();

      if (url == null || url.isEmpty || galleryUrls.contains(url)) {
        continue;
      }

      galleryUrls.add(url);
    }

    // The selected cover image is the hero.
    String? heroUrl = heroImageUrl.value?.trim();

    if (heroUrl != null && heroUrl.isEmpty) {
      heroUrl = null;
    }

    // When the cover is removed, promote the first gallery image.
    if (heroUrl == null && galleryUrls.isNotEmpty) {
      heroUrl = galleryUrls.first;
    }

    final allUrls = <String>[];

    // Always place the hero image first.
    if (heroUrl != null) {
      allUrls.add(heroUrl);
    }

    // Append remaining gallery images.
    for (final url in galleryUrls) {
      if (!allUrls.contains(url)) {
        allUrls.add(url);
      }
    }

    return [
      for (final url in allUrls)
        {
          'url': url,
          'is_hero': url == heroUrl,
        },
    ];
  }

  Future<void> save() async {
    if (isBusy) return;
    if (isUploading.value) {
      errorMessage.value = l10n.prodWaitForUpload;
      return;
    }
    final parsedPrice = Money.parse(price.text);
    final parsedStock = Money.parseInt(stock.text);
    final compareRaw = compareAtPrice.text.trim();
    final parsedCompare = compareRaw.isEmpty ? null : Money.parse(compareRaw);

    final fieldsOk = _validate(
      parsedPrice: parsedPrice,
      parsedStock: parsedStock,
      parsedCompare: parsedCompare,
      compareRaw: compareRaw,
    );
    final groupsPayload = _groupsPayload();
    final optionsOk = !optionGroups.any((g) => g.hasErrors);
    optionGroups.refresh();
    if (!fieldsOk || !optionsOk) {
      errorMessage.value = l10n.prodErrorFixFields;
      return;
    }

    // Restocked something that was sold out: offer to put it back on sale
    // (the server also flips it when the count goes from 0 to more).
    if (trackStock.value &&
        status.value == 'out_of_stock' &&
        !adminLocked.value &&
        (parsedStock ?? 0) > 0 &&
        (isNew.value ||
            (_initialStock ?? 0) <= 0 ||
            _initialStatus == 'out_of_stock')) {
      final relist = await Get.dialog<bool>(AlertDialog(
        title: Text(l10n.quickRestockTitle),
        content: Text(l10n.quickRestockBody),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text(l10n.quickRestockKeep),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: Text(l10n.quickRestockActivate),
          ),
        ],
      ));
      if (relist == true) status.value = 'active';
    }

    // Only send option groups when they changed: the server upserts by id
    // and deletes any id that's missing.
    final groupsChanged = isNew.value
        ? groupsPayload.isNotEmpty
        : jsonEncode(groupsPayload) != _initialGroupsJson;

    final specs = _specsPayload();
    final specsChanged =
        specs.entries.any((e) => e.value != (_initialSpecs[e.key] ?? ''));

    isSaving.value = true;
    errorMessage.value = '';
    specsError.value = null;
    final imagesPayload = _imagesPayload();

// Get the exact hero URL used in the images array.
    final heroUrlForPayload =
        imagesPayload.isEmpty ? null : imagesPayload.first['url'] as String;
    final body = <String, dynamic>{
      if (specs.isNotEmpty && specsChanged) 'specs': specs,
      'title': title.text.trim(),
      'description':
          description.text.trim().isEmpty ? null : description.text.trim(),
      'price': parsedPrice,
      'compare_at_price': parsedCompare,
      // Untracked = null. Otherwise only when changed (orders move it).
      if (!trackStock.value && (isNew.value || _initialTracked))
        'stock_qty': null
      else if (trackStock.value &&
          (isNew.value || !_initialTracked || parsedStock != _initialStock))
        'stock_qty': parsedStock,
      'status': status.value,
      'category_id': categoryId.value,
      'sku': sku.text.trim().isEmpty ? null : sku.text.trim(),
      'barcode': barcode.text.trim().isEmpty ? null : barcode.text.trim(),
      'scale_code':
          scaleCode.text.trim().isEmpty ? null : scaleCode.text.trim(),
      'sold_by_weight': soldByWeight.value,
      if (isPharmacy) 'requires_prescription': requiresPrescription.value,
      'tags': tags.text.trim().isEmpty ? <String>[] : tags.text.trim(),
      if (groupsChanged) 'option_groups': groupsPayload,
      // Send both fields in CREATE and UPDATE.
      'hero_image_url': heroUrlForPayload,
      'images': imagesPayload,
    };

    try {
      final created = isNew.value;
      if (created) {
        await _products.create(body);
      } else {
        await _products.update(productId!, body);
      }
      if (Get.isRegistered<ProductsController>()) {
        Get.find<ProductsController>().loadData();
      }
      Get.back(result: true, closeOverlays: true);
      RapidToast.success(
        created ? l10n.prodSnackCreated : l10n.prodSnackUpdated,
      );
    } catch (e) {
      if (e is ApiException && _applyServerErrors(e)) {
        errorMessage.value = l10n.prodErrorFixFields;
      } else {
        errorMessage.value = friendlyError(e);
      }
    } finally {
      isSaving.value = false;
    }
  }

  /// Deletes the product (after the screen has confirmed) and leaves.
  Future<void> deleteProduct() async {
    final id = productId;
    if (id == null || isBusy) return;
    isDeleting.value = true;
    errorMessage.value = '';
    try {
      await _products.delete(id);
      if (Get.isRegistered<ProductsController>()) {
        Get.find<ProductsController>().loadData();
      }
      Get.back(result: true, closeOverlays: true);
      RapidToast.success(title.text.trim(), title: l10n.prodDeleted);
    } catch (e) {
      errorMessage.value =
          e is ApiException ? e.message : l10n.prodDeleteFailed;
    } finally {
      isDeleting.value = false;
    }
  }

  @override
  void onClose() {
    title.dispose();
    description.dispose();
    price.dispose();
    compareAtPrice.dispose();
    stock.dispose();
    sku.dispose();
    barcode.dispose();
    scaleCode.dispose();
    tags.dispose();
    for (final c in _specText.values) {
      c.dispose();
    }
    for (final group in optionGroups) {
      group.dispose();
    }
    super.onClose();
  }
}
