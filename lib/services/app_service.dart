class AppService {
  static final AppService _instance = AppService._internal();
  factory AppService() => _instance;
  AppService._internal();

  List children = [
    {"id": "c1", "name": "Ravi", "isSAM": false},
    {"id": "c2", "name": "Anu", "isSAM": false},
  ];

  List growthData = [];
  List attendanceData = [];

  void markAttendance(String childId) {
    attendanceData.add({
      "childId": childId,
      "date": DateTime.now().toString(),
      "status": "present"
    });

    print("Attendance marked for $childId");
  }

  void addGrowth(String childId, double height, double weight) {
    growthData.add({
      "childId": childId,
      "height": height,
      "weight": weight,
      "date": DateTime.now().toString()
    });

    if (weight < 10) {
      markSAM(childId);
    }
  }

  void markSAM(String childId) {
    for (var child in children) {
      if (child["id"] == childId) {
        child["isSAM"] = true;
      }
    }
  }

  List getAtRiskChildren() {
    return children.where((c) => c["isSAM"] == true).toList();
  }

  List getGrowthData(String childId) {
    return growthData
        .where((g) => g["childId"] == childId)
        .toList();
  }
}