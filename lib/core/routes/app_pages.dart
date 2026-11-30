import 'package:get/get.dart';

import '../../features/account/screens/account_deletion_screen.dart';

import '../../features/onboarding/controllers/business_details_controller.dart';
import '../../features/onboarding/controllers/create_account_controller.dart';
import '../../features/onboarding/controllers/documents_controller.dart';
import '../../features/onboarding/controllers/phone_auth_controller.dart';
import '../../features/onboarding/controllers/splash_controller.dart';
import '../../features/onboarding/controllers/suspended_controller.dart';
import '../../features/onboarding/controllers/under_review_controller.dart';
import '../../features/onboarding/screens/business_details_screen.dart';
import '../../features/onboarding/screens/create_account_screen.dart';
import '../../features/onboarding/screens/documents_screen.dart';
import '../../features/onboarding/screens/phone_auth_screen.dart';
import '../../features/onboarding/screens/splash_screen.dart';
import '../../features/onboarding/screens/suspended_screen.dart';
import '../../features/onboarding/screens/under_review_screen.dart';
import '../../features/notifications/controllers/notifications_controller.dart';
import '../../features/notifications/screens/notifications_screen.dart';
import '../../features/orders/controllers/orders_controller.dart';
import '../../features/orders/screens/order_detail_screen.dart';
import '../../features/pos/screens/pos_gate_screen.dart';
import '../../features/products/controllers/product_edit_controller.dart';
import '../../features/products/screens/product_edit_screen.dart';
import '../../features/profile/screens/payout_settings_screen.dart';
import '../../features/profile/screens/store_settings_screen.dart';
import '../../features/earnings/controllers/ledger_controller.dart';
import '../../features/earnings/screens/ledger_screen.dart';
import '../../features/reviews/controllers/reviews_controller.dart';
import '../../features/prescriptions/controllers/prescriptions_desk_controller.dart';
import '../../features/prescriptions/controllers/rx_request_controller.dart';
import '../../features/prescriptions/controllers/rx_verify_controller.dart';
import '../../features/prescriptions/screens/prescriptions_desk_screen.dart';
import '../../features/prescriptions/screens/rx_request_screen.dart';
import '../../features/prescriptions/screens/rx_verify_screen.dart';
import '../../features/reviews/screens/reviews_screen.dart';
import '../../features/snap/controllers/snap_to_list_controller.dart';
import '../../features/snap/screens/snap_to_list_screen.dart';
import '../../features/profile/screens/language_screen.dart';
import '../../features/profile/screens/appearance_screen.dart';
import '../../features/profile/controllers/opening_hours_controller.dart';
import '../../features/profile/screens/opening_hours_screen.dart';
import '../../features/profile/screens/order_alarm_screen.dart';
import '../../features/insights/controllers/insights_controller.dart';
import '../../features/insights/screens/insights_screen.dart';
import '../../shell/main_shell.dart';
import '../bindings/main_binding.dart';
import '../navigation/route_guards.dart';
import 'app_routes.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashController());
  }
}

class PhoneAuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PhoneAuthController());
  }
}

class CreateAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(CreateAccountController());
  }
}

class BusinessDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(BusinessDetailsController());
  }
}

class DocumentsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(DocumentsController());
  }
}

class UnderReviewBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(UnderReviewController());
  }
}

class SuspendedBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SuspendedController());
  }
}

class SnapToListBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SnapToListController());
  }
}

class ReviewsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ReviewsController());
  }
}

class NotificationsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(NotificationsController());
  }
}

class OrderDetailBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<OrdersController>()) {
      Get.put(OrdersController(), permanent: true);
    }
  }
}

class ProductEditBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProductEditController());
  }
}

class StoreSettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(StoreSettingsController());
  }
}

class PayoutSettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PayoutSettingsController());
  }
}

class InsightsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(InsightsController());
  }
}

class OpeningHoursBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(OpeningHoursController());
  }
}

abstract final class AppPages {
  static const initial = AppRoutes.splash;

