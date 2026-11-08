import 'package:flutter/material.dart';

import '../../../../l10n/l10n.dart';

class ProfilePrivacyScreen extends StatelessWidget {
  const ProfilePrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final sections = [
      (title: l10n.profilePrivacyDataTitle, body: l10n.profilePrivacyDataBody),
      (
        title: l10n.profilePrivacyPurposeTitle,
        body: l10n.profilePrivacyPurposeBody,
      ),
      (
        title: l10n.profilePrivacyStorageTitle,
        body: l10n.profilePrivacyStorageBody,
      ),
      (
        title: l10n.profilePrivacySharingTitle,
        body: l10n.profilePrivacySharingBody,
      ),
      (
        title: l10n.profilePrivacyRightsTitle,
        body: l10n.profilePrivacyRightsBody,
      ),
      (
        title: l10n.profilePrivacySecurityTitle,
        body: l10n.profilePrivacySecurityBody,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profilePrivacy)),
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
                    l10n.profilePrivacyIntro,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  for (final section in sections)
                    _PrivacySection(title: section.title, body: section.body),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PrivacySection extends StatelessWidget {
  const _PrivacySection({required this.title, required this.body});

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
