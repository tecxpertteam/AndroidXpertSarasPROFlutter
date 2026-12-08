import '../../data/models/tanker_testing_models.dart';

abstract class TankerTestingRepository {
  Future<List<TankerTestingRow>> getDetails({
    required String fromDate,
    required String toDate,
  });
}
