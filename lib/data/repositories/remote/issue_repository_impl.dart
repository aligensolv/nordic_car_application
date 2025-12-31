import 'dart:convert';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/endpoints.dart';
import '../../../core/helpers/api_helper.dart';
import '../../../domain/repositories/remote/issue_repository.dart';

import 'package:http/http.dart' as http;

class IssueRepositoryImpl implements IssueRepository {
  @override
  Future<List> getAllVerifiedIssues() async{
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
  
  @override
  Future<List> getAllCompletedIssues() async{
    List data = await ApiHelper.getData(COMPLETED_ISSUES_ENDPOINT);
    return data;
  }
  
  @override
  Future<List> getAllCurrentIssues() async{
    List data = await ApiHelper.getData(CURRENT_ISSUES_ENDPOINT);
    return data;
  }
  
  @override
  Future<List> getAllWaitingIssues() async{
    List data = await ApiHelper.getData(WAITING_ISSUES_ENDPOINT);

    return data;
  }
}