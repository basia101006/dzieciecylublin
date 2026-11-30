import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../../../../shared/lublin_districts.dart';
import '../../models/listing_filter_options.dart';
import '../../models/listing_mode.dart';
import '../../models/listing_model.dart';
import '../cubit/listing_form_cubit.dart';
import 'listing_filter_labels.dart';
import 'widgets/listing_photo_image.dart';

const int _maxPhotos = 5;

/// Target of an offer sent from a wanted ad. The buyer is the ad's author; the
/// form saves into the offers table instead of creating a listing.
class OfferTarget {
  const OfferTarget({
    required this.wantedListingId,
    required this.buyerId,
  });

  final String wantedListingId;
  final String buyerId;
}

class ListingFormScreen extends StatelessWidget {
  const ListingFormScreen({super.key, this.initial, this.mode, this.offerTarget});

  /// When provided the form edits the listing instead of creating a new one.
  final ListingModel? initial;

  /// When omitted the mode is derived from the listing price (free = give-away).
  final ListingMode? mode;

  /// When provided the form sends an offer for a wanted ad.
  final OfferTarget? offerTarget;

  @override
  Widget build(BuildContext context) {
    final target = offerTarget;
    return BlocProvider<ListingFormCubit>(
      create: (_) {
        final cubit = getIt<ListingFormCubit>();
        if (target != null) {
          return cubit
            ..initializeOffer(
              wantedListingId: target.wantedListingId,
              buyerId: target.buyerId,
            );
        }
        return cubit..initialize(initial, mode: mode);
      },
      child: const _ListingFormView(),
    );
  }
}

class _ListingFormView extends StatefulWidget {
  const _ListingFormView();

  @override
  State<_ListingFormView> createState() => _ListingFormViewState();
}

