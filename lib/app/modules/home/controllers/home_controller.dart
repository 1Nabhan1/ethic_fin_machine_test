import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import '../../../data/services/api_service.dart';
import '../../../data/models/github_user_model.dart';
import '../../../routes/app_pages.dart';

class HomeController extends GetxController {
  final ApiService apiService;
  final _storage = GetStorage();
  static const _historyKey = 'search_history';

  HomeController({required this.apiService});

  final searchController = TextEditingController();
  final searchQuery = ''.obs;
  final user = Rxn<GithubUser>();
  final recentSearches = <GithubUser>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadHistory();
    // Debounce search: triggers searchUser only after 500ms of inactivity
    debounce(searchQuery, (_) => searchUser(), time: const Duration(milliseconds: 500));
  }

  void _loadHistory() {
    final storedData = _storage.read<List>(_historyKey);
    if (storedData != null) {
      recentSearches.assignAll(
        storedData.map((e) => GithubUser.fromJson(e)).toList(),
      );
    }
  }

  void _saveToHistory(GithubUser newUser) {
    // Remove if already exists to move it to top
    recentSearches.removeWhere((e) => e.login == newUser.login);
    
    // Add to top
    recentSearches.insert(0, newUser);
    
    // Limit to 5
    if (recentSearches.length > 5) {
      recentSearches.removeLast();
    }
    
    // Persist
    _storage.write(_historyKey, recentSearches.map((e) => e.toJson()).toList());
  }

  void selectRecentUser(GithubUser selectedUser) {
    _saveToHistory(selectedUser);
    Get.toNamed(Routes.DETAILS, arguments: selectedUser.login);
  }

  void searchUser() async {
    final username = searchQuery.value.trim();
    if (username.isEmpty) {
      user.value = null;
      errorMessage.value = '';
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';
    user.value = null;

    try {
      final result = await apiService.fetchUser(username);
      if (result != null) {
        user.value = result;
        _saveToHistory(result);
      } else {
        errorMessage.value = 'User not found';
      }
    } catch (e) {
      errorMessage.value = 'An error occurred';
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
