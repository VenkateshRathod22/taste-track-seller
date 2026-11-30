import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/seller_prescription.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../../../core/network/media_url.dart';

/// Prescription pages as thumbnails; tap opens them full screen (pinch to
/// zoom, swipe between pages). PDFs open in the system viewer.
class RxFilesStrip extends StatelessWidget {
  const RxFilesStrip({super.key, required this.files});

  final List<SellerPrescriptionFile> files;

  Future<void> _open(BuildContext context, int index) async {
    final file = files[index];
    if (file.isPdf) {
      await launchUrl(Uri.parse(file.url),
          mode: LaunchMode.externalApplication);
      return;
    }
    final images = files.where((f) => !f.isPdf).toList();
    await Navigator.of(context).push(MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (_) => RxImageViewer(
        urls: images.map((f) => f.url).toList(),
        initialIndex: images.indexOf(file),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    if (files.isEmpty) {
      return Text(context.l10n.rxNoFiles,
          style: sText(size: 13, color: SellerColors.muted));
    }
    return SizedBox(
      height: 132,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: files.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final file = files[index];
          return Semantics(
            button: true,
            label: context.l10n.rxOpenPage(index + 1),
            child: GestureDetector(
              onTap: () => _open(context, index),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: 100,
                  color: SellerColors.field,
                  child: file.isPdf
                      ? Center(
                          child: PhosphorIcon(PhosphorIconsFill.filePdf,
                              size: 34, color: SellerColors.primary))
                      : Image.network(
                          mediaUrl(file.url)!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Center(
                              child: PhosphorIcon(PhosphorIconsRegular.image,
                                  color: SellerColors.muted)),
                        ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class RxImageViewer extends StatefulWidget {
  const RxImageViewer({super.key, required this.urls, this.initialIndex = 0});

  final List<String> urls;
  final int initialIndex;

  @override
  State<RxImageViewer> createState() => _RxImageViewerState();
}

class _RxImageViewerState extends State<RxImageViewer> {
  late final _controller = PageController(initialPage: widget.initialIndex);
  late int _index = widget.initialIndex;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text('${_index + 1} / ${widget.urls.length}'),
      ),
      body: PageView.builder(
        controller: _controller,
        itemCount: widget.urls.length,
        onPageChanged: (i) => setState(() => _index = i),
        itemBuilder: (_, i) => InteractiveViewer(
          maxScale: 6,
          child: Center(
              child: Image.network(mediaUrl(widget.urls[i])!,
                  fit: BoxFit.contain)),
        ),
      ),
    );
  }
}

/// Pick a reason (and a note) for rejecting. Returns null when dismissed.
Future<({String code, String? note})?> showRxRejectSheet(
  BuildContext context,
  List<RxRejectReason> reasons,
) {
  return showModalBottomSheet<({String code, String? note})>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _RejectSheet(reasons: reasons),
  );
}

class _RejectSheet extends StatefulWidget {
  const _RejectSheet({required this.reasons});

  final List<RxRejectReason> reasons;

  @override
  State<_RejectSheet> createState() => _RejectSheetState();
}

class _RejectSheetState extends State<_RejectSheet> {
  String? _code;
  final _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.l10n;
    final needsNote = _code == 'other';
    final selected = widget.reasons.where((r) => r.code == _code).firstOrNull;
    return Padding(
      padding: EdgeInsets.fromLTRB(
          20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(t.rxRejectTitle,
                style: sText(size: 18, weight: FontWeight.w800)),
            const SizedBox(height: 8),
            RadioGroup<String>(
              groupValue: _code,
              onChanged: (value) => setState(() => _code = value),
              child: Column(
                children: [
                  for (final reason in widget.reasons)
                    RadioListTile<String>(
                      contentPadding: EdgeInsets.zero,
                      value: reason.code,
                      title: Text(reason.label, style: sText(size: 14)),
                    ),
                ],
              ),
            ),
            if (selected?.rejectsPrescription ?? false)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(t.rxRejectAlsoPrescription,
                    style: sText(size: 12.5, color: SellerColors.muted)),
              ),
            TextField(
              controller: _note,
              maxLength: 500,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: needsNote ? t.rxRejectNoteRequired : t.rxRejectNote,
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            SellerPrimaryBtn(
              label: t.rxRejectConfirm,
              onPressed: _code == null ||
                      (needsNote && _note.text.trim().isEmpty)
                  ? null
                  : () =>
                      Navigator.pop(context, (code: _code!, note: _note.text)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Patient line for a prescription: "Ayesha (Mother) · 64 yrs".
/// [ageBand] stands in for [dob] on open requests the pharmacy hasn't
/// claimed (only initials and an age band are shared until then).
String rxPatientLine(AppLocalizations t,
    {String? name, String? relation, DateTime? dob, String? ageBand}) {
  final parts = <String>[
    if (name != null && name.isNotEmpty)
      relation != null && relation.isNotEmpty ? '$name ($relation)' : name,
    if (dob != null)
      t.rxPatientAge(DateTime.now().difference(dob).inDays ~/ 365)
    else if (ageBand != null && ageBand.isNotEmpty)
      t.rxPatientAgeBand(ageBand),
  ];
  return parts.isEmpty ? t.rxPatientCustomer : parts.join(' · ');
}
