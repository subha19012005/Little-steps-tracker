import '../services/storage_service.dart';

List<Map<String, dynamic>> growthList = [];

Future<void> loadGrowth() async {
  growthList =
      await StorageService.loadList(
    "growth",
  );
}

Future<void> saveGrowth() async {
  await StorageService.saveList(
    "growth",
    growthList,
  );
}