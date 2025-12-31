import 'package:http/http.dart' as http;

import '../../core/constants/app_constants.dart';


class DataService{
  static Future<String?> getInformationData({required String part}) async{
    try{
      final url = Uri.parse('$baseUrl/info/$part');


      final response = await http.get(
        url,
      );

      if (response.statusCode == 200) {
        return response.body;
      } else {
        return null;
      }
    }catch(error){
      print(error.toString());
      return null;
    }
  }
}