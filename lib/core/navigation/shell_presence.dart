/// Whether the main shell (the signed-in, approved seller's tabs) is in the
/// navigation stack, whatever page is on top of it.
///
/// Route names can't answer this: Profile → Documents reuses an
/// `/onboarding` route above the shell, while the real onboarding flow has
/// no shell under it. The shell widget reports itself here instead.
abstract final class ShellPresence {
  static int _mounted = 0;
  static final _listeners = <void Function()>[];

  static bool get isUp => _mounted > 0;

  /// Called by the shell when it is built / disposed.
  static void enter() {
    _mounted++;
    for (final listener in List.of(_listeners)) {
      listener();
    }
  }

  static void leave() {
    if (_mounted > 0) _mounted--;
  }

  /// [listener] runs each time the shell comes up (e.g. to show an alarm
  /// that started before it existed).
  static void addListener(void Function() listener) => _listeners.add(listener);

  static void removeListener(void Function() listener) =>
      _listeners.remove(listener);
}
