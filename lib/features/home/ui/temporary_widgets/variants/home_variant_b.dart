import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart'; // Dodane dla ScrollDirection
import 'package:flutter/services.dart'; // Dodane dla HapticFeedback

import 'package:myapp/theme/theme.dart';
import 'package:myapp/features/home/ui/temporary_widgets/variants/fake_data.dart';
import 'package:myapp/features/home/ui/temporary_widgets/variants/listing_card.dart';
import 'package:myapp/features/home/ui/temporary_widgets/variants/district_chips.dart';
import 'package:myapp/features/home/ui/temporary_widgets/variants/empty_state.dart';
import 'package:myapp/features/home/ui/temporary_widgets/variants/bottom_app_bar.dart';
import 'package:myapp/features/home/ui/temporary_widgets/variants/add_listing_fab.dart'; // Import dla AddListingFAB

class HomeVariantBScreen extends StatefulWidget {
  const HomeVariantBScreen({super.key});

  @override
  State<HomeVariantBScreen> createState() => _HomeVariantBScreenState();
}

class _HomeVariantBScreenState extends State<HomeVariantBScreen> {
  String _selectedDistrictId = 'all';
  final _scrollController = ScrollController();
  bool _isFabVisible = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final showFab = _scrollController.position.userScrollDirection == ScrollDirection.forward;
    if (showFab != _isFabVisible) {
      setState(() => _isFabVisible = showFab);
    }
  }

  void _onDistrictChanged(String districtId) {
    setState(() => _selectedDistrictId = districtId);
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
    HapticFeedback.mediumImpact();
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
    HapticFeedback.mediumImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Dodawanie ogłoszenia – placeholder'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  List<Listing> get _filteredListings => Listing.forDistrict(_selectedDistrictId);

  String get _selectedDistrictName {
    if (_selectedDistrictId == 'all') return 'Wszystkie dzielnice';
    return districtChips.firstWhere(
      (label) => districtChipToId[label] == _selectedDistrictId,
      orElse: () => 'Wszystkie',
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        color: cs.primary,
        backgroundColor: cs.surface,
        displacement: 40,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverAppBar(
              floating: true,
              snap: true,
              pinned: false,
              title: Text(
                'Dziecięcy Lublin',
                style: theme.textTheme.displaySmall?.copyWith(
                  color: cs.onSurface,
                ),
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Filtry – placeholder'),
                        duration: Duration(seconds: 2),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  icon: Icon(Icons.tune, color: cs.onSurface),
                  tooltip: 'Filtry',
                ),
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed('/profile');
                  },
                  icon: Icon(Icons.person_outline, color: cs.onSurface),
                  tooltip: 'Profil',
                ),
              ],
            ),
            SliverToBoxAdapter(
              child: DistrictChips(
                selectedDistrictId: _selectedDistrictId,
                onDistrictChanged: _onDistrictChanged,
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.only(top: 8),
              sliver: _filteredListings.isEmpty
                  ? SliverFillRemaining(
                      hasScrollBody: false,
                      child: EmptyState(
                        districtName: _selectedDistrictName,
                        onAddListing: _onFabPressed,
                      ),
                    )
                  : SliverList.separated(
                      itemCount: _filteredListings.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final listing = _filteredListings[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: ListingCard(
                            listing: listing,
                            onTap: () => _onListingTap(listing),
                            index: index,
                          ),
                        );
                      },
                    ),
            ),
            const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomAppBar(onFabPressed: _onFabPressed),
      floatingActionButton: AnimatedScale(
        scale: _isFabVisible ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        child: AnimatedOpacity(
          opacity: _isFabVisible ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 200),
          child: AddListingFAB(onPressed: _onFabPressed),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}