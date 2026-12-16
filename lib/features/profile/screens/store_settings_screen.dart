import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/auth/auth_repository.dart';
import '../../../core/data/upload_repository.dart';
import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/location/address_picker.dart';
import '../../../core/models/seller_onboarding.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/address_picker_field.dart';
import '../../../core/widgets/seller_ui.dart';
import '../../dashboard/controllers/dashboard_controller.dart';
import '../widgets/hours_format.dart';
import '../../../core/network/media_url.dart';

class StoreSettingsController extends GetxController {
  StoreSettingsController({UploadRepository? uploads, AddressPicker? address})
      : _uploads = uploads ?? UploadRepository(),
        address = address ?? AddressPicker();

  static const prepTimeOptions = [5, 10, 15, 20, 30, 45, 60, 90];

  final UploadRepository _uploads;
  final ImagePicker _picker = ImagePicker();
  final AddressPicker address;

  final storeName = TextEditingController();
  final description = TextEditingController();

  /// Null when the saved value isn't one of the two options (legacy free
  /// text) — then it's left untouched unless the seller picks one.
  final businessType = RxnString();
  final categories = <CatalogCategory>[].obs;
  final categoryId = RxnInt();
  final logoUrl = RxnString();
  final coverUrl = RxnString();
  final uploading = RxnString(); // 'logo' | 'cover'
  final isAcceptingOrders = true.obs;
  final prepTimeMinutes = RxnInt();
  final acceptsPickup = false.obs;
  final pickupInstructions = TextEditingController();

  /// Saved on its own from the opening hours screen, never by [save].
  final hours = Rx<StoreHours>(const StoreHours());

  /// A zone move the team still has to approve (a live store can't move
  /// itself to another zone / market).
  final pendingZoneChange = Rxn<SellerZoneChange>();
  final isCancellingZone = false.obs;

  final isLoading = false.obs;
  final loadFailed = false.obs;
  final isSaving = false.obs;
  final errorMessage = ''.obs;

