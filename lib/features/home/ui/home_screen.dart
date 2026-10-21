import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: _SwipeCard(),
      ),
    );
  }
}

class _SwipeCard extends StatelessWidget {
  static const _kText = 'Przeciągnij w lewo lub w prawo';
  static const _kFontSize = 18.0;
  static const _kFontWeight = FontWeight.w500;
  static const _kTextColor = Color(0xFF5D4037FF);
  static const _kBackgroundColor = Color(0xFFF8F0FF);
  static const _kCardRadius = 12.0;
  static const _kBoxShadowColor = Colors.black;
  static const _kBoxShadowBlurRadius = 8.0;
  static const _kBoxShadowOffset = Offset(0, 4);
  static const _kAnimationDuration = Duration(milliseconds: 200);
  static const _kAnimationCurve = Curves.easeInOut;

  const _SwipeCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: const Key('swipe_card'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        // Logika odrzucenia - pokaz kolejna ofertę
      },
      background: _buildBackground(),
      child: _buildAnimatedContainer(),
    );
  }

  Widget _buildBackground() {
    return Container(
      color: Colors.red,
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20),
      child: const Icon(Icons.close, color: Colors.white, size: 30),
    );
  }

  Widget _buildAnimatedContainer() {
    return AnimatedContainer(
      duration: _kAnimationDuration,
      curve: _kAnimationCurve,
      width: 320,
      height: 400,
      decoration: BoxDecoration(
        color: _kBackgroundColor,
        borderRadius: BorderRadius.circular(_kCardRadius),
        boxShadow: [
          BoxShadow(
            color: _kBoxShadowColor.withValues(alpha: 0.1),
            blurRadius: _kBoxShadowBlurRadius,
            offset: _kBoxShadowOffset,
          ),
        ],
      ),
      child: Center(
        child: Text(
          _kText,
          style: TextStyle(
            fontSize: _kFontSize,
            fontWeight: _kFontWeight,
            color: _kTextColor,
          ),
        ),
      ),
    );
  }
}