import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../theme/app_colors.dart';

class UserAvatar extends StatelessWidget {
  final UserModel user;
  final double size;
  final double fontSize;

  const UserAvatar({
    super.key,
    required this.user,
    this.size = 44,
    this.fontSize = 15,
  });

  @override
  Widget build(BuildContext context) {
    final index = user.isNew ? 1 : (user.id - 1).abs() % AppColors.avatarBgColors.length;
    final bgColor = AppColors.avatarBgColors[index];
    final textColor = AppColors.avatarTextColors[index];

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        user.initials,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }
}
