import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../models/farmer_milk_purchase_models.dart';

abstract class FarmerMilkPurchaseRemoteDataSource {
  Future<FarmerMilkPurchaseResponse> getRegister({
    required String mpCode,
    required String fromDate,
    required String toDate,
  });
}

class FarmerMilkPurchaseRemoteDataSourceImpl
    implements FarmerMilkPurchaseRemoteDataSource {
  FarmerMilkPurchaseRemoteDataSourceImpl({required DioClient client})
    : _client = client;

  final DioClient _client;

  @override
  Future<FarmerMilkPurchaseResponse> getRegister({
    required String mpCode,
    required String fromDate,
    required String toDate,
  }) async {
    // Native ApiInterface.getFarmerMilkPurchaseRegister: Key, MPCode, dates only.
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.farmerMilkPurchaseRegister,
      fields: {
        'Key': EnvConfig.appKey,
        'MPCode': mpCode,
        'FromDate': fromDate,
        'ToDate': toDate,
      },
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty FarmerMilkPurchaseRegister response');
    }
    return FarmerMilkPurchaseResponse.fromJson(data);
  }
}
