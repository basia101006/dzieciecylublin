import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const profileAccent = Color(0xFF2196F3);
const profileBackground = Color(0xFFF7F8FA);
const profileCardRadius = 24.0;
const profilePillRadius = 32.0;

/// Shared canvas for profile content screens. Matches the light grey content
/// background and 20 px page padding used across the marketplace.
class ProfileContentScaffold extends StatelessWidget {
  const ProfileContentScaffold({
    required this.title,
    required this.children,
    this.maxWidth = 520,
    super.key,
  });

  final String title;
  final List<Widget> children;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: profileBackground,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// White rounded surface used for profile headers, forms and info sections.
class ProfileCard extends StatelessWidget {
  const ProfileCard({
    required this.child,
    this.padding = const EdgeInsets.all(20),
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(profileCardRadius),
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

/// Inline profile error, selectable so the user can copy the message.
class ProfileInlineError extends StatelessWidget {
  const ProfileInlineError({
    required this.message,
    this.textAlign = TextAlign.start,
    super.key,
  });

  final String message;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBEE),
        borderRadius: BorderRadius.circular(16),
      ),
      child: SelectableText(
        message,
        textAlign: textAlign,
        style: TextStyle(
          color: Theme.of(context).colorScheme.error,
          fontSize: 14,
          height: 1.35,
        ),
      ),
    );
  }
}

/// Warning block for account-wide consequences (Pro protection, deletion).
/// Uses error colors because the copy describes irreversible or risky effects.
class ProfileWarningCard extends StatelessWidget {
  const ProfileWarningCard({
    required this.body,
    this.title,
    this.icon = Icons.warning_amber_rounded,
    this.selectable = false,
    super.key,
  });

  final String body;
  final String? title;
  final IconData icon;
  final bool selectable;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = TextStyle(
      color: colors.onErrorContainer,
      fontSize: 14,
      height: 1.4,
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.errorContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: colors.onErrorContainer, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null) ...[
                  Text(
                    title!,
                    style: TextStyle(
                      color: colors.onErrorContainer,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                ],
                if (selectable)
                  SelectableText(body, style: textStyle)
                else
                  Text(body, style: textStyle),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum ProfileActionTone { primary, secondary, destructive }

/// Full-width 56 px pill action. Primary and destructive are filled, secondary
/// is outlined on white so it stays subordinate to the screen's main CTA.
class ProfileActionButton extends StatelessWidget {
  const ProfileActionButton({
    required this.label,
    required this.onPressed,
    this.tone = ProfileActionTone.primary,
    this.icon,
    this.isLoading = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final ProfileActionTone tone;
  final IconData? icon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isFilled = tone != ProfileActionTone.secondary;
    final background = switch (tone) {
      ProfileActionTone.primary => profileAccent,
      ProfileActionTone.destructive => colors.error,
      ProfileActionTone.secondary => Colors.white,
    };
    final foreground = switch (tone) {
      ProfileActionTone.secondary => Colors.black87,
      _ => Colors.white,
    };
    final child = _ButtonContent(
      label: label,
      icon: icon,
      isLoading: isLoading,
      color: foreground,
      spinnerColor: foreground,
    );

    return SizedBox(
      height: 56,
      child: isFilled
          ? FilledButton(
              onPressed: isLoading || onPressed == null
                  ? null
                  : () {
                      HapticFeedback.mediumImpact();
                      onPressed!();
                    },
              style: FilledButton.styleFrom(
                backgroundColor: background,
                foregroundColor: foreground,
                disabledBackgroundColor: background.withValues(alpha: 0.35),
                disabledForegroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(profilePillRadius),
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: child,
            )
          : OutlinedButton(
              onPressed: isLoading ? null : onPressed,
              style: OutlinedButton.styleFrom(
                backgroundColor: background,
                foregroundColor: foreground,
                side: const BorderSide(color: Color(0x1F000000)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(profilePillRadius),
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: child,
            ),
    );
  }
}

class _ButtonContent extends StatelessWidget {
  const _ButtonContent({
    required this.label,
    required this.icon,
    required this.isLoading,
    required this.color,
    required this.spinnerColor,
  });

  final String label;
  final IconData? icon;
  final bool isLoading;
  final Color color;
  final Color spinnerColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isLoading)
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              color: spinnerColor,
              strokeWidth: 2,
            ),
          )
        else if (icon != null)
          Icon(icon, size: 20, color: color),
        if (isLoading || icon != null) const SizedBox(width: 8),
        Flexible(
          child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}

/// Pill field matching the auth forms: light fill, no border, blue focus ring.
InputDecoration profileInputDecoration({
  String? label,
  String? hint,
  String? helperText,
  bool alignLabelWithHint = false,
}) {
  return InputDecoration(
    labelText: label,
    hintText: hint,
    helperText: helperText,
    helperMaxLines: 3,
    alignLabelWithHint: alignLabelWithHint,
    labelStyle: const TextStyle(color: Colors.grey, fontSize: 15),
    hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
    helperStyle: const TextStyle(color: Colors.grey, fontSize: 12),
    filled: true,
    fillColor: profileBackground,
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(28),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(28),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(28),
      borderSide: const BorderSide(color: profileAccent, width: 1.5),
    ),
    disabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(28),
      borderSide: BorderSide.none,
    ),
  );
}

class ProfileTextField extends StatelessWidget {
  const ProfileTextField({
    required this.controller,
    required this.label,
    this.enabled = true,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.maxLines = 1,
    this.hint,
    this.onSubmitted,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final bool enabled;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final int maxLines;
  final String? hint;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      enabled: enabled,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
      textInputAction: textInputAction,
      maxLines: maxLines,
      onSubmitted: onSubmitted,
      style: const TextStyle(color: Colors.black87, fontSize: 16),
      decoration: profileInputDecoration(
        label: label,
        hint: hint,
        alignLabelWithHint: maxLines > 1,
      ),
    );
  }
}

/// Selected chips use the accent fill but no checkmark; the fill itself is the
/// selected feedback, keeping the primary CTA visually dominant.
class ProfileChoiceChip extends StatelessWidget {
  const ProfileChoiceChip({
    required this.label,
    required this.selected,
    required this.onSelected,
    this.isEnabled = true,
    this.isEmoji = false,
    super.key,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;
  final bool isEnabled;
  final bool isEmoji;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      showCheckmark: false,
      onSelected: isEnabled ? onSelected : null,
      backgroundColor: Colors.white,
      selectedColor: profileAccent,
      side: BorderSide(
        color: selected ? profileAccent : const Color(0x1F000000),
      ),
      shape: const StadiumBorder(),
      labelStyle: TextStyle(
        color: selected ? Colors.white : Colors.black87,
        fontSize: isEmoji ? 22 : 14,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
