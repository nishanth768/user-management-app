import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/app_back_button.dart';
import '../widgets/app_card.dart';
import '../widgets/user_avatar.dart';
import '../widgets/user_detail_row.dart';

class UserDetailsScreen extends StatelessWidget {
  final UserModel user;

  const UserDetailsScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final address = user.address?.fullAddress ?? '';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: AppBackButton(),
              ),
              const SizedBox(height: 20),
              Center(
                child: UserAvatar(user: user, size: 84, fontSize: 28),
              ),
              const SizedBox(height: 16),
              Text(
                user.name,
                style: AppTextStyles.detailName,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                user.email,
                style: AppTextStyles.subtitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              AppCard(
                child: Column(
                  children: [
                    UserDetailRow(
                      icon: Icons.phone_outlined,
                      label: 'Phone',
                      value: user.phone.isNotEmpty ? user.phone : 'Not provided',
                      isMuted: user.phone.isEmpty,
                    ),
                    const Divider(height: 1, thickness: 1, color: AppColors.line),
                    UserDetailRow(
                      icon: Icons.language_rounded,
                      label: 'Website',
                      value: user.website.isNotEmpty
                          ? user.website
                          : 'Not provided',
                      isMuted: user.website.isEmpty,
                    ),
                    const Divider(height: 1, thickness: 1, color: AppColors.line),
                    UserDetailRow(
                      icon: Icons.location_on_outlined,
                      label: 'Address',
                      value: address.isNotEmpty ? address : 'Not provided',
                      isMuted: address.isEmpty,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
