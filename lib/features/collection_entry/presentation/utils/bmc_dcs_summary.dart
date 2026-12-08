import '../../data/models/collection_entry_models.dart';

/// Native milk litre → kg factor used across BMC Collection Entry.
const double kBmcMilkDensity = 1.028;

/// Live summary table values (native `setTripSummaryData` / `setDcsSummaryData`).
class BmcDcsSummaryTotals {
  const BmcDcsSummaryTotals({
    required this.dispatchQty,
    required this.dispatchFat,
    required this.dispatchSnf,
    required this.dcsQty,
    required this.dcsFat,
    required this.dcsSnf,
    required this.ownQty,
    required this.balanceQty,
    required this.balanceFat,
    required this.balanceSnf,
  });

  final double dispatchQty;
  final double dispatchFat;
  final double dispatchSnf;
  final double dcsQty;
  final double dcsFat;
  final double dcsSnf;
  final double ownQty;
  final double balanceQty;
  final double balanceFat;
  final double balanceSnf;

  static double parseNum(Object? raw) => double.tryParse('$raw'.trim()) ?? 0;

  static double fatKgOf({required Object? qty, required Object? fatPct}) =>
      parseNum(qty) * (parseNum(fatPct) / 100.0);

  static double snfKgOf({required Object? qty, required Object? snfPct}) =>
      parseNum(qty) * (parseNum(snfPct) / 100.0);

  /// Mirrors native CollectionEntryActivity summary maths.
  factory BmcDcsSummaryTotals.compute({
    required Iterable<({String qty, double fatKg, double snfKg})> trips,
    required bool gaugeMode,
    required bool includeClusterDcs,
    required Iterable<DcsMobileRow> clusterDcs,
    required String ownBmcQty,
    required String ownBmcQtyE,
    required String looseQty,
    required String looseQtyE,
  }) {
    var dispatchQty = trips.fold<double>(0, (s, t) => s + parseNum(t.qty));
    if (gaugeMode) dispatchQty *= kBmcMilkDensity;

    final dispatchFat = trips.fold<double>(0, (s, t) => s + t.fatKg);
    final dispatchSnf = trips.fold<double>(0, (s, t) => s + t.snfKg);

    final dcsRows = includeClusterDcs ? clusterDcs : const <DcsMobileRow>[];
    final dcsQty = dcsRows.fold<double>(0, (s, d) => s + parseNum(d.qty));
    final dcsFat = dcsRows.fold<double>(
      0,
      (s, d) => s + fatKgOf(qty: d.qty, fatPct: d.fat),
    );
    final dcsSnf = dcsRows.fold<double>(
      0,
      (s, d) => s + snfKgOf(qty: d.qty, snfPct: d.snf),
    );

    final ownKg =
        (parseNum(ownBmcQty) + parseNum(ownBmcQtyE)) * kBmcMilkDensity;
    final looseKg =
        (parseNum(looseQty) + parseNum(looseQtyE)) * kBmcMilkDensity;
    final ownQty = ownKg - looseKg;

    return BmcDcsSummaryTotals(
      dispatchQty: dispatchQty,
      dispatchFat: dispatchFat,
      dispatchSnf: dispatchSnf,
      dcsQty: dcsQty,
      dcsFat: dcsFat,
      dcsSnf: dcsSnf,
      ownQty: ownQty,
      balanceQty: (dcsQty + ownQty) - dispatchQty,
      balanceFat: dcsFat - dispatchFat,
      balanceSnf: dcsSnf - dispatchSnf,
    );
  }

  static String qtyLabel(double v) => v.round().toString();

  static String kgLabel(double v) => v.toStringAsFixed(2);
}

String bmcRouteLabel(BmcRouteItem? route, {String fallback = ''}) {
  if (route == null) return fallback;
  final code = (route.code ?? '').trim();
  final name = (route.name ?? '').trim();
  if (code.isEmpty) return fallback;
  return name.isEmpty ? code : '$code  [$name]';
}

BmcRouteItem? findBmcRoute(List<BmcRouteItem> routes, String code) {
  final key = code.trim();
  if (key.isEmpty) return null;
  for (final r in routes) {
    if ((r.code ?? '').trim() == key) return r;
  }
  return null;
}

int nextAvailableSampleNo(Iterable<int> used) {
  final set = used.toSet();
  var n = 1;
  while (set.contains(n)) {
    n++;
  }
  return n;
}

List<BmcRouteItem> usableBmcRoutes(List<BmcRouteItem> routes) => routes
    .where((r) => (r.code ?? '').trim().isNotEmpty)
    .toList(growable: false);
