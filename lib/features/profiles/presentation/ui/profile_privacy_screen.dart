import 'package:flutter/material.dart';

import '../../../../l10n/l10n.dart';
import 'widgets/profile_surface.dart';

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

    return ProfileContentScaffold(
      title: l10n.profilePrivacy,
      children: [
        Text(
          l10n.profilePrivacyIntro,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 15,
            height: 1.55,
          ),
        ),
        for (final section in sections)
          _PrivacySection(title: section.title, body: section.body),
      ],
    );
  }
}

class _PrivacySection extends StatelessWidget {
  const _PrivacySection({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: ProfileCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              body,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
