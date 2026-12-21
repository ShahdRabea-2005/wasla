import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/ziad/splash/splash_screen.dart';
import '../../features/ziad/account_type/account_type_screen.dart';
import '../../features/ziad/login/login_screen.dart';
import '../../features/duha/client_signup/client_signup_screen.dart';
import '../../features/duha/captain_signup/captain_signup_screen.dart';
import '../../features/duha/client_home/client_home_screen.dart';
import '../../features/taher/new_request/new_request_screen.dart';
import '../../features/taher/map_picker/map_picker_screen.dart';
import '../../features/taher/hour_picker/hour_picker_screen.dart';
import '../../features/mostafa/captain_offers/captain_offers_screen.dart';
import '../../features/mostafa/accept_offer/accept_offer_screen.dart';
import '../../features/mostafa/rate_captain/rate_captain_screen.dart';
import '../../features/alaa/my_orders/my_orders_screen.dart';
import '../../features/alaa/notifications/notifications_screen.dart';
import '../../features/alaa/account/account_screen.dart';
import '../../features/basant/edit_profile/edit_profile_screen.dart';
import '../../features/basant/my_ratings/my_ratings_screen.dart';
import '../../features/basant/logout_confirm/logout_confirm_screen.dart';
import '../../features/baraa/captain_home/captain_home_screen.dart';
import '../../features/baraa/submit_offer/submit_offer_screen.dart';
import '../../features/baraa/offer_sent/offer_sent_screen.dart';
import '../../features/ahmed/captain_my_offers/captain_my_offers_screen.dart';
import '../../features/ahmed/captain_trips/captain_trips_screen.dart';
import '../../features/ahmed/rate_client/rate_client_screen.dart';
import '../../features/shahd/captain_notifications/captain_notifications_screen.dart';
import '../../features/shahd/captain_account/captain_account_screen.dart';
import '../../features/shahd/vehicle_docs/vehicle_docs_screen.dart';
import 'app_routes.dart';

/// الراوتر: الملف المشترك الوحيد في التطبيق.
///
/// ⚠️ الملف ده بيتعدّل من **شهد** بس. أي حد تاني محتاج route جديد أو تغيير
/// في التنقّل، يبعتلها وهي اللي تعدّل. السبب إن كل الفروع بتلمس الملف ده،
/// وأي تعديل من اتنين في نفس الوقت بيعمل تعارض بيوقف التيم كله.
///
/// الشاشات نفسها مش بتستورد الملف ده: بتستخدم [AppNav] أو تروح بالـ route.
class AppRouter {
  const AppRouter._();

  /// الراوتر اللي التطبيق بيشتغل بيه.
  ///
  /// ⚠️ إصلاح من زياد (بالتنسيق مع شهد): السطر ده كان متسيب على
  /// `clientEdit` بالغلط في commit 5058578 فالتطبيق كان بيفتح على «تعديل
  /// البيانات» بدل الشاشة الافتتاحية. رجّعناه للأساس: الافتتاحية `/` أول
  /// ما التطبيق يفتح — زي ما الاختبارات والـ README متفقين.
  static final GoRouter router = createRouter();

