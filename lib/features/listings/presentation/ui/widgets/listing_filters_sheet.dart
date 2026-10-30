import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../l10n/l10n.dart';
import '../../../../../shared/lublin_districts.dart';
import '../../../models/listing_filter_options.dart';
import '../../../models/listing_filters.dart';
import '../listing_filter_labels.dart';

class ListingFiltersSheet extends StatefulWidget {
  const ListingFiltersSheet({super.key, required this.initial});

  final ListingFilters initial;

  @override
  State<ListingFiltersSheet> createState() => _ListingFiltersSheetState();
}

class _ListingFiltersSheetState extends State<ListingFiltersSheet> {
  late final Set<String> _genders = {...widget.initial.genders};
  late final Set<String> _colors = {...widget.initial.colors};
  late final Set<String> _sizes = {...widget.initial.sizes};
  late final Set<String> _categories = {...widget.initial.categories};
  late final Set<String> _districts = {...widget.initial.districts};
  late final TextEditingController _priceFromController = TextEditingController(
    text: widget.initial.priceFrom?.toString() ?? '',
  );
  late final TextEditingController _priceToController = TextEditingController(
    text: widget.initial.priceTo?.toString() ?? '',
  );
  late bool _onlyNew = widget.initial.onlyNew;

  @override
  void dispose() {
    _priceFromController.dispose();
    _priceToController.dispose();
    super.dispose();
  }

  void _toggle(Set<String> selection, String key, bool isSelected) {
    setState(() {
      if (isSelected) {
        selection.add(key);
      } else {
        selection.remove(key);
      }
    });
  }

  void _reset() {
    setState(() {
      _genders.clear();
      _colors.clear();
      _sizes.clear();
      _categories.clear();
      _districts.clear();
      _priceFromController.clear();
      _priceToController.clear();
      _onlyNew = false;
    });
  }

  void _apply() {
    var priceFrom = int.tryParse(_priceFromController.text);
    var priceTo = int.tryParse(_priceToController.text);

    // Keep the range valid instead of silently returning zero results.
    if (priceFrom != null && priceTo != null && priceFrom > priceTo) {
      final swap = priceFrom;
      priceFrom = priceTo;
      priceTo = swap;
    }

    Navigator.of(context).pop(
      ListingFilters(
        genders: {..._genders},
        colors: {..._colors},
        sizes: {..._sizes},
        categories: {..._categories},
        districts: {..._districts},
        priceFrom: priceFrom,
        priceTo: priceTo,
        onlyNew: _onlyNew,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        children: [
          const _SheetHandle(),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 12, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.filtersTitle,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _FilterSection(
                  title: l10n.filtersGenderTitle,
                  options: listingGenderOptions,
                  selected: _genders,
                  labelFor: (key) => listingGenderLabel(l10n, key),
                  onToggle: (key, isSelected) =>
                      _toggle(_genders, key, isSelected),
                ),
                _FilterSection(
                  title: l10n.filtersColorTitle,
                  options: listingColorOptions,
                  selected: _colors,
                  labelFor: (key) => listingColorLabel(l10n, key),
                  onToggle: (key, isSelected) =>
                      _toggle(_colors, key, isSelected),
                ),
                _FilterSection(
                  title: l10n.filtersSizeTitle,
                  options: listingSizeOptions,
                  selected: _sizes,
                  labelFor: (key) => key,
                  onToggle: (key, isSelected) =>
                      _toggle(_sizes, key, isSelected),
                ),
                _FilterSection(
                  title: l10n.filtersCategoryTitle,
                  options: listingCategoryOptions,
                  selected: _categories,
                  labelFor: (key) => listingCategoryLabel(l10n, key),
                  onToggle: (key, isSelected) =>
                      _toggle(_categories, key, isSelected),
                ),
                _FilterSection(
                  title: l10n.filtersDistrictTitle,
                  options: lublinDistricts,
                  selected: _districts,
                  labelFor: (key) => key,
                  onToggle: (key, isSelected) =>
                      _toggle(_districts, key, isSelected),
                ),
                Text(
                  l10n.filtersPriceTitle,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _PriceField(
                        controller: _priceFromController,
                        label: l10n.filtersPriceFromLabel,
                        suffix: l10n.filtersPriceSuffix,
                        textInputAction: TextInputAction.next,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _PriceField(
                        controller: _priceToController,
                        label: l10n.filtersPriceToLabel,
                        suffix: l10n.filtersPriceSuffix,
                        textInputAction: TextInputAction.done,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.filtersOnlyNewLabel),
                  value: _onlyNew,
                  onChanged: (value) => setState(() => _onlyNew = value),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _reset,
                      child: Text(l10n.filtersResetButton),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: _apply,
                      child: Text(l10n.filtersApplyButton),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterSection extends StatelessWidget {
  const _FilterSection({
    required this.title,
    required this.options,
    required this.selected,
    required this.labelFor,
    required this.onToggle,
  });

  final String title;
  final List<String> options;
  final Set<String> selected;
  final String Function(String key) labelFor;
  final void Function(String key, bool isSelected) onToggle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final option in options)
              FilterChip(
                label: Text(labelFor(option)),
                selected: selected.contains(option),
                onSelected: (isSelected) => onToggle(option, isSelected),
              ),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _PriceField extends StatelessWidget {
  const _PriceField({
    required this.controller,
    required this.label,
    required this.suffix,
    required this.textInputAction,
  });

  final TextEditingController controller;
  final String label;
  final String suffix;
  final TextInputAction textInputAction;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      textInputAction: textInputAction,
      autocorrect: false,
      enableSuggestions: false,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: InputDecoration(
        labelText: label,
        suffixText: suffix,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}

class _SheetHandle extends StatelessWidget {
  const _SheetHandle();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}
