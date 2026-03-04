import 'package:dynamicweatherappbysir/core/utils/utils.dart';
import 'package:dynamicweatherappbysir/features/home/domain/entities/weatherentity.dart';
import 'package:dynamicweatherappbysir/features/home/presentation/blocks/weather/weather_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/common/widgets/shimmer_effect.dart';
import '../../domain/entities/weatherentity.dart';
import '../../domain/entities/weatherentity.dart' as state;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const path = '/home_screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    context.read<WeatherBloc>().add(
      WeatherDataEvent(
        lat: "21.206260",
        lon: "81.316139",
        appId: "a9e5db7b624249a7ba729ab2f1d67765",
      ),
    );
    super.initState();
  }
  void getWeather() {
    context.read<WeatherBloc>().add(
      WeatherDataEvent(
        lat: "21.206260",
        lon: "81.316139",
        appId: "a9e5db7b624249a7ba729ab2f1d67765",
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Linear Gradient
          Container(
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.yellow, Colors.white54, Colors.lightBlueAccent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          /// DaTA
          BlocBuilder<WeatherBloc, WeatherState>(
            builder: (context, state) {
              if (state is WeatherLoading) {
                return Center(
                  child: Container(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ShimmerEffect(
                          height: 10.h,
                          width: 50.w,
                          radius: 10,
                          color: Colors.black,
                        ),
                        SizedBox(height: 10.h),
                        ShimmerEffect(
                          height: 10.h,
                          width: 50.w,
                          radius: 10,
                          color: Colors.black,
                        ),
                        SizedBox(height: 10.h),
                        ShimmerEffect(
                          height: 10.h,
                          width: 50.w,
                          radius: 10,
                          color: Colors.black,
                        ),
                        SizedBox(height: 10.h),
                        ShimmerEffect(
                          height: 10.h,
                          width: 50.w,
                          radius: 10,
                          color: Colors.black,
                        ),
                        SizedBox(height: 10.h),
                      ],
                    ),
                  ),
                );
              }
              else if (state is WeatherError) {
                return Center(
                  child: ElevatedButton(
                    onPressed: () {
                      getWeather();
                    },
                    child: null,
                  ),
                );
              }
              else if (state is WeatherSuccess) {
                final weather = state.weatherEntity;
                return Container(
                  height: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.yellow,
                        Colors.white54,
                        Colors.lightBlueAccent,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 50,
                          right: 20,
                          left: 20,
                        ),
                        child: Row(
                          children: [
                            Text(
                              "Durg,In",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                              ),
                            ),
                            Spacer(),
                            Icon(Icons.refresh),
                          ],
                        ),
                      ),
                      SizedBox(height: 30),
                      Container(
                        child: Text("36°", style: TextStyle(fontSize: 70)),
                      ),
                      Container(
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      width: 200,
                                      height: 200,
                                      decoration: BoxDecoration(
                                        color: Colors.transparent.withOpacity(
                                          0.1,
                                        ), // Set opacity here (0.0 to 1.0)
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Icon(CupertinoIcons.cloud),
                                          Text(
                                            weather.description,
                                            style: TextStyle(fontSize: 25),
                                          ),
                                          Text("15 Km/ph"),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Expanded(
                                    child: Container(
                                      width: 200,
                                      height: 200,
                                      decoration: BoxDecoration(
                                        color: Colors.transparent.withOpacity(
                                          0.1,
                                        ),
                                        borderRadius: BorderRadius.circular(20),
                                      ),

                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Icon(CupertinoIcons.wind),
                                          Text(
                                            weather.icon,
                                            style: TextStyle(fontSize: 25),
                                          ),
                                          Text("15 Km/ph"),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 20),
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      width: 200,
                                      height: 200,
                                      decoration: BoxDecoration(
                                        color: Colors.transparent.withOpacity(
                                          0.1,
                                        ),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Icon(CupertinoIcons.wind),
                                          Text(
                                            weather.main,
                                            style: TextStyle(fontSize: 25),
                                          ),
                                          Text("15 Km/ph"),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Expanded(
                                    child: Container(
                                      width: 200,
                                      height: 200,
                                      decoration: BoxDecoration(
                                        color: Colors.transparent.withOpacity(
                                          0.1,
                                        ),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Icon(CupertinoIcons.wind),
                                          Text(
                                            weather.id.toString(),
                                            style: TextStyle(fontSize: 25),
                                          ),
                                          Text("15 Km/ph"),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 150),
                      Container(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.sunny),
                                Text(
                                  " Sunset",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }
              else {
                return const SizedBox.shrink();
              }
            },
          ),
        ],
      ),
    );
  }
}
