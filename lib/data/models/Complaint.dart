
enum ComplaintStatus {
  pending,
  completed,
  accepted,
  rejected,
  unknown
}

class ComplaintCoords {
  final double lat;
  final double lng;

  ComplaintCoords({required this.lat, required this.lng});

  factory ComplaintCoords.fromJson(Map<String, dynamic> json) {
    return ComplaintCoords(lat: json['lat'], lng: json['lng']);
  }
}

class ComplaintLocation {
  final String name;
  final String address;
  final ComplaintCoords coords;

  ComplaintLocation(
      {required this.name, required this.address, required this.coords});

  factory ComplaintLocation.fromJson(Map<String, dynamic> json) {
    return ComplaintLocation(
        name: json['name'],
        address: json['address'],
        coords: ComplaintCoords.fromJson(json['coords']));
  }
}

class ComplaintUserData{
  final String? name;
  final String? pnid;
  final String? user_id;

  ComplaintUserData({required this.name, required this.pnid, required this.user_id});

  factory ComplaintUserData.fromJson(Map<String, dynamic> json) {
    return ComplaintUserData(
        name: json['name'],
        pnid: json['pnid'],
        user_id: json['user_id']
      );
  }
}

class Complaint {
  final String id;

  final String type;
  final String? plateNumber;
  final String? phoneNumber;
  final String createdAt;
  final String? image;

  final ComplaintStatus status;
  final ComplaintLocation location;

  final String? acceptedAt;
  final ComplaintUserData? acceptedBy;
  final String? completedAt;
  final ComplaintUserData? completedBy;

  final int total_waiting_time;
  final int total_complete_time;

  final bool was_violated;
  final bool was_solved;
  final String? not_violated_reason;

  final String? violation_image;

  Complaint({
    required this.type,
    required this.plateNumber,
    required this.phoneNumber,
    required this.createdAt,
    required this.status,
    required this.location,
    required this.image,
    required this.acceptedAt,
    required this.acceptedBy,
    required this.completedAt,
    required this.completedBy,
    required this.id,
    required this.total_waiting_time,
    required this.total_complete_time,
    required this.was_violated,
    required this.was_solved,
    required this.not_violated_reason,

    required this.violation_image
  });

  factory Complaint.fromJson(Map<String, dynamic> json) {
    return Complaint(
        type: json['type'],
        plateNumber: json['plate_number'],
        phoneNumber: json['phone_number'],
        createdAt: json['created_at'],
        status: _parseStatus(json['status']),
        location: ComplaintLocation.fromJson(json['location']),
        image: json['image'],
        acceptedAt: json['accepted_at'],
        acceptedBy: ComplaintUserData.fromJson(json['accepted_by']),
        completedAt: json['completed_at'],
        completedBy: ComplaintUserData.fromJson(json['completed_by']),
        total_waiting_time: json['total_waiting_time'],
        total_complete_time: json['total_complete_time'],
        was_violated: json['was_violated'],
        was_solved: json['was_solved'],
        not_violated_reason: json['not_violated_reason'],

        violation_image: json['violation_image'],

        id: json['_id']
      );
  }

  static ComplaintStatus _parseStatus(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return ComplaintStatus.pending;
      case 'completed':
        return ComplaintStatus.completed;
      case 'accepted':
        return ComplaintStatus.accepted;
      case 'rejected':
        return ComplaintStatus.rejected;
      default:
        return ComplaintStatus.unknown;
    }
  }
}

