class ClinicModel {
  int id;
  String clinicName;
  String clinicCode;
  int userCount;
  int appointmentCount;
  int queueCount;

  ClinicModel({
    required this.id,
    required this.clinicName,
    required this.clinicCode,
    required this.userCount,
    required this.appointmentCount,
    required this.queueCount,
  });

  factory ClinicModel.fromJson(Map<String, dynamic> clinic) {
    return ClinicModel(
      id: clinic['id'],
      clinicName: clinic['name'],
      clinicCode: clinic['code'],
      userCount: clinic['userCount'],
      appointmentCount: clinic['appointmentCount'],
      queueCount: clinic['queueCount'],
    );
  }
}
