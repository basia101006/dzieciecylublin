import 'package:flutter/material.dart';

import '../../../../l10n/l10n.dart';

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

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profileHelp)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.profileHelpIntro,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 16),
                  for (final faq in faqs)
                    _FaqTile(question: faq.question, answer: faq.answer),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  const _FaqTile({required this.question, required this.answer});

  final String question;
  final String answer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        elevation: 0,
        color: theme.colorScheme.surfaceContainerHighest,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: ExpansionTile(
          title: Text(question, style: theme.textTheme.titleMedium),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [Text(answer, style: theme.textTheme.bodyLarge)],
        ),
      ),
    );
  }
}
