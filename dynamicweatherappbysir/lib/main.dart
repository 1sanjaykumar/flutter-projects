import 'package:dynamicweatherappbysir/core/styles/app_colors.dart';
import 'package:dynamicweatherappbysir/features/home/home_injection.dart' hide sl;
import 'package:dynamicweatherappbysir/features/home/presentation/blocks/forecast/forecast_block.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/services/injection/injectiontion_container.dart';
import 'core/services/routes/app_router.dart';
import 'features/home/home_injection.dart' as home_injection;
import 'features/home/presentation/blocks/weather/weather_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
 await init(); // Call from correct import
  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return ScreenUtilInit(
      designSize: const Size(360, 800),
      builder: (context,child){
        return MultiBlocProvider(
          providers:[
            BlocProvider(create: (context)=>sl<WeatherBloc>()),
            BlocProvider(create: (context)=>sl<ForecastBloc>()),
          ],
          child: MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'weather',
            theme: ThemeData(
              scaffoldBackgroundColor: AppColors.white100Colour,
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
            ),
            routerConfig: router,
          ),
        );
      },
    );
  }
}