  AuthRepository get _auth => Get.find<AuthRepository>();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    loadFailed.value = false;
    errorMessage.value = '';
    try {
      final o = await _auth.fetchOnboarding();
      storeName.text = o.storeName ?? '';
      description.text = o.description ?? '';
      if (BusinessType.options.contains(o.businessType)) {
        businessType.value = o.businessType!;
      }
      logoUrl.value = o.logoUrl;
      coverUrl.value = o.coverUrl;
      categoryId.value = o.primaryCategoryId;
      address.load(o.address);
      isAcceptingOrders.value = o.isAcceptingOrders ?? true;
      prepTimeMinutes.value = o.prepTimeMinutes;
      acceptsPickup.value = o.acceptsPickup;
      pickupInstructions.text = o.pickupInstructions ?? '';
      hours.value = o.hours;
      pendingZoneChange.value = o.pendingZoneChange;
      try {
        categories.assignAll(await _auth.fetchCategories(module: o.module));
      } catch (_) {
        // Category list is optional for saving the rest.
      }
    } catch (e) {
      loadFailed.value = true;
      errorMessage.value = friendlyError(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> openHours() async {
    final result = await AppNav.toOpeningHours(hours.value);
    if (result is StoreHours) hours.value = result;
  }

  Future<void> pickLogo() => _pickImage('logo');

  Future<void> pickCover() => _pickImage('cover');

  void removeCover() => coverUrl.value = null;

  Future<void> _pickImage(String slot) async {
    if (uploading.value != null || isSaving.value) return;
    errorMessage.value = '';
    try {
      final file = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: slot == 'logo' ? 1024 : 2048,
        maxHeight: slot == 'logo' ? 1024 : 2048,
      );
      if (file == null) return;
      uploading.value = slot;
      final url = await _uploads.upload(
        file: File(file.path),
        folder: 'store-images',
      );
      if (slot == 'logo') {
        logoUrl.value = url;
      } else {
        coverUrl.value = url;
      }
    } catch (e) {
      errorMessage.value = friendlyError(e);
    } finally {
      uploading.value = null;
    }
  }

  /// [route] is the screen's own route, closed after a successful save.
  Future<void> save([Route<Object?>? route]) async {
    if (isSaving.value || uploading.value != null) return;
    if (storeName.text.trim().isEmpty) {
      errorMessage.value = l10n.profStoreNameRequired;
      return;
    }
    if (!address.isEmpty && !address.hasSelection) {
      errorMessage.value = l10n.onbErrAddressPick;
      return;
    }
    isSaving.value = true;
    errorMessage.value = '';
    try {
      await _auth.updateStore({
        'store_name': storeName.text.trim(),
        'description':
            description.text.trim().isEmpty ? null : description.text.trim(),
        if (businessType.value != null) 'business_type': businessType.value,
        'logo_url': logoUrl.value,
        'cover_url': coverUrl.value,
        if (categoryId.value != null) 'primary_category_id': categoryId.value,
        if (address.hasSelection) 'address': address.toPayload(),
        if (address.zoneId != null) 'zone_id': address.zoneId,
        'is_accepting_orders': isAcceptingOrders.value,
        'prep_time_minutes': prepTimeMinutes.value,
        'accepts_pickup': acceptsPickup.value,
        'pickup_instructions': pickupInstructions.text.trim().isEmpty
            ? null
            : pickupInstructions.text.trim(),
      });
      if (Get.isRegistered<DashboardController>()) {
        Get.find<DashboardController>().loadData();
      }
      AppNav.closeRoute(route, true);
      RapidToast.success(l10n.profStoreUpdated);
    } on ApiException catch (e) {
      if (e.code == 'zone_change_requires_review') {
        _zoneChangeSubmitted(e);
      } else {
        errorMessage.value = friendlyError(e);
      }
    } catch (e) {
      errorMessage.value = friendlyError(e);
    } finally {
      isSaving.value = false;
    }
  }

  /// The save went through except the zone move, which is now a request
  /// for the team: show it as "submitted for review" and put the address
  /// back to the store's current one (it moves only on approval).
  void _zoneChangeSubmitted(ApiException e) {
    pendingZoneChange.value =
        SellerZoneChange.tryParse(e.data['zone_change_request']) ??
            pendingZoneChange.value;
    final saved = e.data['data'];
    if (saved is Map) {
      try {
        final o = SellerOnboarding.fromJson(Map<String, dynamic>.from(saved));
        address.load(o.address);
        pendingZoneChange.value =
            o.pendingZoneChange ?? pendingZoneChange.value;
      } catch (_) {}
    }
    if (Get.isRegistered<DashboardController>()) {
      Get.find<DashboardController>().loadData();
    }
    RapidToast.info(e.message, title: l10n.profZoneReviewTitle);
  }

  /// Withdraws the pending zone move.
  Future<void> cancelZoneChange() async {
    if (isCancellingZone.value) return;
    isCancellingZone.value = true;
    errorMessage.value = '';
    try {
      final o = await _auth.cancelZoneChange();
      pendingZoneChange.value = o.pendingZoneChange;
    } catch (e) {
      errorMessage.value = friendlyError(e);
    } finally {
      isCancellingZone.value = false;
    }
  }
  //* For get current location

  final RxBool isGettingLocation = false.obs;

  final currentLocationText = ''.obs;
  final currentLatitude = RxnDouble();
  final currentLongitude = RxnDouble();

  Future<void> useCurrentLocation() async {
    if (isGettingLocation.value) return;

    isGettingLocation.value = true;
    errorMessage.value = '';

    try {
      // 1. Check whether GPS is enabled.
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        errorMessage.value =
            'Please enable GPS/location services on your device.';

        await Geolocator.openLocationSettings();
        return;
      }

      // 2. Check location permission.
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        errorMessage.value =
            'Location permission denied. Please allow location access.';
        return;
      }

      if (permission == LocationPermission.deniedForever) {
        errorMessage.value =
            'Location permission permanently denied. Enable it in app settings.';

        await Geolocator.openAppSettings();
        return;
      }

      // 3. Get current GPS coordinates.
      final Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 20),
        ),
      );

      currentLatitude.value = position.latitude;
      currentLongitude.value = position.longitude;

      log(
        'Latitude: ${position.latitude}, '
        'Longitude: ${position.longitude}',
      );

      // 4. Call backend reverse-geocoding API.
      await address.setFromCoordinates(
        lat: position.latitude,
        lng: position.longitude,
      );

      // 5. Update current location text.
      currentLocationText.value = address.text.text;

      log('Resolved Address: ${address.text.text}');
    } on TimeoutException {
      errorMessage.value = 'Location request timed out. Please try again.';
    } catch (e, stackTrace) {
      errorMessage.value =
          'Unable to get your current address. Please try again.';

      log(
        'Current location error: $e',
        stackTrace: stackTrace,
      );
    } finally {
      isGettingLocation.value = false;
    }
  }

  @override
  void onClose() {
    address.dispose();
    storeName.dispose();
    description.dispose();
    pickupInstructions.dispose();
    super.onClose();
  }
}

