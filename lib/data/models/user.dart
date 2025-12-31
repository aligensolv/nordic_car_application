enum UserRole{
  user,
  technician,
  unknown
}

class User{
  final String id;
  final String pnid;
  final String name;
  final UserRole role;

  User({required this.pnid, required this.name, required this.role, required this.id});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
        pnid: json['pnid'],
        name: json['name'],
        id: json['_id'],
        role: json['role'] == 'user' ? UserRole.user : UserRole.technician,
    );
  }

  Map<String, dynamic> toJson() => {
    'pnid': pnid,
    'name': name,
    'role': role.name,
    '_id': id
  };
}