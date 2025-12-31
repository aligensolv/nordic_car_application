import 'dart:convert';

import 'package:car_app/core/constants/app_constants.dart';
import 'package:http/http.dart' as http;

class Machine{
  final String id;
  final int serial;
  final String zone;
  final String location;
  final List categories;

  const Machine({
    required this.id,
    required this.serial,
    required this.location,
    required this.zone,
    required this.categories
  });

  factory Machine.fromJson(Map data){
    return Machine(
      id: data['_id'],
      serial: data['serial'],
      zone: data['zone']['name'],
      location: data['zoneLocation'],
      categories: data['categories']
    );
  }
}

class MachineService{
  static Future<List<Machine>> getAllMachines() async{
    try{
      final Uri uri = Uri.parse('$baseUrl/machines');
      final response = await http.get(uri);
      print(response.statusCode);

      if(response.statusCode == 200){
        List data = jsonDecode(response.body);
        List<Machine> machines = data.map((e){
          return Machine.fromJson(e);
        }).toList();

        return machines;
      }else{
        return [];
      }
    }catch(error){
      throw error.toString();
    }
  }
}