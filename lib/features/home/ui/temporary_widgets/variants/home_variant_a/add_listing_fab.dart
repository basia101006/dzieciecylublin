import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AddListingFAB extends StatefulWidget {
  const AddListingFAB({
    super.key,
    required this.onPressed,
    this.tooltip = 'Dodaj ogłoszenie',
  });

  final VoidCallback onPressed;
  final String tooltip;

  @override
  State<AddListingFAB> createState() => _AddListingFABState();
}

class _AddListingFABState extends State<AddListingFAB>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
    _controller.forward();
    HapticFeedback.heavyImpact();
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    _controller.reverse();
    widget.onPressed();
  }

  void _onTapCancel() {
    setState(() => _isPressed = false);
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: FloatingActionButton(
            onPressed: null,
            onLongPress: null,
            tooltip: widget.tooltip,
            child: GestureDetector(
              onTapDown: _onTapDown,
              onTapUp: _onTapUp,
              onTapCancel: _onTapCancel,
              child: child!,
            ),
          ),
        );
      },
      child: const Icon(Icons.add, size: 28),
    );
  }
}

class _HapticFeedback {
  static void heavyImpact() {
    HapticFeedback.heavyImpact();
  }

  static void mediumImpact() {
    HapticFeedback.mediumImpact();
  }

  static void lightImpact() {
    HapticFeedback.lightImpact();
  }

  static void selectionClick() {
    HapticFeedback.selectionClick();
  }
}