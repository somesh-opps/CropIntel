// lib/features/chat/widgets/online_badge.dart
// Green circle overlaid on bottom-right of an avatar

import 'package:material_ui/material_ui.dart';

const Color kOnlineDot = Color(0xFF4CAF50);

class OnlineBadge extends StatelessWidget {
  final Widget child;
  final bool isOnline;
  final double size;

  const OnlineBadge({
    super.key,
    required this.child,
    this.isOnline = false,
    this.size = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isOnline)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: kOnlineDot,
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF0A0A0F),
                  width: 2,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
