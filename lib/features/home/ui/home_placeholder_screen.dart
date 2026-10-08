import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/paywall/presentation/paywall_presenter.dart';
import '../../../app/session/presentation/cubit/session_cubit.dart';
import '../../../core/config/revenuecat_config.dart';
import '../../../core/di/injection.dart';
import '../../../l10n/l10n.dart';

class HomePlaceholderScreen extends StatelessWidget {
  const HomePlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.homePlaceholderAppBarTitle)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: BlocBuilder<SessionCubit, SessionState>(
                builder: (context, session) {
                  final isPro = session.isProOrNull;
                  final statusLabel = switch (isPro) {
                    true => l10n.proLabel,
                    false => l10n.freeLabel,
                    null => l10n.loadingLabel,
                  };

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.home_rounded,
                        size: 64,
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        l10n.homePlaceholderTitle,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.homePlaceholderBody,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.outline,
                        ),
                      ),
                      const SizedBox(height: 28),
                      Text(
                        l10n.homePlaceholderStatus(statusLabel),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 24),
                      if (isPro == true)
                        FilledButton.icon(
                          onPressed: null,
                          icon: const Icon(Icons.workspace_premium_rounded),
                          label: Text(l10n.proActiveButtonLabel),
                        )
                      else if (isPro == false)
                        FilledButton.icon(
                          onPressed: () => _openPaywall(context),
                          icon: const Icon(Icons.workspace_premium_rounded),
                          label: Text(l10n.upgradeToProButtonLabel),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openPaywall(BuildContext context) async {
    final l10n = context.l10n;

    if (!RevenueCatConfig.isEnabled) {
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.revenueCatDisconnectedTitle),
          content: Text(l10n.homeRevenueCatKeysMissingBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.closeButtonLabel),
            ),
          ],
        ),
      );
      return;
    }

    final result = await getIt<PaywallPresenter>().presentIfNeeded(
      context: context,
    );
    if (!context.mounted) return;

    if (result == PaywallPresentationResult.purchased ||
        result == PaywallPresentationResult.restored ||
        result == PaywallPresentationResult.notPresented) {
      await context.read<SessionCubit>().refresh();
      return;
    }

    if (result == PaywallPresentationResult.error) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.errorPurchase)));
      return;
    }

    if (result == PaywallPresentationResult.identityNotReady) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.errorPurchaseIdentityNotReady)),
      );
    }
  }
}
