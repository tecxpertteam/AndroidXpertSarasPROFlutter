import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../data/datasources/track_tanker_remote_datasource.dart';
import '../../data/models/track_tanker_models.dart';
import '../../domain/track_tanker_route.dart';
import '../providers/track_tanker_providers.dart';

/// Native `TankerTrackingActivity` — embedded Google Map + live overlay.
class TrackTankerScreen extends ConsumerStatefulWidget {
  const TrackTankerScreen({super.key});

  @override
  ConsumerState<TrackTankerScreen> createState() => _TrackTankerScreenState();
}

class _TrackTankerScreenState extends ConsumerState<TrackTankerScreen> {
  GoogleMapController? _mapController;
  bool _infoVisible = true;
  bool _didInitialCamera = false;
  String? _lastMarkerKey;

  Future<void> _openExternalMaps(
    BuildContext context,
    TrackTankerState state, {
    TrackTankerLocationItem? point,
  }) async {
    final l10n = AppLocalizations.of(context);
    if (point != null) {
      if (point.latitude == null || point.longitude == null) {
        context.showSnackBar(l10n.locationNotAvailable, isError: true);
        return;
      }
      final ok = await launchUrl(
        Uri.parse(googleMapsSearchUrl(point.latitude!, point.longitude!)),
        mode: LaunchMode.externalApplication,
      );
      if (!ok && context.mounted) {
        context.showSnackBar(l10n.unableToOpenMaps, isError: true);
      }
      return;
    }

    final latest = state.latest;
    if (latest?.latitude == null || latest?.longitude == null) {
      context.showSnackBar(l10n.locationNotAvailable, isError: true);
      return;
    }
    final route = state.routePoints;
    final url = route.length >= 2
        ? googleMapsDirectionsUrl(route)
        : googleMapsSearchUrl(latest!.latitude!, latest.longitude!);
    if (url.isEmpty) {
      context.showSnackBar(l10n.locationNotAvailable, isError: true);
      return;
    }
    final ok = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!ok && context.mounted) {
      context.showSnackBar(l10n.unableToOpenMaps, isError: true);
    }
  }

  Future<void> _syncCamera(TrackTankerState state) async {
    final latest = state.latest;
    final controller = _mapController;
    if (latest?.latitude == null ||
        latest?.longitude == null ||
        controller == null) {
      return;
    }
    final target = LatLng(latest!.latitude!, latest.longitude!);
    if (!_didInitialCamera) {
      _didInitialCamera = true;
      await controller.animateCamera(CameraUpdate.newLatLngZoom(target, 16));
      return;
    }
    final key =
        '${latest.latitude!.toStringAsFixed(5)},${latest.longitude!.toStringAsFixed(5)}';
    if (key != _lastMarkerKey) {
      await controller.animateCamera(CameraUpdate.newLatLng(target));
    }
    _lastMarkerKey = key;
  }

  Set<Marker> _markers(TrackTankerState state, AppLocalizations l10n) {
    final latest = state.latest;
    if (latest?.latitude == null || latest?.longitude == null) {
      return const {};
    }
    final rotation = (latest!.direction ?? 0).toDouble();
    return {
      Marker(
        markerId: const MarkerId('tanker'),
        position: LatLng(latest.latitude!, latest.longitude!),
        rotation: rotation,
        flat: true,
        anchor: const Offset(0.5, 0.5),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
        infoWindow: InfoWindow(
          title: kTrackTankerVehicleNo,
          snippet: latest.ignition == true ? l10n.ignitionOn : l10n.ignitionOff,
        ),
      ),
    };
  }

  Set<Polyline> _polylines(TrackTankerState state) {
    if (!state.ignitionOn) return const {};
    final route = state.routePoints;
    if (route.length < 2) return const {};
    return {
      Polyline(
        polylineId: const PolylineId('route'),
        points: route
            .map((e) => LatLng(e.latitude!, e.longitude!))
            .toList(growable: false),
        width: 8,
        color: AppColors.primary,
        geodesic: true,
      ),
    };
  }

  CameraPosition _initialCamera(TrackTankerState state) {
    final latest = state.latest;
    if (latest?.latitude != null && latest?.longitude != null) {
      return CameraPosition(
        target: LatLng(latest!.latitude!, latest.longitude!),
        zoom: 16,
      );
    }
    // Rajasthan fallback until first fix
    return const CameraPosition(target: LatLng(26.9124, 75.7873), zoom: 10);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(trackTankerControllerProvider);
    final controller = ref.read(trackTankerControllerProvider.notifier);

    ref.listen<TrackTankerState>(trackTankerControllerProvider, (prev, next) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
      if (next.latest != null &&
          (prev?.latest?.latitude != next.latest?.latitude ||
              prev?.latest?.longitude != next.latest?.longitude)) {
        _syncCamera(next);
      }
    });

    final latest = state.latest;
    final hasPoints = state.points.isNotEmpty;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: Column(
          children: [
            DbtScreenHeader(
              title: l10n.menuLiveTracking,
              subtitle: '${l10n.vehicleNo}: $kTrackTankerVehicleNo',
              actions: [
                DbtHeaderAction(
                  icon: Icons.open_in_new,
                  tooltip: l10n.viewOnMap,
                  onPressed: !hasPoints
                      ? null
                      : () => _openExternalMaps(context, state),
                ),
                DbtHeaderAction(
                  icon: Icons.refresh,
                  tooltip: l10n.refresh,
                  onPressed: state.isLoading
                      ? null
                      : () => controller.refresh(),
                ),
              ],
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isLoading && !hasPoints,
                  child: !hasPoints && !state.isLoading
                      ? Stack(
                          children: [
                            const Positioned(
                              top: 0,
                              left: 0,
                              right: 0,
                              child: DbtHeaderWave(),
                            ),
                            Positioned.fill(
                              child: DbtEmptyState(message: l10n.noDataFound),
                            ),
                          ],
                        )
                      : Stack(
                          children: [
                            GoogleMap(
                              initialCameraPosition: _initialCamera(state),
                              myLocationButtonEnabled: false,
                              zoomControlsEnabled: false,
                              mapToolbarEnabled: false,
                              markers: _markers(state, l10n),
                              polylines: _polylines(state),
                              onMapCreated: (c) {
                                _mapController = c;
                                _syncCamera(state);
                              },
                            ),
                            if (_infoVisible && latest != null)
                              Positioned(
                                left: 12,
                                right: 12,
                                top: 12,
                                child: _LiveInfoCard(
                                  latest: latest,
                                  isPolling: state.isPolling,
                                  onClose: () =>
                                      setState(() => _infoVisible = false),
                                  onOpenExternal: () =>
                                      _openExternalMaps(context, state),
                                ),
                              ),
                            if (!_infoVisible)
                              Positioned(
                                right: 16,
                                bottom: 16 + bottomInset,
                                child: FloatingActionButton(
                                  heroTag: 'track_tanker_info',
                                  tooltip: l10n.details,
                                  onPressed: () =>
                                      setState(() => _infoVisible = true),
                                  child: const Icon(Icons.info_outline),
                                ),
                              ),
                            if (state.points.length > 1)
                              Positioned(
                                left: 16,
                                bottom: 16 + bottomInset,
                                child: FloatingActionButton.extended(
                                  heroTag: 'track_tanker_history',
                                  onPressed: () => _showHistory(context, state),
                                  icon: const Icon(Icons.history),
                                  label: Text(l10n.locationHistory),
                                ),
                              ),
                          ],
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showHistory(BuildContext context, TrackTankerState state) {
    final l10n = AppLocalizations.of(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.55,
          minChildSize: 0.3,
          maxChildSize: 0.9,
          builder: (_, scrollController) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: DbtSectionTitle(
                          title: l10n.locationHistory,
                          count: '${state.points.length}',
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(ctx),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    controller: scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    itemCount: state.points.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (_, index) {
                      final p = state.points[index];
                      final canOpen = p.latitude != null && p.longitude != null;
                      return _HistoryCard(
                        index: index,
                        point: p,
                        l10n: l10n,
                        onFocus: canOpen
                            ? () async {
                                Navigator.pop(ctx);
                                await _mapController?.animateCamera(
                                  CameraUpdate.newLatLngZoom(
                                    LatLng(p.latitude!, p.longitude!),
                                    16,
                                  ),
                                );
                              }
                            : null,
                        onOpenExternal: canOpen
                            ? () {
                                Navigator.pop(ctx);
                                _openExternalMaps(context, state, point: p);
                              }
                            : null,
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({
    required this.index,
    required this.point,
    required this.l10n,
    required this.onFocus,
    required this.onOpenExternal,
  });

  final int index;
  final TrackTankerLocationItem point;
  final AppLocalizations l10n;
  final VoidCallback? onFocus;
  final VoidCallback? onOpenExternal;

  @override
  Widget build(BuildContext context) {
    final ignitionOn = point.ignition == true;
    final scheme = Theme.of(context).colorScheme;
    final status = point.vehicleStatus ?? '';
    return DbtRecordCard(
      icon: Icons.place_outlined,
      color: const Color(0xFF1E88E5),
      onTap: onFocus,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(
            '${index + 1} · '
            '${point.latitude?.toStringAsFixed(5)}, '
            '${point.longitude?.toStringAsFixed(5)}',
          ),
          const SizedBox(height: 4),
          Text(
            '${l10n.ignition}: '
            '${ignitionOn ? l10n.ignitionOn : l10n.ignitionOff}'
            '${status.isNotEmpty ? ' · $status' : ''}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: ignitionOn ? scheme.primary : scheme.error,
              fontWeight: FontWeight.w600,
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: onOpenExternal,
              icon: const Icon(Icons.open_in_new, size: 18),
              label: Text(l10n.viewOnMap),
            ),
          ),
        ],
      ),
    );
  }
}

class _LiveInfoCard extends StatelessWidget {
  const _LiveInfoCard({
    required this.latest,
    required this.isPolling,
    required this.onClose,
    required this.onOpenExternal,
  });

  final TrackTankerLocationItem latest;
  final bool isPolling;
  final VoidCallback onClose;
  final VoidCallback onOpenExternal;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final ignitionOn = latest.ignition == true;
    final status = latest.vehicleStatus ?? '';

    return DbtCard(
      padding: const EdgeInsets.fromLTRB(12, 8, 4, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const DbtIconTile(
                icon: Icons.local_shipping_outlined,
                color: Color(0xFF1E88E5),
                size: 32,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '${l10n.vehicleNo}: $kTrackTankerVehicleNo',
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: onClose,
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${l10n.ignition}: '
            '${ignitionOn ? l10n.ignitionOn : l10n.ignitionOff}',
            style: TextStyle(
              color: ignitionOn ? scheme.primary : scheme.error,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DbtValuePill(
                label: l10n.latitude,
                value: latest.latitude?.toStringAsFixed(5) ?? l10n.na,
              ),
              DbtValuePill(
                label: l10n.longitude,
                value: latest.longitude?.toStringAsFixed(5) ?? l10n.na,
              ),
              if (status.isNotEmpty)
                DbtValuePill(label: l10n.status, value: status),
              if (latest.direction != null)
                DbtValuePill(
                  label: l10n.direction,
                  value: '${latest.direction}',
                ),
            ],
          ),
          if (isPolling) ...[
            const SizedBox(height: 8),
            Text(
              l10n.liveUpdating,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: scheme.primary),
            ),
          ],
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: onOpenExternal,
              icon: const Icon(Icons.open_in_new, size: 18),
              label: Text(l10n.viewOnMap),
            ),
          ),
        ],
      ),
    );
  }
}
