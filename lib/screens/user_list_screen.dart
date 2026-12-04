import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/user_model.dart';
import '../providers/user_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/app_snackbar.dart';
import '../widgets/user_list_card.dart';
import '../widgets/user_search_field.dart';
import '../widgets/user_state_views.dart';
import 'add_user_screen.dart';
import 'user_details_screen.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserProvider>().loadUsers();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openDetails(UserModel user) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => UserDetailsScreen(user: user)),
    );
  }

  Future<void> _openAddUser() async {
    final added = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const AddUserScreen()),
    );

    if (added == true && mounted) {
      _searchController.clear();
      context.read<UserProvider>().clearSearch();
      AppSnackBar.showSuccess(context, 'User added successfully');
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<UserProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: provider.loadUsers,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 96),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Users', style: AppTextStyles.title),
                const SizedBox(height: 2),
                Selector<UserProvider, String>(
                  selector: (context, userProvider) =>
                      userProvider.userCountText,
                  builder: (context, countText, child) {
                    return Text(countText, style: AppTextStyles.subtitle);
                  },
                ),
                const SizedBox(height: 16),
                UserSearchField(
                  controller: _searchController,
                  onChanged: provider.setSearchQuery,
                ),
                const SizedBox(height: 16),
                Consumer<UserProvider>(
                  builder: (context, userProvider, child) {
                    return _buildUserListBody(userProvider);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddUser,
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        shape: const StadiumBorder(),
        icon: const Icon(Icons.add_rounded, size: 20),
        label: const Text('Add user', style: AppTextStyles.button),
      ),
    );
  }

  Widget _buildUserListBody(UserProvider provider) {
    if (provider.isLoading && provider.users.isEmpty) {
      return const UserListLoadingView();
    }

    if (provider.errorMessage != null && provider.users.isEmpty) {
      return UserListErrorView(
        message: provider.errorMessage!,
        onRetry: provider.loadUsers,
      );
    }

    final users = provider.filteredUsers;
    if (users.isEmpty) {
      return UserListEmptyView(
        isSearching: provider.searchQuery.trim().isNotEmpty,
      );
    }

    return UserListCard(
      users: users,
      onUserTap: _openDetails,
    );
  }
}
