import 'package:flutter_test/flutter_test.dart';
import 'package:saras_pro/features/track_tanker/data/models/track_tanker_models.dart';
import 'package:saras_pro/features/track_tanker/domain/track_tanker_route.dart';

void main() {
  group('buildRouteFromHistory', () {
    test('uses points after last ignition OFF (API latest→oldest)', () {
      // API order: latest first
      final points = [
        const TrackTankerLocationItem(
          latitude: 26.9,
          longitude: 75.8,
          ignition: true,
          result: 'true',
        ),
        const TrackTankerLocationItem(
          latitude: 26.8,
          longitude: 75.7,
          ignition: true,
          result: 'true',
        ),
        const TrackTankerLocationItem(
          latitude: 26.7,
          longitude: 75.6,
          ignition: false,
          result: 'true',
        ),
        const TrackTankerLocationItem(
          latitude: 26.6,
          longitude: 75.5,
          ignition: true,
          result: 'true',
        ),
      ];

      final route = buildRouteFromHistory(points);
      expect(route.length, 2);
      expect(route.first.latitude, 26.8);
      expect(route.last.latitude, 26.9);
    });

    test('googleMapsSearchUrl embeds lat/lng', () {
      final url = googleMapsSearchUrl(26.9124, 75.7873);
      expect(url, contains('26.9124'));
      expect(url, contains('75.7873'));
      expect(url, startsWith('https://www.google.com/maps/search/'));
    });
  });
}