/// "Zone change submitted for review" with the requested zone and a way
/// to withdraw it.
class _ZoneReviewCard extends StatelessWidget {
  const _ZoneReviewCard({required this.controller});

  final StoreSettingsController controller;

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final change = controller.pendingZoneChange.value!;
    final zone = change.zoneLabel;
    return Container(
      key: const ValueKey('zone-change-pending'),
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.fromLTRB(14, 12, 8, 8),
      decoration: BoxDecoration(
        color: SellerColors.warningSoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PhosphorIcon(PhosphorIconsFill.hourglassMedium,
                  size: 18, color: SellerColors.warning),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.profZoneReviewTitle,
                        style: sText(size: 13.5, weight: FontWeight.w800)),
                    const SizedBox(height: 2),
                    Text(
                      zone == null
                          ? t.profZoneReviewBody
                          : t.profZoneReviewBodyZone(zone),
                      style: sText(
                          size: 12.5,
                          weight: FontWeight.w500,
                          color: SellerColors.muted,
                          height: 1.35),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: controller.isCancellingZone.value
                  ? null
                  : controller.cancelZoneChange,
              child: Text(t.profZoneReviewWithdraw),
            ),
          ),
        ],
      ),
    );
  }
}

class StoreSettingsScreen extends GetView<StoreSettingsController> {
  const StoreSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SellerColors.overlay,
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: Column(
          children: [
            SellerPageHeader(
              child: Row(
                children: [
                  SellerIconBtn(
                    icon: context.isRtl
                        ? PhosphorIconsRegular.arrowRight
                        : PhosphorIconsRegular.arrowLeft,
                    plain: true,
                    onTap: AppNav.back,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(t.profStoreDetails,
                        style: sText(size: 18, weight: FontWeight.w800)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return Center(
                    child:
                        CircularProgressIndicator(color: SellerColors.primary),
                  );
                }
                if (controller.loadFailed.value) {
                  return LoadErrorPage(onRetry: controller.load);
                }
                return _form(context);
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _form(BuildContext context) {
    final t = context.l10n;
    return ListView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.fromLTRB(
          20, 8, 20, 24 + MediaQuery.viewInsetsOf(context).bottom),
      children: [
        _label(t.profLogo),
        _ImagesRow(controller: controller),
        const SizedBox(height: 16),
        _label(t.profStoreName),
        TextField(
          controller: controller.storeName,
          maxLength: 160,
          textCapitalization: TextCapitalization.words,
          style: sText(size: 14),
          decoration: _dec(),
        ),
        const SizedBox(height: 12),
        _label(t.onbCategory),
        if (controller.categories.isEmpty)
          Text('—', style: sText(size: 14, color: SellerColors.muted))
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final cat in controller.categories)
                _Choice(
                  label: cat.name,
                  selected: controller.categoryId.value == cat.id,
                  onTap: () => controller.categoryId.value = cat.id,
                ),
            ],
          ),
        const SizedBox(height: 14),
        _label(t.profBusinessType),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final type in BusinessType.options)
              _Choice(
                label: BusinessType.label(t, type),
                selected: controller.businessType.value == type,
                onTap: () => controller.businessType.value = type,
              ),
          ],
        ),
        const SizedBox(height: 14),
        _label(t.onbPickupAddress),
        if (controller.pendingZoneChange.value?.isPending ?? false)
          _ZoneReviewCard(controller: controller),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                children: [
                  AddressPickerField(
                    picker: controller.address,
                    hint: t.onbAddressHint,
                  ),
                ],
              ),
            ),
            //* current location button

