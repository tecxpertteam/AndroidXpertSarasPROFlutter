import '../../data/models/cattle_models.dart';

abstract class CattleRepository {
  Future<List<CattleListItem>> getCattleList({required String mpCode});

  Future<String?> saveCattleData({
    required String milchAnimalCount,
    required List<Map<String, dynamic>> rows,
  });
}