class _ListingFormViewState extends State<_ListingFormView> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _phoneController;
  late final TextEditingController _priceController;
  late final TextEditingController _brandController;
  late final TextEditingController _defectsController;
  late final TextEditingController _swapController;
  late final ListingFormState _initialState;

  bool _photoPickFailed = false;

  @override
  void initState() {
    super.initState();
    _initialState = context.read<ListingFormCubit>().state;
    _titleController = TextEditingController(text: _initialState.title);
    _descriptionController = TextEditingController(
      text: _initialState.description,
    );
    _phoneController = TextEditingController(text: _initialState.phone);
    _priceController = TextEditingController(text: _initialState.price);
    _brandController = TextEditingController(
      text: _initialState.isCustomBrand ? _initialState.brand : '',
    );
    _defectsController = TextEditingController(text: _initialState.defects);
    _swapController = TextEditingController(text: _initialState.swapFor);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _phoneController.dispose();
    _priceController.dispose();
    _brandController.dispose();
    _defectsController.dispose();
    _swapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<ListingFormCubit, ListingFormState>(
      listenWhen: (previous, current) => current.isSaved && !previous.isSaved,
      listener: (context, state) {
        final messenger = ScaffoldMessenger.of(context);
        final message = state.isOffer
            ? l10n.offerSentSnackbar
            : state.isEditing
            ? l10n.listingFormUpdated
            : l10n.listingFormCreated;
        Navigator.of(context).pop();
        messenger.showSnackBar(SnackBar(content: Text(message)));
      },
      builder: (context, state) {
        final isBusy = state.isSaving || state.isSuggesting;

        return BlocListener<ListingFormCubit, ListingFormState>(
          listenWhen: (previous, current) =>
              current.description != previous.description ||
              current.isCustomBrand != previous.isCustomBrand ||
              current.brand != previous.brand,
          listener: (context, state) {
            if (_descriptionController.text != state.description) {
              _descriptionController.value = TextEditingValue(
                text: state.description,
                selection: TextSelection.collapsed(
                  offset: state.description.length,
                ),
              );
            }
            // Switching to "Other brand" clears the field; typing in it keeps
            // the controller as the source so the cursor does not jump.
            if (state.isCustomBrand && _brandController.text != state.brand) {
              _brandController.value = TextEditingValue(
                text: state.brand,
                selection: TextSelection.collapsed(
                  offset: state.brand.length,
                ),
              );
            }
          },
          child: PopScope(
            canPop: !_hasUnsavedChanges() && !isBusy,
            onPopInvokedWithResult: (didPop, result) async {
              if (didPop || isBusy) return;

              final shouldDiscard = await _confirmDiscardChanges(context);
              if (!context.mounted || !shouldDiscard) return;
              Navigator.of(context).pop();
            },
            child: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: Scaffold(
                backgroundColor: const Color(0xFFF7F8FA),
                appBar: AppBar(
                  backgroundColor: Colors.white,
                  elevation: 0,
                  foregroundColor: Colors.black87,
                  title: Text(
                    state.isOffer
                        ? l10n.listingFormOfferTitle
                        : switch (state.mode) {
                            ListingMode.give => l10n.listingFormGiveTitle,
                            ListingMode.buy => l10n.listingFormBuyTitle,
                            ListingMode.sell =>
                              state.isEditing
                                  ? l10n.listingFormEditTitle
                                  : l10n.listingFormAddTitle,
                          },
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                body: SafeArea(
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: const EdgeInsets.all(16),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 520),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _SectionCard(
                              child: _PhotosSection(
                                photos: state.photos,
                                existingPhotoUrls: state.existingPhotoUrls,
                                isEnabled: !isBusy,
                                hasError: _photoPickFailed,
                                onAdd: _addPhotos,
                                onRemove: (index) => context
                                    .read<ListingFormCubit>()
                                    .removePhoto(index),
                                onRemoveExisting: (index) => context
                                    .read<ListingFormCubit>()
                                    .removeExistingPhoto(index),
                              ),
                            ),
                            const SizedBox(height: 16),
                            _SectionCard(
                              child: _BasicFieldsSection(
                                state: state,
                                titleController: _titleController,
                                descriptionController: _descriptionController,
                                isBusy: isBusy,
                              ),
                            ),
                            const SizedBox(height: 16),
                            _SectionCard(
                              child: _DetailsFieldsSection(
                                state: state,
                                phoneController: _phoneController,
                                priceController: _priceController,
                                brandController: _brandController,
                                defectsController: _defectsController,
                                swapController: _swapController,
                                isBusy: isBusy,
                              ),
                            ),
                            if (state.errorKey != null) ...[
                              const SizedBox(height: 16),
                              SelectableText(
                                messageForErrorKey(l10n, state.errorKey),
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.error,
                                ),
                              ),
                            ],
                            const SizedBox(height: 24),
            FilledButton(
              key: const ValueKey('form-save'),
              onPressed: isBusy ? null : () => _save(context),

                              child: isBusy
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Text(
                                      state.isOffer
                                          ? l10n.listingFormSendOffer
                                          : l10n.listingFormSave,
                                    ),
                            ),
                            const SizedBox(height: 8),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _save(BuildContext context) {
    FocusScope.of(context).unfocus();
    context.read<ListingFormCubit>().save();
  }

  Future<void> _addPhotos() async {
    final remaining =
        _maxPhotos -
        context.read<ListingFormCubit>().state.photos.length -
        context.read<ListingFormCubit>().state.existingPhotoUrls.length;
    if (remaining <= 0) return;

    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        final l10n = sheetContext.l10n;
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    l10n.listingFormPhotoSourceTitle,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera_outlined),
                title: Text(l10n.sellPhotoTakePhoto),
                onTap: () => Navigator.of(sheetContext).pop(ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: Text(l10n.sellPhotoChooseGallery),
                onTap: () =>
                    Navigator.of(sheetContext).pop(ImageSource.gallery),
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
    if (!mounted || source == null) return;

    setState(() => _photoPickFailed = false);
    try {
      final picker = ImagePicker();
      final files = source == ImageSource.camera
          ? <XFile?>[
              await picker.pickImage(
                source: source,
                maxWidth: 1600,
                imageQuality: 85,
              ),
            ]
          : await picker.pickMultiImage(
              maxWidth: 1600,
              imageQuality: 85,
              limit: remaining,
            );

      final bytes = <Uint8List>[];
      for (final file in files.whereType<XFile>()) {
        bytes.add(await file.readAsBytes());
      }
      if (!mounted) return;
      context.read<ListingFormCubit>().addPhotos(bytes);
    } on Exception catch (error, stackTrace) {
      debugPrint(
        '❌ [ListingFormScreen] photo pick failed: $error\n$stackTrace',
      );
      if (mounted) setState(() => _photoPickFailed = true);
    }
  }

  bool _hasUnsavedChanges() {
    final state = context.read<ListingFormCubit>().state;
    return _titleController.text.trim() != _initialState.title.trim() ||
        _descriptionController.text.trim() !=
            _initialState.description.trim() ||
        _phoneController.text.trim() != _initialState.phone.trim() ||
        _priceController.text.trim() != _initialState.price.trim() ||
        state.category != _initialState.category ||
        state.subcategory != _initialState.subcategory ||
        state.condition != _initialState.condition ||
        state.brand != _initialState.brand ||
        state.defects != _initialState.defects ||
        state.swapFor != _initialState.swapFor ||
        state.district != _initialState.district ||
        state.photos.length != _initialState.photos.length ||
        !listEquals(state.existingPhotoUrls, _initialState.existingPhotoUrls);
  }

  Future<bool> _confirmDiscardChanges(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.discardChangesTitle),
        content: Text(context.l10n.discardChangesBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l10n.stayButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l10n.discardButtonLabel),
          ),
        ],
      ),
    );

    return result ?? false;
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _PhotosSection extends StatelessWidget {
  const _PhotosSection({
    required this.photos,
    required this.existingPhotoUrls,
    required this.isEnabled,
    required this.hasError,
    required this.onAdd,
    required this.onRemove,
    required this.onRemoveExisting,
  });

  final List<Uint8List> photos;
  final List<String> existingPhotoUrls;
  final bool isEnabled;
  final bool hasError;
  final VoidCallback onAdd;
  final ValueChanged<int> onRemove;
  final ValueChanged<int> onRemoveExisting;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canAdd = photos.length + existingPhotoUrls.length < _maxPhotos;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.listingFormPhotosLabel,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.listingFormPhotosHint,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 96,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount:
                existingPhotoUrls.length + photos.length + (canAdd ? 1 : 0),
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              if (index < existingPhotoUrls.length) {
                return _ExistingPhotoTile(
                  key: ValueKey('form-photo-$index'),
                  url: existingPhotoUrls[index],
                  isEnabled: isEnabled,
                  onRemove: () => onRemoveExisting(index),
                );
              }
              final newIndex = index - existingPhotoUrls.length;
              if (newIndex < photos.length) {
                return _PhotoTile(
                  key: ValueKey('form-photo-$index'),
                  bytes: photos[newIndex],
                  isEnabled: isEnabled,
                  onRemove: () => onRemove(newIndex),
                );
              }
              return _AddPhotoTile(
                key: const ValueKey('form-photo-add'),
                isEnabled: isEnabled,
                onTap: onAdd,
              );
            },
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 8),
          SelectableText(
            l10n.sellPhotoSearchError,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ],
      ],
    );
  }
}

