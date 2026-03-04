// import 'package:get_it/get_it.dart';
// import 'package:http/http.dart' as http;
// // import 'package:in_app_review/in_app_review.dart';
// // import 'package:real_estate_vendor/core/common/app/cache_helper.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../../../features/home/home_injection.dart';
// import '../../common/app/cache_helper.dart';
//
// //
//
//
// final sl = GetIt.instance;
//
// Future<void> init() async {
//   final prefs = await SharedPreferences.getInstance();
//
//   sl
//     ..registerLazySingleton(() => prefs)
//     // ..registerLazySingleton(() => FirebaseFirestore.instance)
//     // ..registerLazySingleton(() => FirebaseStorage.instance)
//     // ..registerLazySingleton(() => FirebaseMessaging.instance)
//     ..registerLazySingleton(() => http.Client())
//     // ..registerLazySingleton(() => InAppReview.instance)
//     ..registerLazySingleton(() => CacheHelper(sl()));
//
//
//   // ..registerLazySingleton(() => LocalNotificationService())
//   // ..registerLazySingleton(() => PushNotificationService(sl()));
//
//   /// Initialize each feature's injection
//   initHome();
//   // initListing();
//   // initBooking();
//   // initProfile();
//   // initHome();
//
// }
