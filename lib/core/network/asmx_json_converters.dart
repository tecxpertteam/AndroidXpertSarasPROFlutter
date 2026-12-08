import 'package:json_annotation/json_annotation.dart';

import 'json_response.dart';

/// Matches native Gson: JSON numbers/bools are accepted on String fields,
/// and `"true"` / `"0"` are accepted on bool/num fields.
const asmxJsonConverters = <JsonConverter>[
  AsmxStringConverter(),
  AsmxBoolConverter(),
  AsmxIntConverter(),
  AsmxDoubleConverter(),
];

class AsmxStringConverter implements JsonConverter<String?, Object?> {
  const AsmxStringConverter();

  @override
  String? fromJson(Object? json) => JsonResponse.stringOrNull(json);

  @override
  Object? toJson(String? object) => object;
}

class AsmxBoolConverter implements JsonConverter<bool?, Object?> {
  const AsmxBoolConverter();

  @override
  bool? fromJson(Object? json) => JsonResponse.boolOrNull(json);

  @override
  Object? toJson(bool? object) => object;
}

class AsmxIntConverter implements JsonConverter<int?, Object?> {
  const AsmxIntConverter();

  @override
  int? fromJson(Object? json) => JsonResponse.intOrNull(json);

  @override
  Object? toJson(int? object) => object;
}

class AsmxDoubleConverter implements JsonConverter<double?, Object?> {
  const AsmxDoubleConverter();

  @override
  double? fromJson(Object? json) => JsonResponse.doubleOrNull(json);

  @override
  Object? toJson(double? object) => object;
}
