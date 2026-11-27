import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../features/listings/models/listing_categories.dart';
import '../../../../features/listings/presentation/ui/listing_filter_labels.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../../../../shared/lublin_districts.dart';
import '../presentation/cubit/admin_broadcast_cubit.dart';

class AdminBroadcastScreen extends StatelessWidget {
  const AdminBroadcastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AdminBroadcastCubit>(
      create: (_) => getIt<AdminBroadcastCubit>(),
      child: const _AdminBroadcastView(),
    );
  }
}

class _AdminBroadcastView extends StatefulWidget {
  const _AdminBroadcastView();

  @override
  State<_AdminBroadcastView> createState() => _AdminBroadcastViewState();
}

class _AdminBroadcastViewState extends State<_AdminBroadcastView> {
  final _messageController = TextEditingController();
  bool _hasPopped = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<AdminBroadcastCubit, AdminBroadcastState>(
      listener: (context, state) {
        if (!state.success || _hasPopped) return;
        _hasPopped = true;
        Navigator.of(context).pop(true);
      },
      builder: (context, state) {
        return PopScope(
          canPop:
              !state.isSending &&
              !(state.message.trim().isNotEmpty ||
                  state.audience != BroadcastAudience.all),
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop || state.isSending) return;
            final shouldDiscard = await _confirmDiscard(context);
            if (!context.mounted || !shouldDiscard) return;
            Navigator.of(context).pop();
          },
          child: Scaffold(
            appBar: AppBar(title: Text(l10n.adminBroadcastTitle)),
            body: SafeArea(
              child: state.isCheckingAccess
                  ? const Center(child: CircularProgressIndicator())
                  : state.hasAccess
                  ? _BroadcastForm(
                      messageController: _messageController,
                      state: state,
                    )
                  : _AccessError(
                      message: messageForErrorKey(l10n, state.errorKey),
                      onRetry: context.read<AdminBroadcastCubit>().retry,
                    ),
            ),
          ),
        );
      },
    );
  }

  Future<bool> _confirmDiscard(BuildContext context) async {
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
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            child: Text(context.l10n.discardButtonLabel),
          ),
        ],
      ),
    );
    return result ?? false;
  }
}

class _BroadcastForm extends StatelessWidget {
  const _BroadcastForm({
    required this.messageController,
    required this.state,
  });

  final TextEditingController messageController;
  final AdminBroadcastState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AdminBroadcastCubit>();

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.adminBroadcastIntro,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 20),
                TextField(
                  key: const ValueKey('admin-broadcast-message'),
                  controller: messageController,
                  enabled: !state.isSending,
                  minLines: 4,
                  maxLines: 8,
                  maxLength: 500,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    labelText: l10n.adminBroadcastMessageLabel,
                    hintText: l10n.adminBroadcastMessageHint,
                    alignLabelWithHint: true,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: cubit.messageChanged,
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<BroadcastAudience>(
                  key: const ValueKey('admin-broadcast-audience'),
                  initialValue: state.audience,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.adminBroadcastAudienceLabel,
                    border: const OutlineInputBorder(),
                  ),
                  items: [
                    for (final audience in BroadcastAudience.values)
                      DropdownMenuItem(
                        value: audience,
                        child: Text(
                          broadcastAudienceLabel(l10n, audience),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: state.isSending
                      ? null
                      : (value) {
                          if (value == null) return;
                          cubit.audienceChanged(value);
                        },
                ),
                if (state.audience == BroadcastAudience.district) ...[
                  const SizedBox(height: 16),
                  _DistrictField(state: state),
                ],
                if (state.audience == BroadcastAudience.category) ...[
                  const SizedBox(height: 16),
                  _CategoryField(state: state),
                ],
                if (state.errorKey != null) ...[
                  const SizedBox(height: 16),
                  SelectableText(
                    key: const ValueKey('admin-broadcast-error'),
                    messageForErrorKey(l10n, state.errorKey),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                SizedBox(
                  height: 52,
                  child: FilledButton(
                    key: const ValueKey('admin-broadcast-send'),
                    onPressed: state.isSending ? null : cubit.send,
                    child: state.isSending
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(l10n.adminBroadcastSend),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DistrictField extends StatelessWidget {
  const _DistrictField({required this.state});

  final AdminBroadcastState state;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      key: const ValueKey('admin-broadcast-district'),
      initialValue: state.district.isEmpty ? null : state.district,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: context.l10n.adminBroadcastDistrictLabel,
        border: const OutlineInputBorder(),
      ),
      items: [
        for (final district in lublinDistricts)
          DropdownMenuItem(value: district, child: Text(district)),
      ],
      onChanged: state.isSending
          ? null
          : (value) {
              if (value == null) return;
              context.read<AdminBroadcastCubit>().districtChanged(value);
            },
    );
  }
}

class _CategoryField extends StatelessWidget {
  const _CategoryField({required this.state});

  final AdminBroadcastState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final categories = listingCategoryOptions.toList()
      ..sort(
        (a, b) => listingCategoryLabel(l10n, a).toLowerCase().compareTo(
          listingCategoryLabel(l10n, b).toLowerCase(),
        ),
      );

    return DropdownButtonFormField<String>(
      key: const ValueKey('admin-broadcast-category'),
      initialValue: state.category.isEmpty ? null : state.category,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: l10n.adminBroadcastCategoryLabel,
        border: const OutlineInputBorder(),
      ),
      items: [
        for (final category in categories)
          DropdownMenuItem(
            value: category,
            child: Text(
              listingCategoryLabel(l10n, category),
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: state.isSending
          ? null
          : (value) {
              if (value == null) return;
              context.read<AdminBroadcastCubit>().categoryChanged(value);
            },
    );
  }
}

class _AccessError extends StatelessWidget {
  const _AccessError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.lock_outline,
              size: 40,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 12),
            SelectableText(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: onRetry,
              child: Text(context.l10n.retryButtonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
