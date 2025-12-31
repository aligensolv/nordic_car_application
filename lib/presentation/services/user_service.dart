import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';

enum Role{
  user,
  technician,
  unknown
}

enum Status{
  success,
  error
}

class UserServices{

  static Future<({ Status status, Role? role, String? message})> login({ required String email, required String password }) async{
    try{
      final url = Uri.parse('$baseUrl/users/login');

      final response = await http.post(
        url,
        body: jsonEncode({'accountId': email, 'password': password}),
        headers: {'Content-Type': 'application/json'},
      );

    print(response.statusCode);
      if (response.statusCode == 200) {
        Map<String,dynamic> dec = jsonDecode(response.body);
        print(dec);


        SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
        if(dec['role'] == 'user'){
          await sharedPreferences.setString('token', dec['token']);
          await sharedPreferences.setString('userId', dec['user']['accountId']);
          await sharedPreferences.setString('username', dec['user']['name']);
          await sharedPreferences.setString('role', dec['role']);
          return (status: Status.success, role: Role.user,message: null);
        }else if(dec['role'] == 'technician'){
          await sharedPreferences.setString('token', dec['token']);
          await sharedPreferences.setString('role', dec['role']);

          return (status: Status.success, role: Role.technician, message: null);
        }else{
          return (status: Status.error, role: Role.unknown, message: 'no role was found');
        }
      } else {
        print(response.body);
        return (status: Status.error, role: Role.unknown, message: response.body);
      }
    }catch(error){
      print(error.toString());
      return (status: Status.error, role: Role.unknown, message: error.toString());
    }
  }

  static Future loginOnce({ required String email, required String password }) async{
    try{
      final url = Uri.parse('$baseUrl/managers/technicians/login');

      final response = await http.post(
        url,
        body: jsonEncode({'accountId': email, 'password': password}),
        headers: {'Content-Type': 'application/json'},
      );

      print(response.statusCode);
      if (response.statusCode == 200) {
        Map<String,dynamic> dec = jsonDecode(response.body);


        SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
        await sharedPreferences.setString('userId', dec['user']['accountId']);
        return true;
      } else {
        print(response.body);
        return false;
      }
    }catch(error){
      print(error.toString());
      return false;
    }
  }

  static Future register({ required String name,required String phone,
    required String password,required String email
  }) async{
    final url = Uri.parse('$baseUrl/users');
    final response = await http.post(
      url,
      body: jsonEncode({'name': name, 'email': email, 'password': password,'phone':phone}),
      headers: {'Content-Type': 'application/json; charset=utf-8'},
    );

    print(response.statusCode);



    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print(data);
      return true;
    } else {
      throw response.body;
    }
  }
}