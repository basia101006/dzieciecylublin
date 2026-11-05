import 'package:flutter/material.dart';

import '../../../../l10n/l10n.dart';

class ProfileTermsScreen extends StatelessWidget {
  const ProfileTermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final sections = [
      (
        title: l10n.profileTermsAccountTitle,
        body: l10n.profileTermsAccountBody,
      ),
      (
        title: l10n.profileTermsListingsTitle,
        body: l10n.profileTermsListingsBody,
      ),
      (
        title: l10n.profileTermsProhibitedTitle,
        body: l10n.profileTermsProhibitedBody,
      ),
      (title: l10n.profileTermsPickupTitle, body: l10n.profileTermsPickupBody),
      (title: l10n.profileTermsSafetyTitle, body: l10n.profileTermsSafetyBody),
      (
        title: l10n.profileTermsContentTitle,
        body: l10n.profileTermsContentBody,
      ),
      (
        title: l10n.profileTermsLiabilityTitle,
        body: l10n.profileTermsLiabilityBody,
      ),
      (
        title: l10n.profileTermsChangesTitle,
        body: l10n.profileTermsChangesBody,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profileTerms)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.profileTermsIntro,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  for (final section in sections)
                    _TermsSection(title: section.title, body: section.body),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TermsSection extends StatelessWidget {
  const _TermsSection({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(body, style: theme.textTheme.bodyLarge),
        ],
      ),
    );
  }
}
