import 'package:car_app/data/models/Complaint.dart';

abstract class ComplaintsRepository {
  Future<List<Complaint>> getCurrentComplaints();
  Future<void> acceptComplaint({ required String complaintId, required String userId});

  Future<void> completeComplaint({
    required String complaintId, 
    required String userId,
    bool wasSolved = false,
    bool wasViolated = false,
    String? violationImage = null,
    String? not_violated_reason = null,
  });

  
  Future<List<Complaint>> getMyAcceptedComplaints({required String userId});
  Future<List<Complaint>> getMyCompletedComplaints({required String userId});
}