            Obx(
              () => Padding(
                padding: const EdgeInsets.only(right: 8, top: 4, left: 8),
                child: SizedBox(
                  height: 43,
                  width: 43,
                  child: IconButton(
                    tooltip: 'Use current location',
                    onPressed: controller.isGettingLocation.value
                        ? null
                        : controller.useCurrentLocation,
                    style: IconButton.styleFrom(
                      backgroundColor: SellerColors.primarySoft,
                      foregroundColor: SellerColors.primary,
                      shape: CircleBorder(
                        side: BorderSide(
                          color: SellerColors.primary,
                          width: 1.5,
                        ),
                      ),
                    ),
                    icon: controller.isGettingLocation.value
                        ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: SellerColors.primary,
                            ),
                          )
                        : Icon(
                            PhosphorIconsRegular.crosshair,
                            color: SellerColors.primary,
                          ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _label(t.profDescription),
        TextField(
          controller: controller.description,
          maxLines: 4,
          maxLength: 5000,
          style: sText(size: 14),
          decoration: _dec(),
        ),
        const SizedBox(height: 14),
        _HoursRow(controller: controller),
        const SizedBox(height: 10),
        _StoreStatusCard(controller: controller),
        const SizedBox(height: 14),
        if (controller.errorMessage.value.isNotEmpty ||
            controller.address.error.value.isNotEmpty)
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 12),
            child: Text(
              controller.errorMessage.value.isNotEmpty
                  ? controller.errorMessage.value
                  : controller.address.error.value,
              style: sText(size: 13, color: SellerColors.danger),
            ),
          ),
        SellerPrimaryBtn(
          label: controller.isSaving.value ? t.commonSaving : t.commonSave,
          loading: controller.isSaving.value,
          onPressed: controller.uploading.value != null
              ? null
              : () => controller.save(ModalRoute.of(context)),
        ),
      ],
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(text,
            style: sText(
                size: 12, weight: FontWeight.w700, color: SellerColors.muted)),
      );

  InputDecoration _dec() => InputDecoration(
        filled: true,
        counterText: '',
        fillColor: SellerColors.surface,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: SellerColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: SellerColors.primary, width: 1.5),
        ),
      );
}

class _ImagesRow extends StatelessWidget {
  const _ImagesRow({required this.controller});

  final StoreSettingsController controller;

  @override
  Widget build(BuildContext context) => Obx(() => _build(context));

  Widget _build(BuildContext context) {
    final t = context.l10n;
    final logo = controller.logoUrl.value;
    final cover = controller.coverUrl.value;
    final uploading = controller.uploading.value;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ImageSlot(
          size: const Size(88, 88),
          url: logo,
          busy: uploading == 'logo',
          placeholderIcon: PhosphorIconsRegular.storefront,
          actionLabel: logo == null ? t.profUploadLogo : t.common2Change,
          onTap: controller.pickLogo,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ImageSlot(
                size: const Size(double.infinity, 88),
                url: cover,
                busy: uploading == 'cover',
                placeholderIcon: PhosphorIconsRegular.image,
                actionLabel: cover == null ? t.profAddCover : t.common2Change,
                onTap: controller.pickCover,
              ),
              if (cover != null)
                TextButton(
                  onPressed: uploading == null ? controller.removeCover : null,
                  child: Text(t.common2Remove,
                      style: sText(
                          size: 12.5,
                          weight: FontWeight.w700,
                          color: SellerColors.danger)),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ImageSlot extends StatelessWidget {
  const _ImageSlot({
    required this.size,
    required this.url,
    required this.busy,
    required this.placeholderIcon,
    required this.actionLabel,
    required this.onTap,
  });

  final Size size;
  final String? url;
  final bool busy;
  final IconData placeholderIcon;
  final String actionLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: actionLabel,
      child: GestureDetector(
        onTap: busy ? null : onTap,
        child: Container(
          width: size.width,
          height: size.height,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: SellerColors.field,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: SellerColors.border),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (url != null)
                Image.network(mediaUrl(url)!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink()),
              Container(
                color: url != null
                    ? Colors.black.withValues(alpha: 0.28)
                    : Colors.transparent,
                alignment: Alignment.center,
                padding: const EdgeInsets.all(6),
                child: busy
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: SellerColors.primary),
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          PhosphorIcon(
                            url == null
                                ? placeholderIcon
                                : PhosphorIconsRegular.pencilSimple,
                            size: 20,
                            color: url == null
                                ? SellerColors.muted
                                : SellerColors.onPrimary,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            actionLabel,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            style: sText(
                              size: 11.5,
                              weight: FontWeight.w700,
                              color: url == null
                                  ? SellerColors.muted
                                  : SellerColors.onPrimary,
                            ),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? SellerColors.primarySoft : SellerColors.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? SellerColors.primary : SellerColors.border,
          ),
        ),
        child: Text(
          label,
          style: sText(
            size: 13,
            weight: FontWeight.w600,
            color: selected ? SellerColors.primaryStrong : SellerColors.ink,
          ),
        ),
      ),
    );
  }
}

/// "Accepting orders" switch + preparation time.
class _StoreStatusCard extends StatelessWidget {
  const _StoreStatusCard({required this.controller});

