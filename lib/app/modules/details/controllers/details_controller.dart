import 'package:get/get.dart';
import '../../../data/services/api_service.dart';
import '../../../data/models/github_repo_model.dart';

enum SortType { stars, updated }

class DetailsController extends GetxController {
  final ApiService apiService;
  DetailsController({required this.apiService});

  final String username = Get.arguments;
  final repos = <GithubRepo>[].obs;
  final isLoading = true.obs;
  final sortType = SortType.stars.obs;

  @override
  void onInit() {
    fetchRepos();
    super.onInit();
  }

  void fetchRepos() async {
    isLoading.value = true;
    try {
      final result = await apiService.fetchRepos(username);
      repos.value = result;
      sortRepos();
    } finally {
      isLoading.value = false;
    }
  }

  void toggleSort() {
    sortType.value = sortType.value == SortType.stars ? SortType.updated : SortType.stars;
    sortRepos();
  }

  void sortRepos() {
    if (sortType.value == SortType.stars) {
      repos.sort((a, b) => b.stargazersCount.compareTo(a.stargazersCount));
    } else {
      repos.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    }
  }
}
