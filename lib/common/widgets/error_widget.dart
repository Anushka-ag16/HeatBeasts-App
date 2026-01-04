import 'package:flutter/material.dart';
import 'package:heatbeasts/config/theme/app_colors.dart';

/// Error display widget with retry option
class AppErrorWidget extends StatelessWidget {
  final String? title;
  final String message;
  final VoidCallback? onRetry;
  final IconData icon;
  final double iconSize;

  const AppErrorWidget({
    super.key,
    this.title,
    required this.message,
    this.onRetry,
    this.icon = Icons.error_outline,
    this.iconSize = 64,
  });

  /// Network error variant
  factory AppErrorWidget.network({
    String? message,
    VoidCallback? onRetry,
  }) {
    return AppErrorWidget(
      title: 'No Connection',
      message: message ?? 'Please check your internet connection and try again.',
      icon: Icons.wifi_off,
      onRetry: onRetry,
    );
  }

  /// Server error variant
  factory AppErrorWidget.server({
    String? message,
    VoidCallback? onRetry,
  }) {
    return AppErrorWidget(
      title: 'Server Error',
      message: message ?? 'Something went wrong. Please try again later.',
      icon: Icons.cloud_off,
      onRetry: onRetry,
    );
  }

  /// Empty state variant
  factory AppErrorWidget.empty({
    String? title,
    String? message,
    IconData? icon,
  }) {
    return AppErrorWidget(
      title: title ?? 'Nothing Here',
      message: message ?? 'No data available.',
      icon: icon ?? Icons.inbox_outlined,
    );
  }

  /// Not found variant
  factory AppErrorWidget.notFound({
    String? message,
    VoidCallback? onRetry,
  }) {
    return AppErrorWidget(
      title: 'Not Found',
      message: message ?? 'The content you\'re looking for doesn\'t exist.',
      icon: Icons.search_off,
      onRetry: onRetry,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: iconSize,
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
            const SizedBox(height: 16),
            if (title != null)
              Text(
                title!,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? AppColors.darkTextPrimary
                      : AppColors.lightTextPrimary,
                ),
                textAlign: TextAlign.center,
              ),
            if (title != null) const SizedBox(height: 8),
            Text(
              message,
              style: TextStyle(
                fontSize: 14,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      isDark ? AppColors.primaryDark : AppColors.primary,
                  foregroundColor: isDark ? Colors.black : Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
