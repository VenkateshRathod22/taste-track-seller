/// Which new orders are still "ringing", independent of how the alarm is
/// played. Pure logic so it can be unit tested.
///
/// An order starts ringing the first time it is seen waiting (from a push or
/// from polling the New tab) and stops when it is accepted, rejected, opened
/// or no longer pending; "Silence" stops everything that is ringing now, but
/// the next new order rings again.
///
/// It also decides whether the full-screen card should be up: while the
/// seller has one order open ([viewing]) the card waits so they can act on
/// it, and comes back when they leave it, unless a brand new order arrives
/// first.
class OrderAlarmMachine {
  OrderAlarmMachine({this.enabled = true});

  /// The seller's "Order alarm" setting. Off: orders are still tracked (so
  /// turning it on doesn't replay old ones) but nothing rings.
  bool enabled;

  /// Pending orders already seen, ringing or not.
  final Set<int> _seen = {};
  final Set<int> _ringing = {};

  /// Orders the seller dealt with (accepted, rejected, opened, silenced):
  /// never ring again even if a stale list still shows them pending.
  final Set<int> _acknowledged = {};

  /// The order whose detail page is open on top, if any.
  int? _viewing;

  bool get isRinging => enabled && _ringing.isNotEmpty;

  Set<int> get ringingIds => Set.unmodifiable(_ringing);

  /// Ringing orders, newest (highest id) first: the card's list.
  List<int> get ringingNewestFirst =>
      _ringing.toList()..sort((a, b) => b.compareTo(a));

  /// The full-screen card should be on screen: something rings and the
  /// seller isn't busy with an order they just opened.
  bool get showsCard => isRinging && _viewing == null;

  int? get viewing => _viewing;

  int get ringingCount => _ringing.length;

  /// The newest ringing order (highest id), for "Open order".
  int? get newestRinging =>
      _ringing.isEmpty ? null : _ringing.reduce((a, b) => a > b ? a : b);

  /// One order seen waiting (a new-order push). True when it started ringing.
  bool add(int orderId) {
    if (_seen.contains(orderId) || _acknowledged.contains(orderId)) {
      return false;
    }
    _seen.add(orderId);
    _ringing.add(orderId);
    // A brand new order interrupts: the card comes back over the open order.
    if (enabled) _viewing = null;
    return true;
  }

  /// The full list of pending orders (the New tab). Orders no longer in it
  /// stop ringing; new ones start. With [complete] false (the list is only
  /// the first page), orders missing from it are left alone.
  ///
  /// Returns the ids that started ringing.
  Set<int> sync(Iterable<int> pendingIds, {bool complete = true}) {
    final pending = pendingIds.toSet();
    if (complete) {
      _ringing.removeWhere((id) => !pending.contains(id));
      _seen.removeWhere((id) => !pending.contains(id));
      _acknowledged.removeWhere((id) => !pending.contains(id));
    }
    final started = <int>{};
    for (final id in pending) {
      if (add(id)) started.add(id);
    }
    return started;
  }

  /// The seller acted on (or opened) this order.
  void acknowledge(int orderId) {
    _ringing.remove(orderId);
    _seen.add(orderId);
    _acknowledged.add(orderId);
  }

  /// The order is no longer waiting for this shop (accepted on another
  /// device, cancelled by the customer, timed out): it stops ringing.
  void close(int orderId) => acknowledge(orderId);

  /// The seller opened [orderId]'s detail page: it stops ringing and the
  /// card waits until they leave it ([stopViewing]).
  void view(int orderId) {
    acknowledge(orderId);
    _viewing = orderId;
  }

  /// The detail page of [orderId] closed (or the order was handled).
  void stopViewing(int orderId) {
    if (_viewing == orderId) _viewing = null;
  }

  /// "Silence": everything ringing now stops; later orders still ring.
  void silenceAll() {
    for (final id in _ringing.toList()) {
      acknowledge(id);
    }
  }

  /// Signed out: forget everything.
  void reset() {
    _seen.clear();
    _ringing.clear();
    _acknowledged.clear();
    _viewing = null;
  }
}
