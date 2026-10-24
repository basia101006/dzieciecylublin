import 'package:flutter/material.dart';

class SwipeControls extends StatelessWidget {
  final VoidCallback? onSwipeLeft;
  final VoidCallback? onSwipeRight;

  const SwipeControls({
    super.key,
    this.onSwipeLeft,
    this.onSwipeRight,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _SwipeButton(
          icon: Icons.arrow_back,
          color: Colors.green,
          onTap: onSwipeLeft,
          label: 'Oddaj',
        ),
        const SizedBox(width: 32),
        _SwipeButton(
          icon: Icons.arrow_forward,
          color: Colors.orange,
          onTap: onSwipeRight,
          label: 'Weź',
        ),
      ],
    );
  }
}

class _SwipeButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;
  final String label;

  const _SwipeButton({
    required this.icon,
    required this.color,
    required this.onTap,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Icon(
                icon,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}