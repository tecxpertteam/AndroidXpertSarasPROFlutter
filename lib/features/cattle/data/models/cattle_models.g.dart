// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cattle_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CattleListResponse _$CattleListResponseFromJson(Map<String, dynamic> json) =>
    _CattleListResponse(
      cattleList: (json['FarmerCattleGetList'] as List<dynamic>?)
          ?.map((e) => CattleListItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      error: const AsmxStringConverter().fromJson(json['Error']),
    );

Map<String, dynamic> _$CattleListResponseToJson(_CattleListResponse instance) =>
    <String, dynamic>{
      'FarmerCattleGetList': instance.cattleList,
      'Error': const AsmxStringConverter().toJson(instance.error),
    };

_CattleListItem _$CattleListItemFromJson(
  Map<String, dynamic> json,
) => _CattleListItem(
  transCode: const AsmxStringConverter().fromJson(json['Trans_Code']),
  lineNo: const AsmxStringConverter().fromJson(json['Line_No']),
  typeOfAnimal: const AsmxStringConverter().fromJson(json['Type_Of_Animal']),
  countOfAnimal: const AsmxStringConverter().fromJson(json['Count_Of_Animal']),
  breedOfAnimal: const AsmxStringConverter().fromJson(json['Bread_Of_Animal']),
  animalStatus: const AsmxStringConverter().fromJson(json['Animal_Staus']),
);

Map<String, dynamic> _$CattleListItemToJson(
  _CattleListItem instance,
) => <String, dynamic>{
  'Trans_Code': const AsmxStringConverter().toJson(instance.transCode),
  'Line_No': const AsmxStringConverter().toJson(instance.lineNo),
  'Type_Of_Animal': const AsmxStringConverter().toJson(instance.typeOfAnimal),
  'Count_Of_Animal': const AsmxStringConverter().toJson(instance.countOfAnimal),
  'Bread_Of_Animal': const AsmxStringConverter().toJson(instance.breedOfAnimal),
  'Animal_Staus': const AsmxStringConverter().toJson(instance.animalStatus),
};

_CattleSaveResponse _$CattleSaveResponseFromJson(Map<String, dynamic> json) =>
    _CattleSaveResponse(
      loving: (json['Loving'] as List<dynamic>?)
          ?.map((e) => CattleSaveLoving.fromJson(e as Map<String, dynamic>))
          .toList(),
      error: const AsmxStringConverter().fromJson(json['Error']),
    );

Map<String, dynamic> _$CattleSaveResponseToJson(_CattleSaveResponse instance) =>
    <String, dynamic>{
      'Loving': instance.loving,
      'Error': const AsmxStringConverter().toJson(instance.error),
    };

_CattleSaveLoving _$CattleSaveLovingFromJson(Map<String, dynamic> json) =>
    _CattleSaveLoving(
      result: const AsmxBoolConverter().fromJson(json['Result']),
      responseCode: const AsmxStringConverter().fromJson(json['Response_Code']),
      errorCode: const AsmxStringConverter().fromJson(json['ERROR_Code']),
    );

Map<String, dynamic> _$CattleSaveLovingToJson(
  _CattleSaveLoving instance,
) => <String, dynamic>{
  'Result': const AsmxBoolConverter().toJson(instance.result),
  'Response_Code': const AsmxStringConverter().toJson(instance.responseCode),
  'ERROR_Code': const AsmxStringConverter().toJson(instance.errorCode),
};
