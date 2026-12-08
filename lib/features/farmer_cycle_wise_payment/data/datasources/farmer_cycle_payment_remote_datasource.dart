import '../../../../core/config/env_config.dart';
import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../models/farmer_cycle_payment_models.dart';

abstract class FarmerCyclePaymentRemoteDataSource {
  Future<FarmerCyclePaymentResponse> getRegister({
    required String mpCode,
    required String fromDate,
    required String toDate,
  });
}

class FarmerCyclePaymentRemoteDataSourceImpl
    implements FarmerCyclePaymentRemoteDataSource {
  FarmerCyclePaymentRemoteDataSourceImpl({required DioClient client})
    : _client = client;

  final DioClient _client;

  @override
  Future<FarmerCyclePaymentResponse> getRegister({
    required String mpCode,
    required String fromDate,
    required String toDate,
  }) async {
    final response = await _client.postFormSession<Map<String, dynamic>>(
      ApiEndpoints.cyclewiseFarmerMilkPurchaseRegister,
      fields: {
        'Key': EnvConfig.appKey,
        'MPCode': mpCode,
        'FromDate': fromDate,
        'ToDate': toDate,
      },
    );
    final data = response.data;
    if (data == null) {
      throw Exception('Empty CyclewiseFarmerMilkPurchaseRegister response');
    }
    return FarmerCyclePaymentResponse.fromJson(data);
  }
}
