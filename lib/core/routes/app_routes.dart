abstract final class AppRoutes {
  static const splash = '/splash';
  static const phoneAuth = '/auth/phone';
  static const createAccount = '/auth/create-account';
  static const businessDetails = '/onboarding/business';
  static const documents = '/onboarding/documents';
  static const underReview = '/onboarding/under-review';
  static const suspended = '/onboarding/suspended';

  static const main = '/main';
  static const snapToList = '/snap-to-list';
  static const orderDetail = '/orders/:id';
  static const reviews = '/reviews';
  static const notifications = '/notifications';
  static const productEdit = '/products/:id';
  static const productCreate = '/products/new';
  static const storeSettings = '/profile/store';
  static const payoutSettings = '/profile/payout';
  static const accountDeletion = '/profile/delete-account';
  static const language = '/profile/language';
  static const appearance = '/profile/appearance';
  static const ledger = '/earnings/ledger';
  static const openingHours = '/profile/store/hours';
  static const orderAlarm = '/profile/alarm';
  static const insights = '/insights';

  /// In-store POS (docs/POS_PLAN.md §6): the till.
  static const pos = '/pos';

  /// Pharmacy prescription desk (docs/PRESCRIPTIONS.md). The request route
  /// is what quote-request pushes open.
  static const prescriptions = '/prescriptions';
  static const rxRequest = '/prescriptions/requests/:id';
  static const rxVerify = '/prescriptions/orders/:id';

  static String orderDetailWithId(String id) => '/orders/$id';
  static String productEditWithId(String id) => '/products/$id';
  static String rxRequestWithId(String id) => '/prescriptions/requests/$id';
  static String rxVerifyWithId(String id) => '/prescriptions/orders/$id';
}
