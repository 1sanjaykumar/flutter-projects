// import 'package:demo_news_android/features/home/presentation/pages/forecast_screen.dart';
// import 'package:demo_news_android/features/home/presentation/pages/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// import '../../../features/home/presentation/pages/splash_screen.dart';


final rootNavigatorKey = GlobalKey<NavigatorState>();

const Duration transitionDuration = Duration(milliseconds: 600);
const Offset slideInFromRight = Offset(1.0, 0.0);
const Offset slideUpFromBottom = Offset(0.0, 1.0);
const Curve transitionCurve = Curves.easeInOut;

CustomTransitionPage buildTransitionPage(Widget child, Offset begin) {
  return CustomTransitionPage(
    child: child,
    transitionDuration: transitionDuration,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      var tween = Tween(
        begin: begin,
        end: Offset.zero,
      ).chain(CurveTween(curve: transitionCurve));
      var offsetAnimation = animation.drive(tween);
      return SlideTransition(position: offsetAnimation, child: child);
    },
  );
}

final GoRouter router = GoRouter(
  initialLocation: '/',
  navigatorKey: rootNavigatorKey,
  routes: [
    // GoRoute(
    //   path: '/',
    //   pageBuilder: (context, state) =>
    //       buildTransitionPage(const SplashScreen(), slideInFromRight),
    // ),
    // //
    // GoRoute(
    //   path: HomeScreen.path,
    //   pageBuilder: (context, state) =>
    //       buildTransitionPage(const HomeScreen(), slideInFromRight),
    // ),
    // GoRoute(
    //   path: ForecastScreen.path,
    //   pageBuilder: (context, state) =>
    //       buildTransitionPage(const ForecastScreen(), slideInFromRight),
    // ),

    // GoRoute(
    //   path: OtpVerificationScreen.path,
    //   pageBuilder: (context, state) =>
    //       buildTransitionPage(const OtpVerificationScreen(), slideInFromRight),
    // ),

    // GoRoute(
    //   path: ListYourSpaceScreen.path,
    //   pageBuilder: (context, state) =>
    //       buildTransitionPage(const ListYourSpaceScreen(), slideInFromRight),
    // ),
    //
    //
    // GoRoute(
    //   path: EditProfileScreen.path,
    //   pageBuilder: (context, state) =>
    //       buildTransitionPage(const EditProfileScreen(), slideInFromRight),
    // ),
    //
    // GoRoute(
    //   path: TransactionScreen.path,
    //   pageBuilder: (context, state) =>
    //       buildTransitionPage(const TransactionScreen(), slideInFromRight),
    // ),
    //
    // GoRoute(
    //   path: NotificationScreen.path,
    //   pageBuilder: (context, state) =>
    //       buildTransitionPage(const NotificationScreen(), slideInFromRight),
    // ),
    //
    // GoRoute(
    //   path: VisitListScreen.path,
    //   pageBuilder: (context, state) =>
    //       buildTransitionPage(const VisitListScreen(), slideInFromRight),
    // ),
    //
    //
    // GoRoute(
    //   path: RequestVisitDetailsScreen.path,
    //   pageBuilder: (context, state) {
    //     final requestId = state.extra as String;
    //
    //     return buildTransitionPage(
    //         RequestVisitDetailsScreen(requestId: requestId,),
    //         slideInFromRight);
    //   },
    // ),
    //
    //
    // GoRoute(
    //   path: ReviewsListScreen.path,
    //   pageBuilder: (context, state) {
    //     final propertyId = state.extra as String;
    //
    //     return buildTransitionPage(
    //         ReviewsListScreen(propertyId: propertyId),
    //         slideInFromRight);
    //   },
    // ),
    //
    //
    // GoRoute(
    //   path: WebViewScreen.path,
    //   pageBuilder: (context, state) {
    //     final arguments = state.extra as Map<String, dynamic>;
    //     final title = arguments['title'];
    //     final url = arguments['url'];
    //
    //     return buildTransitionPage(
    //         WebViewScreen(title: title, url: url), slideUpFromBottom);
    //   },
    // ),
    //
    // GoRoute(
    //   path: PropertyImageScreen.path,
    //   pageBuilder: (context, state) {
    //     final propertyImage = state.extra as List<PropertyImageEntity>;
    //
    //     return buildTransitionPage(
    //         PropertyImageScreen(propertyImages: propertyImage),
    //         slideInFromRight);
    //   },
    // ),
    //
    // GoRoute(
    //   path: BookingsDetailsScreen.path,
    //   pageBuilder: (context, state) {
    //     final bookingId = state.extra as String;
    //
    //     return buildTransitionPage(
    //         BookingsDetailsScreen(bookingId: bookingId),
    //         slideInFromRight);
    //   },
    // ),
    //
    //
    // GoRoute(
    //   path: ListingDetailScreen.path,
    //   pageBuilder: (context, state) {
    //     final listingId = state.extra as String;
    //
    //     return buildTransitionPage(
    //         ListingDetailScreen(listingId: listingId),
    //         slideInFromRight);
    //   },
    // ),
    //
    //
    // //
    // GoRoute(
    //   path: OtpVerificationScreen.path,
    //   pageBuilder: (context, state) {
    //     final user = state.extra as UserEntity;
    //
    //     return buildTransitionPage(
    //         OtpVerificationScreen(user: user), slideInFromRight);
    //   },
    // ),

    /// Bottom Navigation Routes
    // ShellRoute(
    //   navigatorKey: GlobalKey<NavigatorState>(),
    //   builder: (context, state, child) {
    //     return NavigationScreen(child: child);
    //   },
    //   routes: [
    //     GoRoute(
    //       path: HomeScreen.path,
    //       pageBuilder: (context, state) =>
    //           buildTransitionPage(const HomeScreen(), slideInFromRight),
    //     ),
    //     GoRoute(
    //       path: BookingsScreen.path,
    //       pageBuilder: (context, state) {
    //         return buildTransitionPage(
    //             const BookingsScreen(), slideInFromRight);
    //       },
    //     ),
    //     GoRoute(
    //       path: ListingScreeen.path,
    //       pageBuilder: (context, state) =>
    //           buildTransitionPage(const ListingScreeen(), slideInFromRight),
    //     ),
    //     GoRoute(
    //       path: ProfileScreen.path,
    //       pageBuilder: (context, state) =>
    //           buildTransitionPage(const ProfileScreen(), slideInFromRight),
    //     ),
    //   ],
    // ),
  ],
);
