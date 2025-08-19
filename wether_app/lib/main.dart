import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wether_app/cubits/get_wether_cubit/Get_wether_cubit_state.dart';

import 'package:wether_app/cubits/get_wether_cubit/get_wether_cubit.dart';
import 'package:wether_app/views/Home_view.dart';

void main() {
  runApp(const Wether());
}

class Wether extends StatelessWidget {
  const Wether({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWetherCubit(),

      child: Builder(
        builder: (context) {
          return BlocBuilder<GetWetherCubit, Wetherstate>(
            builder: (context, state) {
              return MaterialApp(
                theme: ThemeData(
                  useMaterial3: false,
                  primarySwatch: getThemcolor(
                    BlocProvider.of<GetWetherCubit>(
                      context,
                    ).wetherModel?.weatherconditicon,
                  ),
                ),
                debugShowCheckedModeBanner: false,
                home: HomeView(),
              );
            },
          );
        },
      ),
    );
  }
}

MaterialColor getThemcolor(String? value) {
  if (value == null) return Colors.blue;

  value = value.toLowerCase().trim(); 


  if (value == "sunny" || value == "clear") {
    return Colors.orange;
  }


  else if (value == "partly cloudy" || value == "cloudy" || value == "overcast") {
    return Colors.blueGrey;
  }


  else if (value == "fog" || value == "mist" || value == "freezing fog") {
    return Colors.grey;
  }

 
  else if (value.contains("rain")) {
    return Colors.blue;
  }

 
  else if (value.contains("snow") || value == "blizzard") {
    return Colors.lightBlue;
  }

 
  else if (value.contains("thunder")) {
    return Colors.deepPurple;
  }


  else if (value.contains("ice pellets")) {
    return Colors.cyan;
  }


  else {
    return Colors.blue;
  }
}
