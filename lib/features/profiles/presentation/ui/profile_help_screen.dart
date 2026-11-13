import 'package:flutter/material.dart';

import '../../../../l10n/l10n.dart';
import 'widgets/profile_surface.dart';

class ProfileHelpScreen extends StatelessWidget {
  const ProfileHelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final faqs = [
      (
        question: l10n.profileHelpAddListingQuestion,
        answer: l10n.profileHelpAddListingAnswer,
      ),
      (
        question: l10n.profileHelpSectionsQuestion,
        answer: l10n.profileHelpSectionsAnswer,
      ),
      (
        question: l10n.profileHelpFiltersQuestion,
        answer: l10n.profileHelpFiltersAnswer,
      ),
      (
        question: l10n.profileHelpContactQuestion,
        answer: l10n.profileHelpContactAnswer,
      ),
      (
        question: l10n.profileHelpWatchQuestion,
        answer: l10n.profileHelpWatchAnswer,
      ),
      (
        question: l10n.profileHelpProfileQuestion,
        answer: l10n.profileHelpProfileAnswer,
      ),
      (
        question: l10n.profileHelpReportQuestion,
        answer: l10n.profileHelpReportAnswer,
      ),
    ];

    return ProfileContentScaffold(
      title: l10n.profileHelp,
      children: [
        Text(
          l10n.profileHelpIntro,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 15,
            height: 1.55,
          ),
        ),
        const SizedBox(height: 12),
        for (final faq in faqs)
          _FaqTile(question: faq.question, answer: faq.answer),
      ],
    );
  }
}

class _FaqTile extends StatelessWidget {
  const _FaqTile({required this.question, required this.answer});

  final String question;
  final String answer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ProfileCard(
        padding: EdgeInsets.zero,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(profileCardRadius),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(horizontal: 20),
            childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            title: Text(
              question,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            children: [
              Text(
                answer,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
