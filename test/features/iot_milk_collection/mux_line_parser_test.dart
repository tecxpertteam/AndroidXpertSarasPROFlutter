import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/iot_milk_collection/services/mux_line_parser.dart';

void main() {
  group('MuxLineParser', () {
    test('parses U1 weight frame into decimal kg', () {
      final parser = MuxLineParser();
      final r = parser.ingestChunk('[U1]01250[U3]');
      expect(r?.weight, '12.50');
      expect(r?.weightNegative, isFalse);
    });

    test('parses Lactoscan analyzer payload after A:#', () {
      final parser = MuxLineParser();
      // Message needs trailing [U to delimit; second chunk completes.
      parser.ingestChunk('[U3]');
      final r = parser.routeIncomingLine('A:# 4.50 8.20 0.1');
      expect(r?.fat, '4.50');
      expect(r?.snf, '8.20');
    });

    test('caps weight above 500', () {
      final parser = MuxLineParser();
      final r = parser.routeIncomingLine('W:99999');
      expect(r, isNull);
    });

    test('eko milk packs fat/snf from 8 digits', () {
      final parser = MuxLineParser(analyzerBrand: 'EKO-Milk');
      final r = parser.routeIncomingLine('A:05450756');
      expect(r?.fat, '5.45');
      expect(r?.snf, '7.56');
    });

    test('classic SPP line uses same weight routing', () {
      final parser = MuxLineParser();
      final r = parser.ingestClassicLine('W:02500');
      expect(r?.weight, '25.00');
    });

    test('REIL analyzer parses hash payload', () {
      final parser = MuxLineParser(analyzerBrand: 'REIL');
      final r = parser.routeIncomingLine('A:# 3.20 8.10 0');
      expect(r?.fat, '3.20');
      expect(r?.snf, '8.10');
    });

    test('Fatscan digit-packed analyzer', () {
      final parser = MuxLineParser(analyzerBrand: 'EVEREST FATSCAN');
      final r = parser.routeIncomingLine('A:05450756');
      expect(r?.fat, '5.45');
      expect(r?.snf, '7.56');
    });
  });
}
