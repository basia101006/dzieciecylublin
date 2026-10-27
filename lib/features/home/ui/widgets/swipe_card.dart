import 'package:flutter/material.dart';

class SwipeCard extends StatelessWidget {
  final String title;
  final String description;
  final String price;
  final String status; // 'available', 'reserved', 'donated'
  final VoidCallback? onSwipeLeft;
  final VoidCallback? onSwipeRight;
  final VoidCallback? onTap;

  const SwipeCard({
    super.key,
    required this.title,
    required this.description,
    required this.price,
    required this.status,
    this.onSwipeLeft,
    this.onSwipeRight,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color statusColor;
    final String statusText;
    
    switch (status) {
      case 'available':
        statusColor = Color(0xFF4CAF50);
        statusText = 'Dostępna';
        break;
      case 'reserved':
        statusColor = Color(0xFFFFC107);
        statusText = 'Zarezerwowana';
        break;
      case 'donated':
        statusColor = Color(0xFF9C27B0);
        statusText = 'Oddana';
        break;
      default:
        statusColor = Color(0xFF757575);
        statusText = 'Nieznany';
    }

    return GestureDetector(
      onTap: onTap,
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity! > 500) {
          onSwipeRight?.call();
        } else if (details.primaryVelocity! < -500) {
          onSwipeLeft?.call();
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        height: 200,
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '1 z 10',
                  style: const TextStyle(
                    color: Color(0xFF757575),
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.favorite_border, color: Color(0xFF757575)),
                  onPressed: () => debugPrint('Save favorite'),
                ),
              ],
            ),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF212121),
                fontSize: 20,
                fontWeight: FontWeight.w600,
                height: 1.2,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(
                color: Color(0xFF757575),
                fontSize: 14,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  price,
                  style: const TextStyle(
                    color: Color(0xFF757575),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: statusColor, width: 1),
                  ),
                  child: Text(
                    statusText,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}