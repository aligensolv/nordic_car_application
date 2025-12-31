import 'dart:convert';

import 'package:car_app/core/constants/app_constants.dart';
import 'package:car_app/domain/entities/issue_data.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/models/issue.dart';


class IssueService {

  static Future getAllNotifications() async {
    try {
      final Uri uri =
          Uri.parse('$baseUrl/notifications/issues');
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw "Invalid Status Code";
      }
    } catch (error) {
      throw error.toString();
    }
  }

  static Future<List> getAllCurrentIssues() async {
    try {
      final Uri uri = Uri.parse('$baseUrl/issues?status=incomplete');
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        List issues = jsonDecode(response.body);
        print(issues);
        return issues;
      } else {
        throw response.body;
      }
    } catch (error) {
      throw error.toString();
    }
  }

  static Future<List> getAllCurrentWaitingIssues() async {
    try {
      final Uri uri = Uri.parse('$baseUrl/issues/waiting');
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        List issues = jsonDecode(response.body);
        print(issues);
        return issues;
      } else {
        throw response.body;
      }
    } catch (error) {
      throw error.toString();
    }
  }


  static Future<List> getAllCurrentVerifiedIssues() async {
    try {
      final Uri uri = Uri.parse('$baseUrl/issues/verified');
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        List issues = jsonDecode(response.body);
        print(issues);
        return issues;
      } else {
        throw response.body;
      }
    } catch (error) {
      throw error.toString();
    }
  }

  static Future<List> getAllCompletedIssues() async {
    try {
      final Uri uri = Uri.parse('$baseUrl/issues/complete');
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw response.body;
      }
    } catch (error) {
      throw error.toString();
    }
  }

  static Future uploadMachineIssueFixReport(
      IssueData issueData, String imagePath, Map<String, String> data) async {
    try {
      final Uri uri = Uri.parse("$baseUrl/issues/${issueData.id}/report");
      var request = http.MultipartRequest('POST', uri);

      request.files.add(await http.MultipartFile.fromPath('report', imagePath));

      request.fields.addAll(data);

      print(issueData.serial);
      print(issueData.zone);
      print(issueData.zoneLocation);

      request.fields.addAll({
        'zone': issueData.zone,
        'zoneLocation': issueData.zoneLocation,
        'serial': issueData.serial
      });

      final SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      final String? token = sharedPreferences.getString('token');
      request.headers['token'] = token ?? '';

      var response = await request.send();
      print(response.statusCode);
      if (response.statusCode == 200) {
        // Handle success response if needed
        print('Data and files/images uploaded successfully');
      } else {
        throw await response.stream.bytesToString();
      }
    } catch (error) {
      print(error.toString());
      throw error.toString();
    }
  }


  static Future uploadMachineIssueFixReportByTechnician(
      IssueData issueData) async {
    try {
      final Uri uri = Uri.parse("$baseUrl/issues/${issueData.id}/technician/reports");

      final SharedPreferences sharedPreferences =
      await SharedPreferences.getInstance();
      final String? token = sharedPreferences.getString('token');

      final response = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json; utf-8',
          'token': token ?? ''
        },
      );


      print(response.statusCode);
      if (response.statusCode == 200) {
        print('Data and files/images uploaded successfully');
      } else {
        throw await response.body;
      }
    } catch (error) {
      throw error.toString();
    }
  }


  static Future notifyExternalSource(String reason, String id) async {
    try {
      final Uri uri = Uri.parse('$baseUrl/issues/$id/external/notify');
      final response = await http.post(uri,
          headers: {'Content-Type': 'application/json; charset=utf-8'},
          body: jsonEncode({'reason': reason}));

      if (response.statusCode == 200) {
        return;
      } else {
        throw response.body;
      }
    } catch (error) {
      throw error.toString();
    }
  }

  static Future uploadIssue(Issue issue, String pnid) async {
    try {
      final Uri uri = Uri.parse('$baseUrl/issues');

      Map data = issue.toJson();
      data.addAll({
        'pnid': pnid
      });


      final response = await http.post(uri,
          headers: {'Content-Type': 'application/json; charset=utf-8'},
          body: jsonEncode(
            data
          ));

      if (response.statusCode == 200) {
        return;
      } else {
        throw response.body;
      }
    } catch (error) {
      throw error.toString();
    }
  }

  static Future makeIssueWaitingState(String id, String reason) async {
    try {
      final Uri uri = Uri.parse('$baseUrl/issues/$id/waiting');
      final response = await http.put(uri,
          headers: {'Content-Type': 'application/json; charset=utf-8'},
          body: jsonEncode({
            'reason': reason
          }));

      if (response.statusCode == 200) {
        return;
      } else {
        throw response.body;
      }
    } catch (error) {
      throw error.toString();
    }
  }

  static Future removeIssue(String id) async {
    try {
      final Uri uri = Uri.parse('$baseUrl/issues/$id');
      final response = await http.delete(uri);

      if (response.statusCode == 200) {
        return;
      } else {
        throw response.body;
      }
    } catch (error) {
      throw error.toString();
    }
  }
}
