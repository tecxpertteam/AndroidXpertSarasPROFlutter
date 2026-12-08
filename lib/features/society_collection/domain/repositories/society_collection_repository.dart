import '../../data/models/society_collection_models.dart';

abstract class SocietyCollectionRepository {
  Future<List<SocietyCollectionRow>> getLedger({
    required String fromDate,
    required String toDate,
    required String vlcUploaderCode,
  });
}
