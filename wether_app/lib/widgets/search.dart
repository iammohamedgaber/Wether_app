import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wether_app/cubits/get_wether_cubit/get_wether_cubit.dart';

class Search_view extends StatelessWidget {
  const Search_view({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        title: Text("Search a city"),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: TextField(
            onSubmitted: (value) async {
        var getWetherCubit= BlocProvider.of<GetWetherCubit>(context);
        getWetherCubit.GetWether(cityName: value);
              Navigator.pop(context);
            },
            decoration: InputDecoration(
              contentPadding: EdgeInsets.all(25),
              label: Text("Search"),
              hint: Text("Enter city Name"),
              suffixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
        ),
      ),
    );
  }
}
