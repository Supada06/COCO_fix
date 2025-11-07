class ActivityLogModel {
  late DateTime Activity_Timestamp;
  late String Activity_Type;
  late int Employee_ID;

  ActivityLogModel({
    required this.Activity_Timestamp,
    required this.Activity_Type,
    required this.Employee_ID,
  });

  Map<String, dynamic> toJson() {
    return {
      'Activity_Timestamp': Activity_Timestamp,
      'Activity_Type': Activity_Type,
      'Employee_ID': Employee_ID
    };
  }
}
