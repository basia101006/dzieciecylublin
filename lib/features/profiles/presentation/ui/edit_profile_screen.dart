import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/session/presentation/cubit/session_cubit.dart';
import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../../../../shared/lublin_districts.dart';
import '../cubit/profile_cubit.dart';

const List<String> _avatarEmojis = [
  '🌸',
  '🌼',
  '🦋',
  '🐣',
  '🧸',
  '🍀',
  '☀️',
  '🌙',
];

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SessionCubit>.value(value: getIt<SessionCubit>()),
        BlocProvider<ProfileCubit>.value(value: getIt<ProfileCubit>()),
      ],
      child: const _EditProfileView(),
    );
  }
}

class _EditProfileView extends StatefulWidget {
  const _EditProfileView();

  @override
  State<_EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<_EditProfileView> {
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _childrenController;

  late final String _initialFirstName;
  late final String _initialLastName;
  late final String _initialPhone;
  late final String _initialChildren;
  late final String _initialDistrict;
  late final String _initialAvatar;
  late final String _initialGender;

  late String _district;
  late String _avatarEmoji;
  late String _gender;

  @override
  void initState() {
    super.initState();

    final session = getIt<SessionCubit>().state;
    final profile = getIt<ProfileCubit>().state.profile;

    _initialFirstName = session.sharedUserOrNull?.firstName ?? '';
    _initialLastName = profile?.lastName ?? '';
    _initialPhone = profile?.phone ?? '';
    _initialChildren = profile?.childrenInfo ?? '';
    _initialDistrict = profile?.district ?? '';
    _initialAvatar = profile?.avatarEmoji ?? '';
    _initialGender = profile?.gender ?? '';

    _firstNameController = TextEditingController(text: _initialFirstName);
    _lastNameController = TextEditingController(text: _initialLastName);
    _phoneController = TextEditingController(text: _initialPhone);
    _childrenController = TextEditingController(text: _initialChildren);
    _district = _initialDistrict;
    _avatarEmoji = _initialAvatar;
    _gender = _initialGender;
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _childrenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final email = context.watch<SessionCubit>().state.emailOrNull;

    return BlocConsumer<ProfileCubit, ProfileState>(
      listenWhen: (previous, current) =>
          current.successKey == 'profile_saved',
      listener: (context, state) {
        final messenger = ScaffoldMessenger.of(context);
        context.read<ProfileCubit>().clearFeedback();
        Navigator.of(context).pop();
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.profileSavedSnackbar)),
        );
      },
      builder: (context, state) {
        final isSaving = state.isSaving;

        return PopScope(
          canPop: !_hasUnsavedChanges(),
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop || !_hasUnsavedChanges()) return;

            final shouldDiscard = await _confirmDiscardChanges(context);
            if (!context.mounted || !shouldDiscard) return;
            Navigator.of(context).pop();
          },
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Scaffold(
              appBar: AppBar(title: Text(l10n.editProfileTitle)),
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 420),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            l10n.personalDataSectionTitle,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 16),
                          _AvatarPicker(
                            value: _avatarEmoji,
                            isEnabled: !isSaving,
                            onChanged: (value) =>
                                setState(() => _avatarEmoji = value),
                          ),
                          const SizedBox(height: 16),
                          _GenderSelector(
                            value: _gender,
                            isEnabled: !isSaving,
                            onChanged: (value) =>
                                setState(() => _gender = value),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: _firstNameController,
                            enabled: !isSaving,
                            keyboardType: TextInputType.name,
                            textCapitalization: TextCapitalization.words,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              labelText: l10n.firstNameFieldLabel,
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: _lastNameController,
                            enabled: !isSaving,
                            keyboardType: TextInputType.name,
                            textCapitalization: TextCapitalization.words,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              labelText: l10n.lastNameFieldLabel,
                            ),
                          ),
                          const SizedBox(height: 16),
                          _DistrictDropdown(
                            value: _district,
                            isEnabled: !isSaving,
                            onChanged: (value) =>
                                setState(() => _district = value),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: _phoneController,
                            enabled: !isSaving,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              labelText: l10n.phoneFieldLabel,
                            ),
                          ),
                          const SizedBox(height: 16),
                          _ReadOnlyEmailField(
                            value: email ?? '',
                            hint: l10n.profileEmailReadOnlyHint,
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: _childrenController,
                            enabled: !isSaving,
                            keyboardType: TextInputType.text,
                            textCapitalization: TextCapitalization.sentences,
                            textInputAction: TextInputAction.done,
                            maxLines: 3,
                            decoration: InputDecoration(
                              labelText: l10n.childrenFieldLabel,
                              hintText: l10n.childrenFieldHint,
                              alignLabelWithHint: true,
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
                            onPressed: isSaving ? null : () => _save(context),
                            child: isSaving
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text(l10n.saveProfileButtonLabel),
                          ),
                        ],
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
    context.read<ProfileCubit>().save(
      firstName: _firstNameController.text,
      lastName: _lastNameController.text,
      district: _district,
      phone: _phoneController.text,
      childrenInfo: _childrenController.text,
      avatarEmoji: _avatarEmoji,
      gender: _gender,
    );
  }

  bool _hasUnsavedChanges() {
    return _firstNameController.text.trim() != _initialFirstName.trim() ||
        _lastNameController.text.trim() != _initialLastName.trim() ||
        _phoneController.text.trim() != _initialPhone.trim() ||
        _childrenController.text.trim() != _initialChildren.trim() ||
        _district != _initialDistrict ||
        _avatarEmoji != _initialAvatar ||
        _gender != _initialGender;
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

class _AvatarPicker extends StatelessWidget {
  const _AvatarPicker({
    required this.value,
    required this.isEnabled,
    required this.onChanged,
  });

  final String value;
  final bool isEnabled;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.avatarFieldLabel),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final emoji in _avatarEmojis)
              ChoiceChip(
                label: Text(emoji, style: const TextStyle(fontSize: 22)),
                selected: value == emoji,
                onSelected: isEnabled
                    ? (_) => onChanged(emoji)
                    : null,
              ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          l10n.avatarFieldHint,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _GenderSelector extends StatelessWidget {
  const _GenderSelector({
    required this.value,
    required this.isEnabled,
    required this.onChanged,
  });

  final String value;
  final bool isEnabled;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.profileGenderLabel),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            ChoiceChip(
              label: Text(l10n.profileGenderFemale),
              selected: value == 'female',
              onSelected: isEnabled ? (_) => onChanged('female') : null,
            ),
            ChoiceChip(
              label: Text(l10n.profileGenderMale),
              selected: value == 'male',
              onSelected: isEnabled ? (_) => onChanged('male') : null,
            ),
          ],
        ),
      ],
    );
  }
}

class _DistrictDropdown extends StatelessWidget {
  const _DistrictDropdown({
    required this.value,
    required this.isEnabled,
    required this.onChanged,
  });

  final String value;
  final bool isEnabled;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return DropdownButtonFormField<String>(
      initialValue: value.isEmpty ? null : value,
      decoration: InputDecoration(labelText: l10n.districtFieldLabel),
      items: [
        for (final district in lublinDistricts)
          DropdownMenuItem(value: district, child: Text(district)),
      ],
      onChanged: isEnabled
          ? (district) {
              if (district == null) return;
              onChanged(district);
            }
          : null,
    );
  }
}

class _ReadOnlyEmailField extends StatelessWidget {
  const _ReadOnlyEmailField({required this.value, required this.hint});

  final String value;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return InputDecorator(
      decoration: InputDecoration(
        labelText: l10n.emailFieldLabel,
        helperText: hint,
        helperMaxLines: 2,
      ),
      child: Text(
        value.isEmpty ? l10n.profileNotProvided : value,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
