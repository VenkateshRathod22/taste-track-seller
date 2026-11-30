import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:rapidmart_ui/rapidmart_ui.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/seller_colors.dart';
import '../../../core/widgets/seller_ui.dart';
import '../data/support_repository.dart';
import '../models/support_ticket.dart';
import '../../../core/network/media_url.dart';

/// Seller help & support: the shop's support tickets (docs/DISPATCH_PARCELS_SUPPORT.md).
class SupportTicketsScreen extends StatefulWidget {
  const SupportTicketsScreen({super.key, this.repository});

  final SupportRepository? repository;

  @override
  State<SupportTicketsScreen> createState() => _SupportTicketsScreenState();
}

class _SupportTicketsScreenState extends State<SupportTicketsScreen> {
  late final SupportRepository _repo = widget.repository ?? SupportRepository();
  final _tickets = <SupportTicket>[];
  int _page = 1;
  bool _hasMore = false;
  bool _loading = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load(reset: true);
  }

  Future<void> _load({bool reset = false}) async {
    if (_loading) return;
    setState(() => _loading = true);
    try {
      final result = await _repo.tickets(page: reset ? 1 : _page + 1);
      if (!mounted) return;
      setState(() {
        if (reset) _tickets.clear();
        _tickets.addAll(result.tickets);
        _page = result.page;
        _hasMore = result.hasMore;
        _failed = false;
      });
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _new() async {
    final created =
        await Get.to<SupportTicket>(() => NewTicketScreen(repository: _repo));
    if (!mounted) return;
    await _load(reset: true);
    if (created != null) await _open(created.id);
  }

  Future<void> _open(int id) async {
    await Get.to(() => TicketDetailScreen(ticketId: id, repository: _repo));
    if (mounted) _load(reset: true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: Column(
          children: [
            SellerPageHeader(
              leading: const _Back(),
              title: l10n.supportTicketsTitle,
              trailing: Semantics(
                button: true,
                label: l10n.supportNewTicket,
                child: SellerIconBtn(icon: PhosphorIconsBold.plus, onTap: _new),
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => _load(reset: true),
                color: SellerColors.primary,
                child: _tickets.isEmpty
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(top: 24),
                        children: [
                          if (_failed)
                            LoadErrorPage(onRetry: () => _load(reset: true))
                          else if (_loading)
                            Padding(
                              padding: const EdgeInsets.all(40),
                              child: Center(
                                  child: CircularProgressIndicator(
                                      color: SellerColors.primary)),
                            )
                          else ...[
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: SellerCard(
                                padding: const EdgeInsets.all(20),
                                child: Text(l10n.supportTicketsEmptyBody,
                                    textAlign: TextAlign.center,
                                    style: sText(
                                        size: 13.5, color: SellerColors.muted)),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(20),
                              child: SellerPrimaryBtn(
                                  label: l10n.supportNewTicket,
                                  icon: PhosphorIconsBold.plus,
                                  onPressed: _new),
                            ),
                          ],
                        ],
                      )
                    : ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(top: 14, bottom: 16),
                        itemCount: _tickets.length + (_hasMore ? 1 : 0),
                        itemBuilder: (_, i) {
                          if (i == _tickets.length) {
                            return Padding(
                              padding: const EdgeInsets.all(14),
                              child: Center(
                                child: SellerPrimaryBtn(
                                    label: l10n.supportShowMore,
                                    icon: PhosphorIconsBold.caretDown,
                                    ghost: true,
                                    small: true,
                                    expand: false,
                                    loading: _loading,
                                    onPressed: () => _load()),
                              ),
                            );
                          }
                          final ticket = _tickets[i];
                          return SellerCard(
                            padding: const EdgeInsets.all(14),
                            onTap: () => _open(ticket.id),
                            child: Row(
                              children: [
                                if (ticket.unread) ...[
                                  Container(
                                      width: 8,
                                      height: 8,
                                      decoration: BoxDecoration(
                                          color: SellerColors.danger,
                                          shape: BoxShape.circle)),
                                  const SizedBox(width: 8),
                                ],
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(ticket.subject,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: sText(
                                              size: 14.5,
                                              weight: ticket.unread
                                                  ? FontWeight.w800
                                                  : FontWeight.w700)),
                                      const SizedBox(height: 2),
                                      Text(
                                          [
                                            ticket.number,
                                            if (ticket.context.isNotEmpty)
                                              ticket.context,
                                          ].join(' · '),
                                          style: sText(
                                              size: 12,
                                              weight: FontWeight.w500,
                                              color: SellerColors.muted)),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                _StatusBadge(ticket: ticket),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.ticket});

  final SupportTicket ticket;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (label, variant) = switch (ticket.status) {
      SupportTicketStatus.open => (
          l10n.supportStatusOpen,
          SellerBadgeVariant.warning
        ),
      SupportTicketStatus.pending => (
          l10n.supportStatusPending,
          SellerBadgeVariant.neu
        ),
      SupportTicketStatus.resolved => (
          l10n.supportStatusResolved,
          SellerBadgeVariant.success
        ),
      SupportTicketStatus.closed => (
          l10n.supportStatusClosed,
          SellerBadgeVariant.neutral
        ),
    };
    return SellerBadge(label: ticket.statusLabel ?? label, variant: variant);
  }
}

/// New ticket: category, message, up to [maxPhotos] photos; optionally about
/// one of the shop's orders ([orderId]).
class NewTicketScreen extends StatefulWidget {
  const NewTicketScreen(
      {super.key, this.repository, this.orderId, this.orderNumber});

  final SupportRepository? repository;
  final int? orderId;
  final String? orderNumber;

  static const maxPhotos = 4;

  @override
  State<NewTicketScreen> createState() => _NewTicketScreenState();
}

class _NewTicketScreenState extends State<NewTicketScreen> {
  late final SupportRepository _repo = widget.repository ?? SupportRepository();
  final _message = TextEditingController();
  final _photos = <File>[];
  List<SupportCategory> _categories = const [];
  String? _category;
  bool _loadingCategories = true;
  bool _sending = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  Future<void> _loadCategories() async {
    setState(() => _loadingCategories = true);
    try {
      final categories = await _repo.categories();
      if (!mounted) return;
      setState(() {
        _categories = categories;
        final wanted = widget.orderId != null ? 'orders' : null;
        _category = categories.any((c) => c.key == wanted) ? wanted : null;
        _error = null;
      });
    } catch (_) {
      if (mounted) setState(() => _error = context.l10n.supportLoadFailed);
    } finally {
      if (mounted) setState(() => _loadingCategories = false);
    }
  }

  Future<void> _addPhoto() async {
    final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery, maxWidth: 1600, imageQuality: 80);
    if (picked != null && mounted) {
      setState(() => _photos.add(File(picked.path)));
    }
  }

  Future<void> _send() async {
    final l10n = context.l10n;
    final text = _message.text.trim();
    if (_category == null) {
      setState(() => _error = l10n.supportChooseCategory);
      return;
    }
    if (text.length < 3) {
      setState(() => _error = l10n.supportMessageTooShort);
      return;
    }
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      final paths = <String>[];
      for (final photo in _photos) {
        paths.add(await _repo.uploadPhoto(photo));
      }
      final ticket = await _repo.open(
          category: _category!,
          message: text,
          orderId: widget.orderId,
          attachments: paths);
      // Closes this screen even with a toast showing, and never a dialog
      // that opened above it meanwhile.
      if (mounted) AppNav.closeRoute(ModalRoute.of(context), ticket);
    } on ApiException catch (e) {
      final field = e.fieldErrors?.values.firstOrNull?.firstOrNull;
      if (mounted) setState(() => _error = field ?? e.message);
    } catch (_) {
      if (mounted) setState(() => _error = l10n.supportSendFailed);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: Column(
          children: [
            SellerPageHeader(
                leading: const _Back(), title: l10n.supportNewTitle),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  if (widget.orderNumber != null) ...[
                    Text(l10n.supportAboutOrder(widget.orderNumber!),
                        style: sText(size: 14, weight: FontWeight.w700)),
                    const SizedBox(height: 14),
                  ],
                  Text(l10n.supportWhatAbout,
                      style: sText(size: 15, weight: FontWeight.w800)),
                  const SizedBox(height: 10),
                  if (_loadingCategories)
                    Center(
                        child: CircularProgressIndicator(
                            color: SellerColors.primary))
                  else
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final category in _categories)
                          ChoiceChip(
                            label: Text(category.label),
                            selected: _category == category.key,
                            onSelected: (_) =>
                                setState(() => _category = category.key),
                          ),
                      ],
                    ),
                  const SizedBox(height: 18),
                  Text(l10n.supportMessageLabel,
                      style: sText(size: 15, weight: FontWeight.w800)),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _message,
                    minLines: 5,
                    maxLines: 10,
                    maxLength: 4000,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      hintText: l10n.supportMessageHint,
                      filled: true,
                      fillColor: SellerColors.surface,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (var i = 0; i < _photos.length; i++)
                        GestureDetector(
                          onTap: () => setState(() => _photos.removeAt(i)),
                          child: Semantics(
                            button: true,
                            label: l10n.supportRemovePhoto,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.file(_photos[i],
                                  width: 72, height: 72, fit: BoxFit.cover),
                            ),
                          ),
                        ),
                      if (_photos.length < NewTicketScreen.maxPhotos)
                        SellerPrimaryBtn(
                            label: l10n.supportAddPhoto,
                            icon: PhosphorIconsRegular.camera,
                            ghost: true,
                            small: true,
                            expand: false,
                            onPressed: _sending ? null : _addPhoto),
                    ],
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(_error!,
                        style: sText(
                            size: 13,
                            weight: FontWeight.w600,
                            color: SellerColors.danger)),
                  ],
                ],
              ),
            ),
            SellerStickyFooter(
              child: SellerPrimaryBtn(
                  label: l10n.supportSendRequest,
                  icon: PhosphorIconsFill.paperPlaneRight,
                  loading: _sending,
                  onPressed: _send),
            ),
          ],
        ),
      ),
    );
  }
}

