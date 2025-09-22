import 'package:flutter/material.dart';
import '../utils/constants.dart';

class EmptyState extends StatelessWidget {
  final String message;
  final IconData icon;
  final String? actionText;
  final VoidCallback? onAction;

  const EmptyState({
    super.key,
    required this.message,
    required this.icon,
    this.actionText,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingLarge),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color: Colors.grey[400]),
            const SizedBox(height: AppConstants.spacingLarge),
            Text(
              message,
              style: AppConstants.titleMedium.copyWith(color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            if (actionText != null && onAction != null) ...[
              const SizedBox(height: AppConstants.spacingLarge),
              NeubrutalismButton(
                text: actionText!,
                onPressed: onAction!,
                backgroundColor: AppConstants.primaryColor,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class NeubrutalismButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final double? width;
  final double? height;

  const NeubrutalismButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.backgroundColor,
    this.width,
    this.height,
  });

  @override
  State<NeubrutalismButton> createState() => _NeubrutalismButtonState();
}

class _NeubrutalismButtonState extends State<NeubrutalismButton> {
  bool isTapped = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapUp: (_) {
        setState(() {
          isTapped = false;
        });
      },
      onTapDown: (_) {
        setState(() {
          isTapped = true;
        });
      },
      onTapCancel: () => setState(() => isTapped = false),
      onTap: widget.onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        transform: isTapped
            ? (Matrix4.translationValues(4, 4, 0))
            : Matrix4.identity(),
        height: widget.height ?? 50,
        width: widget.width ?? 150,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(15),
            bottomLeft: Radius.circular(15),
          ),
          color: widget.backgroundColor,
          boxShadow: [
            isTapped == false
                ? const BoxShadow(color: Colors.black, offset: Offset(4, 4))
                : const BoxShadow(
                    color: Colors.black,
                    offset: Offset(0.5, 0.5),
                  ),
          ],
          border: Border.all(color: Colors.black, width: 2),
        ),
        child: Center(
          child: Text(
            widget.text,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