  /// بنستخدمها في الاختبارات: كل شاشة تتفتح لوحدها.
  static GoRouter createRouter({String initialLocation = AppRoutes.splash}) {
    return GoRouter(
      initialLocation: initialLocation,
      routes: <RouteBase>[
        GoRoute(
          path: AppRoutes.splash,
          builder: (BuildContext context, GoRouterState state) =>
              const SplashScreen(),
        ),
        GoRoute(
          path: AppRoutes.accountType,
          builder: (BuildContext context, GoRouterState state) =>
              const AccountTypeScreen(),
        ),
        GoRoute(
          path: AppRoutes.login,
          builder: (BuildContext context, GoRouterState state) =>
              const LoginScreen(),
        ),
        GoRoute(
          path: AppRoutes.clientSignup,
          builder: (BuildContext context, GoRouterState state) =>
              const ClientSignupScreen(),
        ),
        GoRoute(
          path: AppRoutes.captainSignup,
          builder: (BuildContext context, GoRouterState state) =>
              const CaptainSignupScreen(),
        ),
        GoRoute(
          path: AppRoutes.clientHome,
          builder: (BuildContext context, GoRouterState state) =>
              const ClientHomeScreen(),
        ),
        GoRoute(
          path: AppRoutes.clientRequest,
          builder: (BuildContext context, GoRouterState state) =>
              const NewRequestScreen(),
        ),
        GoRoute(
          path: AppRoutes.clientMap,
          builder: (BuildContext context, GoRouterState state) =>
              const MapPickerScreen(),
        ),
        GoRoute(
          path: AppRoutes.clientTime,
          builder: (BuildContext context, GoRouterState state) =>
              const TimePickerScreen(),
        ),
        GoRoute(
          path: AppRoutes.clientOffers,
          builder: (BuildContext context, GoRouterState state) =>
              const OffersScreen(),
        ),
        GoRoute(
          path: AppRoutes.clientAccept,
          builder: (BuildContext context, GoRouterState state) =>
              const AcceptOfferScreen(),
        ),
        GoRoute(
          path: AppRoutes.clientRate,
          builder: (BuildContext context, GoRouterState state) =>
              const RateCaptainScreen(),
        ),
        GoRoute(
          path: AppRoutes.clientOrders,
          builder: (BuildContext context, GoRouterState state) =>
              const MyOrdersScreen(),
        ),
        GoRoute(
          path: AppRoutes.clientNotifications,
          builder: (BuildContext context, GoRouterState state) =>
              const NotificationsScreen(),
        ),
        GoRoute(
          path: AppRoutes.clientAccount,
          builder: (BuildContext context, GoRouterState state) =>
              const AccountScreen(),
        ),
        GoRoute(
          path: AppRoutes.clientEdit,
          builder: (BuildContext context, GoRouterState state) =>
              const EditProfileScreen(),
        ),
        GoRoute(
          path: AppRoutes.clientRatings,
          builder: (BuildContext context, GoRouterState state) =>
              const MyRatingsScreen(),
        ),
        GoRoute(
          path: AppRoutes.clientLogout,
          builder: (BuildContext context, GoRouterState state) =>
              const LogoutScreen(),
        ),
        GoRoute(
          path: AppRoutes.captainHome,
          builder: (BuildContext context, GoRouterState state) =>
              const CaptainHomeScreen(),
        ),
        GoRoute(
          path: AppRoutes.captainOffer,
          builder: (BuildContext context, GoRouterState state) =>
              const SubmitOfferScreen(),
        ),
        GoRoute(
          path: AppRoutes.captainOfferSent,
          builder: (BuildContext context, GoRouterState state) =>
              const OfferSentScreen(),
        ),
        GoRoute(
          path: AppRoutes.captainOffers,
          builder: (BuildContext context, GoRouterState state) =>
              const MyOffersScreen(),
        ),
        GoRoute(
          path: AppRoutes.captainTrips,
          builder: (BuildContext context, GoRouterState state) =>
              const MyTripsScreen(),
        ),
        GoRoute(
          path: AppRoutes.captainRate,
          builder: (BuildContext context, GoRouterState state) =>
              const RateClientScreen(),
        ),
        GoRoute(
          path: AppRoutes.captainNotifications,
          builder: (BuildContext context, GoRouterState state) =>
              const CaptainNotificationsScreen(),
        ),
        GoRoute(
          path: AppRoutes.captainAccount,
          builder: (BuildContext context, GoRouterState state) =>
              const CaptainAccountScreen(),
        ),
        GoRoute(
          path: AppRoutes.captainVehicle,
          builder: (BuildContext context, GoRouterState state) =>
              const VehicleDocsScreen(),
        ),
      ],
      errorBuilder: (BuildContext context, GoRouterState state) =>
          const SplashScreen(),
    );
  }
}
