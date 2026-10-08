import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'theme.dart';
import 'fake_data.dart';

class DistrictPolygonsLayer extends StatelessWidget {
  const DistrictPolygonsLayer({
    super.key,
    required this.selectedDistrictId,
    required this.onDistrictTap,
  });

  final String? selectedDistrictId;
  final void Function(String districtId) onDistrictTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final districts = District.fakeDistricts;

    return PolygonLayer(
      polygons: districts.map((district) {
        final isSelected = district.id == selectedDistrictId;
        return Polygon(
          points: district.bounds,
          color: isSelected
              ? cs.districtSelectedFill
              : cs.surfaceVariant.withValues(alpha: 0.3),
          borderColor: isSelected ? cs.districtSelectedBorder : cs.outline,
          borderStrokeWidth: isSelected ? 2.5 : 1.5,
          isDotted: false,
        );
      }).toList(),
    );
  }
}

class DistrictLabelsLayer extends StatelessWidget {
  const DistrictLabelsLayer({
    super.key,
    required this.selectedDistrictId,
  });

  final String? selectedDistrictId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final districts = District.fakeDistricts;

    return RichAttributionWidget(
      attributions: [
        RichAttribution(
          RichAttributionSource(
            'OpenStreetMap',
            onTap: () {},
          ),
        ),
      ],
    );
  }
}

class DistrictLabelMarkers extends StatelessWidget {
  const DistrictLabelMarkers({
    super.key,
    required this.selectedDistrictId,
  });

  final String? selectedDistrictId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final districts = District.fakeDistricts;

    return MarkerLayer(
      markers: districts.map((district) {
        final isSelected = district.id == selectedDistrictId;
        return Marker(
          point: district.center,
          width: 120,
          height: 36,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isSelected ? cs.primary : cs.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isSelected ? cs.primary : cs.outline,
                width: isSelected ? 2 : 1,
              ),
              boxShadow: [
                if (isSelected)
                  BoxShadow(
                    color: cs.primary.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
              ],
            ),
            child: Center(
              child: Text(
                district.name,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: isSelected ? cs.onPrimary : cs.onSurface,
                  fontWeight: FontWeight.w700,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class ClusterMarkersLayer extends StatelessWidget {
  const ClusterMarkersLayer({
    super.key,
    required this.listings,
    required this.zoom,
    required this.onClusterTap,
  });

  final List<Listing> listings;
  final double zoom;
  final void Function(List<Listing> clusterListings) onClusterTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final clusters = _buildClusters(listings, zoom);

    return MarkerLayer(
      markers: clusters.map((cluster) {
        final count = cluster.length;
        Color clusterColor;
        if (count >= 10) {
          clusterColor = cs.clusterHigh;
        } else if (count >= 4) {
          clusterColor = cs.clusterMedium;
        } else {
          clusterColor = cs.clusterLow;
        }

        final centerLat = cluster.map((l) => l.location.latitude).reduce((a, b) => a + b) / count;
        final centerLng = cluster.map((l) => l.location.longitude).reduce((a, b) => a + b) / count;

        return Marker(
          point: LatLng(centerLat, centerLng),
          width: _clusterSize(count),
          height: _clusterSize(count),
          child: GestureDetector(
            onTap: () => onClusterTap(cluster),
            child: AnimatedScale(
              duration: const Duration(milliseconds: 200),
              scale: 1.0,
              child: Container(
                decoration: BoxDecoration(
                  color: clusterColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: clusterColor.withValues(alpha: 0.4),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    count > 99 ? '99+' : count.toString(),
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: _clusterFontSize(count),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  double _clusterSize(int count) {
    if (count >= 10) return 48;
    if (count >= 4) return 40;
    return 32;
  }

  double _clusterFontSize(int count) {
    if (count >= 10) return 14;
    if (count >= 4) return 12;
    return 10;
  }

  List<List<Listing>> _buildClusters(List<Listing> listings, double zoom) {
    if (listings.isEmpty) return [];

    final clusterRadius = _radiusForZoom(zoom);
    final clusters = <List<Listing>>[];
    final used = <int>{};

    for (var i = 0; i < listings.length; i++) {
      if (used.contains(i)) continue;

      final cluster = <Listing>[listings[i]];
      used.add(i);

      for (var j = i + 1; j < listings.length; j++) {
        if (used.contains(j)) continue;

        final dist = _distance(listings[i].location, listings[j].location);
        if (dist <= clusterRadius) {
          cluster.add(listings[j]);
          used.add(j);
        }
      }

      clusters.add(cluster);
    }

    return clusters;
  }

  double _radiusForZoom(double zoom) {
    if (zoom >= 14) return 300;
    if (zoom >= 12) return 500;
    if (zoom >= 10) return 1000;
    return 2000;
  }

  double _distance(LatLng a, LatLng b) {
    const earthRadius = 6371000.0;
    final dLat = _deg2rad(b.latitude - a.latitude);
    final dLng = _deg2rad(b.longitude - a.longitude);
    final lat1 = _deg2rad(a.latitude);
    final lat2 = _deg2rad(b.latitude);

    final sinDLat = sin(dLat / 2);
    final sinDLng = sin(dLng / 2);
    final a = sinDLat * sinDLat +
        sinDLng * sinDLng * cos(lat1) * cos(lat2);
    final c = 2 * asin(sqrt(a));
    return earthRadius * c;
  }

  double _deg2rad(double deg) => deg * 3.141592653589793 / 180;
}

class MapView extends StatefulWidget {
  const MapView({
    super.key,
    required this.initialCenter,
    required this.initialZoom,
    required this.selectedDistrictId,
    required this.listings,
    required this.onDistrictTap,
    required this.onClusterTap,
    required this.onMapTap,
    required this.onPositionChanged,
  });

  final LatLng initialCenter;
  final double initialZoom;
  final String? selectedDistrictId;
  final List<Listing> listings;
  final void Function(String districtId) onDistrictTap;
  final void Function(List<Listing> clusterListings) onClusterTap;
  final void Function(LatLng) onMapTap;
  final void Function(LatLng center, double zoom) onPositionChanged;

  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView> {
  late final MapController _mapController;
  LatLng? _lastCenter;
  double? _lastZoom;

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _lastCenter = widget.initialCenter;
    _lastZoom = widget.initialZoom;
  }

  @override
  void didUpdateWidget(covariant MapView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialCenter != oldWidget.initialCenter ||
        widget.initialZoom != oldWidget.initialZoom) {
      _mapController.move(widget.initialCenter, widget.initialZoom);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: widget.initialCenter,
        initialZoom: widget.initialZoom,
        minZoom: 9,
        maxZoom: 18,
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
        ),
        onTap: (tapPosition, latLng) {
          widget.onMapTap(latLng);
        },
        onPositionChanged: (position, hasGesture) {
          if (hasGesture) {
            _lastCenter = position.center;
            _lastZoom = position.zoom;
            widget.onPositionChanged(position.center, position.zoom);
          }
        },
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.barbaralato.dzieciecylublin',
          maxZoom: 18,
          tileProvider: NetworkTileProvider(),
        ),
        DistrictPolygonsLayer(
          selectedDistrictId: widget.selectedDistrictId,
          onDistrictTap: widget.onDistrictTap,
        ),
        ClusterMarkersLayer(
          listings: widget.listings,
          zoom: _lastZoom ?? widget.initialZoom,
          onClusterTap: widget.onClusterTap,
        ),
        DistrictLabelMarkers(
          selectedDistrictId: widget.selectedDistrictId,
        ),
      ],
    );
  }
}