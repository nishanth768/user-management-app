import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/user_api_service.dart';

class UserProvider extends ChangeNotifier {
  final UserApiService apiService;

  UserProvider({required this.apiService});

  List<UserModel> _users = [];
  List<UserModel> _filteredUsers = [];
  bool _isLoading = false;
  bool _isSubmitting = false;
  String? _errorMessage;
  String _searchQuery = '';

  List<UserModel> get users => _users;
  List<UserModel> get filteredUsers => _filteredUsers;
  bool get isLoading => _isLoading;
  bool get isSubmitting => _isSubmitting;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;

  String get userCountText {
    if (_isLoading && _users.isEmpty) {
      return 'Loading users...';
    }
    if (_errorMessage != null && _users.isEmpty) {
      return 'Could not load users';
    }
    final total = _users.length;
    final label = total == 1 ? 'user' : 'users';
    if (_searchQuery.trim().isNotEmpty) {
      return '${_filteredUsers.length} of $total $label';
    }
    return '$total $label';
  }

  void _updateFilteredUsers() {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) {
      _filteredUsers = List.from(_users);
    } else {
      _filteredUsers = _users.where((user) {
        return user.name.toLowerCase().contains(query) ||
            user.email.toLowerCase().contains(query);
      }).toList();
    }
  }

  Future<void> loadUsers() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _users = await apiService.fetchUsers();
      _updateFilteredUsers();
    } catch (e) {
      _errorMessage = 'Check your connection and try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    _updateFilteredUsers();
    notifyListeners();
  }

  void clearSearch() {
    if (_searchQuery.isEmpty) return;
    _searchQuery = '';
    _updateFilteredUsers();
    notifyListeners();
  }

  Future<bool> createUser({
    required String name,
    required String email,
    required String phone,
  }) async {
    _isSubmitting = true;
    notifyListeners();

    try {
      var newUser = await apiService.addUser(
        name: name,
        email: email,
        phone: phone,
      );

      final idExists = _users.any((u) => u.id == newUser.id);
      if (idExists) {
        newUser = UserModel(
          id: 100 + _users.length,
          name: newUser.name,
          email: newUser.email,
          phone: newUser.phone,
          website: newUser.website,
          address: newUser.address,
          isNew: true,
        );
      }

      _users.insert(0, newUser);
      _updateFilteredUsers();
      _isSubmitting = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isSubmitting = false;
      notifyListeners();
      return false;
    }
  }
}