  static final routes = <GetPage<dynamic>>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.phoneAuth,
      page: () => const PhoneAuthScreen(),
      binding: PhoneAuthBinding(),
    ),
    GetPage(
      name: AppRoutes.createAccount,
      page: () => const CreateAccountScreen(),
      binding: CreateAccountBinding(),
    ),
    GetPage(
      name: AppRoutes.businessDetails,
      page: () => const BusinessDetailsScreen(),
      binding: BusinessDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.documents,
      page: () => const DocumentsScreen(),
      binding: DocumentsBinding(),
    ),
    GetPage(
      name: AppRoutes.underReview,
      page: () => const UnderReviewScreen(),
      binding: UnderReviewBinding(),
    ),
    GetPage(
      name: AppRoutes.suspended,
      page: () => const SuspendedScreen(),
      binding: SuspendedBinding(),
    ),
    GetPage(
      name: AppRoutes.main,
      page: () => const MainShell(),
      binding: MainBinding(),
    ),
    GetPage(
      name: AppRoutes.snapToList,
      page: () => const SnapToListScreen(),
      binding: SnapToListBinding(),
    ),
    GetPage(
      name: AppRoutes.orderDetail,
      page: () => const OrderDetailScreen(),
      binding: OrderDetailBinding(),
      // Push taps can arrive after sign-out; ignore them then.
      middlewares: [SignedInGuard()],
    ),
    GetPage(
      name: AppRoutes.prescriptions,
      page: () => const PrescriptionsDeskScreen(),
      binding: BindingsBuilder(() {
        Get.delete<PrescriptionsDeskController>(force: true);
        Get.put(PrescriptionsDeskController());
      }),
      middlewares: [SignedInGuard()],
    ),
    GetPage(
      name: AppRoutes.rxRequest,
      page: () => const RxRequestScreen(),
      binding: BindingsBuilder(() {
        Get.delete<RxRequestController>(force: true);
        Get.put(RxRequestController());
      }),
      middlewares: [SignedInGuard()],
    ),
    GetPage(
      name: AppRoutes.rxVerify,
      page: () => const RxVerifyScreen(),
      binding: BindingsBuilder(() {
        Get.delete<RxVerifyController>(force: true);
        Get.put(RxVerifyController());
      }),
      middlewares: [SignedInGuard()],
    ),
    GetPage(
      name: AppRoutes.reviews,
      page: () => const ReviewsScreen(),
      binding: ReviewsBinding(),
    ),
    GetPage(
      name: AppRoutes.notifications,
      page: () => const NotificationsScreen(),
      binding: NotificationsBinding(),
      middlewares: [SignedInGuard()],
    ),
    GetPage(
      name: AppRoutes.productCreate,
      page: () => const ProductEditScreen(),
      binding: ProductEditBinding(),
    ),
    GetPage(
      name: AppRoutes.productEdit,
      page: () => const ProductEditScreen(),
      binding: ProductEditBinding(),
    ),
    GetPage(
      name: AppRoutes.storeSettings,
      page: () => const StoreSettingsScreen(),
      binding: StoreSettingsBinding(),
    ),
    GetPage(
      name: AppRoutes.payoutSettings,
      page: () => const PayoutSettingsScreen(),
      binding: PayoutSettingsBinding(),
    ),
    GetPage(
      name: AppRoutes.accountDeletion,
      page: () => const AccountDeletionScreen(),
      binding: AccountDeletionBinding(),
    ),
    GetPage(
      name: AppRoutes.language,
      page: () => const LanguageScreen(),
    ),
    GetPage(
      name: AppRoutes.appearance,
      page: () => const AppearanceScreen(),
    ),
    SignedInGuard.ignoredPage,
    GetPage(
      name: AppRoutes.ledger,
      page: () => const LedgerScreen(),
      binding: LedgerBinding(),
    ),
    GetPage(
      name: AppRoutes.openingHours,
      page: () => const OpeningHoursScreen(),
      binding: OpeningHoursBinding(),
    ),
    GetPage(
      name: AppRoutes.orderAlarm,
      page: () => const OrderAlarmScreen(),
    ),
    GetPage(
      name: AppRoutes.insights,
      page: () => const InsightsScreen(),
      binding: InsightsBinding(),
      middlewares: [SignedInGuard()],
    ),
    GetPage(
      name: AppRoutes.pos,
      page: () => const PosGateScreen(),
      middlewares: [SignedInGuard()],
    ),
  ];
}
