import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../../models/report_target_type.dart';
import '../cubit/report_cubit.dart';

/// Opens the shared report dialog and shows a success snackbar only after the
/// report was stored. The dialog stays open on failure with an inline error.
Future<void> showReportDialog(
  BuildContext context, {
  required ReportTargetType targetType,
  required String targetId,
}) {
  return showDialog<void>(
    context: context,
    builder: (_) => BlocProvider<ReportCubit>(
      create: (_) => getIt<ReportCubit>(),
      child: _ReportDialog(targetType: targetType, targetId: targetId),
    ),
  );
}

class _ReportDialog extends StatefulWidget {
  const _ReportDialog({required this.targetType, required this.targetId});

  final ReportTargetType targetType;
  final String targetId;

  @override
  State<_ReportDialog> createState() => _ReportDialogState();
}

class _ReportDialogState extends State<_ReportDialog> {
  final _detailsController = TextEditingController();
  String _reason = 'spam';

  @override
  void dispose() {
    _detailsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<ReportCubit, ReportState>(
      listenWhen: (previous, current) =>
          current.submitted && !previous.submitted,
      listener: (context, state) {
        final messenger = ScaffoldMessenger.of(context);
        Navigator.of(context).pop();
        messenger.showSnackBar(SnackBar(content: Text(l10n.reportSuccess)));
      },
      builder: (context, state) {
        return PopScope(
          canPop: !state.isSubmitting,
          child: AlertDialog(
            title: Text(_title(l10n)),
            content: SingleChildScrollView(
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.reportReasonLabel,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _ReasonChip(
                          label: l10n.reportReasonSpam,
                          value: 'spam',
                          selected: _reason,
                          onSelected: _selectReason,
                        ),
                        _ReasonChip(
                          label: l10n.reportReasonProhibited,
                          value: 'prohibited',
                          selected: _reason,
                          onSelected: _selectReason,
                        ),
                        _ReasonChip(
                          label: l10n.reportReasonFraud,
                          value: 'fraud',
                          selected: _reason,
                          onSelected: _selectReason,
                        ),
                        _ReasonChip(
                          label: l10n.reportReasonOffensive,
                          value: 'offensive',
                          selected: _reason,
                          onSelected: _selectReason,
                        ),
                        _ReasonChip(
                          label: l10n.reportReasonOther,
                          value: 'other',
                          selected: _reason,
                          onSelected: _selectReason,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _detailsController,
                      enabled: !state.isSubmitting,
                      maxLines: 3,
                      minLines: 2,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        labelText: l10n.reportDetailsLabel,
                        hintText: l10n.reportDetailsHint,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    if (state.errorKey != null) ...[
                      const SizedBox(height: 12),
                      SelectableText(
                        messageForErrorKey(l10n, state.errorKey),
                        style: const TextStyle(color: Colors.red),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: state.isSubmitting
                    ? null
                    : () => Navigator.of(context).pop(),
                child: Text(l10n.cancelButtonLabel),
              ),
              FilledButton(
                onPressed: state.isSubmitting
                    ? null
                    : () => context.read<ReportCubit>().submit(
                        targetType: widget.targetType.value,
                        targetId: widget.targetId,
                        reason: _reason,
                        details: _detailsController.text,
                      ),
                child: state.isSubmitting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.reportSubmitButton),
              ),
            ],
          ),
        );
      },
    );
  }

  String _title(AppLocalizations l10n) {
    return switch (widget.targetType) {
      ReportTargetType.listing => l10n.reportDialogTitleListing,
      ReportTargetType.user => l10n.reportDialogTitleUser,
      ReportTargetType.message => l10n.reportDialogTitleMessage,
    };
  }

  void _selectReason(String value) {
    if (_reason == value) return;
    setState(() => _reason = value);
  }
}

class _ReasonChip extends StatelessWidget {
  const _ReasonChip({
    required this.label,
    required this.value,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final String value;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected == value,
      onSelected: (_) => onSelected(value),
    );
  }
}
