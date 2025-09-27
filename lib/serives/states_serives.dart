import 'dart:convert';

import 'package:covid_19_new/serives/utlites/app_url.dart';
import 'package:covid_19_new/world_state.dart';
import 'package:http/http.dart'as http;
import '../modle/World_states_model.dart';


class StatesSeveris{



  Future<WorldStatesModel> fecthWorldStatesRecord() async {
    final response = await http.get(Uri.parse('https://disease.sh/v3/covid-19/all'));

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      return WorldStatesModel.fromJson(data);
    } else {
      throw Exception('Failed to load data');
    }
  }


  Future<List<dynamic>> countriesListApi() async {
    var data ;
    final response = await http.get(Uri.parse('https://disease.sh/v3/covid-19/countries'));

    if (response.statusCode == 200) {

      data = jsonDecode(response.body);

      return data;
    } else {
      throw Exception('Failed to load data');
    }
  }





}

