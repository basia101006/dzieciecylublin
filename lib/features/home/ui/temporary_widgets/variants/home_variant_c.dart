import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'theme.dart';
import 'fake_data.dart'
    show ActionTileData, actionTiles, actionCategories, actionDistricts, quickSearchLinks, helpTopics, helpTemplates;
import 'action_tile.dart';
import 'search_sheet.dart';
import 'give_sheet.dart';
import 'help_sheet.dart';

class HomeVariantCScreen extends StatefulWidget {
  const HomeVariantCScreen({super.key});

  @override
  State<HomeVariantCScreen> createState() => _HomeVariantCScreenState();
}

class _HomeVariantCScreenState extends State<HomeVariantCScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final Animation<double> _entranceAnimation;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _entranceAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _entranceController, curve: Curves.easeOutCubic),
    );
    _entranceController.forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  void _openSearchSheet() {
    HapticFeedback.heavyImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => SearchSheet(
        onSearch: (categories, districts) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Wyszukiwanie: kategorie=${categories.join(",")}, dzielnice=${districts.join(",")}'),
              duration: const Duration(seconds: 3),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
        onClose: () => Navigator.pop(context),
      ),
    );
  }

  void _openGiveSheet() {
    HapticFeedback.heavyImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => GiveSheet(
        onClose: () => Navigator.pop(context),
        onPublish: (data) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Opublikowano: ${data['title']}'),
              duration: const Duration(seconds: 3),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      ),
    );
  }

  void _openHelpSheet() {
    HapticFeedback.heavyImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => GiveSheet(
        onClose: () => Navigator.pop(context),
        onAsk: (data) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Pytanie: ${data['question']}'),
              duration: const Duration(seconds: 3),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      ),
    );
  }

  void _onProfileTap() {
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profil – placeholder'),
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
      body: SafeArea(
        child: AnimatedBuilder(
          animation: _entranceAnimation,
          builder: (context, child) {
            return Opacity(
              opacity: _entranceAnimation.value,
              child: Transform.translate(
                offset: Offset(0, 20 * (1 - _entranceAnimation.value)),
                child: child,
              ),
            );
          },
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  _buildHeader(theme, cs),
                  const SizedBox(height: 40),
                  ...actionTiles.asMap().entries.map((entry) {
                    final index = entry.key;
                    final tile = entry.value;
                    return Padding(
                      padding: EdgeInsets.only(bottom: index < actionTiles.length - 1 ? 16 : 0),
                      child: ActionTile(
                        data: tile,
                        delay: index * 80,
                        onTap: () {
                          switch (tile.id) {
                            case 'search':
                              _openSearchSheet();
                              break;
                            case 'give':
                              _openGiveSheet();
                              break;
                            case 'help':
                              _openHelpSheet();
                              break;
                          }
                        },
                      ),
                    );
                  }),
                  const SizedBox(height: 40),
                  _buildFooter(theme, cs),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, ColorScheme cs) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Dziecięcy Lublin',
          style: theme.textTheme.displayMedium?.copyWith(
            color: cs.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
        GestureDetector(
          onTap: _onProfileTap,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: cs.surfaceVariant,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.person_outline,
              size: 24,
              color: cs.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter(ThemeData theme, ColorScheme cs) {
    return Column(
      children: [
        Text(
          'v1.0.0',
          style: theme.textTheme.bodySmall?.copyWith(
            color: cs.onSurfaceVariant.withValues(alpha: 0.5),
          ),
        ),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: () {
            HapticFeedback.lightImpact();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Regulamin – placeholder'),
                duration: Duration(seconds: 2),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
          child: Text(
            'Regulamin · Polityka prywatności',
            style: theme.textTheme.bodySmall?.copyWith(
              color: cs.onSurfaceVariant.withValues(alpha: 0.5),
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}