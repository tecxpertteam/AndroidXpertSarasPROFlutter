import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/network/asmx_json_converters.dart';
part 'cattle_models.freezed.dart';
part 'cattle_models.g.dart';

@freezed
abstract class CattleListResponse with _$CattleListResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory CattleListResponse({
    @JsonKey(name: 'FarmerCattleGetList') List<CattleListItem>? cattleList,
    @JsonKey(name: 'Error') String? error,
  }) = _CattleListResponse;

  factory CattleListResponse.fromJson(Map<String, dynamic> json) =>
      _$CattleListResponseFromJson(json);
}

@freezed
abstract class CattleListItem with _$CattleListItem {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory CattleListItem({
    @JsonKey(name: 'Trans_Code') String? transCode,
    @JsonKey(name: 'Line_No') String? lineNo,
    @JsonKey(name: 'Type_Of_Animal') String? typeOfAnimal,
    @JsonKey(name: 'Count_Of_Animal') String? countOfAnimal,
    @JsonKey(name: 'Bread_Of_Animal') String? breedOfAnimal,
    @JsonKey(name: 'Animal_Staus') String? animalStatus,
  }) = _CattleListItem;

  factory CattleListItem.fromJson(Map<String, dynamic> json) =>
      _$CattleListItemFromJson(json);
}

@freezed
abstract class CattleSaveResponse with _$CattleSaveResponse {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory CattleSaveResponse({
    @JsonKey(name: 'Loving') List<CattleSaveLoving>? loving,
    @JsonKey(name: 'Error') String? error,
  }) = _CattleSaveResponse;

  factory CattleSaveResponse.fromJson(Map<String, dynamic> json) =>
      _$CattleSaveResponseFromJson(json);
}

@freezed
abstract class CattleSaveLoving with _$CattleSaveLoving {
  @JsonSerializable(converters: asmxJsonConverters)
  const factory CattleSaveLoving({
    @JsonKey(name: 'Result') bool? result,
    @JsonKey(name: 'Response_Code') String? responseCode,
    @JsonKey(name: 'ERROR_Code') String? errorCode,
  }) = _CattleSaveLoving;

  factory CattleSaveLoving.fromJson(Map<String, dynamic> json) =>
      _$CattleSaveLovingFromJson(json);
}