class _AddPhotoTile extends StatelessWidget {
  const _AddPhotoTile({
    super.key,
    required this.isEnabled,
    required this.onTap,
  });


  final bool isEnabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isEnabled ? onTap : null,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 96,
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.blue.shade100),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add_a_photo_outlined,
              color: isEnabled ? Colors.blue : Colors.grey,
            ),
            const SizedBox(height: 6),
            Text(
              context.l10n.listingFormAddPhoto,
              style: TextStyle(
                fontSize: 12,
                color: isEnabled ? Colors.blue : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({
    super.key,
    required this.bytes,
    required this.isEnabled,
    required this.onRemove,
  });

  final Uint8List bytes;
  final bool isEnabled;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.memory(
            bytes,
            width: 96,
            height: 96,
            fit: BoxFit.cover,
            gaplessPlayback: true,
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: Material(
            color: Colors.black54,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: isEnabled ? onRemove : null,
              child: const Padding(
                padding: EdgeInsets.all(4),
                child: Icon(Icons.close, size: 16, color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ExistingPhotoTile extends StatelessWidget {
  const _ExistingPhotoTile({
    super.key,
    required this.url,
    required this.isEnabled,
    required this.onRemove,
  });

  final String url;
  final bool isEnabled;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: ListingPhotoImage(url: url, width: 96, height: 96),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: Material(
            color: Colors.black54,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: isEnabled ? onRemove : null,
              child: const Padding(
                padding: EdgeInsets.all(4),
                child: Icon(Icons.close, size: 16, color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _BasicFieldsSection extends StatelessWidget {
  const _BasicFieldsSection({
    required this.state,
    required this.titleController,
    required this.descriptionController,
    required this.isBusy,
  });

  final ListingFormState state;
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<ListingFormCubit>();
    final subcategoryPaths = listingSubcategoryPaths(state.category);
    final categories = listingCategoryOptions.toList()
      ..sort(
        (a, b) => _categorySortKey(listingCategoryLabel(l10n, a)).compareTo(
          _categorySortKey(listingCategoryLabel(l10n, b)),
        ),
      );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          key: const ValueKey('form-title'),
          controller: titleController,
          enabled: !isBusy,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelText: l10n.listingFormTitleLabel,
            hintText: l10n.listingFormTitleHint,
          ),
          onChanged: cubit.titleChanged,
        ),
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            key: const ValueKey('form-suggest'),
            onPressed: isBusy || state.title.trim().isEmpty
                ? null
                : () => cubit.suggest(),
            icon: state.isSuggesting
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.auto_awesome, size: 18),
            label: Text(l10n.listingFormSuggestButton),
          ),
        ),
        const SizedBox(height: 8),
        _DropdownField(
          key: const ValueKey('form-category'),
          label: l10n.listingFormCategoryLabel,
          value: state.category.isEmpty ? null : state.category,
          items: [
            for (final category in categories)
              DropdownMenuItem(
                value: category,
                child: Text(listingCategoryLabel(l10n, category)),
              ),
            // Older listings may still use a retired category slug; keep it
            // selectable so editing does not crash on a missing dropdown value.
            if (state.category.isNotEmpty &&
                !listingCategoryOptions.contains(state.category))
              DropdownMenuItem(
                value: state.category,
                child: Text(listingCategoryLabel(l10n, state.category)),
              ),
          ],
          isEnabled: !isBusy,
          onChanged: cubit.categoryChanged,
        ),
        if (subcategoryPaths.isNotEmpty) ...[
          const SizedBox(height: 16),
          _DropdownField(
            // Recreate the form field when the category changes so its
            // internal value cannot point at an option that no longer exists.
            key: ValueKey('listing-subcategory-${state.category}'),
            label: l10n.listingFormSubcategoryLabel,
            value: state.subcategory,
            items: [
              DropdownMenuItem(
                value: '',
                child: Text(l10n.listingFormSubcategoryNone),
              ),
              for (final path in subcategoryPaths)
                DropdownMenuItem(value: path, child: Text(path)),
              if (state.subcategory.isNotEmpty &&
                  !subcategoryPaths.contains(state.subcategory))
                DropdownMenuItem(
                  value: state.subcategory,
                  child: Text(state.subcategory),
                ),
            ],
            isEnabled: !isBusy,
            onChanged: cubit.subcategoryChanged,
          ),
          if (Localizations.localeOf(context).languageCode != 'pl') ...[
            const SizedBox(height: 6),
            Text(
              l10n.listingSubcategoryPolishOnlyNote,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ],
        const SizedBox(height: 16),
        TextField(
          key: const ValueKey('form-description'),
          controller: descriptionController,
          enabled: !isBusy,
          keyboardType: TextInputType.multiline,
          textCapitalization: TextCapitalization.sentences,
          minLines: 4,
          maxLines: 8,
          decoration: InputDecoration(
            labelText: l10n.listingFormDescriptionLabel,
            hintText: l10n.listingFormDescriptionHint,
            alignLabelWithHint: true,
          ),
          onChanged: cubit.descriptionChanged,
        ),
      ],
    );
  }
}

class _DetailsFieldsSection extends StatelessWidget {
  const _DetailsFieldsSection({
    required this.state,
    required this.phoneController,
    required this.priceController,
    required this.brandController,
    required this.defectsController,
    required this.swapController,
    required this.isBusy,
  });

  final ListingFormState state;
  final TextEditingController phoneController;
  final TextEditingController priceController;
  final TextEditingController brandController;
  final TextEditingController defectsController;
  final TextEditingController swapController;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<ListingFormCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _DropdownField(
          key: const ValueKey('form-district'),
          label: l10n.listingFormDistrictLabel,
          value: state.district.isEmpty ? null : state.district,
          items: [
            for (final district in lublinDistricts)
              DropdownMenuItem(value: district, child: Text(district)),
          ],
          isEnabled: !isBusy,
          onChanged: cubit.districtChanged,
        ),
        const SizedBox(height: 16),
        TextField(
          controller: phoneController,
          enabled: !isBusy,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelText: l10n.listingFormPhoneLabel,
            hintText: l10n.listingFormPhoneHint,
          ),
          onChanged: cubit.phoneChanged,
        ),
        const SizedBox(height: 16),
        if (state.mode == ListingMode.sell) ...[
          TextField(
            key: const ValueKey('form-price'),
            controller: priceController,
            enabled: !isBusy,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(labelText: l10n.listingFormPriceLabel),
            onChanged: cubit.priceChanged,
          ),
          const SizedBox(height: 16),
        ],
        _DropdownField(
          label: l10n.listingFormConditionLabel,
          value: state.condition.isEmpty ? null : state.condition,
          items: [
            for (final condition in listingConditionOptions)
              DropdownMenuItem(
                value: condition,
                child: Text(listingConditionLabel(l10n, condition)),
              ),
          ],
          isEnabled: !isBusy,
          onChanged: cubit.conditionChanged,
        ),
        const SizedBox(height: 16),
        _DropdownField(
          label: l10n.listingFormBrandLabel,
          value: state.isCustomBrand
              ? 'other'
              : (state.brand.isEmpty ? null : state.brand),
          items: [
            for (final brand in listingBrandOptions)
              DropdownMenuItem(
                value: brand,
                child: Text(listingBrandLabel(l10n, brand)),
              ),
          ],
          isEnabled: !isBusy,
          onChanged: cubit.brandChanged,
        ),
        if (state.isCustomBrand) ...[
          const SizedBox(height: 16),
          TextField(
            key: const ValueKey('form-brand-custom'),
            controller: brandController,
            enabled: !isBusy,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              labelText: l10n.listingFormBrandCustomLabel,
              hintText: l10n.listingFormBrandCustomHint,
            ),
            onChanged: cubit.customBrandChanged,
          ),
        ],
        const SizedBox(height: 16),
        TextField(
          key: const ValueKey('form-defects'),
          controller: defectsController,
          enabled: !isBusy,
          keyboardType: TextInputType.multiline,
          textCapitalization: TextCapitalization.sentences,
          minLines: 1,
          maxLines: 4,
          decoration: InputDecoration(
            labelText: l10n.listingFormDefectsLabel,
            hintText: l10n.listingFormDefectsHint,
            alignLabelWithHint: true,
          ),
          onChanged: cubit.defectsChanged,
        ),
        if (state.mode == ListingMode.give) ...[
          const SizedBox(height: 16),
          TextField(
            key: const ValueKey('form-swap'),
            controller: swapController,
            enabled: !isBusy,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              labelText: l10n.listingFormSwapLabel,
              hintText: l10n.listingFormSwapHint,
            ),
            onChanged: cubit.swapForChanged,
          ),
        ],
      ],
    );
  }
}

class _DropdownField extends StatelessWidget {
  const _DropdownField({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.isEnabled,
    required this.onChanged,
  });

  final String label;
  final String? value;
  final List<DropdownMenuItem<String>> items;
  final bool isEnabled;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(labelText: label),
      items: items,
      onChanged: isEnabled
          ? (selected) {
              if (selected == null) return;
              onChanged(selected);
            }
          : null,
    );
  }
}

/// Lowercases and folds Polish diacritics so category labels sort the way a
/// Polish reader expects (e.g. "Kąpiel" before "Książeczki").
String _categorySortKey(String label) {
  const diacritics = {
    'ą': 'a',
    'ć': 'c',
    'ę': 'e',
    'ł': 'l',
    'ń': 'n',
    'ó': 'o',
    'ś': 's',
    'ź': 'z',
    'ż': 'z',
  };
  final buffer = StringBuffer();
  for (final char in label.toLowerCase().split('')) {
    buffer.write(diacritics[char] ?? char);
  }
  return buffer.toString();
}
