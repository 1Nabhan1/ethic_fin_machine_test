import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../../../routes/app_pages.dart';
import '../../../core/values/app_colors.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.canvasSubtle,
      appBar: AppBar(
        title: const Text('GitHub Search'),
        backgroundColor: AppColors.canvasDefault,
      ),
      body: Column(
        children: [
          Container(
            color: AppColors.canvasDefault,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            child: TextField(
              controller: controller.searchController,
              onChanged: (value) => controller.searchQuery.value = value,
              decoration: InputDecoration(
                hintText: 'Search GitHub users...',
                prefixIcon: const Icon(Icons.search, color: AppColors.fgSubtle),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.arrow_forward),
                  color: AppColors.accentEmphasis,
                  onPressed: controller.searchUser,
                ),
              ),
              onSubmitted: (_) => controller.searchUser(),
            ),
          ),
          const Divider(),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.errorMessage.isNotEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, size: 48, color: AppColors.dangerEmphasis),
                      const SizedBox(height: 16),
                      Text(
                        controller.errorMessage.value,
                        style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.dangerEmphasis),
                      ),
                    ],
                  ),
                );
              }

              final user = controller.user.value;
              if (user == null) {
                return Obx(() {
                  if (controller.recentSearches.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.person_search_outlined, size: 64, color: AppColors.fgSubtle.withOpacity(0.5)),
                          const SizedBox(height: 16),
                          Text(
                            'Search for a user to see their profile',
                            style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.fgSubtle),
                          ),
                        ],
                      ),
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                        child: Text(
                          'RECENTLY SEARCHED',
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                            color: AppColors.fgDefault,
                          ),
                        ),
                      ),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: controller.recentSearches.length,
                        itemBuilder: (context, index) {
                          final recentUser = controller.recentSearches[index];
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundImage: NetworkImage(recentUser.avatarUrl),
                            ),
                            title: Text(recentUser.name ?? recentUser.login),
                            subtitle: Text('@${recentUser.login}'),
                            onTap: () => controller.selectRecentUser(recentUser),
                            trailing: const Icon(Icons.history, size: 16),
                          );
                        },
                      ),
                    ],
                  );
                });
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: InkWell(
                  onTap: () => Get.toNamed(Routes.DETAILS, arguments: user.login),
                  borderRadius: BorderRadius.circular(8),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: AppColors.borderDefault, width: 2),
                                ),
                                child: CircleAvatar(
                                  radius: 40,
                                  backgroundColor: AppColors.canvasSubtle,
                                  backgroundImage: NetworkImage(user.avatarUrl),
                                ),
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      user.name ?? user.login,
                                      style: theme.textTheme.titleLarge,
                                    ),
                                    Text(
                                      '@${user.login}',
                                      style: theme.textTheme.bodyLarge?.copyWith(
                                        color: AppColors.accentEmphasis,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          if (user.bio != null) ...[
                            const SizedBox(height: 20),
                            Text(
                              user.bio!,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: AppColors.fgDefault,
                                height: 1.5,
                              ),
                            ),
                          ],
                          const SizedBox(height: 24),
                          const Divider(),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildStatItem(context, 'Repositories', user.publicRepos.toString(), Icons.folder_outlined),
                              _buildStatItem(context, 'Followers', user.followers.toString(), Icons.people_outline),
                              _buildStatItem(context, 'Following', user.following.toString(), Icons.person_add_outlined),
                            ],
                          ),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, String label, String count, IconData icon) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Icon(icon, size: 20, color: AppColors.fgSubtle),
        const SizedBox(height: 8),
        Text(
          count,
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}
