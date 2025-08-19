import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wether_app/cubits/get_wether_cubit/Get_wether_cubit_state.dart';
import 'package:wether_app/wether_services/wether_servic.dart';
import 'package:wether_app/wethers_model/wether_model.dart';

class GetWetherCubit extends Cubit<Wetherstate> {
  GetWetherCubit() : super(weatherinitialState());
   WetherModel? wetherModel;

  GetWether({required String cityName}) async {
    try {
       wetherModel = await WetherServic(
        Dio(),
      ).getcurrentwether(cityName: cityName);
      emit(Wetherloadedstate(wetherModel!));
    } catch (e) {
      emit(Wetherfailurestater());
    }
  }
}
