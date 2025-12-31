import 'dart:convert';

import 'package:car_app/core/helpers/api_helper.dart';
import 'package:car_app/core/utils/logger.dart';
import 'package:car_app/data/models/Complaint.dart';
import 'package:car_app/domain/entities/upload_image.dart';

import '../../../core/constants/endpoints.dart';
import '../../../domain/repositories/remote/complaints_repository.dart';

class ComplaintsRepositoryImpl implements ComplaintsRepository {
  @override
  Future<List<Complaint>> getCurrentComplaints() async {
    List complaints = await ApiHelper.getData(CURRENT_COMPLAINTS_ENDPOINT);
    perror(complaints); 
    List<Complaint> currentComplaints = complaints.map((e){
      return Complaint.fromJson(e);
    }).toList();

    pinfo(currentComplaints);

    return currentComplaints;
  }
  
  @override
  Future<void> acceptComplaint({required String complaintId, required String userId}) async{
    await ApiHelper.postData('complaints/$complaintId/accept', {
      'user_id': userId
    });

    return;
  }
  
  
  @override
  Future<void> completeComplaint({
    required String complaintId, required String userId,bool wasSolved = false, 
    bool wasViolated = false, String? violationImage = null, String? not_violated_reason = null,
  }) async{
    try{
      Map<String, String> data = {
        'user_id': userId,
        'was_solved': jsonEncode(wasSolved),
        'was_violated': jsonEncode(wasViolated),
        'not_violated_reason': jsonEncode(not_violated_reason),
      };

      List<UploadFile> files = [];

      perror(data);

      if(violationImage != null){
        files.add(
          UploadFile(
            name: 'violation',
            path: violationImage
          )
        );  
      }
      
            perror(files);

      ApiHelper.postMultipartData('complaints/$complaintId/complete', data, files);
    }catch(error){

    }
  }
  
  @override
  Future<List<Complaint>> getMyAcceptedComplaints({required String userId}) async{
    List complaints = await ApiHelper.getData('/complaints/users/$userId/accepted');
    List<Complaint> currentComplaints = complaints.map((e){
      return Complaint.fromJson(e);
    }).toList();

    return currentComplaints;
  }
  
  @override
  Future<List<Complaint>> getMyCompletedComplaints({required String userId}) async{
    List complaints = await ApiHelper.getData('/complaints/users/$userId/completed');
    List<Complaint> currentComplaints = complaints.map((e){
      return Complaint.fromJson(e);
    }).toList();

    return currentComplaints;
  }
}