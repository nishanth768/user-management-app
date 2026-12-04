import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../theme/app_colors.dart';
import 'app_card.dart';
import 'user_list_item.dart';

class UserListCard extends StatelessWidget {
  final List<UserModel> users;
  final ValueChanged<UserModel> onUserTap;

  const UserListCard({
    super.key,
    required this.users,
    required this.onUserTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];
          return Column(
            key: ValueKey(user.id),
            children: [
              if (index > 0)
                const Divider(height: 1, thickness: 1, color: AppColors.line),
              UserListItem(
                user: user,
                onTap: () => onUserTap(user),
              ),
            ],
          );
        },
      ),
    );
  }
}
