import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wether_app/cubits/get_wether_cubit/Get_wether_cubit_state.dart';
import 'package:wether_app/cubits/get_wether_cubit/get_wether_cubit.dart';
import 'package:wether_app/widgets/NoweatherBody.dart';

import 'package:wether_app/widgets/search.dart';
import 'package:wether_app/widgets/weather_body.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("weather app"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return Search_view();
                  },
                ),
              );
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: BlocBuilder<GetWetherCubit, Wetherstate>(
        builder: (context, state) {
          if (state is weatherinitialState) {
            return Noweatherbody();
          } else if (state is Wetherloadedstate) {
            return WeatherBody(wether: state.wetherModel);
          } else {
            return const Text("opps there was an error");
          }
        },
      ),
    );
  }
}
