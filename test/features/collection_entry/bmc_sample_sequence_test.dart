import 'package:flutter_test/flutter_test.dart';

bool isSampleSequenceValid(List<String> sampleNos) {
  final nums = sampleNos
      .map((s) => int.tryParse(s.trim()))
      .whereType<int>()
      .toList()
    ..sort();
  if (nums.isEmpty) return true;
  if (nums.first != 1) return false;
  for (var i = 0; i < nums.length - 1; i++) {
    if (nums[i] + 1 != nums[i + 1]) return false;
  }
  return true;
}

void main() {
  group('BMC sample sequence', () {
    test('empty samples ok', () {
      expect(isSampleSequenceValid(['', '']), isTrue);
    });

    test('1,2,3 ok', () {
      expect(isSampleSequenceValid(['1', '3', '2']), isTrue);
    });

    test('must start at 1', () {
      expect(isSampleSequenceValid(['2', '3']), isFalse);
    });

    test('gap invalid', () {
      expect(isSampleSequenceValid(['1', '3']), isFalse);
    });
  });
}
