import '../services/storage_service.dart';

List<Map<String, dynamic>> attendanceList = [];

Future<void> loadAttendance() async {
  attendanceList =
      await StorageService.loadList(
    "attendance",
  );
}

Future<void> saveAttendance() async {
  await StorageService.saveList(
    "attendance",
    attendanceList,
  );
}