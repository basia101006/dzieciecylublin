import 'package:flutter/material.dart';

/// Shared auth surfaces follow the content-screen palette from DESIGN.md:
/// light grey canvas, white cards, one blue accent.
const authAccent = Color(0xFF2196F3);
const authBackground = Color(0xFFF7F8FA);
const authCardRadius = 24.0;
const authPillRadius = 32.0;

/// Keeps every auth screen on the same canvas, spacing and keyboard rules.
/// The scroll view dismisses the keyboard on drag and [SafeArea] protects
/// fields from notches and the on-screen keyboard.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    required this.appBarTitle,
    required this.children,
    super.key,
  });

  final String appBarTitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: authBackground,
        appBar: AppBar(
          title: Text(appBarTitle),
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
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Brand mark plus the screen's headline and supporting copy. Using the app
/// icon keeps auth visually tied to the store listing.
class AuthHeader extends StatelessWidget {
  const AuthHeader({required this.title, required this.body, super.key});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 72,
          height: 72,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Color(0x11000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Image.asset('assets/images/store/icon.png'),
        ),
        const SizedBox(height: 24),
        Text(
          title,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 26,
            fontWeight: FontWeight.w700,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          body,
          style: const TextStyle(color: Colors.grey, fontSize: 15, height: 1.4),
        ),
      ],
    );
  }
}
