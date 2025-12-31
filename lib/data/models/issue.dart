
class Issue {
  String? boardNumber = '';
  String? notes = '';
  final String machineId;
  final String category;
  final String problem;
  final int importanceLevel;

  Issue({
    required this.category,
    required this.machineId,
    required this.problem,
    required this.importanceLevel,
      this.boardNumber,
    this.notes
  });


  Map toJson(){
    return {
      'boardNumber': boardNumber,
      'category': category,
      'problem': problem,
      'importanceLevel': importanceLevel,
      'machine_id': machineId,
      'notes': notes,
      'publisher': 'driver'
    };
  }
}