class UserModel {
  int id;
  String name;
  String email;
  String role;
  int clinicId;
  String clinicName;
  String clinicCode;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.clinicId,
    required this.clinicName,
    required this.clinicCode
  });

  factory UserModel.fromJson(Map<String, dynamic> json){
    return UserModel(id: json['id'],
        name: json['name'],
        email: json['email'],
        role: json['role'],
        clinicId: json['clinicId'],
        clinicName: json['clinicName'],
        clinicCode: json['clinicCode']);
  }


}