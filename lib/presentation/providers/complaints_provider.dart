import 'package:car_app/data/models/Complaint.dart';
import 'package:car_app/data/repositories/remote/complaints_repository_impl.dart';
import 'package:flutter/material.dart';

class ComplaintsProvider extends ChangeNotifier {
  List<Complaint> complaints = [];
  List<Complaint> acceptedComplaints = [];
  List<Complaint> completedComplaints = [];
  bool loading = false;
  String? error;

  ComplaintsRepositoryImpl _complaintsRepositoryImpl = new ComplaintsRepositoryImpl();


  Future<void> getCurrentComplaints() async {
    try{
      loading = true;
      error = null;
      notifyListeners();
      
      complaints = await _complaintsRepositoryImpl.getCurrentComplaints(); 
    }catch(e){
      error = e.toString();
    }finally{
      loading = false;
      notifyListeners();
    }
  }

  Future<void> acceptComplaint({required String complaintId, required String userId}) async {
    try{
      loading = true;
      error = null;
      notifyListeners();

      await _complaintsRepositoryImpl.acceptComplaint(complaintId: complaintId, userId: userId);
    }catch(e){
      error = e.toString();
      notifyListeners();
    }
  }

  Future<void> getMyAcceptedComplaints({required String userId}) async {
    try{
      loading = true;
      error = null;
      notifyListeners();

      acceptedComplaints = await _complaintsRepositoryImpl.getMyAcceptedComplaints(userId: userId);

    }catch(e){
      error = e.toString();
    }finally{
      loading = false;
      notifyListeners();
    }
  }

  Future<void> getMyCompletedComplaints({required String userId}) async {
    try{
      loading = true;
      error = null;
      notifyListeners();

      completedComplaints = await _complaintsRepositoryImpl.getMyCompletedComplaints(userId: userId);

    }catch(e){
      error = e.toString();
    }finally{
      loading = false;
      notifyListeners();
    }
  }

  Future<void> completeComplaint({
    required String complaintId, required String userId,bool wasSolved = false, 
    bool wasViolated = false, String? violationImage = null, String? not_violated_reason = null,
  }) async{
    try{
      loading = true;
      error = null;
      notifyListeners();
      
      await _complaintsRepositoryImpl.completeComplaint(
        complaintId: complaintId, 
        userId: userId, 
        wasSolved: wasSolved, 
        wasViolated: wasViolated, 
        violationImage: violationImage, 
        not_violated_reason: not_violated_reason
      );
      
    }catch(e){
      error = e.toString();
    }finally{
      loading = false;
      notifyListeners();
    }
  }


  @override
  void dispose() {
    loading = false;
    error = null;
    super.dispose();
  }
}