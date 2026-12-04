import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'app_card.dart';

class UserListLoadingView extends StatelessWidget {
  const UserListLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: List.generate(5, (index) {
          return Column(
            children: [
              if (index > 0)
                const Divider(height: 1, thickness: 1, color: AppColors.line),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        color: AppColors.skeleton,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 72),
                            child: Container(
                              height: 12,
                              decoration: BoxDecoration(
                                color: AppColors.skeleton,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Padding(
                            padding: const EdgeInsets.only(right: 24),
                            child: Container(
                              height: 10,
                              decoration: BoxDecoration(
                                color: AppColors.skeleton,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class UserListErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  final String message;

  const UserListErrorView({
    super.key,
    required this.onRetry,
    this.message = 'Check your connection and try again.',
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: AppColors.errorTint,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.error_outline_rounded,
              color: AppColors.error,
              size: 24,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Could not load users',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            style: AppTextStyles.subtitle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: onRetry,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Retry', style: AppTextStyles.button),
          ),
        ],
      ),
    );
  }
}

class UserListEmptyView extends StatelessWidget {
  final bool isSearching;

  const UserListEmptyView({
    super.key,
    this.isSearching = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: AppColors.primaryTint,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isSearching ? Icons.search_rounded : Icons.people_outline_rounded,
              color: AppColors.primary,
              size: 24,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            isSearching ? 'No users found' : 'No users available',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            isSearching
                ? 'Try a different name or email.'
                : 'Tap Add user to create a new user.',
            style: AppTextStyles.subtitle,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
