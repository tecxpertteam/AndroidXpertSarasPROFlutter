import 'package:equatable/equatable.dart';

class UnionLocation extends Equatable {
  const UnionLocation({required this.code, required this.name, this.result});

  final String code;
  final String name;
  final String? result;

  @override
  List<Object?> get props => [code, name, result];
}
