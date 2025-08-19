import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wether_app/cubits/get_wether_cubit/get_wether_cubit.dart';
import 'package:wether_app/main.dart';
import 'package:wether_app/wethers_model/wether_model.dart';

class WeatherBody extends StatelessWidget {
  const WeatherBody({super.key, required this.wether});
  final WetherModel wether;
  @override
  Widget build(BuildContext context) {
    WetherModel wethermodel = BlocProvider.of<GetWetherCubit>(
      context,
    ).wetherModel!;
    wethermodel.image.contains("https");
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              getThemcolor(wethermodel.weatherconditicon),
              getThemcolor(wethermodel.weatherconditicon)[300]!,
              getThemcolor(wethermodel.weatherconditicon)[50]!,
            ],
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  wethermodel.cityname,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                  ),
                ),
                Text(
                  "Updated at ${wethermodel.date.hour}:${wethermodel.date.minute}",
                  style: TextStyle(fontSize: 25),
                ),
                const SizedBox(height: 35),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),

                      child: Image.network(
                        "https:${wethermodel.image}",
                        width: 110,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 50),
                      child: Text(
                        wethermodel.temp.round().toString(),
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          "maxTemp : ${wethermodel.maxTemp.round()}",
                          style: TextStyle(fontSize: 18),
                        ),
                        Text(
                          "minTemp : ${wethermodel.minTemp.round()}",
                          style: TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 35),

                Text(
                  wethermodel.weatherconditicon,
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
