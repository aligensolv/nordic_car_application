
class IssueData {
  final String title;
  final String notes;
  final String description;
  final String createdAt;
  final String zone;
  final String zoneLocation;
  final String serial;
  final String status;
  final String id;
  final String category;
  final String problem;
  final int importanceLevel;
  final String publisher;
  final String statusText;

  IssueData({
    required this.title,
    required this.notes,
    required this.createdAt,
    required this.description,
    required this.status,
    required this.zone,
    required this.zoneLocation,
    required this.serial,
    required this.id,
    required this.category,
    required this.importanceLevel,
    required this.problem,
    required this.publisher,
    required this.statusText
  });

  factory IssueData.fromJson(Map<String, dynamic> json) {
    return IssueData(
        title: json['title'],
        notes: json['notes'],
        description: json['description'],
        createdAt: json['created_at'],
        zone: json['zone'],
        zoneLocation: json['zoneLocation'],
        serial: json['serial'],
        status: json['status'],
        id: json['_id'],
        category: json['category'],
        importanceLevel: json['importanceLevel'],
        problem: json['problem'],
        publisher: json['publisher'],
        statusText: json['statusText']
    );
  }

  Map<String, dynamic> toJson() => {
    'title': title,
    'notes': notes,
    'description': description,
    'created_at': createdAt,
    'zone': zone,
    'zoneLocation': zoneLocation,
    'serial': serial,
    'status': status,
    '_id': id,
    'category': category,
    'importanceLevel': importanceLevel,
    'problem': problem,
    'publisher': publisher,
    'statusText': statusText
  };
}