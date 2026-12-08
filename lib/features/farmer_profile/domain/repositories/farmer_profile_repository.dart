import '../../data/models/farmer_profile_models.dart';

abstract class FarmerProfileRepository {
  Future<FarmerProfileItem> getProfile({required String mpCode});
}
