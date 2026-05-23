import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../constants/app_spacing.dart';
import '../constants/app_text_styles.dart';

class EmptyState extends StatelessWidget {
  final String title;
  final String description;
  final String lottieAsset;
  final VoidCallback? onAction;
  final String? actionLabel;

  const EmptyState({
    super.key,
    required this.title,
    required this.description,
    required this.lottieAsset,
    this.onAction,
    this.actionLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Assuming lottie files are in assets/lottie/
            // Lottie.asset(lottieAsset, height: 200),
            // For now, use an icon if lottie asset isn't available
            const Icon(Icons.inbox, size: 100, color: Colors.grey),
            const SizedBox(height: AppSpacing.l),
            Text(
              title,
              style: AppTextStyles.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.s),
            Text(
              description,
              style: AppTextStyles.bodyMedium.copyWith(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            if (onAction != null && actionLabel != null) ...[
              const SizedBox(height: AppSpacing.l),
              ElevatedButton(
                onPressed: onAction,
                child: Text(actionLabel!),
              )
            ]
          ],
        ),
      ),
    );
  }
}