  final StoreSettingsController controller;

  @override
  Widget build(BuildContext context) => Obx(() => _build(context));

  Widget _build(BuildContext context) {
    final t = context.l10n;
    final accepting = controller.isAcceptingOrders.value;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      decoration: BoxDecoration(
        color: SellerColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: SellerColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.profAcceptingOrders,
                        style: sText(size: 14.5, weight: FontWeight.w700)),
                    const SizedBox(height: 2),
                    Text(
                      accepting
                          ? t.profAcceptingOrdersOn
                          : t.profAcceptingOrdersOff,
                      style: sText(
                        size: 12,
                        weight: FontWeight.w500,
                        color: accepting
                            ? SellerColors.muted
                            : SellerColors.warning,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      t.hoursPauseHint,
                      style: sText(
                          size: 11.5,
                          weight: FontWeight.w500,
                          color: SellerColors.muted),
                    ),
                  ],
                ),
              ),
              Switch.adaptive(
                value: accepting,
                activeTrackColor: SellerColors.primary,
                onChanged: (v) => controller.isAcceptingOrders.value = v,
              ),
            ],
          ),
          Divider(height: 22, color: SellerColors.border),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.storePickupTitle,
                        style: sText(size: 14.5, weight: FontWeight.w700)),
                    const SizedBox(height: 2),
                    Text(t.storePickupBody,
                        style: sText(
                            size: 12,
                            weight: FontWeight.w500,
                            color: SellerColors.muted)),
                  ],
                ),
              ),
              Switch.adaptive(
                key: const ValueKey('store-accepts-pickup'),
                value: controller.acceptsPickup.value,
                activeTrackColor: SellerColors.primary,
                onChanged: (v) => controller.acceptsPickup.value = v,
              ),
            ],
          ),
          if (controller.acceptsPickup.value) ...[
            const SizedBox(height: 8),
            TextField(
              controller: controller.pickupInstructions,
              maxLength: 255,
              decoration:
                  InputDecoration(hintText: t.storePickupInstructionsHint),
            ),
          ],
          Divider(height: 22, color: SellerColors.border),
          Text(t.profPrepTime,
              style: sText(size: 14.5, weight: FontWeight.w700)),
          const SizedBox(height: 2),
          Text(t.profPrepTimeHint,
              style: sText(
                  size: 12,
                  weight: FontWeight.w500,
                  color: SellerColors.muted)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final minutes in StoreSettingsController.prepTimeOptions)
                _Choice(
                  label: t.profMinutes(minutes),
                  selected: controller.prepTimeMinutes.value == minutes,
                  onTap: () => controller.prepTimeMinutes.value =
                      controller.prepTimeMinutes.value == minutes
                          ? null
                          : minutes,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// "Opening hours" summary; opens the editor.
class _HoursRow extends StatelessWidget {
  const _HoursRow({required this.controller});

  final StoreSettingsController controller;

  @override
  Widget build(BuildContext context) => Obx(() => _build(context));

  Widget _build(BuildContext context) {
    final t = context.l10n;
    final summary = HoursFormat.of(context).summary(controller.hours.value);
    return Material(
      color: SellerColors.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: controller.openHours,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 12, 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: SellerColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: SellerColors.primarySoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: PhosphorIcon(PhosphorIconsRegular.clock,
                      size: 19, color: SellerColors.primaryStrong),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.hoursTitle,
                        style: sText(size: 14.5, weight: FontWeight.w700)),
                    const SizedBox(height: 2),
                    Text(
                      summary,
                      style: sText(
                          size: 12,
                          weight: FontWeight.w500,
                          color: SellerColors.muted),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              PhosphorIcon(
                context.isRtl
                    ? PhosphorIconsRegular.caretLeft
                    : PhosphorIconsRegular.caretRight,
                size: 16,
                color: SellerColors.muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
