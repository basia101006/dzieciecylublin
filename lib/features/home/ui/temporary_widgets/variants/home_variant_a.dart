import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Dodane dla HapticFeedback
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'package:myapp/theme/theme.dart';
import 'package:myapp/features/home/ui/temporary_widgets/variants/fake_data.dart';
import 'package:myapp/features/home/ui/temporary_widgets/variants/map_view.dart'
    show MapView, ClusterMarkersLayer, DistrictLabelMarkers, DistrictPolygonsLayer;
import 'package:myapp/features/home/ui/temporary_widgets/variants/bottom_sheet_list.dart';
import 'package:myapp/features/home/ui/temporary_widgets/variants/listing_card.dart';
import 'package:myapp/features/home/ui/temporary_widgets/variants/add_listing_fab.dart';

class HomeVariantAScreen extends StatefulWidget {
  const HomeVariantAScreen({super.key});

  @override
  State<HomeVariantAScreen> createState() => _HomeVariantAScreenState();
}

class _HomeVariantAScreenState extends State<HomeVariantAScreen>
    with TickerProviderStateMixin {
  static const _initialCenter = LatLng(51.2465, 22.5684);
  static const _initialZoom = 11.5;

  String? _selectedDistrictId;
  List<Listing> _selectedListings = [];
  bool _isSheetOpen = false;
  LatLng _mapCenter = _initialCenter;
  double _mapZoom = _initialZoom;

  late final MapController _mapController;

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
  }

  void _onDistrictTap(String districtId) {
    final district = District.fakeDistricts.firstWhere((d) => d.id == districtId);
    final listings = Listing.forDistrict(districtId);

    setState(() {
      _selectedDistrictId = districtId;
      _selectedListings = listings;
      _isSheetOpen = true;
    });
    HapticFeedback.mediumImpact();
  }

  void _onClusterTap(List<Listing> clusterListings) {
    if (clusterListings.length == 1) {
      _onListingTap(clusterListings.first);
    } else {
      final districtId = clusterListings.first.districtId;
      _onDistrictTap(districtId);
      _mapController.move(
        LatLng(
          clusterListings.map((l) => l.location.latitude).reduce((a, b) => a + b) / clusterListings.length,
          clusterListings.map((l) => l.location.longitude).reduce((a, b) => a + b) / clusterListings.length,
        ),
        (_mapZoom + 1).clamp(11.0, 18.0),
      );
    }
    HapticFeedback.mediumImpact();
  }

  void _onMapTap(LatLng latLng) {
    if (_isSheetOpen) {
      _closeSheet();
    }
  }

  void _onPositionChanged(LatLng center, double zoom) {
    _mapCenter = center;
    _mapZoom = zoom;
  }

  void _closeSheet() {
    setState(() {
      _isSheetOpen = false;
      _selectedDistrictId = null;
      _selectedListings = [];
    });
  }

  void _onListingTap(Listing listing) {
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Szczegóły: ${listing.title}'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) {
      setState(() {});
      HapticFeedback.lightImpact();
    }
  }

  void _onFabPressed() {
    HapticFeedback.heavyImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Dodawanie ogłoszenia – placeholder'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: MapView(
              initialCenter: _mapCenter,
              initialZoom: _mapZoom,
              selectedDistrictId: _selectedDistrictId,
              listings: Listing.fakeListings,
              onDistrictTap: _onDistrictTap,
              onClusterTap: _onClusterTap,
              onMapTap: _onMapTap,
              onPositionChanged: _onPositionChanged,
            ),
          ),
          if (_isSheetOpen)
            Positioned.fill(
              child: GestureDetector(
                onTap: _closeSheet,
                child: Container(
                  color: Colors.transparent,
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: BottomSheetList(
                      district: District.fakeDistricts.firstWhere((d) => d.id == _selectedDistrictId),
                      listings: _selectedListings,
                      onListingTap: _onListingTap,
                      onClose: _closeSheet,
                      onRefresh: _onRefresh,
                    ),
                  ),
                ),
              ),
            ),
          Positioned(
            right: 16,
            bottom: _isSheetOpen ? 120 : 16,
            child: AddListingFAB(onPressed: _onFabPressed),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.topLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: cs.surface,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: cs.shadow.withValues(alpha: 0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.location_on, size: 20, color: cs.primary),
                      const SizedBox(width: 8),
                      Text(
                        _selectedDistrictId != null
                            ? District.fakeDistricts.firstWhere((d) => d.id == _selectedDistrictId).name
                            : 'Lublin – wybierz dzielnicę',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: cs.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}