/// One ticket's conversation, with a reply box and close / reopen.
class TicketDetailScreen extends StatefulWidget {
  const TicketDetailScreen(
      {super.key, required this.ticketId, this.repository});

  final int ticketId;
  final SupportRepository? repository;

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  late final SupportRepository _repo = widget.repository ?? SupportRepository();
  final _reply = TextEditingController();
  SupportTicket? _ticket;
  bool _failed = false;
  bool _sending = false;
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    _refresh();
    _poll = Timer.periodic(const Duration(seconds: 20), (_) => _refresh());
  }

  @override
  void dispose() {
    _poll?.cancel();
    _reply.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    try {
      final ticket = await _repo.ticket(widget.ticketId);
      if (mounted) {
        setState(() {
          _ticket = ticket;
          _failed = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  /// Runs [action]; true when it succeeded.
  Future<bool> _run(Future<SupportTicket> Function() action) async {
    if (_sending) return false;
    setState(() => _sending = true);
    try {
      final ticket = await action();
      if (mounted) setState(() => _ticket = ticket);
      return true;
    } catch (error) {
      if (mounted) {
        RapidToast.error(error is ApiException && error.message.isNotEmpty
            ? error.message
            : context.l10n.supportSendFailed);
      }
      return false;
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  /// A failed reply (offline, rejected) keeps what the seller typed.
  Future<void> _send() async {
    final text = _reply.text.trim();
    if (text.isEmpty) return;
    final sent = await _run(() => _repo.reply(widget.ticketId, text));
    if (sent && mounted) _reply.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ticket = _ticket;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: SellerColors.page,
        body: Column(
          children: [
            SellerPageHeader(
              leading: const _Back(),
              title: ticket == null ? l10n.supportTicketsTitle : ticket.number,
              trailing: ticket == null
                  ? null
                  : ticket.canClose
                      ? TextButton(
                          onPressed: _sending
                              ? null
                              : () => _run(() => _repo.close(widget.ticketId)),
                          child: Text(l10n.supportClose))
                      : ticket.canReopen
                          ? TextButton(
                              onPressed: _sending
                                  ? null
                                  : () =>
                                      _run(() => _repo.reopen(widget.ticketId)),
                              child: Text(l10n.supportReopen))
                          : null,
            ),
            Expanded(
              child: ticket == null
                  ? Center(
                      child: _failed
                          ? LoadErrorPage(onRetry: _refresh)
                          : CircularProgressIndicator(
                              color: SellerColors.primary))
                  : RefreshIndicator(
                      onRefresh: _refresh,
                      color: SellerColors.primary,
                      child: ListView(
                        padding: const EdgeInsets.all(20),
                        children: [
                          Text(ticket.subject,
                              style: sText(size: 16, weight: FontWeight.w800)),
                          if (ticket.context.isNotEmpty)
                            Text(ticket.context,
                                style: sText(
                                    size: 12.5,
                                    weight: FontWeight.w500,
                                    color: SellerColors.muted)),
                          const SizedBox(height: 14),
                          for (final message in ticket.messages)
                            Align(
                              alignment: message.fromMe
                                  ? AlignmentDirectional.centerEnd
                                  : AlignmentDirectional.centerStart,
                              child: Container(
                                constraints: BoxConstraints(
                                    maxWidth: MediaQuery.sizeOf(context).width *
                                        0.78),
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: message.fromMe
                                      ? SellerColors.primary
                                      : SellerColors.surface,
                                  borderRadius: BorderRadius.circular(16),
                                  border: message.fromMe
                                      ? null
                                      : Border.all(color: SellerColors.border),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        message.fromMe
                                            ? l10n.supportYou
                                            : (message.authorName ??
                                                l10n.supportAgent),
                                        style: sText(
                                            size: 11.5,
                                            weight: FontWeight.w700,
                                            color: message.fromMe
                                                ? Colors.white70
                                                : SellerColors.muted)),
                                    const SizedBox(height: 2),
                                    Text(message.body,
                                        style: sText(
                                            size: 14,
                                            weight: FontWeight.w500,
                                            color: message.fromMe
                                                ? Colors.white
                                                : SellerColors.ink)),
                                    for (final url in message.attachments) ...[
                                      const SizedBox(height: 8),
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.network(mediaUrl(url)!,
                                            height: 150,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) =>
                                                const SizedBox.shrink()),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
            ),
            if (ticket != null)
              ticket.canReply
                  ? Container(
                      color: SellerColors.surface,
                      padding: EdgeInsets.fromLTRB(
                          12, 8, 8, 8 + MediaQuery.paddingOf(context).bottom),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _reply,
                              minLines: 1,
                              maxLines: 4,
                              textCapitalization: TextCapitalization.sentences,
                              decoration: InputDecoration(
                                hintText: l10n.supportReplyHint,
                                isDense: true,
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(22)),
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: l10n.supportSend,
                            onPressed: _sending ? null : _send,
                            icon: PhosphorIcon(
                                PhosphorIconsFill.paperPlaneRight,
                                color: SellerColors.primary),
                          ),
                        ],
                      ),
                    )
                  : Container(
                      width: double.infinity,
                      color: SellerColors.surface,
                      padding: EdgeInsets.fromLTRB(16, 14, 16,
                          14 + MediaQuery.paddingOf(context).bottom),
                      child: Text(l10n.supportClosedNote,
                          textAlign: TextAlign.center,
                          style: sText(
                              size: 12.5,
                              weight: FontWeight.w500,
                              color: SellerColors.muted)),
                    ),
          ],
        ),
      ),
    );
  }
}

class _Back extends StatelessWidget {
  const _Back();

  @override
  Widget build(BuildContext context) => SellerIconBtn(
        icon: context.isRtl
            ? PhosphorIconsRegular.arrowRight
            : PhosphorIconsRegular.arrowLeft,
        plain: true,
        onTap: Get.back,
      );
}
