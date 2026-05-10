import '../services/storage_service.dart';

List<Map<String, dynamic>> alertList = [];

Future<void> loadAlerts() async {
  alertList =
      await StorageService.loadList(
    "alerts",
  );
}

Future<void> saveAlerts() async {
  await StorageService.saveList(
    "alerts",
    alertList,
  );
}