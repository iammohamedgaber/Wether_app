import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:wether_app/wethers_model/wether_model.dart';

class WetherServic {
  final Dio dio;
  final String  basUrl='http://api.weatherapi.com/v1';
    final String apike='e965072e18d04622882164610251008';
  WetherServic(this.dio);

  Future<WetherModel> getcurrentwether({required String  cityName}) async {
    try {
  Response response = await dio.get(
    '$basUrl/forecast.json?key=$apike&q=$cityName&days=1',
  );

  WetherModel wetherModel=WetherModel.fromJson(response.data);
  return wetherModel;
} on DioException catch (e) {
  final String massegeror= e.response?.data['error']['message']??'oops there was an error, try later';
  throw Exception(massegeror);
} catch (e)
{
  log(e.toString());
   throw Exception('oops there was an error, try later');
}
  }
}
