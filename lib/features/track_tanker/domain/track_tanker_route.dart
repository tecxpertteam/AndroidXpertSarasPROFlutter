import '../data/models/track_tanker_models.dart';

/// Mirrors native `buildRouteFromHistory` (latest→oldest API order).
List<TrackTankerLocationItem> buildRouteFromHistory(
  List<TrackTankerLocationItem> list,
) {
  if (list.isEmpty) return const [];
  final ordered = list.reversed.toList(); // oldest → latest
  final lastOffIndex = ordered.lastIndexWhere((e) => e.ignition != true);
  final routeSource = (lastOffIndex != -1 && lastOffIndex < ordered.length - 1)
      ? ordered.sublist(lastOffIndex + 1)
      : ordered;
  return routeSource
      .where(
        (e) =>
            e.latitude != null &&
            e.longitude != null &&
            e.latitude != 0 &&
            e.longitude != 0,
      )
      .toList(growable: false);
}

String googleMapsSearchUrl(double lat, double lng) {
  return 'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
}

String googleMapsDirectionsUrl(List<TrackTankerLocationItem> route) {
  if (route.isEmpty) return '';
  if (route.length == 1) {
    return googleMapsSearchUrl(route.first.latitude!, route.first.longitude!);
  }
  final origin = '${route.first.latitude},${route.first.longitude}';
  final dest = '${route.last.latitude},${route.last.longitude}';
  final waypoints = route.length <= 2
      ? ''
      : '&waypoints=${route.sublist(1, route.length - 1).map((e) => '${e.latitude},${e.longitude}').join('|')}';
  return 'https://www.google.com/maps/dir/?api=1&origin=$origin&destination=$dest$waypoints';
}
