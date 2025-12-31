import 'dart:convert';
import 'package:car_app/core/utils/build_headers.dart';
import 'package:car_app/core/utils/logger.dart';
import 'package:car_app/data/repositories/local/cache_repository_impl.dart';
import 'package:car_app/domain/entities/upload_image.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

import '../constants/app_constants.dart';

class ApiHelper {

  static Future<Map> postMultipartData(String endpoint, Map<String, String> data, List<UploadFile> files) async {
    try {
      final Uri uri = Uri.parse('$baseUrl/$endpoint');
      final String? token = await CacheRepositoryImpl.instance.get('token');

      final request = http.MultipartRequest('POST', uri);
      request.headers.addAll({
        'token' : token ?? '',
      });

      request.fields.addAll(data);

      for (var file in files) {
        request.files.add(
          await MultipartFile.fromPath(file.name, file.path)
        );
      }

      final response = await request.send();
      pinfo(response.statusCode);
      if (response.statusCode == 200) {
        return jsonDecode(await response.stream.bytesToString());
      } else {
        throw await response.stream.bytesToString();
      }
    } catch (error) {
      throw error.toString();
    }
  }

  static Future getData(String endpoint) async {
    try {
      final Uri uri = Uri.parse('$baseUrl/$endpoint');
      final String? token = await CacheRepositoryImpl.instance.get('token');

      final response = await http.get(
        uri,
        headers: CustomHeaders.WithToken(token ?? '')

      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw response.body;
      }
    } catch (error) {
      throw error.toString();
    }
  }

  static Future<Map> postData(String endpoint, Map data) async {
    try {
      final Uri uri = Uri.parse('$baseUrl/$endpoint');
      final String? token = await CacheRepositoryImpl.instance.get('token');

      final response = await http.post(
        uri,
        headers: CustomHeaders.WithToken(token ?? ''),
        body: jsonEncode(data)
      );
      
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw response.body;
      }
    } catch (error) {
      throw error.toString();
    }
  }
}

