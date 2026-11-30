import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:image/image.dart' as img;
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';

import '../../../core/i18n/l10n.dart';
import '../data/pos_models.dart';
import 'pos_kitchen_ticket.dart';
import 'pos_receipt_slip.dart';

/// A paired printer the till can use.
class PrinterChoice {
  const PrinterChoice({required this.name, required this.address});
  final String name;
  final String address;
}

/// Prints till receipts (docs/POS_PLAN.md §6.5): the receipt widget is
/// rasterised and sent as ESC/POS raster, over Bluetooth (most counter
/// printers, and Sunmi's built-in "InnerPrinter") or raw TCP 9100 on the LAN.
/// One transport per call; anything else plugs in here.
class ReceiptPrinter {
  const ReceiptPrinter();

  /// The Bluetooth printer the plugin is linked to right now.
  static String? _bluetoothAddress;

  Future<List<PrinterChoice>> pairedBluetooth() async {
    final devices = await PrintBluetoothThermal.pairedBluetooths;
    return devices
        .map((d) => PrinterChoice(name: d.name, address: d.macAdress))
        .toList();
  }

  /// Prints [sale]; [openDrawer] kicks a cash drawer wired to the printer.
  Future<void> print(
    PosPrinterConfig printer,
    PosSale sale, {
    required String storeName,
    String? storeAddress,
    String? taxNumber,
    String? footer,
    bool openDrawer = false,
  }) async {
    final paper = printer.paperMm >= 80 ? PaperSize.mm80 : PaperSize.mm58;
    final image = await _render(
      PosReceiptSlip(
        sale: sale,
        storeName: storeName,
        storeAddress: storeAddress,
        taxNumber: taxNumber,
        footer: footer,
        width: paper.width.toDouble(),
        l10nOverride: l10n,
      ),
      paper.width.toDouble(),
    );

    final profile = await CapabilityProfile.load();
    final generator = Generator(paper, profile);
    final bytes = <int>[
      ...generator.reset(),
      ...generator.imageRaster(image),
      ...generator.feed(2),
      ...generator.cut(),
      if (openDrawer) ...generator.drawer(),
    ];

    await send(printer, bytes);
  }

  /// A kitchen ticket (docs/POS_PLAN.md §20) on a station's printer.
  Future<void> printKitchen(
    PosPrinterConfig printer, {
    required String station,
    required List<PosKitchenItem> items,
    String? table,
    String? reference,
    String? staff,
    bool addition = false,
  }) async {
    final paper = printer.paperMm >= 80 ? PaperSize.mm80 : PaperSize.mm58;
    final image = await _render(
      PosKitchenTicket(
        station: station,
        items: items,
        sentAt: DateTime.now(),
        table: table,
        reference: reference,
        staff: staff,
        addition: addition,
        width: paper.width.toDouble(),
        l10nOverride: l10n,
      ),
      paper.width.toDouble(),
    );
    final profile = await CapabilityProfile.load();
    final generator = Generator(paper, profile);
    await send(printer, [
      ...generator.reset(),
      ...generator.imageRaster(image),
      ...generator.feed(3),
      ...generator.cut(),
    ]);
  }

  /// A short slip to check the printer is paired and the paper fits.
  Future<void> testPrint(PosPrinterConfig printer) async {
    final paper = printer.paperMm >= 80 ? PaperSize.mm80 : PaperSize.mm58;
    final profile = await CapabilityProfile.load();
    final generator = Generator(paper, profile);
    final image = await _render(
      Container(
        width: paper.width.toDouble(),
        color: Colors.white,
        padding: const EdgeInsets.all(16),
        child: Text(l10n.posTestPrintBody,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 24,
                color: Colors.black,
                fontWeight: FontWeight.w700)),
      ),
      paper.width.toDouble(),
    );
    await send(printer, [
      ...generator.reset(),
      ...generator.imageRaster(image),
      ...generator.feed(3),
      ...generator.cut()
    ]);
  }

  Future<void> send(PosPrinterConfig printer, List<int> bytes) async {
    final address = printer.address;
    if (address == null || address.isEmpty) {
      throw StateError(l10n.posPrinterNotSet);
    }

    if (printer.type == 'lan') {
      final parts = address.split(':');
      final socket = await Socket.connect(
          parts.first, parts.length > 1 ? int.parse(parts[1]) : 9100,
          timeout: const Duration(seconds: 5));
      socket.add(bytes);
      await socket.flush();
      await socket.close();
      return;
    }

    // Bluetooth, Sunmi's InnerPrinter included. One link at a time: a
    // kitchen printer and the receipt printer take turns.
    final linked = await PrintBluetoothThermal.connectionStatus;
    if (linked && _bluetoothAddress != address) {
      await PrintBluetoothThermal.disconnect;
    }
    if (!linked || _bluetoothAddress != address) {
      final connected =
          await PrintBluetoothThermal.connect(macPrinterAddress: address);
      if (!connected) throw StateError(l10n.posPrinterUnreachable);
      _bluetoothAddress = address;
    }
    final ok = await PrintBluetoothThermal.writeBytes(bytes);
    if (!ok) throw StateError(l10n.posPrinterUnreachable);
  }

  /// Lays [widget] out off screen at [width] logical px and returns it as a
  /// grayscale-ready image for the printer.
  Future<img.Image> _render(Widget widget, double width) async {
    final boundary = RenderRepaintBoundary();
    final view = ui.PlatformDispatcher.instance.views.first;
    final renderView = RenderView(
      view: view,
      child:
          RenderPositionedBox(alignment: Alignment.topCenter, child: boundary),
      configuration: ViewConfiguration(
        logicalConstraints: BoxConstraints(maxWidth: width, maxHeight: 20000),
        devicePixelRatio: 1,
      ),
    );
    final pipeline = PipelineOwner()..rootNode = renderView;
    renderView.prepareInitialFrame();

    final buildOwner = BuildOwner(focusManager: FocusManager());
    final root = RenderObjectToWidgetAdapter<RenderBox>(
      container: boundary,
      child: MediaQuery(
        data: MediaQueryData(size: Size(width, 20000)),
        child: Directionality(
          textDirection:
              Directionality.maybeOf(Get.context!) ?? TextDirection.ltr,
          child: Localizations(
            locale: Get.locale ?? const Locale('en'),
            delegates: AppLocalizations.localizationsDelegates,
            child: SizedBox(width: width, child: widget),
          ),
        ),
      ),
    ).attachToRenderTree(buildOwner);

    // Localizations load asynchronously; give them a frame.
    buildOwner.buildScope(root);
    await Future<void>.delayed(const Duration(milliseconds: 20));
    buildOwner.buildScope(root);
    buildOwner.finalizeTree();
    pipeline.flushLayout();
    pipeline.flushCompositingBits();
    pipeline.flushPaint();

    final image = await boundary.toImage(pixelRatio: 1);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    final decoded = img.decodePng(data!.buffer.asUint8List());
    if (decoded == null) throw StateError(l10n.commonError);
    return decoded;
  }
}
