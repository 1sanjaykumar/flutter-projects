import 'dart:math';

import 'package:dynamicweatherappbysir/core/common/widgets/shimmer_effect.dart';
import 'package:dynamicweatherappbysir/features/home/presentation/blocks/forecast/forecast_block.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../blocks/forecast/forecast_event.dart';
import '../blocks/forecast/forecast_state.dart';



class ForecastScreen extends StatefulWidget {
  const ForecastScreen({super.key});
  static const path = '/forecast_screen';

  @override
  State<ForecastScreen> createState() => _ForecastScreenState();
}

class _ForecastScreenState extends State<ForecastScreen> {
  @override
  void initState() {
   getWeatherForecast();
  }
  void getWeatherForecast(){
    context.read<ForecastBloc>().add(
      ForecastDataEvent(
        lat: "21.206260",
        lon: "81.316139",
        appId: "a9e5db7b624249a7ba729ab2f1d67765",
      )
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Stack(
        children: [
          Container(
            width: double.infinity,
          height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.yellow,Colors.white54,Colors.lightBlueAccent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter
              ),
            ),
          ),
          BlocBuilder<ForecastBloc, ForecastState>(
  builder: (context, state) {
    if(state is ForecastLoading){
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ShimmerEffect(
                width: 100.w,
                height: 30.h,
                radius: 20,
                color: Colors.grey,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ShimmerEffect(
                width: 100.w,
                height: 30.h,
                radius: 20,
                color: Colors.grey,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ShimmerEffect(
                width: 100.w,
                height: 30.h,
                radius: 20,
                color: Colors.grey,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ShimmerEffect(
                width: 100.w,
                height: 30.h,
                radius: 20,
                color: Colors.grey,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ShimmerEffect(
                width: 100.w,
                height: 30.h,
                radius: 20,
                color: Colors.grey,
              ),
            )
          ],
        ),
      );
    }else if(state is ForecastError){
      return Center(
        child: ElevatedButton(
          onPressed: (){
            getWeatherForecast();
          },
          child: Text("try again"),
        ));

    }else if(state is ForecastSuccess){
      final forecast = state.forecastEntity;
      return SingleChildScrollView(
          child: ListView.builder(
              itemCount:10,
              itemBuilder:
                  (context, index){
                return ListTile(
                  leading: Icon(Icons.location_city),
                  title: Text("Mumbai "),
                  subtitle: Text("City"),
                  trailing: Icon(Icons.arrow_forward),
                );
              })
      );
    }
    else {
      return Center(child: Text("error"));
    }

  },
)
        ],
      )
    );
  }
}
